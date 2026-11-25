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
import org.json.JSONArray;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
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
    private long progressAt;
    private static final Object EMBEDDED_IO_LOCK = new Object();

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        try (InputStream in = getAssets().open("tsuki/manifest.json")) {
            openIntegrated(new String(readLimited(in, 1024 * 1024), StandardCharsets.UTF_8));
            return;
        } catch (FileNotFoundException absent) {
            // The small development build still supports the previous importer.
        } catch (Exception e) {
            status = new TextView(this);status.setText("内置资源清单无法读取：" + e.getMessage());
            setContentView(status);return;
        }
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = (int)(24 * getResources().getDisplayMetrics().density);
        box.setPadding(pad, pad, pad, pad);
        TextView title = new TextView(this);
        title.setText("近月少女的礼仪\n0.2.0 全剧情候选版");
        title.setTextSize(23);
        box.addView(title);
        TextView note = new TextView(this);
        note.setText("首次导入配套资源包，以后直接离线游玩。\n本篇、各路线、后日谈及愚人节内容均以原 PC 中文版脚本为依据。还原细节与 Android 16 真机验收仍在进行。\n\n");
        box.addView(note);
        addButton(box, "开始游戏", this::runImported);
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

    /** A single signed APK contains every byte. Preparation runs once, off UI. */
    private void openIntegrated(String manifestText) throws Exception {
        JSONObject manifest = new JSONObject(manifestText);
        if (manifest.getInt("schema") != 1 || !"tsukiotome-cn".equals(manifest.getString("game_id")))
            throw new Exception("内置资源清单格式不支持");
        LinearLayout box = new LinearLayout(this);box.setOrientation(LinearLayout.VERTICAL);
        int pad=(int)(24*getResources().getDisplayMetrics().density);box.setPadding(pad,pad,pad,pad);
        TextView title=new TextView(this);title.setText("近月少女的礼仪");title.setTextSize(24);box.addView(title);
        status=new TextView(this);status.setText("正在检查内置资源…");box.addView(status);
        addButton(box,"开始游戏",this::runImported);
        addButton(box,"导出诊断日志",()->{
            Intent i=new Intent(Intent.ACTION_CREATE_DOCUMENT);i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("application/zip");i.putExtra(Intent.EXTRA_TITLE,"Tsuki-Android-Diagnostics.zip");
            startActivityForResult(i,EXPORT);
        });
        for(Button b:buttons)b.setEnabled(false);setContentView(box);
        getWindow().addFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        new Thread(()->{
            try {
                synchronized(EMBEDDED_IO_LOCK) { prepareIntegrated(manifest,manifestText); }
                runOnUiThread(()->{
                    getWindow().clearFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
                    status.setText("全部剧情与音画资源已就绪，可直接离线游玩。");
                    for(Button b:buttons)b.setEnabled(true);
                    if(!isFinishing()&&!isDestroyed())runImported();
                });
            } catch(Exception e) {
                android.util.Log.e("TsukiLauncher","integrated preparation failed",e);
                runOnUiThread(()->{
                    getWindow().clearFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
                    status.setText("资源准备未完成："+e.getMessage()+"\n关闭后重开可继续。存档不受影响。");
                    buttons.get(1).setEnabled(true);
                });
            }
        },"TsukiEmbeddedResources").start();
    }

    private void prepareIntegrated(JSONObject manifest,String text) throws Exception {
        File root=new File(getFilesDir(),"tsuki-integrated");
        if(!root.isDirectory()&&!root.mkdirs())throw new Exception("无法创建资源目录");
        File receipt=new File(root,"ready.json");
        JSONArray archives=manifest.getJSONArray("archives");
        JSONObject old=null;
        if(receipt.isFile()){
            try{old=new JSONObject(new String(readFile(receipt,1024*1024),StandardCharsets.UTF_8));}
            catch(Exception ignored){old=null;}
        }
        JSONObject oldArchives=new JSONObject();
        if(old!=null&&old.optInt("schema")==1&&"tsukiotome-cn".equals(old.optString("game_id"))){
            JSONArray previous=old.optJSONArray("archives");
            if(previous!=null)for(int i=0;i<previous.length();i++){
                JSONObject a=previous.getJSONObject(i);
                oldArchives.put(a.optString("name"),a);
            }
        }
        boolean[] reuse=new boolean[archives.length()];
        long pendingBytes=0;
        for(int i=0;i<archives.length();i++){
            JSONObject a=archives.getJSONObject(i);String name=a.getString("name");
            if(!name.matches("[A-Za-z0-9_-]+\\.xp3"))throw new Exception("内置资源路径无效");
            File f=new File(root,name);
            JSONObject p=oldArchives.optJSONObject(name);
            // parts are transport organization only: identity is name+bytes+sha256.
            boolean same=p!=null&&p.optLong("bytes")==a.getLong("bytes")
                    &&p.optString("sha256").equals(a.getString("sha256"));
            reuse[i]=same&&f.isFile()&&f.length()==a.getLong("bytes");
            if(!reuse[i])pendingBytes+=a.getLong("bytes");
        }
        // Recover leftovers before the space check so a restart can reclaim
        // partial writes instead of permanently refusing on their bytes.
        for(int i=0;i<archives.length();i++){
            if(reuse[i])continue;
            JSONObject a=archives.getJSONObject(i);File target=new File(root,a.getString("name"));
            File pending=new File(root,a.getString("name")+".pending");
            if(!pending.isFile())continue;
            if(pending.length()==a.getLong("bytes")&&sha256(pending).equals(a.getString("sha256"))){
                try(FileOutputStream sync=new FileOutputStream(pending,true)){sync.getFD().sync();}
                android.system.Os.rename(pending.getAbsolutePath(),target.getAbsolutePath());
                reuse[i]=true;pendingBytes-=a.getLong("bytes");continue;
            }
            if(pending.delete()){/* partial pending reclaimed; target remains authoritative only after verify */}
        }
        if(pendingBytes>0){
            long free=new android.os.StatFs(root.getAbsolutePath()).getAvailableBytes();
            if(free<pendingBytes+64L*1024*1024)
                throw new Exception("剩余空间不足，本次更新需要约 "+((pendingBytes+64L*1024*1024+1073741823)/1073741824)+" GB 可用空间");
            long completed=0;byte[] buffer=new byte[1024*1024];
            for(int i=0;i<archives.length();i++){
                if(reuse[i])continue;
                JSONObject a=archives.getJSONObject(i);File target=new File(root,a.getString("name"));
                File pending=new File(root,a.getString("name")+".pending");
                MessageDigest digest=MessageDigest.getInstance("SHA-256");long written=0;
                try(FileOutputStream out=new FileOutputStream(pending)){
                    JSONArray parts=a.getJSONArray("parts");
                    for(int j=0;j<parts.length();j++){
                        String name=parts.getString(j);
                        if(!name.matches("part[0-9]+\\.bin"))throw new Exception("内置资源分段无效");
                        try(InputStream in=getAssets().open("tsuki/"+name)){
                            int n;while((n=in.read(buffer))!=-1){
                                out.write(buffer,0,n);digest.update(buffer,0,n);written+=n;
                                if(written>a.getLong("bytes"))throw new Exception("内置资源长度超限");
                                long now=android.os.SystemClock.uptimeMillis();
                                if(now-progressAt>250){progressAt=now;final long percent=(completed+written)*100/Math.max(1,pendingBytes);
                                    runOnUiThread(()->status.setText("更新内置资源 "+percent+"%\n仅重写发生变化的档案，请保持应用打开。"));}
                            }
                        }
                    }
                    out.getFD().sync();
                }
                if(written!=a.getLong("bytes")||!hex(digest.digest()).equals(a.getString("sha256")))
                    throw new Exception("内置资源校验失败："+a.getString("name"));
                android.system.Os.rename(pending.getAbsolutePath(),target.getAbsolutePath());
                completed+=written;
            }
        }
        File pendingReceipt=new File(root,"ready.pending.json");
        try(FileOutputStream out=new FileOutputStream(pendingReceipt)){out.write(text.getBytes(StandardCharsets.UTF_8));out.getFD().sync();}
        android.system.Os.rename(pendingReceipt.getAbsolutePath(),receipt.getAbsolutePath());
        if(!getSharedPreferences(PREFS,MODE_PRIVATE).edit().putString("resourceRoot",root.getAbsolutePath()).commit())
            throw new Exception("无法保存资源位置");
    }

    private static String hex(byte[] digest) {
        StringBuilder s=new StringBuilder();for(byte b:digest)s.append(String.format(java.util.Locale.ROOT,"%02x",b&255));return s.toString();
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
            new AlertDialog.Builder(this).setMessage("请先导入本版本配套的剧情资源包。以后无需再次导入。")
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
        getWindow().addFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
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
                getWindow().clearFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
                for (Button b : buttons) b.setEnabled(true);
            });
        }, "TsukiResourceIO").start();
    }

    private void importResources(Uri uri) throws Exception {
        String previousRoot = getSharedPreferences(PREFS, MODE_PRIVATE).getString("resourceRoot", "");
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
            if (manifest.optInt("minimum_apk_version", 31) > getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode())
                throw new Exception("请先安装与资源包配套的新版本 APK");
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
            // A committed import replaces only the prior verified resource
            // directory. Save data belongs to the engine's persistent dataPath.
            File previous = new File(previousRoot);
            if (!previousRoot.isEmpty() && !previous.equals(stage) &&
                    previous.getCanonicalFile().getParentFile().equals(getFilesDir().getCanonicalFile()) &&
                    previous.getName().startsWith("tsuki-import-") &&
                    new File(previous, "tsuki-package.json").isFile()) {
                File[] stale = previous.listFiles();
                if (stale != null) for (File file : stale)
                    if (file.isFile() && (file.getName().equals("tsuki-package.json") || file.getName().matches("[A-Za-z0-9_-]+\\.xp3"))) file.delete();
                previous.delete();
            }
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
