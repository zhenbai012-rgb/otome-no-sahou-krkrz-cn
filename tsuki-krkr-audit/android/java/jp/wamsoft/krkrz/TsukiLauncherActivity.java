package jp.wamsoft.krkrz;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ProgressBar;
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
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

/**
 * Delivery launcher + one-shot R013 acceptance.
 *
 * Normal play: the optional "合页优化（实验）" checkbox is written to
 * tsuki-runtime.cfg and the game starts through the ordinary KrkrzActivity.
 * Default is off, and the value is applied by the real first.ks config module.
 *
 * Acceptance: one button writes an independent accept/request.tjs and starts
 * ShutterAcceptEngineActivity in the :shutteraccept process. That process runs
 * correctness, exits, then the launcher starts the fixed-trajectory A/B phase.
 * When both phases finish the launcher is back, so the user can export the ZIP
 * or start the normal game. A request is consumed once; normal starts delete any
 * stale request first.
 */
public class TsukiLauncherActivity extends Activity {
    private static final int IMPORT = 10, EXPORT = 11;
    private static final String PREFS = "tsuki-launcher";
    private static final String PREF_SHUTTER = "shutterPlanned";
    private static final String PREF_PHASE = "acceptPhase";
    private static final String PREF_PHASE_RUN = "acceptPhaseRun";
    private static final String PREF_BASE_RUN = "acceptBaseRun";
    private static final String PREF_PHASE_START = "acceptPhaseStartMs";
    private static final long PHASE_TIMEOUT_MS = 90000;
    private static final long PHASE_POLL_MS = 3000;
    private static final String RUN_SCHEMA = "R013-accept-run-1";
    private final List<Button> buttons = new ArrayList<>();
    private TextView status;
    private CheckBox shutterToggle;
    private ProgressBar bar;
    private boolean pendingSaveStart;
    private boolean saveDirAsked;
    private static boolean gameStarted;
    private LinearLayout rootBox;
    private long progressAt;
    private boolean busy;
    private boolean transitioning;
    private boolean launcherResumed;
    private boolean upgradeNeedsV34;
    private static final Object EMBEDDED_IO_LOCK = new Object();
    private final Handler handler = new Handler(Looper.getMainLooper());

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        TextView black=new TextView(this);
        black.setBackgroundColor(0xFF000000);
        black.setTextColor(0x00000000);
        setContentView(black);
        if(gameStarted){ finish(); return; }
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
        upgradeNeedsV34=manifest.optBoolean("requires_existing_media",false);
        File readyFile=new File(new File(getFilesDir(),"tsuki-integrated"),"ready.json");
        boolean ready=false;
        if(readyFile.isFile()){
            try{
                String txt=new String(java.nio.file.Files.readAllBytes(readyFile.toPath()),java.nio.charset.StandardCharsets.UTF_8);
                ready=manifest.optString("version","").equals(new JSONObject(txt).optString("version",""));
            }catch(Exception ignore){}
        }
        if(ready && resourceRoot()!=null){ startGameAndFinish(); return; }
        // First run: no visible loading UI; prepare quietly in the background.
        startPreparation(manifest,manifestText);
    }

    private void startPreparation(JSONObject manifest,String manifestText){
        if(bar!=null)bar.setProgress(0);
        setStatus("正在准备资源，首次启动可能需要几分钟…");
        new Thread(()->{
            try {
                synchronized(EMBEDDED_IO_LOCK) { prepareIntegrated(manifest,manifestText); }
                runOnUiThread(()->{
                    getWindow().clearFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
                    if(bar!=null)bar.setProgress(100);
                    setStatus("加载完成，正在进入游戏…");
                    handler.postDelayed(this::startGameAndFinish,350);
                });
            } catch(Exception e) {
                android.util.Log.e("TsukiLauncher","integrated preparation failed",e);
                runOnUiThread(()->{
                    getWindow().clearFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
                    setStatus("资源准备未完成："+e.getMessage()+"\n请检查空间后重试；存档不受影响。");
                    Button retry=new Button(this);retry.setText("重试");
                    retry.setOnClickListener(v->{ if(rootBox!=null)rootBox.removeView(retry); startPreparation(manifest,manifestText); });
                    if(rootBox!=null)rootBox.addView(retry);
                });
            }
        },"TsukiEmbeddedResources").start();
    }

    private void enterGameWithSave(){
        File dir=null;
        if(Build.VERSION.SDK_INT<30 || Environment.isExternalStorageManager()){
            File docs=Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS);
            dir=new File(docs,"TsukiOtomeSaves");
            if(!dir.isDirectory() && !dir.mkdirs()) dir=null;
        }
        if(dir==null && !saveDirAsked && Build.VERSION.SDK_INT>=30){
            saveDirAsked=true;
            new AlertDialog.Builder(this)
                .setMessage("为了在文件管理器中直接看到存档文件夹，需要授予“所有文件访问权限”。\n\n允许后存档会保存到：\nDocuments/TsukiOtomeSaves\n\n取消则使用应用专用目录（文件管理器可能看不到）。")
                .setPositiveButton("去授权",(d,w)->{
                    pendingSaveStart=true;
                    try{startActivity(new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,Uri.parse("package:"+getPackageName())));}
                    catch(Exception e){pendingSaveStart=false;enterGameWithSave();}
                })
                .setNegativeButton("取消",(d,w)->enterGameWithSave())
                .setCancelable(false).show();
            return;
        }
        if(dir==null){
            File ext=getExternalFilesDir(null);
            if(ext!=null){dir=new File(ext,"saves");dir.mkdirs();}
        }
        writeSaveDirConfig(dir);
        startGameAndFinish();
    }

    private void writeSaveDirConfig(File dir){
        File root=resourceRoot();
        if(root==null || dir==null)return;
        String path=dir.getAbsolutePath().replace('\\','/');
        File legacy=new File(root,"savedata");
        if(legacy.isDirectory()){
            File[] old=legacy.listFiles();
            if(old!=null)for(File f:old){
                if(!f.isFile())continue;
                File dst=new File(dir,f.getName());
                if(dst.exists())continue;
                try(FileInputStream in=new FileInputStream(f);FileOutputStream out=new FileOutputStream(dst)){
                    byte[] buf=new byte[64*1024];int n;while((n=in.read(buf))!=-1)out.write(buf,0,n);
                    out.getFD().sync();
                }catch(Exception ignore){}
            }
        }
        File target=new File(root,"tsuki-save-dir.tjs");
        File pending=new File(root,"tsuki-save-dir.tjs.pending");
        String text="global.TsukiSaveDir=\""+path.replace("\\","/").replace("\"","\\\"")+"\";\n";
        try(FileOutputStream out=new FileOutputStream(pending)){
            out.write(text.getBytes(StandardCharsets.UTF_8));
            out.getFD().sync();
            android.system.Os.rename(pending.getAbsolutePath(),target.getAbsolutePath());
            android.util.Log.i("TsukiLauncher","save dir: "+path);
        }catch(Exception e){
            android.util.Log.e("TsukiLauncher","save dir config failed",e);
            new AlertDialog.Builder(this).setMessage("无法创建存档文件夹："+e.getMessage()).setPositiveButton("确定",null).show();
        }
    }

    private void startGameAndFinish(){
        File root=resourceRoot();
        if(root==null){setStatus("资源尚未就绪，无法进入游戏。");return;}
        try{
            writeRuntimeConfig(root,true);
            clearAcceptRequest(root);
        }catch(Exception e){
            setStatus("无法写入运行配置："+e.getMessage());
            return;
        }
        Intent i=new Intent(this,KrkrzActivity.class);
        i.putExtra(KrkrzActivity.EXTRA_ASSET_ROOT,root.getAbsolutePath()+"/");
        startActivity(i);
        gameStarted=true;
        finish();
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
        boolean requiresExisting=false;
        for(int i=0;i<archives.length();i++){
            JSONObject a=archives.getJSONObject(i);String name=a.getString("name");
            if(!name.matches("[A-Za-z0-9_-]+\\.xp3"))throw new Exception("内置资源路径无效");
            File f=new File(root,name);
            JSONObject p=oldArchives.optJSONObject(name);
            // parts are transport organization only: identity is name+bytes+sha256.
            boolean same=p!=null&&p.optLong("bytes")==a.getLong("bytes")
                    &&p.optString("sha256").equals(a.getString("sha256"));
            reuse[i]=same&&f.isFile()&&f.length()==a.getLong("bytes");
            if(!reuse[i] && a.optBoolean("requires_existing",false)
                    && a.optJSONArray("parts")!=null && a.optJSONArray("parts").length()==0){
                requiresExisting=true;
            }
            if(!reuse[i] && !requiresExisting)pendingBytes+=a.getLong("bytes");
        }
        if(requiresExisting)
            throw new Exception("此升级包需要手机已安装 v34（0.3.2-r014）并完成一次资源准备。请先安装 v34 并启动到标题，再覆盖安装本包；存档保留。");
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
                                    runOnUiThread(()->{ if(bar!=null)bar.setProgress((int)percent); if(status!=null)status.setText("更新内置资源 "+percent+"%\n仅重写发生变化的档案，请保持应用打开。"); });}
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
        b.setOnClickListener(v -> { if (!busy) action.run(); });
        buttons.add(b);
        box.addView(b);
    }

    private void setStatus(String text) {
        if (status != null) status.setText(text);
    }

    // ------------------------------------------------------------- normal play
    private File resourceRoot() {
        String path = getSharedPreferences(PREFS, MODE_PRIVATE).getString("resourceRoot", "");
        if (path.isEmpty()) return null;
        File root = new File(path);
        if (!new File(root, "data.xp3").isFile()) return null;
        return root;
    }

    private void runImported() {
        File root = resourceRoot();
        if (root == null) {
            new AlertDialog.Builder(this).setMessage(upgradeNeedsV34
                    ? "此升级包需要手机已安装 v34（0.3.2-r014）并完成一次资源准备。\n请先安装 v34 并启动到标题，再覆盖安装本包；存档保留。"
                    : "请先导入本版本配套的剧情资源包。以后无需再次导入。")
                    .setPositiveButton("确定", null).show();
            return;
        }
        startGameAndFinish();
    }

    /** Strict UTF-16LE text consumed by system/qlie_runtime_config.ks via Array.load. */
    private void writeRuntimeConfig(File root, boolean planned) throws Exception {
        String text = "# TsukiOtome R013 runtime config\n"
                + "# accepted values: only exact lowercase true/false\n"
                + "shutter_planned=" + (planned ? "true" : "false") + "\n";
        File target = new File(root, "tsuki-runtime.cfg");
        File pending = new File(root, "tsuki-runtime.cfg.pending");
        try (FileOutputStream out = new FileOutputStream(pending)) {
            out.write(0xff); out.write(0xfe);
            out.write(text.getBytes(StandardCharsets.UTF_16LE));
            out.getFD().sync();
        }
        android.system.Os.rename(pending.getAbsolutePath(), target.getAbsolutePath());
    }

    private void clearAcceptRequest(File root) {
        File request = new File(new File(root, "accept"), "request.tjs");
        if (request.isFile()) request.delete();
    }

    // --------------------------------------------------------------- acceptance
    private void startAcceptance() {
        if (busy || transitioning) return;
        File root = resourceRoot();
        if (root == null) {
            new AlertDialog.Builder(this).setMessage("请先准备内置资源，再运行自动验收。")
                    .setPositiveButton("确定", null).show();
            return;
        }
        String phase = getSharedPreferences(PREFS, MODE_PRIVATE).getString(PREF_PHASE, "");
        if (!phase.isEmpty()) {
            setStatus("已有验收正在进行或等待恢复：" + phase + "。请稍候或重新打开应用。");
            return;
        }
        try {
            File accept = new File(root, "accept");
            if (!accept.isDirectory() && !accept.mkdirs()) throw new Exception("无法创建验收目录");
            rotateAcceptRuns(accept);
            String base = "R013-" + new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.ROOT).format(new Date());
            writeRuntimeConfig(root, false); // test process must start from the production default
            getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                    .putString(PREF_BASE_RUN, base).commit();
            startAcceptPhase(root, "correctness", base + "-correctness", base);
        } catch (Exception e) {
            android.util.Log.e("TsukiLauncher", "acceptance start failed", e);
            setStatus("验收启动失败：" + e.getMessage());
        }
    }

    private void rotateAcceptRuns(File accept) {
        File[] dirs = accept.listFiles(File::isDirectory);
        if (dirs == null) return;
        for (File dir : dirs) {
            File marker = new File(dir, "run-request.json");
            if (!marker.isFile()) continue;
            try {
                JSONObject j = new JSONObject(new String(readLimited(new FileInputStream(marker), 1024 * 1024),
                        StandardCharsets.UTF_8));
                if (!RUN_SCHEMA.equals(j.optString("schema"))) continue;
                for (File f : dir.listFiles() != null ? dir.listFiles() : new File[0]) f.delete();
                dir.delete();
            } catch (Exception ignored) {
            }
        }
    }

    private void startAcceptPhase(File root, String mode, String runId, String base) throws Exception {
        writeRuntimeConfig(root, false);
        writeAcceptRequest(root, mode, runId);
        writeRunRequest(root, mode, runId, base);
        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                .putString(PREF_PHASE, mode)
                .putString(PREF_PHASE_RUN, runId)
                .putLong(PREF_PHASE_START, System.currentTimeMillis())
                .commit();
        transitioning = true;
        setStatus(mode.equals("correctness")
                ? "验收 1/2：完整正确性运行中，请保持前台，勿触碰。结束后自动进入 2/2。"
                : "验收 2/2：固定 100 点轨迹 A/B 运行中，请保持前台，勿触碰。");
        Intent i = new Intent(this, ShutterAcceptEngineActivity.class);
        i.putExtra(KrkrzActivity.EXTRA_ASSET_ROOT, root.getAbsolutePath() + "/");
        i.addFlags(Intent.FLAG_ACTIVITY_NO_ANIMATION);
        startActivity(i);
        handler.postDelayed(this::maybeAdvanceAccept, PHASE_POLL_MS);
    }

    /** Fixed identifiers only; the engine dispatcher rejects any other mode. */
    private void writeAcceptRequest(File root, String mode, String runId) throws Exception {
        String text = "global.TSUKI_ACCEPT_MODE=" + tjsQuote(mode) + ";"
                + "global.TSUKI_ACCEPT_RUN=" + tjsQuote(runId) + ";\n";
        writeAtomic(new File(new File(root, "accept"), "request.tjs"),
                text.getBytes(StandardCharsets.UTF_8));
    }

    private void writeRunRequest(File root, String mode, String runId, String base) throws Exception {
        JSONObject j = new JSONObject();
        j.put("schema", RUN_SCHEMA);
        j.put("mode", mode);
        j.put("run", runId);
        j.put("base_run", base);
        j.put("app_id", getPackageName());
        j.put("version_name", getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
        j.put("version_code", getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode());
        j.put("requested_at_ms", System.currentTimeMillis());
        j.put("requested_at", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.ROOT).format(new Date()));
        j.put("launcher_pid", android.os.Process.myPid());
        j.put("engine_process", ":shutteraccept");
        j.put("model", Build.MODEL);
        j.put("manufacturer", Build.MANUFACTURER);
        j.put("android", Build.VERSION.RELEASE);
        j.put("sdk", Build.VERSION.SDK_INT);
        j.put("abis", String.join(",", Build.SUPPORTED_ABIS));
        j.put("runtime_config", "shutter_planned=false");
        File dir = new File(new File(root, "accept"), runId);
        if (!dir.isDirectory() && !dir.mkdirs()) throw new Exception("无法创建验收运行目录");
        if (mode.equals("correctness") && !new File(dir, "frames").isDirectory()
                && !new File(dir, "frames").mkdirs()) throw new Exception("无法创建像素目录");
        writeAtomic(new File(dir, "run-request.json"), j.toString(2).getBytes(StandardCharsets.UTF_8));
    }

    private static String tjsQuote(String value) {
        return "\"" + value.replace("\\", "\\\\").replace("\"", "\\\"") + "\"";
    }

    private void maybeAdvanceAccept() {
        if (!launcherResumed || isFinishing() || isDestroyed()) return;
        String phase = getSharedPreferences(PREFS, MODE_PRIVATE).getString(PREF_PHASE, "");
        if (phase.isEmpty()) { transitioning = false; return; }
        File root = resourceRoot();
        if (root == null) { finishAcceptance("资源目录不可用", false); return; }
        String run = getSharedPreferences(PREFS, MODE_PRIVATE).getString(PREF_PHASE_RUN, "");
        String base = getSharedPreferences(PREFS, MODE_PRIVATE).getString(PREF_BASE_RUN, "");
        long started = getSharedPreferences(PREFS, MODE_PRIVATE).getLong(PREF_PHASE_START, 0);
        File dir = new File(new File(root, "accept"), run);
        // A final result precedes System.exit(). Never launch another SDL engine
        // in the same process while the previous Activity/process still exists.
        if (acceptEngineRunning()) {
            setStatus("等待验收引擎退出后收集结果；若长时间无响应，请返回该引擎关闭后再打开启动器导出。");
            handler.postDelayed(this::maybeAdvanceAccept, PHASE_POLL_MS);
            return;
        }
        String state = resultState(resultFile(dir));
        if ("done".equals(state)) {
            transitioning = false;
            if (phase.equals("correctness")) {
                try {
                    startAcceptPhase(root, "fixedab", base + "-fixedab", base);
                } catch (Exception e) {
                    finishAcceptance("固定轨迹阶段启动失败：" + e.getMessage(), false);
                }
            } else {
                finishAcceptance(null, true);
            }
            return;
        }
        if (System.currentTimeMillis() - started > PHASE_TIMEOUT_MS) {
            transitioning = false;
            finishAcceptance("验收未产出完整结果或已取消；计划开关保持关闭，请导出 ZIP。", false);
            return;
        }
        handler.postDelayed(this::maybeAdvanceAccept, PHASE_POLL_MS);
    }

    /** The fixture's text writer appends .txt; accept both names for older runs. */
    private File resultFile(File runDir) {
        File txt = new File(runDir, "result.trace.txt");
        return txt.isFile() ? txt : new File(runDir, "result.trace");
    }

    /** "done" only when the fixture wrote its final SD_EOF/SD_END record. */
    private String resultState(File result) {
        if (!result.isFile()) return "missing";
        try {
            String text = AcceptanceResultTail.read(result);
            if (!text.contains("SD_EOF")) return "partial";
            if (!text.contains("SD_END ok=")) return "partial";
            return "done";
        } catch (Exception e) {
            return "unreadable";
        }
    }

    private void finishAcceptance(String message, boolean transitioned) {
        File root = resourceRoot();
        String base = getSharedPreferences(PREFS, MODE_PRIVATE).getString(PREF_BASE_RUN, "");
        if (root != null) clearAcceptRequest(root);
        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                .remove(PREF_PHASE).remove(PREF_PHASE_RUN).remove(PREF_PHASE_START).commit();
        transitioning = false;
        boolean correctnessOk = false, fixedOk = false;
        if (root != null) {
            correctnessOk = "done".equals(resultState(resultFile(new File(new File(root, "accept"),
                    base + "-correctness"))));
            fixedOk = "done".equals(resultState(resultFile(new File(new File(root, "accept"),
                    base + "-fixedab"))));
        }
        String summary = "验收完成：正确性=" + (correctnessOk ? "已产出完整结果" : "失败/未产出")
                + "，固定轨迹 A/B=" + (fixedOk ? "已产出完整结果" : "失败/未产出")
                + "。可导出 ZIP 或开始游戏。";
        setStatus(message != null ? message : summary);
        for (Button b : buttons) b.setEnabled(true);
    }

    @Override protected void onResume() {
        super.onResume();
        launcherResumed = true;
        transitioning = false;
        if(pendingSaveStart){
            pendingSaveStart=false;
            enterGameWithSave();
            return;
        }
        if(gameStarted){ finish(); return; }
        maybeAdvanceAccept();
    }

    @Override protected void onPause() {
        launcherResumed = false;
        handler.removeCallbacksAndMessages(null);
        super.onPause();
    }

    private boolean acceptEngineRunning() {
        android.app.ActivityManager manager = (android.app.ActivityManager)
                getSystemService(ACTIVITY_SERVICE);
        List<android.app.ActivityManager.RunningAppProcessInfo> processes =
                manager == null ? null : manager.getRunningAppProcesses();
        if (processes == null) return true; // Unknown is never evidence of exit.
        String expected = getPackageName() + ":shutteraccept";
        for (android.app.ActivityManager.RunningAppProcessInfo process : processes)
            if (expected.equals(process.processName)) return true;
        return false;
    }

    private void writeAtomic(File target, byte[] data) throws Exception {
        File pending = new File(target.getParentFile(), target.getName() + ".pending");
        try (FileOutputStream out = new FileOutputStream(pending)) {
            out.write(data);
            out.getFD().sync();
        }
        android.system.Os.rename(pending.getAbsolutePath(), target.getAbsolutePath());
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (result != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();
        for (Button b : buttons) b.setEnabled(false);
        setStatus(request == IMPORT ? "正在导入并校验资源，请稍候…" : "正在导出…");
        getWindow().addFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        new Thread(() -> {
            String message;
            try {
                if (request == IMPORT) { importResources(uri); message = "资源校验通过。可以运行已导入的资源。"; }
                else { exportDiagnostics(uri); message = "结果已导出。请把该 ZIP 交给复核方。"; }
            } catch (Exception e) {
                android.util.Log.e("TsukiLauncher", "operation failed", e);
                message = "操作失败：" + e.getMessage();
            }
            final String text = message;
            runOnUiThread(() -> {
                setStatus(text);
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
            device.put("app_id", getPackageName());
            device.put("version_code", getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode());
            device.put("apk_sha256", sha256(new File(getPackageCodePath())));
            device.put("shutter_planned_pref",
                    getSharedPreferences(PREFS, MODE_PRIVATE).getBoolean(PREF_SHUTTER, false));
            File root = resourceRoot();
            if (root != null) {
                File cfg = new File(root, "tsuki-runtime.cfg");
                if (cfg.isFile()) addBytes(zip, "runtime/tsuki-runtime.cfg", readFile(cfg, 4096));
                device.put("runtime_config_present", cfg.isFile());
            }
            addBytes(zip, "device.json", device.toString(2).getBytes(StandardCharsets.UTF_8));
            if (root != null) collectLogs(zip, new File(root, "accept"), "accept", 0);
            collectLogs(zip, getFilesDir(), "internal", 0);
            File external = getExternalFilesDir(null);
            if (external != null) collectLogs(zip, external, "external", 0);
            try (InputStream in = getAssets().open("tsuki/manifest.json")) {
                addBytes(zip, "tsuki-manifest.json", readLimited(in, 1024 * 1024));
            } catch (Exception ignored) { }
            try (InputStream in = getAssets().open("build-info.json")) {
                addBytes(zip, "build-info.json", readLimited(in, 1024 * 1024));
            } catch (Exception ignored) { }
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
            else if (p.length() <= 24 * 1024 * 1024 &&
                    (p.getName().endsWith(".log") || p.getName().endsWith(".txt") || p.getName().endsWith(".json") ||
                     p.getName().endsWith(".csv") || p.getName().endsWith(".trace") || p.getName().endsWith(".png") ||
                     p.getName().startsWith("result.trace") ||
                     (p.getName().startsWith("tsuki-") && p.getName().endsWith(".cfg")) ||
                     (p.getName().startsWith("tsuki-") && p.getName().endsWith(".bmp"))))
                addBytes(zip, prefix + "/" + p.getName(), readFile(p, 24 * 1024 * 1024));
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
