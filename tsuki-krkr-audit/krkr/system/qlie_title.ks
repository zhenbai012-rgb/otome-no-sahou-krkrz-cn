; Original title menu and its source entry/exit timing.
[iscript]
Scripts.execStorage("system/qlie_title_data.tjs");
global.QTitle=%[active:false,phase:"",started:0,owner:void,surface:void,buttons:[],layers:[],timer:void,pending:"",due:0,introSkipped:false,introDone:false,skipElapsed:0,newAt:0,sakuraKey:void,backCompKey:void,gpuUsed:false,gpuValues:[]];
class QTitleButton extends QSourceButton {
 var showAt=0,shown=false,hover=false,animOwner=void,animSurface=void,state=0,stateStart=0;
 function QTitleButton(o,at){super.QSourceButton(o,global.QTitle.action);absolute=2000001+o.priority;showAt=at;visible=false;enabled=false;opacity=0;hitType=global.htMask;animOwner=%[live:true,project:true,priority:2000000+o.priority,matrix:global.QABMP.pose(o.x,o.y,0,1,1,1,0,0,0)];animSurface=global.QABMP.layer(1,1);}
 function finalize(){global.QABMP.release(animOwner);invalidate animSurface;super.finalize();}
 function display(n,at=void){state=n;stateStart=at===void?global.System.getTickCount():at;}
 function tick(now){if(state==0 && now-stateStart>=global.QTitleData.button_enter_time)display(hover?2:1,stateStart+global.QTitleData.button_enter_time);global.QABMP.render(animOwner,global.QABMPData.aliases['script/title/button.b'],now-stateStart,animSurface,[],spec.replacements,state);}
 function onMouseEnter(){hover=true;if(state!=0)display(2);super.onMouseEnter();}
 function onMouseLeave(){hover=false;pressed=false;if(state!=0)display(1);}
 function onMouseDown(x,y,b,shift){if(b==global.mbLeft && enabled){pressed=true;display(3);}}
 function onMouseUp(x,y,b,shift){if(b==global.mbLeft && pressed){pressed=false;display(hover?2:1);if(x>=0 && y>=0 && x<width && y<height){global.SysButtons.se("sys_onclick.wav");global.QTitle.action(spec);}}}
}
global.QTitle.close=function(){
 global.QTitle.writeGpuStatus(true);
 var q=global.QTitle;q.active=false;q.timer.enabled=false;
 if(typeof global.QPreload!="undefined")global.QPreload.cancel("title_close",false);
 if(q.owner!==void)global.QABMP.release(q.owner);q.owner=void;if(q.newOwner!==void)global.QABMP.release(q.newOwner);q.newOwner=void;
 for(var i=0;i<q.buttons.count;i++)invalidate q.buttons[i];q.buttons=[];
 for(var i=0;i<q.layers.count;i++)invalidate q.layers[i];q.layers=[];
 if(q.surface!==void)invalidate q.surface;q.surface=void;
 q.sakuraKey=void;q.backCompKey=void;q.gpuUsed=false;q.gpuValues=[];
};
global.QTitle.clearStory=function(){
 global.QReader.auto=false;global.QReader.armed=false;global.QReader.stopVoice("title");global.QReader.sourceMessageShow=false;
 global.QReader.frame.visible=false;for(var i=0;i<global.kag.fore.messages.count;i++)global.kag.fore.messages[i].visible=false;
 global.QFx.releaseScene();global.QTransitions.stop();
 if(typeof global.QFx.clearEffects!="undefined")global.QFx.clearEffects();
 for(var i=1;i<=4;i++)global.QImages.update(i,%[clear:"def",file:"none"]);
 for(var i=1;i<=10;i++)global.QActors.update(i,%[clear:"def",storage:""],"avg");
 global.SysButtons.setVisible(false);global.QScenes.close();global.QScenes.resetFlow();
};
global.QTitle.skipIntro=function(){
 var q=global.QTitle;if(!q.active || q.phase!="title" || q.introSkipped || q.introDone)return;
 var now=global.System.getTickCount();
 // clk/skp only exists in the 0..intro_wait entrance window.
 if(now-q.started>=global.QTitleData.intro_wait)return;
 var eff=now-q.started;
 q.introSkipped=true;q.animBase=global.QTitleData.intro_wait;q.runBase=eff;
 for(var i=0;i<q.buttons.count;i++){var b=q.buttons[i];b.shown=false;b.visible=false;b.enabled=false;b.showAt=now+i*global.QTitleData.button_step;b.display(0,now);}
 q.newAt=now+q.buttons.count*global.QTitleData.button_step+global.QTitleData.new_delay;
 global.Debug.message("TITLE_SKIP_INTRO animBase="+q.animBase+" runBase="+q.runBase);
};
global.QTitle.titleReplacementImages=function(){
 var out=[];
 for(var i=0;i<global.QTitleData.buttons.count;i++){var r=global.QTitleData.buttons[i].replacements;for(var j=0;j<16;j++)if(r[j]!==void)out.push(r[j]);}
 return out;
};
// R019: while the original logo is playing, expand the title bundles into
// single-image units so each 2.5ms pump only performs one non-preemptible
// decode. The old recursive QABMP.prepare whole-bundle call remains the
// default-false/no-extension path for A/B and fallback.
global.QTitle.initTitlePrep=function(){
 var q=global.QTitle;
 if(typeof global.QPreload!="undefined" && global.QPreload.enabled){
  q.titlePrep=%[list:[],index:0,coop:true];
  global.QPreload.enqueueAlias('script/title/back.b');
  global.QPreload.enqueueAlias('script/title/button.b');
  global.QPreload.enqueueAlias('script/title/new.b');
  var imgs=global.QTitle.titleReplacementImages();
  for(var i=0;i<imgs.count;i++)global.QPreload.enqueueImage(imgs[i],"",'script/title/button.b');
  // After the title static queue: shared shutter members only. Queue order is
  // FIFO, so these start only once the title bundles are expanded/loaded.
  try{
   global.QABMP.alias('motion/シャッター縦');
   global.QPreload.enqueueAlias('motion/シャッター縦',["Light","P_Light","P_Sakura"]);
  }catch(e){global.Debug.message("QPRELOAD_SHUTTER_ALIAS_FAIL "+e);}
  return;
 }
 var list=[%[kind:"alias",v:'script/title/back.b'],%[kind:"alias",v:'script/title/button.b'],%[kind:"alias",v:'script/title/new.b']];
 for(var i=0;i<global.QTitleData.buttons.count;i++){var r=global.QTitleData.buttons[i].replacements;for(var j=0;j<16;j++)if(r[j]!==void)list.push(%[kind:"image",v:r[j]]);}
 q.titlePrep=%[list:list,index:0];
};
global.QTitle.prepareTitleStep=function(){
 var q=global.QTitle;if(q.titlePrep===void)global.QTitle.initTitlePrep();
 if(q.titlePrep.coop===true)return global.QPreload.pump(global.QPreload.sliceMs);
 if(q.titlePrep.index>=q.titlePrep.list.count)return true;
 var it=q.titlePrep.list[q.titlePrep.index++];
 try{if(it.kind=="alias")global.QABMP.prepare(global.QABMPData.aliases[it.v]);else global.QABMP.image(it.v);}catch(e){global.Debug.message("TITLE_PREP_FAIL "+it.v+" "+e);}
 return q.titlePrep.index>=q.titlePrep.list.count;
};
global.QTitle.prepareTitleAll=function(){
 var q=global.QTitle;if(q.titlePrep===void)global.QTitle.initTitlePrep();
 if(q.titlePrep.coop===true){while(typeof global.QPreload!="undefined" && global.QPreload.enabled && !global.QPreload.pump(8)){}return;}
 while(!global.QTitle.prepareTitleStep()){}
};
// Title first frame is already up: spend spare title-idle time on the shared
// shutter static members (P_Light / P_Sakura and the non-replaced Light image).
// rep0 scene captures and the EC01/EC02 replacement members are deliberately
// excluded; they are dynamic per scene.
global.QTitle.initIdlePrep=function(){
 var q=global.QTitle;
 if(typeof global.QPreload=="undefined" || !global.QPreload.enabled)return false;
 global.QPreload.begin("title_idle");
 global.QPreload.enqueueAlias('script/title/button.b');
 global.QPreload.enqueueAlias('script/title/new.b');
 var imgs=global.QTitle.titleReplacementImages();
 for(var i=0;i<imgs.count;i++)global.QPreload.enqueueImage(imgs[i],"",'script/title/button.b');
 try{
  global.QABMP.alias('motion/シャッター縦');
  global.QPreload.enqueueAlias('motion/シャッター縦',["Light","P_Light","P_Sakura"]);
 }catch(e){global.Debug.message("QPRELOAD_SHUTTER_ALIAS_FAIL "+e);}
 return true;
};
global.QTitle.motionInfo=function(a){
 var out=[];
 if(a===void || a.motions===void)return "none";
 for(var i=0;i<a.motions.count;i++){
  var mo=a.motions[i],mx=0;
  if(mo.layers!==void)for(var j=0;j<mo.layers.count;j++){var f=mo.layers[j].frames;if(f!==void && f.count>0 && f[f.count-1][0]>mx)mx=f[f.count-1][0];}
  out.push(i+":d"+int(mo.depth)+",r"+int(mo.extra===void?0:mo.extra[0])+",max"+int(mx));
 }
 return "motions="+a.motions.count+" ["+out.join(" ")+"]";
};
global.QTitle.open=function(logo=false){
 var captured=logo?void:global.QTransitions.before();
 if(typeof global.QPerf!="undefined")global.QPerf.mark(logo?"logo_open":"title_open");
 if(global.QTitle.phase=="logo")global.kag.se[15].stop();
 var q=global.QTitle;global.QTitle.close();global.QTitle.clearStory();q.active=true;q.phase=logo?"logo":"title";q.started=global.System.getTickCount();q.pending="";q.introSkipped=false;q.introDone=false;q.animBase=0;q.runBase=0;q.newAt=0;q.perfFrames=0;q.logoFrames=0;q.titlePrep=void;q.bgElapsed=void;
 q.gpuStatusRows=["# cumulative completed-frame counters; not FPS; projected CPU may be deferred","tick_ms,enabled,gpu_finish,cpu_fallback,reason,projected_gpu_ops,cpu_affine_ops,uploads,upload_bytes,draws,readbacks,cpu_raster,cpu_resize,deferred_registered,deferred_materialized,deferred_gpu_skipped,deferred_rejected,skipped_cpu_writes"];
 q.gpuStatusAt=-1000;
 global.QReader.modal="title";q.owner=%[live:true,project:!logo,priority:1900000];q.surface=global.QABMP.layer(1280,720);
 var back=global.QABMP.layer(1280,720);back.fillRect(0,0,1280,720,0xff000000);back.absolute=1899999;back.visible=true;q.layers.push(back);
 q.mouseX=640;q.logoVoice=false;q.pausedAt=0;
 if(!logo){
  global.kag.bgm.volume=100000;global.kag.bgm.play(%[storage:global.QTitleData.music,loop:true]);
  global.sf.qTitleVisits=(+global.sf.qTitleVisits)+1;
  for(var i=0;i<global.QTitleData.buttons.count;i++)q.buttons.push(new global.QTitleButton(global.QTitleData.buttons[i],q.started+global.QTitleData.intro_wait+i*global.QTitleData.button_step));
 }
 if(logo){
  if(typeof global.QPreload!="undefined")global.QPreload.begin("logo");
  global.QABMP.prepare(global.QABMPData.aliases['script/logo/logo.b']);
  global.QTitle.initTitlePrep();
 }
 // Title assets are prepared in bounded 2.5ms steps while the logo plays. If
 // the user skips early, only the first-frame background bundle is completed
 // synchronously; buttons/new continue in title-idle slices.
 else{
  if(typeof global.QPreload!="undefined" && global.QPreload.enabled){
   global.QPreload.cancel("title_open",false);
   if(!global.QPreload.aliasReady('script/title/back.b'))global.QABMP.prepare(global.QABMPData.aliases['script/title/back.b']);
  }else global.QTitle.prepareTitleAll();
 }
 // R020: strict whitelist identity, resolved from script/title/back.b itself
 // (Back_Compo -> P_Sakura), never from a name-only match.
 q.sakuraKey=void;q.backCompKey=void;
 if(!logo){
  try{
   var bk=global.QABMPData.aliases['script/title/back.b'];
   var b=global.QABMP.data(bk);
   for(var ti=0;ti<b.members.count;ti++){
    var m=b.members[ti];
    if(m.name=="Back_Compo" && m.nested!==void){
     q.backCompKey=m.nested;
     var c=global.QABMP.data(m.nested);
     for(var tj=0;tj<c.members.count;tj++){var mm=c.members[tj];if(mm.name=="P_Sakura" && mm.nested!==void)q.sakuraKey=mm.nested;}
    }
   }
  }catch(e){global.Debug.message("TITLE_GPU_KEY_FAIL "+e);}
  try{var _bk=global.QABMPData.aliases['script/title/back.b'],_b=global.QABMP.data(_bk);
   global.Debug.message("TITLE_MOTION back.b "+global.QTitle.motionInfo(_b));
   if(q.sakuraKey!==void)global.Debug.message("TITLE_MOTION P_Sakura "+global.QTitle.motionInfo(global.QABMP.data(q.sakuraKey)));
  }catch(e){global.Debug.message("TITLE_MOTION_FAIL "+e);}
  if(q.sakuraKey===void)global.Debug.message("TITLE_GPU_DISABLED no P_Sakura identity");
  else q.owner.titleGpu=true;
 }
 // InterfaceCreate loads its assets before the original zero/clock sequence.
 var ready=global.System.getTickCount(),setup=ready-q.started;q.started=ready;for(var i=0;i<q.buttons.count;i++)q.buttons[i].showAt+=setup;
 q.timer.interval=1000.0/60;global.QTitle.tick();
 if(typeof global.QPerf!="undefined")global.QPerf.mark(logo?"logo_first_frame":"title_first_frame");
 // The first complete title frame is prepared before the original zero/fdi.
 var displayed=global.System.getTickCount(),firstDraw=displayed-q.started;q.started=displayed;for(var i=0;i<q.buttons.count;i++)q.buttons[i].showAt+=firstDraw;
 if(!logo)global.QTransitions.play("title_intro",global.QTitleData.intro_fade,captured,void,0,"");
 if(!logo && typeof global.QPreload!="undefined" && global.QPreload.enabled)global.QTitle.initIdlePrep();
 q.timer.enabled=true;
};
global.QTitle.writeGpuStatus=function(force=false){
 var q=global.QTitle;
 if(!q.active || q.phase!="title" || typeof global.TsukiTitleGpu=="undefined" || global.TsukiTitleGpu!==true)return;
 var now=global.System.getTickCount();
 if(!force && q.gpuStatusAt!==void && now-q.gpuStatusAt<1000)return;
 q.gpuStatusAt=now;
 try{
  var api=global.Layer.qlieTitleGpuStats;
  if(api===void || q.gpuStatusRows===void)return;
  var st=global.Layer.qlieTitleGpuStats(),cs=global.QABMP.stats;
  q.gpuStatusRows.push(now+",1,"+st[16]+","+st[17]+","+st[20]+","+st[18]+","+st[19]+","+st[3]+","+st[4]+","+st[8]+","+st[7]+","+cs.raster+","+cs.resize+","+st[21]+","+st[22]+","+st[23]+","+st[24]+","+st[25]);
  if(q.gpuStatusRows.count>122)q.gpuStatusRows.erase(2);
  q.gpuStatusRows.save(global.System.exePath+"title-gpu-runtime.csv");
 }catch(e){global.Debug.message("TITLE_GPU_STATUS_FAIL "+e);}
};
global.QTitle.tick=function(){
 global.QTitle.writeGpuStatus();
 var tickStart=global.System.getTickCount();
 var q=global.QTitle;if(!q.active)return;var now=global.System.getTickCount(),elapsed=now-q.started;
 if(q.pending!="" && now>=q.due){var pending=q.pending;q.pending="";if(pending=="start"){global.kag.bgm.stop();global.QTitle.close();global.QTitle.clearStory();global.QReader.modal="";global.QReader.history=[];global.QReader.current=void;global.QScenes.current="";global.SysButtons.setVisible(true);if(typeof global.QRoutes!="undefined")global.QRoutes.start("root",true);else global.kag.process("scenario/本編/c00_01a.ks","*MAIN",false);return;}if(pending=="quit"){global.System.exit();return;}if(pending=="reset"){global.QTitle.open(false);return;}}
 if(q.pending!="")return;
 // Source Config/Load/Continue/Quit use system thread 1. Keep the game
 // animation clock frozen while that thread owns input, including transitions.
 if(global.QReader.modal!="title" || global.CFG.isOpen || global.SL.isOpen || global.QTransitions.locked() || global.QTransitions.sink!==void){if(q.pausedAt==0)q.pausedAt=now;return;}
 if(q.pausedAt!=0){
  var pause=now-q.pausedAt;q.started+=pause;
  if(q.newAt>0)q.newAt+=pause;
  for(var i=0;i<q.buttons.count;i++){q.buttons[i].showAt+=pause;q.buttons[i].stateStart+=pause;}
  q.pausedAt=0;elapsed=now-q.started;
 }
 // After pause/resume is applied, the skipped background starts at the
 // original 5000ms and keeps running from that base.
 var bgElapsed=(q.phase=="title" && q.introSkipped) ? q.animBase+global.Math.max(0,elapsed-q.runBase) : elapsed;
 if(q.phase=="title" && q.bgElapsed!==void && bgElapsed<q.bgElapsed)bgElapsed=q.bgElapsed;
 q.bgElapsed=bgElapsed;
 if(q.phase=="logo" && elapsed>=global.QTitleData.logo_duration){global.QTitle.open(false);return;}
 if(q.phase=="logo" && !q.logoVoice && elapsed>=global.QTitleData.logo_voice_at){q.logoVoice=true;global.kag.se[15].play(%[storage:global.QTitleData.logo_voices[int(global.Math.random()*4)],loop:false]);}
 if(q.phase=="title" && !q.introDone){
  var introEnd=q.started+global.QTitleData.intro_wait+q.buttons.count*global.QTitleData.button_step;
  if(q.introSkipped ? now>=q.newAt : now>=introEnd)q.introDone=true;
 }
 if(q.phase=="logo"){
  q.logoFrames++;
  if(typeof global.QPreload=="undefined" || !global.QPreload.enabled){if(q.logoFrames%6==0)global.QTitle.prepareTitleStep();}
 }
 var alias=q.phase=="logo"?"script/logo/logo.b":"script/title/back.b";
 var values=[0,0,0];if(q.phase=="title"){var n=global.QTitleData.mouse_smoothing;q.mouseX=int((q.mouseX*n+global.kag.primaryLayer.cursorX)/(n+1));values[0]=(q.mouseX-640)*global.QTitleData.mouse_value_scale;}
 // R020: the flag only arms this real title frame; the device intercepts the
 // exact ordered primary leaves and retains the GPU surface until Show().
 var armGpu=0;
 if(typeof global.TsukiTitleGpu!="undefined" && global.TsukiTitleGpu===true && q.phase=="title" && q.owner!==void && q.sakuraKey!==void){
  armGpu=global.Layer.qlieTitleGpuArm()||0;
 }
 global.QABMP.titleGpuArmed=armGpu;
 global.QABMP.titleGpuFailed=false;
 q.gpuValues=values;
 var renderStart=global.System.getTickCount();global.QABMP.render(q.owner,global.QABMPData.aliases[alias],bgElapsed,q.surface,values);q.msRender=(q.msRender===void?0:q.msRender)+(global.System.getTickCount()-renderStart);
 global.QABMP.titleGpuArmed=0;
 q.gpuUsed=(q.phase=="title" && q.owner.titleGpuActive===true && global.QABMP.titleGpuFailed!==true);
 if(q.phase=="title"){
  q.perfFrames=(q.perfFrames===void?0:q.perfFrames)+1;
  q.msTick=(q.msTick===void?0:q.msTick)+(global.System.getTickCount()-tickStart);
  if(q.perfFrames%60==0)global.Debug.message("QLIE_PERF_TITLE msrender="+int((q.msRender===void?0:q.msRender)/60)+" mstick="+int((q.msTick===void?0:q.msTick)/60)+" frames="+q.perfFrames+" elapsed="+(now-q.started)+" raster="+global.QABMP.stats.raster+" pixels="+global.QABMP.stats.pixels+" resize="+global.QABMP.stats.resize+" loads="+global.QABMP.stats.loads+" shared="+global.QABMP.stats.shared);q.msRender=0;q.msTick=0;
 }
 if(q.phase=="title"){
  for(var i=0;i<q.buttons.count;i++){var b=q.buttons[i];if(!b.shown && now>=b.showAt){b.shown=true;b.visible=true;b.enabled=true;b.display(0);}if(b.shown)b.tick(now);}
  var start=global.QTitleData.intro_wait+q.buttons.count*global.QTitleData.button_step+global.QTitleData.new_delay;
  var newStart=q.introSkipped?q.newAt:(q.started+start);
   if(now>=newStart && +global.sf.qTitleVisits<global.QTitleData.new_visit_limit){var o=global.QTitleData.arts[0];if(q.newOwner===void)q.newOwner=%[live:true,project:true,priority:2000000+o.priority,matrix:global.QABMP.pose(o.x,o.y,0,1,1,1,0,0,0)];global.QABMP.render(q.newOwner,global.QABMPData.aliases['script/title/new.b'],now-newStart,q.surface);}
 }
 global.SysButtons.setVisible(false);
 if(typeof global.QPreload!="undefined" && global.QPreload.enabled){
  global.QPreload.lastFrameMs=global.System.getTickCount()-tickStart;
  global.QPreload.pumpFrame(2.5,q.phase=="logo"?33.0:20.0);
 }
};
// R020: rare capture/transition frames must contain the real petals.  Re-run
// the same frozen pose on the CPU (same elapsed/values, clocks not advanced)
// instead of presenting a CPU base without the GPU content.
global.QTitle.cpuPoseForCapture=function(){
 var q=global.QTitle;
 if(!q.active || q.phase!="title" || q.owner===void || q.bgElapsed===void || q.gpuUsed!==true)return;
 // Render-only rebuild at the frozen pose: no clock step, no random advance,
 // no event/tree side effects, and sounds suppressed while renderOnly is set.
 global.QABMP.titleGpuArmed=0;global.QABMP.titleGpuFailed=false;global.QABMP.renderOnly=true;
 try{global.QABMP.render(q.owner,global.QABMPData.aliases['script/title/back.b'],q.bgElapsed,q.surface,q.gpuValues);}catch(e){global.Debug.message("TITLE_GPU_CAPTURE_FAIL "+e);}
 global.QABMP.renderOnly=false;
 q.gpuUsed=false;
};
if(typeof global.QTransitions!="undefined" && global.QTransitions.before!==void){
 global.QTitle.nativeTransBefore=global.QTransitions.before;
 global.QTransitions.before=function(){global.QTitle.cpuPoseForCapture();return global.QTitle.nativeTransBefore();};
}
global.QTitle.latest=function(){
 if(typeof global.QSlots!="undefined"){global.QSlots.ensure();return global.QSlots.latest();}
 var best=-1,date="";for(var i=0;i<=100;i++){var d=global.kag.bookMarkDates[i];if(d!==void && d!="" && (best<0 || d>date)){best=i;date=d;}}return best;
};
global.QTitle.action=function(o){
 var q=global.QTitle;if(!q.active || q.pending!="" || global.QReader.modal!="title")return;
 if(o.action=="Start"){
  if(typeof global.QPreload!="undefined")global.QPreload.cancel("title_start",true);
  if(typeof global.QSysVoice!="undefined")global.QSysVoice.play("start");
  var old=global.QTransitions.before();global.kag.bgm.fadeOut(%[time:global.QTitleData.start_fade]);
  global.QScenes.resetFlow();global.QTitle.hide();
  global.QTransitions.play("title_start",global.QTitleData.start_fade,old,void,global.QTitleData.start_wait,"");
  q.pending="start";q.due=global.System.getTickCount()+global.QTitleData.start_wait;return;
 }
 if(o.action=="Config"){if(typeof global.QPreload!="undefined")global.QPreload.cancel("title_config",false);global.QReader.modal="config";global.CFG.open();return;}
 if(o.action=="Load"){if(typeof global.QPreload!="undefined")global.QPreload.cancel("title_load",false);global.QReader.modal="load";global.SL.open("load");return;}
 if(o.action=="Continue"){
  if(typeof global.QPreload!="undefined")global.QPreload.cancel("title_continue",true);
  var slot=global.QTitle.latest();
  if(slot<0){global.QReader.notice(global.QTitleData.no_save,1000);return;}
  q.continueSlot=slot;global.QReader.confirm(global.QTitleData.continue_question,function(){if(typeof global.QScenes!="undefined")global.QScenes.resetFlow();global.kag.loadBookMark(global.QTitle.continueSlot);});return;
 }
 if(o.action=="Quit"){if(typeof global.QPreload!="undefined")global.QPreload.cancel("title_quit",false);if(typeof global.QSysVoice!="undefined")global.QSysVoice.play("quit");global.QReader.confirm(global.QTitleData.quit_question,function(){global.QTitle.sequence("quit");});return;}
 if(o.action=="After"){if(typeof global.QPreload!="undefined")global.QPreload.cancel("title_after",true);if(typeof global.QSysVoice!="undefined")global.QSysVoice.play("start");global.QTitle.close();global.QTitle.clearStory();global.QRoutes.start("rootafter");return;}
};
global.QTitle.hide=function(){var q=global.QTitle;if(q.owner!==void && q.owner.root!==void)q.owner.root.visible=false;if(q.newOwner!==void && q.newOwner.root!==void)q.newOwner.root.visible=false;for(var i=0;i<q.buttons.count;i++){q.buttons[i].enabled=false;q.buttons[i].visible=false;if(q.buttons[i].animOwner.root!==void)q.buttons[i].animOwner.root.visible=false;}};
global.QTitle.sequence=function(action){
 if(typeof global.QPreload!="undefined")global.QPreload.cancel("title_sequence",true);
 var old=global.QTransitions.before();global.kag.bgm.fadeOut(%[time:300]);for(var i=0;i<global.kag.se.count;i++)global.kag.se[i].fadeOut(%[time:300]);
 global.QTitle.hide();global.QTitle.clearStory();
 global.QTitle.active=true;global.QTitle.pending=action;global.QTitle.due=global.System.getTickCount()+500;global.QTitle.timer.enabled=true;
 if(action=="quit")global.kag.fore.base.fillRect(0,0,1280,720,0xffffffff);else global.kag.fore.base.fillRect(0,0,1280,720,0xff000000);
 global.QTransitions.play("sequence_"+action,500,old,void,500,"");
};
global.QTitle.returnToTitle=function(){global.QReader.confirm(global.QTitleData.reset_question,function(){global.QTitle.sequence("reset");});};
global.QReader.returnTitle=function(){global.QTitle.sequence("reset");};
global.QTitle.nativeConfigAction=global.CFG.action;global.CFG.action=function(o){if(o.action=="Quit"){if(typeof global.QSysVoice!="undefined")global.QSysVoice.play("quit");global.QReader.confirm(global.QTitleData.quit_question,function(){if(typeof global.QSysVoice!="undefined")global.QSysVoice.stop(200);global.QTitle.sequence("quit");});return;}global.QTitle.nativeConfigAction(o);};
global.QTitle.nativeCFGClose=global.CFG.close;global.CFG.close=function(){global.QTitle.nativeCFGClose();if(global.QTitle.active){global.QReader.modal="title";global.SysButtons.setVisible(false);if(typeof global.QPreload!="undefined" && global.QPreload.enabled)global.QTitle.initIdlePrep();}};
global.QTitle.nativeSLClose=global.SL.close;global.SL.close=function(animate=true){global.QTitle.nativeSLClose(animate);if(global.QTitle.active){global.QReader.modal="title";global.SysButtons.setVisible(false);if(typeof global.QPreload!="undefined" && global.QPreload.enabled)global.QTitle.initIdlePrep();}};
global.QTitle.nativeButtons=global.SysButtons.exec;global.SysButtons.exec=function(action){if(action=="back"){global.QTitle.returnToTitle();return;}global.QTitle.nativeButtons(action);};
global.QTitle.onRestore=function(flags,clear,options){if(global.QTitle.active)global.QTitle.close();global.QReader.modal="";global.SysButtons.setVisible(true);};
global.QTitle.timer=new global.QFrameClock(global.QTitle.tick);global.QTitle.timer.interval=1000.0/60;global.QTitle.timer.enabled=false;
global.kag.addPlugin(global.QTitle);
global.kag.leftClickHook.push(function(){
 if(global.QTitle.active && global.QTitle.phase=="logo"){global.QTitle.open(false);return true;}
 if(global.QTitle.active && global.QTitle.phase=="title"){
  if(!global.QTitle.introDone)global.QTitle.skipIntro();
  return true;
 }
 return global.QTitle.active;
});
[endscript]
[return]
