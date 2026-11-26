package jp.wamsoft.krkrz.shutterdiag;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.app.ApplicationExitInfo;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Log;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import jp.wamsoft.krkrz.KrkrzActivity;

/**
 * R005 shutter diagnostic launcher. Independent application id and resource set.
 *
 * It never touches the formal game's save data or package. The engine runs only
 * this diagnostic XP3. Correctness and benchmark are separate engine processes;
 * each process writes bounded raw files into its own run directory. Because the
 * engine exits the process after writing results, the user reopens this screen
 * to export. Nothing is uploaded.
 */
public class ShutterDiagActivity extends Activity {
    private static final String TAG = "ShutterDiag";
    private static final String ROOT = "tsuki-shutterdiag";
    private static final int EXPORT = 21;
    private static final int MAX_RUNS = 2;
    private static final String RUN_MARKER = ".shutterdiag-run.json";
    private static final String RUN_SCHEMA = "R008-diagnostic-run-1";
    private static final String REQUEST_SCHEMA = "R008-run-request-1";
    private static final String EXPORT_SCHEMA = "R008-android-export-1";
    private static final String RUN_IDENTITY_SCHEMA = "R008-run-identity-1";
    private static final String CONSOLE_SOURCE_SCHEMA = "R008-console-source-1";
    private static final String EXIT_HISTORY_SCHEMA = "R008-app-exit-history-1";
    private static final String PROCESS_OBS_SCHEMA = "R008-process-observation-1";
    private static final int LOGCAT_MAX_BYTES = 8 * 1024 * 1024;
    private static final int LOGCAT_MAX_LINES = 50000;

    private TextView status;
    private final List<Button> buttons = new ArrayList<>();
    private final Object consoleLock = new Object();
    private long progressAt;
    private volatile boolean busy;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = (int) (22 * getResources().getDisplayMetrics().density);
        box.setPadding(pad, pad, pad, pad);

        TextView title = new TextView(this);
        title.setText("近月·合页诊断");
        title.setTextSize(23);
        box.addView(title);

        JSONObject identity = readIdentity();
        TextView note = new TextView(this);
        note.setText(identityText(identity));
        note.setTextSize(13);
        box.addView(note);

        addButton(box, "运行正确性检查（6 案例 / 62 帧）", () -> startEngine("correctness"));
        addButton(box, "运行 3 秒基准（ABBAABBA，约 1 分钟）", () -> startEngine("benchmark"));
        addButton(box, "导出最近结果（ZIP）", this::pickExport);
        addButton(box, "删除本诊断包的本地结果", this::confirmClear);

        status = new TextView(this);
        status.setTextSize(13);
        box.addView(status);

        TextView boundary = new TextView(this);
        boundary.setTextSize(12);
        boundary.setText("\n说明：本包为独立包名的诊断小包，只含合页动画所需启动/字体/底图/声音依赖；"
                + "不使用正式游戏包名、签名、存档或交付版本号。诊断过程自动静音（保留解码），"
                + "不读取或修改正式游戏存档。运行结束应用会自行关闭，重新打开即可导出。"
                + "\n设备：" + Build.MANUFACTURER + " " + Build.MODEL + "，Android "
                + Build.VERSION.RELEASE + "（API " + Build.VERSION.SDK_INT + "），"
                + String.join(",", Build.SUPPORTED_ABIS) + "。");
        box.addView(boundary);

        ScrollView scroll = new ScrollView(this);
        scroll.addView(box);
        setContentView(scroll);
        // R008: observe exit history first (per-run windows), then archive the
        // real Android system log for the finished runs. The engine file logger
        // is a stub on this Android build; see console-source.json evidence.
        observeProcessHistory();
        archiveConsoleEvidenceAsync();
        status.setText("状态：" + latestRunSummary());
    }

    private void addButton(LinearLayout box, String text, Runnable action) {
        Button b = new Button(this);
        b.setText(text);
        b.setOnClickListener(v -> {
            if (!busy) action.run();
        });
        buttons.add(b);
        box.addView(b);
    }

    private boolean setBusy(boolean value) {
        if (value && busy) return false;
        busy = value;
        for (Button b : buttons) b.setEnabled(!value);
        return true;
    }

    private File privateRoot() throws Exception {
        return new File(getFilesDir(), ROOT).getCanonicalFile();
    }

    private void assertOwnedPath(File root, File target) throws Exception {
        File canonicalRoot = root.getCanonicalFile();
        File canonical = target.getCanonicalFile();
        String prefix = canonicalRoot.getPath() + File.separator;
        if (canonical.equals(canonicalRoot) || !canonical.getPath().startsWith(prefix)) {
            throw new Exception("结果路径越出诊断私有根");
        }
        if (java.nio.file.Files.isSymbolicLink(target.toPath())) {
            throw new Exception("结果路径是符号链接");
        }
    }

    private boolean isOwnedRun(File dir) {
        File marker = new File(dir, RUN_MARKER);
        if (!marker.isFile()) return false;
        try {
            JSONObject j = new JSONObject(new String(readLimited(new FileInputStream(marker),
                    1024 * 1024), StandardCharsets.UTF_8));
            return getPackageName().equals(j.optString("app_id"))
                    && ("R006-diagnostic-run-1".equals(j.optString("schema"))
                        || "R007-diagnostic-run-1".equals(j.optString("schema"))
                        || RUN_SCHEMA.equals(j.optString("schema")));
        } catch (Exception e) {
            return false;
        }
    }

    private void rotateOwnedRuns(File root) throws Exception {
        File runs = new File(root, "diag");
        File[] dirs = runs.listFiles(File::isDirectory);
        if (dirs == null) return;
        List<File> owned = new ArrayList<>();
        for (File dir : dirs) {
            if (isOwnedRun(dir)) {
                assertOwnedPath(root, dir);
                owned.add(dir);
            }
        }
        owned.sort(Comparator.comparingLong(this::runCreatedAt));
        while (owned.size() >= MAX_RUNS) {
            File old = owned.remove(0);
            compactSummary(root, old);
            deleteRecursively(old);
        }
    }

    private void compactSummary(File root, File run) {
        try {
            File summaries = new File(root, "summaries");
            assertOwnedPath(root, summaries);
            if (!summaries.isDirectory() && !summaries.mkdirs()) return;
            JSONObject summary = new JSONObject();
            summary.put("run", run.getName());
            summary.put("schema", "R008-compact-run-summary-1");
            summary.put("removed_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date()));
            File request = new File(run, "run-request.json");
            if (request.isFile()) {
                JSONObject r = new JSONObject(new String(readLimited(new FileInputStream(request),
                        1024 * 1024), StandardCharsets.UTF_8));
                summary.put("mode", r.optString("mode", ""));
                summary.put("request", r);
            }
            File result = new File(run, "result.trace.txt");
            if (!result.isFile()) result = new File(run, "result.trace.bmp");
            summary.put("result_bytes", result.isFile() ? result.length() : 0);
            summary.put("result_sha256", result.isFile() ? sha256(result) : "");
            summary.put("last_end", lastEndLine(new File(run, "console.logcat.txt")));
            if (summary.optString("last_end", "").isEmpty()) {
                summary.put("last_end", lastEndLine(new File(run, "krkr.console.log")));
            }
            writeFile(new File(summaries, run.getName() + ".json"),
                    summary.toString(2).getBytes(StandardCharsets.UTF_8));
        } catch (Exception e) {
            Log.w(TAG, "compact summary failed", e);
        }
    }

    private JSONObject readIdentity() {
        try (InputStream in = getAssets().open(ROOT + "/diag-identity.json")) {
            return new JSONObject(new String(readLimited(in, 4 * 1024 * 1024), StandardCharsets.UTF_8));
        } catch (Exception e) {
            JSONObject fallback = new JSONObject();
            try {
                fallback.put("app_id", getPackageName());
                fallback.put("version_name", getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
            } catch (Exception ignored) {
            }
            return fallback;
        }
    }

    private String identityText(JSONObject id) {
        StringBuilder s = new StringBuilder();
        s.append("独立诊断包 ").append(id.optString("app_id", getPackageName()));
        s.append("  ").append(id.optString("version_name", "?"));
        s.append("  build ").append(id.optString("build_id", "?"));
        s.append("\n内部画布 ").append(id.optString("canvas", "1280x720"));
        s.append("，ABI ").append(id.optString("abi", "?"));
        s.append("，目标 API ").append(id.optInt("target_sdk", 0));
        s.append("\n引擎库 ").append(shortHash(id.optString("engine_sha256", "")));
        s.append("，数据 ").append(id.optLong("data_xp3_bytes", 0) / (1024 * 1024)).append(" MiB");
        s.append("  ").append(shortHash(id.optString("data_xp3_sha256", "")));
        s.append("\nplanned 生产默认=false；本包只在 B 测试实例期间临时启用并恢复。");
        return s.toString();
    }

    private static String shortHash(String value) {
        if (value == null || value.length() < 16) return value == null ? "?" : value;
        return value.substring(0, 16) + "…";
    }

    private File diagRoot() {
        return new File(getFilesDir(), ROOT);
    }

    private void startEngine(String mode) {
        if (!setBusy(true)) return;
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        status.setText("正在准备诊断资源…");
        new Thread(() -> {
            try {
                File root = diagRoot();
                if (!root.isDirectory() && !root.mkdirs()) throw new Exception("无法创建诊断目录");
                JSONObject identity = readIdentity();
                File data = new File(root, "data.xp3");
                String expected = identity.optString("data_xp3_sha256", "");
                if (!data.isFile() || data.length() != identity.optLong("data_xp3_bytes", -1)
                        || !expected.isEmpty() && !expected.equalsIgnoreCase(sha256(data))) {
                    copyBundledData(data);
                }
                rotateOwnedRuns(root);
                String runId = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.ROOT).format(new Date());
                File runsDir = new File(root, "diag");
                if (!runsDir.isDirectory() && !runsDir.mkdirs()) throw new Exception("无法创建诊断目录");
                File run = new File(runsDir, runId);
                assertOwnedPath(root, run);
                if (!new File(run, "frames").mkdirs()) throw new Exception("无法创建结果目录");
                JSONObject marker = new JSONObject();
                marker.put("schema", RUN_SCHEMA);
                marker.put("app_id", getPackageName());
                marker.put("version_code", getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode());
                marker.put("version_name", getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
                marker.put("build_id", identity.optString("build_id", ""));
                marker.put("mode", mode);
                marker.put("run", runId);
                marker.put("created_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date()));
                writeFile(new File(run, RUN_MARKER), marker.toString(2).getBytes(StandardCharsets.UTF_8));
                // Explicit request file avoids depending on System.readEnvValue
                // (absent from some builds). Values are fixed identifiers only.
                String requestTjs = "global.TSUKI_DIAG_MODE=" + tjsQuote(mode) + ";"
                        + "global.TSUKI_DIAG_RUN=" + tjsQuote(runId) + ";"
                        + "global.TSUKI_DIAG_DATA_SHA=" + tjsQuote(expected) + ";"
                        + "global.TSUKI_DIAG_HZ=" + targetRefreshHz() + ";\n";
                writeFile(new File(runsDir, "request.tjs"),
                        requestTjs.getBytes(StandardCharsets.UTF_8));
                JSONObject request = deviceInfo();
                long requestedAtMs = System.currentTimeMillis();
                int pid = android.os.Process.myPid();
                int uid = android.os.Process.myUid();
                request.put("schema", REQUEST_SCHEMA);
                request.put("mode", mode);
                request.put("run", runId);
                request.put("identity_build", identity.optString("build_id", ""));
                request.put("app_id", getPackageName());
                request.put("version_code", getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode());
                request.put("fixture_sha256", identity.optJSONObject("source") == null
                        ? "" : identity.optJSONObject("source").optString("fixture_sha256", ""));
                request.put("requested_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date(requestedAtMs)));
                request.put("requested_at_ms", requestedAtMs);
                request.put("canvas", identity.optString("canvas", "1280x720"));
                request.put("data_xp3_sha256", expected);
                request.put("data_xp3_bytes", identity.optLong("data_xp3_bytes", -1));
                request.put("pid", pid);
                request.put("uid", uid);
                writeFile(new File(run, "run-request.json"), request.toString(2).getBytes(StandardCharsets.UTF_8));

                // R008: bind every run to the identity snapshot that produced it.
                // The export must never validate an older run against a newer
                // top-level identity.
                JSONObject runIdentity = new JSONObject();
                runIdentity.put("schema", RUN_IDENTITY_SCHEMA);
                runIdentity.put("run", runId);
                runIdentity.put("mode", mode);
                runIdentity.put("app_id", getPackageName());
                runIdentity.put("version_code", request.optLong("version_code", -1));
                runIdentity.put("version_name", getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
                runIdentity.put("build_id", identity.optString("build_id", ""));
                runIdentity.put("data_xp3_sha256", expected);
                runIdentity.put("data_xp3_bytes", identity.optLong("data_xp3_bytes", -1));
                runIdentity.put("fixture_sha256", request.optString("fixture_sha256", ""));
                runIdentity.put("native", identity.optJSONObject("native"));
                runIdentity.put("identity", identity);
                runIdentity.put("created_at", request.optString("requested_at", ""));
                writeFile(new File(run, "run-identity.json"), runIdentity.toString(2).getBytes(StandardCharsets.UTF_8));

                android.system.Os.setenv("TSUKI_DIAG_MODE", mode, true);
                android.system.Os.setenv("TSUKI_DIAG_RUN", runId, true);
                Intent intent = new Intent(this, KrkrzActivity.class);
                intent.putExtra(KrkrzActivity.EXTRA_ASSET_ROOT, root.getAbsolutePath() + "/");
                intent.addFlags(Intent.FLAG_ACTIVITY_NO_ANIMATION);
                runOnUiThread(() -> {
                    status.setText("诊断运行中：" + (mode.equals("benchmark")
                            ? "基准约 1 分钟，请保持前台并勿触碰；结束后应用自动关闭。"
                            : "正确性检查约数十秒；结束后应用自动关闭。"));
                    startActivity(intent);
                });
            } catch (Exception e) {
                Log.e(TAG, "diagnostic preparation failed", e);
                runOnUiThread(() -> {
                    getWindow().clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
                    setBusy(false);
                    status.setText("准备失败：" + e.getMessage());
                });
            }
        }, "ShutterDiagPrepare").start();
    }

    private void copyBundledData(File target) throws Exception {
        File root = new File(getFilesDir(), ROOT).getCanonicalFile();
        assertOwnedPath(root, target);
        File pending = new File(target.getParentFile(), "data.xp3.pending");
        if (pending.exists()) pending.delete();
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        long written = 0;
        try (InputStream in = getAssets().open(ROOT + "/data.xp3");
             OutputStream out = new BufferedOutputStream(new FileOutputStream(pending), 1 << 20)) {
            byte[] buffer = new byte[1 << 20];
            int n;
            while ((n = in.read(buffer)) > 0) {
                out.write(buffer, 0, n);
                digest.update(buffer, 0, n);
                written += n;
                long now = SystemClock.uptimeMillis();
                if (now - progressAt > 250) {
                    progressAt = now;
                    final long w = written;
                    runOnUiThread(() -> status.setText("正在准备内置数据 " + (w / (1024 * 1024)) + " MiB…"));
                }
            }
            out.flush();
        }
        String got = hex(digest.digest());
        JSONObject identity = readIdentity();
        String expected = identity.optString("data_xp3_sha256", "");
        if (written != identity.optLong("data_xp3_bytes", -1)
                || (!expected.isEmpty() && !got.equalsIgnoreCase(expected))) {
            pending.delete();
            throw new Exception("内置数据校验失败");
        }
        if (target.exists() && !target.delete()) {
            pending.delete();
            throw new Exception("无法替换旧数据");
        }
        android.system.Os.rename(pending.getAbsolutePath(), target.getAbsolutePath());
    }

    private int targetRefreshHz() {
        try {
            int hz = Math.round(getWindowManager().getDefaultDisplay().getRefreshRate());
            if (hz < 30) hz = 30;
            if (hz > 120) hz = 120;
            return hz;
        } catch (Exception e) {
            return 60;
        }
    }

    private JSONObject deviceInfo() throws Exception {
        JSONObject d = new JSONObject();
        d.put("model", Build.MODEL);
        d.put("manufacturer", Build.MANUFACTURER);
        d.put("device", Build.DEVICE);
        d.put("android", Build.VERSION.RELEASE);
        d.put("sdk", Build.VERSION.SDK_INT);
        d.put("page_size", android.system.Os.sysconf(android.system.OsConstants._SC_PAGESIZE));
        d.put("abis", String.join(",", Build.SUPPORTED_ABIS));
        d.put("package", getPackageName());
        d.put("version_name", getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
        d.put("version_code", getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode());
        android.util.DisplayMetrics dm = new android.util.DisplayMetrics();
        getWindowManager().getDefaultDisplay().getRealMetrics(dm);
        d.put("display_width", dm.widthPixels);
        d.put("display_height", dm.heightPixels);
        d.put("display_density_dpi", dm.densityDpi);
        try {
            d.put("refresh_hz", getWindowManager().getDefaultDisplay().getRefreshRate());
        } catch (Exception e) {
            d.put("refresh_hz", -1);
        }
        return d;
    }

    private void archiveConsoleEvidenceAsync() {
        new Thread(this::archiveConsoleEvidence, "ShutterDiagConsole").start();
    }

    /**
     * R008: the Android libkrkrz.so in this APK was built without LogCore
     * (TVP_USE_LOGCORE is mobile-off). Its Debug.startLogToFile and
     * Debug.logLocation setters are empty stubs, so no krkr.console.log is ever
     * written. The real engine console for this build is the app's own logcat
     * (SDL_Log -> logcat); capture that and never fabricate a file.
     */
    private void archiveConsoleEvidence() {
        synchronized (consoleLock) {
            List<File> runs = ownedRuns();
            if (runs.isEmpty()) return;
            LogcatDump dump = null;
            for (File run : runs) {
                JSONObject request = readJson(new File(run, "run-request.json"));
                File target = new File(run, "console.logcat.txt");
                boolean existingComplete = consoleComplete(target);
                String error = "";
                int exitCode = -999;
                boolean rawTruncated = false;
                try {
                    int pid = request == null ? -1 : request.optInt("pid", -1);
                    long startMs = request == null ? 0
                            : request.optLong("requested_at_ms",
                            parseIsoMillis(request.optString("requested_at", "")));
                    if (pid > 0 && !existingComplete) {
                        if (dump == null) dump = dumpLogcat();
                        error = dump.error;
                        exitCode = dump.exitCode;
                        rawTruncated = dump.truncated;
                        String filtered = filterLogcat(dump.text, pid, startMs);
                        if (!filtered.isEmpty()) {
                            boolean filteredComplete = consoleCompleteText(filtered);
                            // Never replace a complete archive with a worse dump.
                            if (!target.isFile() || filteredComplete
                                    || filtered.length() > target.length()) {
                                writeFile(target, filtered.getBytes(StandardCharsets.UTF_8));
                            }
                        }
                    }
                    writeConsoleSource(run, request, target, error, exitCode, rawTruncated);
                } catch (Exception e) {
                    Log.w(TAG, "console evidence failed for " + run.getName(), e);
                    try {
                        writeConsoleSource(run, request, target, "exception:" + e, -1, false);
                    } catch (Exception ignored) {
                    }
                }
            }
        }
    }

    private static final class LogcatDump {
        String text = "";
        String error = "";
        int exitCode = -999;
        boolean truncated;
        String command = "";
    }

    private LogcatDump dumpLogcat() {
        LogcatDump out = new LogcatDump();
        List<String> command = Arrays.asList("/system/bin/logcat", "-d", "-v", "threadtime",
                "-t", String.valueOf(LOGCAT_MAX_LINES));
        out.command = String.join(" ", command);
        try {
            Process process = new ProcessBuilder(command).redirectErrorStream(true).start();
            byte[] raw = readLimited(process.getInputStream(), LOGCAT_MAX_BYTES);
            boolean finished = process.waitFor(8, TimeUnit.SECONDS);
            if (!finished) {
                process.destroy();
                out.error = "timeout";
            } else {
                out.exitCode = process.exitValue();
            }
            out.truncated = raw.length >= LOGCAT_MAX_BYTES;
            out.text = new String(raw, StandardCharsets.UTF_8);
            if (out.text.isEmpty()) {
                out.error = out.error.isEmpty() ? "empty output" : out.error + ";empty output";
            }
        } catch (Exception e) {
            out.error = "exec:" + e;
        }
        return out;
    }

    private String filterLogcat(String dump, int pid, long startMs) {
        return LogcatFilter.filter(dump, pid, startMs, System.currentTimeMillis());
    }

    private boolean consoleComplete(File file) {
        if (file == null || !file.isFile()) return false;
        try {
            return consoleCompleteText(new String(readLimited(new FileInputStream(file),
                    LOGCAT_MAX_BYTES), StandardCharsets.UTF_8));
        } catch (Exception e) {
            return false;
        }
    }

    private boolean consoleCompleteText(String text) {
        return LogcatFilter.complete(text);
    }

    private void writeConsoleSource(File run, JSONObject request, File target,
                                    String captureError, int captureExit,
                                    boolean rawTruncated) throws Exception {
        JSONObject source = new JSONObject();
        source.put("schema", CONSOLE_SOURCE_SCHEMA);
        source.put("run", run.getName());
        source.put("mode", request == null ? "unknown" : request.optString("mode", "unknown"));
        source.put("generated_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX",
                Locale.ROOT).format(new Date()));
        source.put("platform", "android");
        source.put("engine_file_logging", engineFileLogging());

        JSONArray search = new JSONArray();
        List<File> candidates = consoleCandidates();
        int emitted = 0;
        for (File file : candidates) {
            if (emitted++ >= 20) break;
            JSONObject item = new JSONObject();
            item.put("path", file.getAbsolutePath());
            item.put("exists", file.isFile());
            item.put("readable", file.canRead());
            item.put("bytes", file.isFile() ? file.length() : -1);
            item.put("mtime", file.isFile() ? file.lastModified() : -1);
            search.put(item);
        }
        source.put("file_search", search);

        JSONObject capture = new JSONObject();
        capture.put("kind", "android_logcat");
        capture.put("method", "logcat -d -v threadtime -t " + LOGCAT_MAX_LINES);
        capture.put("command", "/system/bin/logcat -d -v threadtime -t " + LOGCAT_MAX_LINES);
        capture.put("pid", request == null ? -1 : request.optInt("pid", -1));
        capture.put("uid", request == null ? -1 : request.optInt("uid", -1));
        capture.put("run_requested_at_ms", request == null ? -1
                : request.optLong("requested_at_ms", parseIsoMillis(request.optString("requested_at", ""))));
        capture.put("capture_exit_code", captureExit);
        capture.put("raw_truncated", rawTruncated);
        capture.put("errors", captureError == null ? "" : captureError);

        if (target.isFile()) {
            byte[] raw = readLimited(new FileInputStream(target), LOGCAT_MAX_BYTES);
            String text = new String(raw, StandardCharsets.UTF_8);
            int lines = 0;
            int engineLines = 0;
            int nonSd = 0;
            int ends = 0;
            int cleans = 0;
            String first = "";
            String last = "";
            for (String line : text.split("\\r?\\n")) {
                if (line.isEmpty()) continue;
                lines++;
                if (first.isEmpty()) first = line;
                last = line;
                if (line.contains("SD_END ")) ends++;
                if (line.contains("SD_CLEAN ")) cleans++;
                LogcatFilter.Line parsed = LogcatFilter.parseLine(line, System.currentTimeMillis());
                if (parsed.isEngine()) {
                    engineLines++;
                    if (!parsed.message.startsWith("SD_")) nonSd++;
                }
            }
            boolean truncated = rawTruncated || raw.length >= LOGCAT_MAX_BYTES;
            capture.put("path", target.getAbsolutePath());
            capture.put("bytes", raw.length);
            capture.put("sha256", hex(MessageDigest.getInstance("SHA-256").digest(raw)));
            capture.put("lines", lines);
            capture.put("engine_tag_lines", engineLines);
            capture.put("has_engine_tag", engineLines > 0);
            capture.put("non_sd_engine_lines", nonSd);
            capture.put("has_non_sd_engine_line", nonSd > 0);
            capture.put("sd_end_count", ends);
            capture.put("sd_clean_count", cleans);
            capture.put("has_sd_end", ends == 1);
            capture.put("has_sd_clean", cleans == 1);
            capture.put("truncated", truncated);
            capture.put("first_line", first.length() > 300 ? first.substring(0, 300) : first);
            capture.put("last_line", last.length() > 300 ? last.substring(0, 300) : last);
            capture.put("complete", ends == 1 && cleans <= 1 && nonSd > 0 && !truncated && lines > 0);
            source.put("found", true);
            source.put("complete", capture.optBoolean("complete"));
        } else {
            capture.put("path", "");
            capture.put("bytes", 0);
            capture.put("sha256", "");
            capture.put("lines", 0);
            capture.put("has_engine_tag", false);
            capture.put("has_non_sd_engine_line", false);
            capture.put("has_sd_end", false);
            capture.put("has_sd_clean", false);
            capture.put("truncated", false);
            capture.put("complete", false);
            source.put("found", false);
            source.put("complete", false);
        }
        source.put("capture", capture);
        source.put("note", "Android engine file logging is stubbed in this libkrkrz.so; "
                + "this is the diagnostic app's own logcat (same UID/PID), not a fabricated file.");
        writeFile(new File(run, "console-source.json"),
                source.toString(2).getBytes(StandardCharsets.UTF_8));
    }

    private JSONObject engineFileLogging() throws Exception {
        JSONObject probe = readAssetJson("console-engine.json");
        JSONObject out = new JSONObject();
        if (probe == null) {
            out.put("supported", false);
            out.put("reason", "console-engine.json missing from assets");
            return out;
        }
        out.put("supported", probe.optBoolean("file_logging_supported", false));
        out.put("reason", probe.optString("reason", ""));
        out.put("evidence", probe);
        return out;
    }

    private JSONObject readAssetJson(String name) {
        try (InputStream in = getAssets().open(ROOT + "/" + name)) {
            return new JSONObject(new String(readLimited(in, 4 * 1024 * 1024),
                    StandardCharsets.UTF_8));
        } catch (Exception e) {
            return null;
        }
    }

    private List<File> ownedRuns() {
        List<File> owned = new ArrayList<>();
        File[] dirs = new File(diagRoot(), "diag").listFiles(File::isDirectory);
        if (dirs != null) {
            for (File dir : dirs) if (isOwnedRun(dir)) owned.add(dir);
        }
        owned.sort(Comparator.comparingLong(this::runCreatedAt));
        return owned;
    }

    private long parseIsoMillis(String text) {
        if (text == null || text.isEmpty()) return 0;
        try {
            return new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).parse(text).getTime();
        } catch (Exception e) {
            return 0;
        }
    }

    private JSONObject readJson(File file) {
        if (file == null || !file.isFile()) return null;
        try {
            return new JSONObject(new String(readLimited(new FileInputStream(file),
                    1024 * 1024), StandardCharsets.UTF_8));
        } catch (Exception e) {
            return null;
        }
    }

    private File latestOwnedRun() {
        List<File> owned = ownedRuns();
        return owned.isEmpty() ? null : owned.get(owned.size() - 1);
    }

    private File findConsoleLog() {
        // Scan only this diagnostic app's private directories, never external
        // storage or the formal game's data.  Kept for the UI summary; the
        // authoritative evidence is console-source.json.
        File best = null;
        for (File file : consoleCandidates()) {
            try {
                if (file.isFile() && file.canRead()
                        && (best == null || file.lastModified() > best.lastModified())) {
                    best = file;
                }
            } catch (Exception ignored) {
            }
        }
        return best;
    }

    private List<File> consoleCandidates() {
        List<File> candidates = new ArrayList<>();
        File root = diagRoot();
        candidates.add(new File(root, "savedata/krkr.console.log"));
        candidates.add(new File(root, "krkr.console.log"));
        candidates.add(new File(getFilesDir(), "krkr.console.log"));
        candidates.add(new File(getCacheDir(), "krkr.console.log"));
        try {
            collectConsoleLogs(root, 0, candidates);
        } catch (Exception ignored) {
        }
        return candidates;
    }

    private void collectConsoleLogs(File dir, int depth, List<File> out) {
        if (dir == null || depth > 3) return;
        File[] children = dir.listFiles();
        if (children == null) return;
        for (File child : children) {
            try {
                if (java.nio.file.Files.isSymbolicLink(child.toPath())) continue;
            } catch (Exception ignored) {
                continue;
            }
            if (child.isDirectory()) {
                collectConsoleLogs(child, depth + 1, out);
            } else if ("krkr.console.log".equals(child.getName())) {
                out.add(child);
            }
        }
    }

    private static void copyFile(File source, File target) throws Exception {
        try (InputStream in = new FileInputStream(source);
             OutputStream out = new FileOutputStream(target)) {
            byte[] buffer = new byte[1 << 20];
            int n;
            while ((n = in.read(buffer)) > 0) out.write(buffer, 0, n);
        }
    }

    private void observeProcessHistory() {
        // ApplicationExitInfo is the only real process-terminal evidence on
        // Android.  Never synthesize exit 0: a missing or non-self exit stays
        // observed=false / exit_code=null.
        //
        // R008 window rule: an exit belongs to a run only when it happened at
        // or after that run's request and before the next run's request.  One
        // exit is assigned to at most one run; a pre-request exit is never
        // assigned.  The raw history is preserved in app-exit-history.json.
        try {
            JSONArray history = exitHistory();
            JSONObject dump = new JSONObject();
            dump.put("schema", EXIT_HISTORY_SCHEMA);
            dump.put("observed_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date()));
            dump.put("package", getPackageName());
            dump.put("history", history);
            dump.put("assignment_rule", "exit_ms in [run requested_at, next run requested_at); "
                    + "earliest unused candidate per run; each exit assigned once");

            List<File> owned = ownedRuns();
            List<RunExitMatcher.RunWindow> windows = new ArrayList<>();
            for (File run : owned) {
                windows.add(new RunExitMatcher.RunWindow(run.getName(), runCreatedAt(run)));
            }
            List<RunExitMatcher.ExitRecord> exits = new ArrayList<>();
            for (int i = 0; i < history.length(); i++) {
                JSONObject item = history.optJSONObject(i);
                if (item == null) continue;
                exits.add(new RunExitMatcher.ExitRecord(
                        item.optLong("timestamp_ms", -1),
                        item.optInt("reason_code", -1),
                        item.optInt("status", -1),
                        item.optString("reason", "UNKNOWN"),
                        item.optString("process_name", "")));
            }
            long observedAt = System.currentTimeMillis();
            RunExitMatcher.Match match = RunExitMatcher.assign(windows, exits, observedAt);

            JSONObject assignments = new JSONObject();
            for (Map.Entry<String, RunExitMatcher.ExitRecord> entry : match.assigned.entrySet()) {
                assignments.put(entry.getKey(), entry.getValue().timestampMs);
            }
            JSONArray unassigned = new JSONArray();
            for (RunExitMatcher.ExitRecord item : match.unassigned) {
                JSONObject row = new JSONObject();
                row.put("timestamp_ms", item.timestampMs);
                row.put("reason", item.reason);
                row.put("unassigned_reason", match.unassignedReasons.get(item));
                unassigned.put(row);
            }
            dump.put("assignments", assignments);
            dump.put("unassigned", unassigned);
            writeFile(new File(diagRoot(), "app-exit-history.json"),
                    dump.toString(2).getBytes(StandardCharsets.UTF_8));

            for (File run : owned) {
                String name = run.getName();
                JSONObject obs = new JSONObject();
                obs.put("schema", PROCESS_OBS_SCHEMA);
                obs.put("run", name);
                obs.put("source", "ApplicationExitInfo");
                obs.put("match_rule", "exit_ms_in_[request,next_request)_earliest_unused");
                obs.put("window_start_ms", match.windowStartMs.getOrDefault(name, -1L));
                obs.put("window_end_ms", match.windowEndMs.getOrDefault(name, -1L));
                obs.put("candidate_count", match.candidateCounts.getOrDefault(name, 0));
                obs.put("observed", match.assigned.containsKey(name));
                obs.put("exit_code", JSONObject.NULL);
                RunExitMatcher.ExitRecord assigned = match.assigned.get(name);
                boolean keepProcess = false;
                if (assigned != null) {
                    boolean self = assigned.reasonCode == ApplicationExitInfo.REASON_EXIT_SELF;
                    obs.put("reason", assigned.reason);
                    obs.put("reason_code", assigned.reasonCode);
                    obs.put("status", assigned.status);
                    obs.put("timestamp_ms", assigned.timestampMs);
                    obs.put("exit_self", self);
                    if (self) {
                        obs.put("exit_code", assigned.status);
                        if (assigned.status == 0) {
                            keepProcess = true;
                            JSONObject proc = new JSONObject(obs.toString());
                            proc.put("schema", "R008-device-process-1");
                            writeFile(new File(run, "process.json"),
                                    proc.toString(2).getBytes(StandardCharsets.UTF_8));
                        }
                    }
                    List<RunExitMatcher.ExitRecord> alternates = match.alternates.get(name);
                    if (alternates != null && !alternates.isEmpty()) {
                        JSONArray other = new JSONArray();
                        for (RunExitMatcher.ExitRecord item : alternates) {
                            other.put(item.timestampMs);
                        }
                        obs.put("unassigned_candidates", other);
                    }
                } else {
                    obs.put("reason", "no-exit-in-window");
                }
                File processFile = new File(run, "process.json");
                if (!keepProcess && processFile.isFile()) {
                    // Derived file from an older ambiguous assignment; the raw
                    // exit history above is preserved.  Do not keep an exit that
                    // the current window rule cannot assign to this run.
                    if (processFile.delete()) obs.put("removed_stale_process_json", true);
                }
                writeFile(new File(run, "process-observation.json"),
                        obs.toString(2).getBytes(StandardCharsets.UTF_8));
            }
        } catch (Exception e) {
            Log.w(TAG, "application exit history failed", e);
        }
    }

    private long runCreatedAt(File run) {
        try {
            JSONObject marker = new JSONObject(new String(readLimited(
                    new FileInputStream(new File(run, RUN_MARKER)), 1024 * 1024), StandardCharsets.UTF_8));
            String text = marker.optString("created_at", "");
            if (!text.isEmpty()) {
                return new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).parse(text).getTime();
            }
        } catch (Exception ignored) {
        }
        return run.lastModified();
    }

    private JSONArray exitHistory() {
        JSONArray out = new JSONArray();
        if (Build.VERSION.SDK_INT < 30) return out;
        try {
            ActivityManager am = (ActivityManager) getSystemService(ACTIVITY_SERVICE);
            if (am == null) return out;
            List<ApplicationExitInfo> list = am.getHistoricalProcessExitReasons(getPackageName(), 0, 10);
            for (ApplicationExitInfo info : list) {
                JSONObject item = new JSONObject();
                item.put("timestamp_ms", info.getTimestamp());
                item.put("reason_code", info.getReason());
                item.put("reason", exitReasonName(info.getReason()));
                item.put("status", info.getStatus());
                item.put("importance", info.getImportance());
                item.put("process_name", info.getProcessName() == null ? "" : info.getProcessName());
                String description = info.getDescription();
                item.put("description", description == null ? "" : description);
                out.put(item);
            }
        } catch (Exception e) {
            Log.w(TAG, "exit history unavailable", e);
        }
        return out;
    }

    private static String exitReasonName(int reason) {
        switch (reason) {
            case ApplicationExitInfo.REASON_EXIT_SELF: return "EXIT_SELF";
            case ApplicationExitInfo.REASON_SIGNALED: return "SIGNALED";
            case ApplicationExitInfo.REASON_LOW_MEMORY: return "LOW_MEMORY";
            case ApplicationExitInfo.REASON_CRASH: return "CRASH";
            case ApplicationExitInfo.REASON_CRASH_NATIVE: return "CRASH_NATIVE";
            case ApplicationExitInfo.REASON_ANR: return "ANR";
            case ApplicationExitInfo.REASON_INITIALIZATION_FAILURE: return "INITIALIZATION_FAILURE";
            case ApplicationExitInfo.REASON_PERMISSION_CHANGE: return "PERMISSION_CHANGE";
            case ApplicationExitInfo.REASON_EXCESSIVE_RESOURCE_USAGE: return "EXCESSIVE_RESOURCE_USAGE";
            case ApplicationExitInfo.REASON_USER_REQUESTED: return "USER_REQUESTED";
            case ApplicationExitInfo.REASON_USER_STOPPED: return "USER_STOPPED";
            case ApplicationExitInfo.REASON_DEPENDENCY_DIED: return "DEPENDENCY_DIED";
            case ApplicationExitInfo.REASON_OTHER: return "OTHER";
            default: return "UNKNOWN_" + reason;
        }
    }

    private String latestRunSummary() {
        try {
            List<File> owned = ownedRuns();
            if (owned.isEmpty()) return "尚无运行记录。建议先运行正确性检查，再运行基准。";
            File run = owned.get(owned.size() - 1);
            String line = lastEndLine(new File(run, "console.logcat.txt"));
            if (line.isEmpty()) line = lastEndLine(new File(run, "krkr.console.log"));
            if (line.isEmpty()) line = lastEndLine(findConsoleLog());
            File result = new File(run, "result.trace.txt");
            if (!result.isFile()) result = new File(run, "result.trace.bmp");
            return "最近一次 " + run.getName() + (line.isEmpty() ? "（状态见导出结果）" : "，" + line)
                    + (result.isFile() ? "，结果 " + result.length() / 1024 + " KiB" : "，未发现结果文件");
        } catch (Exception e) {
            return "状态读取失败：" + e.getMessage();
        }
    }

    private String lastEndLine(File log) {
        if (log == null || !log.isFile()) return "";
        try {
            byte[] raw = readLimited(new FileInputStream(log), 8 * 1024 * 1024);
            String text;
            if (raw.length >= 2 && (raw[0] & 0xff) == 0xff && (raw[1] & 0xff) == 0xfe) {
                text = new String(raw, 2, raw.length - 2, StandardCharsets.UTF_16LE);
            } else {
                text = new String(raw, StandardCharsets.UTF_8);
            }
            String found = "";
            for (String line : text.split("\\r?\\n")) {
                if (line.contains("SD_END ")) found = line.trim();
            }
            return found.length() > 220 ? found.substring(0, 220) + "…" : found;
        } catch (Exception e) {
            return "";
        }
    }

    private void confirmClear() {
        new AlertDialog.Builder(this)
                .setMessage("只删除本诊断包自己的本地结果，不触碰正式游戏存档或正式交付 APK。继续？")
                .setPositiveButton("删除", (d, w) -> {
                    File root = diagRoot();
                    File runs = new File(root, "diag");
                    File[] dirs = runs.listFiles(File::isDirectory);
                    int removed = 0;
                    if (dirs != null) {
                        for (File dir : dirs) {
                            if (isOwnedRun(dir)) {
                                deleteRecursively(dir);
                                removed++;
                            }
                        }
                    }
                    new File(root, "krkr.console.log").delete();
                    new File(root, "logcat-dump.txt").delete();
                    new File(root, "app-exit-history.json").delete();
                    status.setText("已删除本诊断包 " + removed + " 个结果目录（未标记的其他目录保留）。");
                })
                .setNegativeButton("取消", null).show();
    }

    private void pickExport() {
        Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("application/zip");
        i.putExtra(Intent.EXTRA_TITLE, "TsukiOtome-ShutterDiag-R008-" + Build.MODEL + ".zip");
        startActivityForResult(i, EXPORT);
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request != EXPORT || result != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();
        if (!setBusy(true)) return;
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        status.setText("正在导出结果…");
        new Thread(() -> {
            String message;
            try {
                exportZip(uri);
                message = "导出完成。请把该 ZIP 交给复核方；其中含设备、身份、原始计时与正确性图像。";
            } catch (Exception e) {
                Log.e(TAG, "export failed", e);
                message = "导出失败：" + e.getMessage();
            }
            final String text = message;
            runOnUiThread(() -> {
                getWindow().clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
                setBusy(false);
                status.setText(text);
            });
        }, "ShutterDiagExport").start();
    }

    private void exportZip(Uri uri) throws Exception {
        archiveConsoleEvidence();
        observeProcessHistory();
        OutputStream raw = getContentResolver().openOutputStream(uri, "wt");
        if (raw == null) throw new Exception("无法创建导出文件");
        File root = diagRoot();
        JSONObject identity = readIdentity();
        JSONObject device = deviceInfo();
        String currentBuild = identity.optString("build_id", "");
        String currentData = identity.optString("data_xp3_sha256", "");
        long currentVersion = getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode();
        JSONObject manifest = new JSONObject();
        manifest.put("schema", EXPORT_SCHEMA);
        manifest.put("exported_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date()));
        manifest.put("app_id", getPackageName());
        manifest.put("version_name", getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
        manifest.put("version_code", currentVersion);
        manifest.put("identity_build", currentBuild);
        manifest.put("data_xp3_sha256", currentData);
        manifest.put("data_xp3_bytes", identity.optLong("data_xp3_bytes", -1));
        manifest.put("data_xp3_file_count", identity.optInt("data_xp3_file_count", -1));
        manifest.put("fixture_sha256", identity.optJSONObject("source") == null
                ? "" : identity.optJSONObject("source").optString("fixture_sha256", ""));
        manifest.put("native", identity.optJSONObject("native"));
        manifest.put("identity", identity);
        manifest.put("device", device);
        manifest.put("apk_sha256", sha256(new File(getPackageCodePath())));
        manifest.put("classification_rule", "run is current only when its own request identity_build, "
                + "data_xp3_sha256 and version_code match this installed build; older runs are "
                + "listed in excluded_runs with reasons and never validated with the new identity");

        JSONArray runs = new JSONArray();
        JSONArray excluded = new JSONArray();
        JSONArray allRuns = new JSONArray();
        JSONObject bindings = new JSONObject();
        File runsDir = new File(root, "diag");
        List<File> owned = ownedRuns();
        int start = Math.max(0, owned.size() - MAX_RUNS);
        owned = new ArrayList<>(owned.subList(start, owned.size()));
        String latestCurrent = "";
        for (File dir : owned) {
            assertOwnedPath(root, dir);
            String name = dir.getName();
            allRuns.put(name);
            JSONObject request = readJson(new File(dir, "run-request.json"));
            JSONObject runIdentity = readJson(new File(dir, "run-identity.json"));
            RunBinding.Result result;
            if (request == null) {
                List<String> reasons = new ArrayList<>();
                reasons.add("run_request_json_missing");
                result = new RunBinding.Result(RunBinding.EXCLUDED, reasons);
            } else {
                result = RunBinding.classify(currentBuild, currentData, currentVersion,
                        request.optString("identity_build", ""),
                        request.optString("data_xp3_sha256", ""),
                        request.optLong("version_code", -1));
            }
            boolean current = result.isCurrent();
            List<String> reasons = new ArrayList<>(result.reasons);
            if (runIdentity != null && request != null) {
                boolean conflict = !runIdentity.optString("build_id", "")
                        .equals(request.optString("identity_build", ""))
                        || !runIdentity.optString("data_xp3_sha256", "")
                        .equals(request.optString("data_xp3_sha256", ""));
                if (conflict) {
                    current = false;
                    reasons.add("run_identity_request_conflict");
                }
            }
            JSONObject binding = new JSONObject();
            binding.put("run", name);
            binding.put("classification", current ? RunBinding.CURRENT : RunBinding.EXCLUDED);
            binding.put("reasons", new JSONArray(reasons));
            binding.put("request_present", request != null);
            binding.put("request_build", request == null ? "" : request.optString("identity_build", ""));
            binding.put("request_data_xp3_sha256", request == null ? "" : request.optString("data_xp3_sha256", ""));
            binding.put("request_version_code", request == null ? -1 : request.optLong("version_code", -1));
            binding.put("request_mode", request == null ? "" : request.optString("mode", ""));
            binding.put("request_pid", request == null ? -1 : request.optInt("pid", -1));
            binding.put("run_identity_present", runIdentity != null);
            binding.put("run_identity_build", runIdentity == null ? "" : runIdentity.optString("build_id", ""));
            binding.put("run_identity_data_xp3_sha256",
                    runIdentity == null ? "" : runIdentity.optString("data_xp3_sha256", ""));
            JSONObject consoleSource = readJson(new File(dir, "console-source.json"));
            if (consoleSource != null) {
                binding.put("console_source", consoleSource.optJSONObject("capture"));
                binding.put("console_found", consoleSource.optBoolean("found", false));
                binding.put("console_complete", consoleSource.optBoolean("complete", false));
            }
            bindings.put(name, binding);
            if (current) {
                runs.put(name);
                latestCurrent = name;
            } else {
                JSONObject row = new JSONObject();
                row.put("run", name);
                row.put("reasons", new JSONArray(reasons));
                row.put("request_build", binding.optString("request_build", ""));
                row.put("request_data_xp3_sha256", binding.optString("request_data_xp3_sha256", ""));
                row.put("request_version_code", binding.optLong("request_version_code", -1));
                row.put("request_mode", binding.optString("request_mode", ""));
                excluded.put(row);
            }
        }
        manifest.put("runs", runs);
        manifest.put("excluded_runs", excluded);
        manifest.put("all_runs", allRuns);
        manifest.put("run_bindings", bindings);
        manifest.put("current_run_count", runs.length());
        manifest.put("latest_run", latestCurrent);
        manifest.put("status", runs.length() > 0 ? "current_runs_present" : "no_current_run");
        manifest.put("note", "Android diagnostic evidence only; no device PASS is implied by this file. "
                + "Excluded runs are kept as evidence but are not current-build successes.");

        JSONObject hashes = new JSONObject();
        try (ZipOutputStream zip = new ZipOutputStream(new BufferedOutputStream(raw, 1 << 20))) {
            addBytes(zip, "manifest.json", manifest.toString(2).getBytes(StandardCharsets.UTF_8), hashes);
            long total = 0;
            for (int i = 0; i < allRuns.length(); i++) {
                total += dirSize(new File(runsDir, allRuns.getString(i)));
            }
            long done = 0;
            for (int i = 0; i < allRuns.length(); i++) {
                String name = allRuns.getString(i);
                done = addTree(zip, new File(runsDir, name), "runs/" + name, hashes, done, total);
            }
            File log = new File(root, "krkr.console.log");
            if (log.isFile()) addFile(zip, "console/krkr.console.log", log, hashes);
            File history = new File(root, "app-exit-history.json");
            if (history.isFile()) addFile(zip, "console/app-exit-history.json", history, hashes);
            byte[] engineProbe = readAssetBytes("console-engine.json");
            if (engineProbe != null) {
                addBytes(zip, "console/console-engine.json", engineProbe, hashes);
            }
            addBytes(zip, "hashes.json", hashes.toString(2).getBytes(StandardCharsets.UTF_8), null);
        }
    }

    private byte[] readAssetBytes(String name) {
        try (InputStream in = getAssets().open(ROOT + "/" + name)) {
            return readLimited(in, 4 * 1024 * 1024);
        } catch (Exception e) {
            return null;
        }
    }

    private long addTree(ZipOutputStream zip, File dir, String prefix, JSONObject hashes,
                         long done, long total) throws Exception {
        File[] children = dir.listFiles();
        if (children == null) return done;
        Arrays.sort(children, (a, b) -> a.getName().compareTo(b.getName()));
        for (File child : children) {
            if (java.nio.file.Files.isSymbolicLink(child.toPath())) continue;
            if (child.isDirectory()) {
                done = addTree(zip, child, prefix + "/" + child.getName(), hashes, done, total);
            } else {
                done += addFile(zip, prefix + "/" + child.getName(), child, hashes);
                final long d = done;
                long now = SystemClock.uptimeMillis();
                if (now - progressAt > 300) {
                    progressAt = now;
                    runOnUiThread(() -> status.setText("正在导出结果 " + (d / (1024 * 1024)) + " / "
                            + Math.max(1, total / (1024 * 1024)) + " MiB…"));
                }
            }
        }
        return done;
    }

    private long addFile(ZipOutputStream zip, String name, File file, JSONObject hashes) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        long bytes = 0;
        try (InputStream in = new BufferedInputStream(new FileInputStream(file), 1 << 20)) {
            ZipEntry entry = new ZipEntry(name);
            entry.setTime(file.lastModified());
            zip.putNextEntry(entry);
            byte[] buffer = new byte[1 << 20];
            int n;
            while ((n = in.read(buffer)) > 0) {
                zip.write(buffer, 0, n);
                digest.update(buffer, 0, n);
                bytes += n;
            }
            zip.closeEntry();
        }
        if (hashes != null) {
            JSONObject h = new JSONObject();
            h.put("bytes", bytes);
            h.put("sha256", hex(digest.digest()));
            hashes.put(name, h);
        }
        return bytes;
    }

    private void addBytes(ZipOutputStream zip, String name, byte[] bytes, JSONObject hashes) throws Exception {
        ZipEntry entry = new ZipEntry(name);
        entry.setTime(System.currentTimeMillis());
        zip.putNextEntry(entry);
        zip.write(bytes);
        zip.closeEntry();
        if (hashes != null) {
            JSONObject h = new JSONObject();
            h.put("bytes", bytes.length);
            h.put("sha256", hex(MessageDigest.getInstance("SHA-256").digest(bytes)));
            hashes.put(name, h);
        }
    }

    private static long dirSize(File dir) {
        long total = 0;
        File[] children = dir.listFiles();
        if (children == null) return 0;
        for (File child : children) total += child.isDirectory() ? dirSize(child) : child.length();
        return total;
    }

    private static void deleteRecursively(File path) {
        if (path == null || !path.exists()) return;
        File[] children = path.listFiles();
        if (children != null) for (File child : children) deleteRecursively(child);
        path.delete();
    }

    private static String tjsQuote(String value) {
        return "\"" + value.replace("\\", "\\\\").replace("\"", "\\\"") + "\"";
    }

    private static void writeFile(File file, byte[] bytes) throws Exception {
        try (OutputStream out = new FileOutputStream(file)) {
            out.write(bytes);
        }
    }

    private static byte[] readLimited(InputStream in, int limit) throws Exception {
        try (InputStream input = in) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            int n;
            while ((n = input.read(buffer, 0, Math.min(buffer.length, limit - out.size()))) > 0) out.write(buffer, 0, n);
            return out.toByteArray();
        }
    }

    private static String sha256(File file) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        try (InputStream in = new BufferedInputStream(new FileInputStream(file), 1 << 20)) {
            byte[] buffer = new byte[1 << 20];
            int n;
            while ((n = in.read(buffer)) > 0) digest.update(buffer, 0, n);
        }
        return hex(digest.digest());
    }

    private static String hex(byte[] digest) {
        StringBuilder s = new StringBuilder();
        for (byte b : digest) s.append(String.format(Locale.ROOT, "%02x", b & 255));
        return s.toString();
    }
}