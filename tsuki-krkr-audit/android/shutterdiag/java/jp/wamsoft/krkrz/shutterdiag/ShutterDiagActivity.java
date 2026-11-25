package jp.wamsoft.krkrz.shutterdiag;

import android.app.Activity;
import android.app.AlertDialog;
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
import java.util.Date;
import java.util.List;
import java.util.Locale;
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

    private TextView status;
    private final List<Button> buttons = new ArrayList<>();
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
        archiveConsoleLog();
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
                    && "R006-diagnostic-run-1".equals(j.optString("schema"));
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
        owned.sort((a, b) -> Long.compare(a.lastModified(), b.lastModified()));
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
            summary.put("schema", "R006-compact-run-summary-1");
            summary.put("removed_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date()));
            File request = new File(run, "run-request.json");
            if (request.isFile()) {
                JSONObject r = new JSONObject(new String(readLimited(new FileInputStream(request),
                        1024 * 1024), StandardCharsets.UTF_8));
                summary.put("mode", r.optString("mode", ""));
                summary.put("request", r);
            }
            File result = new File(run, "result.trace.bmp");
            summary.put("result_bytes", result.isFile() ? result.length() : 0);
            summary.put("result_sha256", result.isFile() ? sha256(result) : "");
            summary.put("last_end", lastEndLine(new File(run, "krkr.console.log")));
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
                marker.put("schema", "R006-diagnostic-run-1");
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
                request.put("schema", "R006-run-request-1");
                request.put("mode", mode);
                request.put("run", runId);
                request.put("identity_build", identity.optString("build_id", ""));
                request.put("app_id", getPackageName());
                request.put("version_code", getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode());
                request.put("fixture_sha256", identity.optJSONObject("source") == null
                        ? "" : identity.optJSONObject("source").optString("fixture_sha256", ""));
                request.put("requested_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date()));
                request.put("canvas", identity.optString("canvas", "1280x720"));
                request.put("data_xp3_sha256", expected);
                writeFile(new File(run, "run-request.json"), request.toString(2).getBytes(StandardCharsets.UTF_8));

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

    private void archiveConsoleLog() {
        try {
            File root = diagRoot();
            File log = new File(root, "krkr.console.log");
            if (!log.isFile()) return;
            File runs = new File(root, "diag");
            File[] dirs = runs.listFiles(File::isDirectory);
            if (dirs == null || dirs.length == 0) return;
            List<File> owned = new ArrayList<>();
            for (File dir : dirs) if (isOwnedRun(dir)) owned.add(dir);
            if (owned.isEmpty()) return;
            assertOwnedPath(diagRoot(), owned.get(0));
            owned.sort((a, b) -> Long.compare(b.lastModified(), a.lastModified()));
            File target = new File(owned.get(0), "krkr.console.log");
            if (!target.isFile()) {
                try (InputStream in = new FileInputStream(log); OutputStream out = new FileOutputStream(target)) {
                    byte[] buffer = new byte[1 << 20];
                    int n;
                    while ((n = in.read(buffer)) > 0) out.write(buffer, 0, n);
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "console log archive failed", e);
        }
    }

    private String latestRunSummary() {
        try {
            File runs = new File(diagRoot(), "diag");
            File[] dirs = runs.listFiles(File::isDirectory);
            if (dirs == null) return "尚无运行记录。建议先运行正确性检查，再运行基准。";
            List<File> owned = new ArrayList<>();
            for (File dir : dirs) if (isOwnedRun(dir)) owned.add(dir);
            if (owned.isEmpty()) return "尚无运行记录。建议先运行正确性检查，再运行基准。";
            owned.sort((a, b) -> Long.compare(b.lastModified(), a.lastModified()));
            File run = owned.get(0);
            String line = lastEndLine(new File(run, "krkr.console.log"));
            File result = new File(run, "result.trace.bmp");
            return "最近一次 " + run.getName() + (line.isEmpty() ? "（状态见导出结果）" : "，" + line)
                    + (result.isFile() ? "，结果 " + result.length() / 1024 + " KiB" : "，未发现结果文件");
        } catch (Exception e) {
            return "状态读取失败：" + e.getMessage();
        }
    }

    private String lastEndLine(File log) {
        if (!log.isFile()) return "";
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
                    status.setText("已删除本诊断包 " + removed + " 个结果目录（未标记的其他目录保留）。");
                })
                .setNegativeButton("取消", null).show();
    }

    private void pickExport() {
        Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("application/zip");
        i.putExtra(Intent.EXTRA_TITLE, "TsukiOtome-ShutterDiag-R006-" + Build.MODEL + ".zip");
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
        OutputStream raw = getContentResolver().openOutputStream(uri, "wt");
        if (raw == null) throw new Exception("无法创建导出文件");
        File root = diagRoot();
        JSONObject identity = readIdentity();
        JSONObject device = deviceInfo();
        JSONObject manifest = new JSONObject();
        manifest.put("schema", "R006-android-export-1");
        manifest.put("exported_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date()));
        manifest.put("app_id", getPackageName());
        manifest.put("version_name", getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
        manifest.put("version_code", getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode());
        manifest.put("identity_build", identity.optString("build_id", ""));
        manifest.put("data_xp3_sha256", identity.optString("data_xp3_sha256", ""));
        manifest.put("data_xp3_bytes", identity.optLong("data_xp3_bytes", -1));
        manifest.put("data_xp3_file_count", identity.optInt("data_xp3_file_count", -1));
        manifest.put("fixture_sha256", identity.optJSONObject("source") == null
                ? "" : identity.optJSONObject("source").optString("fixture_sha256", ""));
        manifest.put("native", identity.optJSONObject("native"));
        manifest.put("identity", identity);
        manifest.put("device", device);
        manifest.put("apk_sha256", sha256(new File(getPackageCodePath())));
        JSONArray runs = new JSONArray();
        File runsDir = new File(root, "diag");
        File[] dirs = runsDir.listFiles(File::isDirectory);
        List<File> owned = new ArrayList<>();
        if (dirs != null) {
            for (File dir : dirs) {
                if (!isOwnedRun(dir)) continue;
                assertOwnedPath(root, dir);
                owned.add(dir);
            }
        }
        owned.sort((a, b) -> Long.compare(a.lastModified(), b.lastModified()));
        int start = Math.max(0, owned.size() - MAX_RUNS);
        for (int i = start; i < owned.size(); i++) {
            File dir = owned.get(i);
            manifest.put("latest_run", dir.getName());
            runs.put(dir.getName());
        }
        manifest.put("runs", runs);
        manifest.put("note", "Android diagnostic evidence only; no device PASS is implied by this file.");
        JSONObject hashes = new JSONObject();
        try (ZipOutputStream zip = new ZipOutputStream(new BufferedOutputStream(raw, 1 << 20))) {
            addBytes(zip, "manifest.json", manifest.toString(2).getBytes(StandardCharsets.UTF_8), hashes);
            long total = 0;
            for (int i = 0; i < runs.length(); i++) {
                File dir = new File(runsDir, runs.getString(i));
                total += dirSize(dir);
            }
            long done = 0;
            for (int i = 0; i < runs.length(); i++) {
                String name = runs.getString(i);
                done = addTree(zip, new File(runsDir, name), "runs/" + name, hashes, done, total);
            }
            File log = new File(root, "krkr.console.log");
            if (log.isFile()) addFile(zip, "console/krkr.console.log", log, hashes);
            addBytes(zip, "hashes.json", hashes.toString(2).getBytes(StandardCharsets.UTF_8), null);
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