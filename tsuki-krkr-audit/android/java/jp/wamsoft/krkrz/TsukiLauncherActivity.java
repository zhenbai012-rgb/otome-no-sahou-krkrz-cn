package jp.wamsoft.krkrz;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

/** Test delivery shell. The in-game UI remains the PC-port UI, not this screen. */
public class TsukiLauncherActivity extends Activity {
    private static final int IMPORT = 10, EXPORT = 11;
    private static final String PREFS = "tsuki-launcher";
    private final List<Button> buttons = new ArrayList<>();
    private TextView status;

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = (int)(24 * getResources().getDisplayMetrics().density);
        box.setPadding(pad, pad, pad, pad);
        TextView title = new TextView(this);
        title.setText("近月少女的礼仪\nAndroid 16 兼容性小样 0.1.15");
        title.setTextSize(23);
        box.addView(title);
        TextView note = new TextView(this);
        note.setText("验收基准：PC 中文版一比一完整复刻。\n本版接通存档复制、删除与确认开关，普通存档成功后按原作返回剧情。包含序章三节，完整还原仍在进行。\n\n");
        box.addView(note);
        addButton(box, "运行内置小样", () -> startActivity(new Intent(this, BootstrapActivity.class)));
        addButton(box, "运行兼容性测试（选项、音画、原版影片）", () -> {
            Intent i = new Intent(this, BootstrapActivity.class);
            i.putExtra("tsukiChecks", true);
            startActivity(i);
        });
        addButton(box, "运行已导入的资源", this::runImported);
        addButton(box, "导入资源包（ZIP）", () -> {
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("*/*");
            startActivityForResult(i, IMPORT);
        });
        addButton(box, "导出诊断日志", () -> {
            Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("application/zip");
            i.putExtra(Intent.EXTRA_TITLE, "Tsuki-Android-Diagnostics.zip");
            startActivityForResult(i, EXPORT);
        });
        status = new TextView(this);
        status.setText("无需网络或存储管理权限。\n设备：" + Build.MANUFACTURER + " " + Build.MODEL
                + "\nAndroid " + Build.VERSION.RELEASE + "（API " + Build.VERSION.SDK_INT + "）");
        box.addView(status);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(box);
        setContentView(scroll);
    }

    private void addButton(LinearLayout box, String text, Runnable action) {
        Button b = new Button(this);
        b.setText(text);
        b.setOnClickListener(v -> action.run());
        buttons.add(b);
        box.addView(b);
    }

    private void runImported() {
        String path = getSharedPreferences(PREFS, MODE_PRIVATE).getString("resourceRoot", "");
        File root = new File(path);
        if (path.isEmpty() || !new File(root, "data.xp3").isFile()) {
            new AlertDialog.Builder(this).setMessage("请先导入本工程生成的资源包，或选择运行内置小样。")
                    .setPositiveButton("确定", null).show();
            return;
        }
        Intent i = new Intent(this, KrkrzActivity.class);
        i.putExtra(KrkrzActivity.EXTRA_ASSET_ROOT, root.getAbsolutePath() + "/");
        startActivity(i);
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (result != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();
        for (Button b : buttons) b.setEnabled(false);
        status.setText(request == IMPORT ? "正在导入并校验资源，请稍候…" : "正在导出日志…");
        new Thread(() -> {
            String message;
            try {
                if (request == IMPORT) { importResources(uri); message = "资源校验通过。可以运行已导入的资源。"; }
                else { exportDiagnostics(uri); message = "诊断日志已导出。"; }
            } catch (Exception e) {
                android.util.Log.e("TsukiLauncher", "operation failed", e);
                message = "操作失败：" + e.getMessage();
            }
            final String text = message;
            runOnUiThread(() -> {
                status.setText(text);
                for (Button b : buttons) b.setEnabled(true);
            });
        }, "TsukiResourceIO").start();
    }

    private void importResources(Uri uri) throws Exception {
        File stage = new File(getFilesDir(), "tsuki-import-" + UUID.randomUUID());
        if (!stage.mkdir()) throw new Exception("无法创建导入目录");
        boolean committed = false;
        Set<String> actual = new HashSet<>();
        long total = 0;
        try {
            InputStream raw = getContentResolver().openInputStream(uri);
            if (raw == null) throw new Exception("无法读取资源包");
            try (ZipInputStream zip = new ZipInputStream(raw)) {
                ZipEntry entry;
                byte[] buffer = new byte[1024 * 1024];
                while ((entry = zip.getNextEntry()) != null) {
                    if (entry.isDirectory()) continue;
                    String name = entry.getName();
                    // Packages contain only a manifest and top-level XP3 archives.
                    if (!(name.equals("tsuki-package.json") || name.matches("[A-Za-z0-9_-]+\\.xp3")))
                        throw new Exception("资源包包含不支持的文件：" + name);
                    if (!actual.add(name) || actual.size() > 32) throw new Exception("重复文件或文件数超限");
                    File target = new File(stage, name);
                    if (!target.getCanonicalPath().startsWith(stage.getCanonicalPath() + File.separator))
                        throw new Exception("资源路径无效");
                    long written = 0;
                    try (OutputStream out = new FileOutputStream(target)) {
                        int n;
                        while ((n = zip.read(buffer)) != -1) {
                            total += n;
                            written += n;
                            if (total > 16L * 1024 * 1024 * 1024 ||
                                    (name.equals("tsuki-package.json") && written > 1024 * 1024))
                                throw new Exception("资源包大小超限");
                            out.write(buffer, 0, n);
                        }
                    }
                    zip.closeEntry();
                }
            }
            File manifestFile = new File(stage, "tsuki-package.json");
            JSONObject manifest = new JSONObject(new String(readFile(manifestFile, 1024 * 1024), StandardCharsets.UTF_8));
            if (manifest.optInt("schema") != 1 || !manifest.optString("game_id").equals("tsukiotome-cn"))
                throw new Exception("这不是本工程的资源包");
            JSONObject files = manifest.getJSONObject("files");
            Set<String> declared = new HashSet<>();
            declared.add("tsuki-package.json");
            for (Iterator<String> it = files.keys(); it.hasNext();) {
                String name = it.next();
                if (!name.matches("[A-Za-z0-9_-]+\\.xp3")) throw new Exception("资源清单路径无效");
                declared.add(name);
                File file = new File(stage, name);
                JSONObject expected = files.getJSONObject(name);
                if (!file.isFile() || file.length() != expected.getLong("bytes") ||
                        !sha256(file).equals(expected.getString("sha256")))
                    throw new Exception("资源校验失败：" + name);
            }
            if (!declared.equals(actual) || !new File(stage, "data.xp3").isFile())
                throw new Exception("资源清单与文件不一致");
            if (!getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                    .putString("resourceRoot", stage.getAbsolutePath()).commit())
                throw new Exception("无法保存资源位置");
            committed = true;
        } finally {
            if (!committed) {
                File[] files = stage.listFiles();
                if (files != null) for (File file : files) file.delete();
                stage.delete();
            }
        }
    }

    private void exportDiagnostics(Uri uri) throws Exception {
        OutputStream destination = getContentResolver().openOutputStream(uri, "wt");
        if (destination == null) throw new Exception("无法创建日志文件");
        try (ZipOutputStream zip = new ZipOutputStream(destination)) {
            JSONObject device = new JSONObject();
            device.put("model", Build.MODEL);
            device.put("manufacturer", Build.MANUFACTURER);
            device.put("android", Build.VERSION.RELEASE);
            device.put("sdk", Build.VERSION.SDK_INT);
            device.put("page_size", android.system.Os.sysconf(android.system.OsConstants._SC_PAGESIZE));
            device.put("abis", String.join(",", Build.SUPPORTED_ABIS));
            device.put("app", getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
            addBytes(zip, "device.json", device.toString(2).getBytes(StandardCharsets.UTF_8));
            collectLogs(zip, getFilesDir(), "internal", 0);
            File external = getExternalFilesDir(null);
            if (external != null) collectLogs(zip, external, "external", 0);
            try (InputStream in = getAssets().open("build-info.json")) {
                addBytes(zip, "build-info.json", readLimited(in, 1024 * 1024));
            } catch (Exception ignored) { }
            // Android gives an ordinary application access to its own logcat output.
            Process process = new ProcessBuilder("logcat", "-d", "-v", "threadtime")
                    .redirectErrorStream(true).start();
            try (InputStream in = process.getInputStream()) {
                addBytes(zip, "logcat.txt", readLimited(in, 20 * 1024 * 1024));
            } finally { process.destroy(); }
        }
    }

    private void collectLogs(ZipOutputStream zip, File root, String prefix, int depth) throws Exception {
        if (depth > 8) return;
        File[] children = root.listFiles();
        if (children == null) return;
        for (File p : children) {
            if (p.isDirectory()) collectLogs(zip, p, prefix + "/" + p.getName(), depth + 1);
            else if (p.length() <= 20 * 1024 * 1024 &&
                    (p.getName().endsWith(".log") || p.getName().endsWith(".txt") || p.getName().endsWith(".json") ||
                     (p.getName().startsWith("tsuki-") && p.getName().endsWith(".bmp"))))
                addBytes(zip, prefix + "/" + p.getName(), readFile(p, 20 * 1024 * 1024));
        }
    }

    private static byte[] readFile(File file, int limit) throws Exception {
        try (InputStream in = new FileInputStream(file)) { return readLimited(in, limit); }
    }
    private static byte[] readLimited(InputStream in, int limit) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        int n;
        while ((n = in.read(buffer, 0, Math.min(buffer.length, limit - out.size()))) > 0) out.write(buffer, 0, n);
        return out.toByteArray();
    }
    private static void addBytes(ZipOutputStream zip, String name, byte[] bytes) throws Exception {
        zip.putNextEntry(new ZipEntry(name));
        zip.write(bytes);
        zip.closeEntry();
    }
    private static String sha256(File file) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        try (InputStream in = new FileInputStream(file)) {
            byte[] buffer = new byte[1024 * 1024];
            int n;
            while ((n = in.read(buffer)) != -1) digest.update(buffer, 0, n);
        }
        StringBuilder hex = new StringBuilder();
        for (byte b : digest.digest()) hex.append(String.format(java.util.Locale.ROOT, "%02x", b & 255));
        return hex.toString();
    }
}
