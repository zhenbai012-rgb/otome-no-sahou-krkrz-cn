; Original Log layout / auto read waits / per-character voice routing.
[iscript]
Scripts.execStorage("system/qlie_reader_data.tjs");Scripts.execStorage("system/qlie_reader_units.tjs");
Scripts.execStorage("system/source_config_data.tjs");
global.QBoot=%[aux:false,qslots:false,ops:false,error:""];
try{Scripts.execStorage("system/qlie_sysaux_data.tjs");global.QBoot.aux=true;}catch(e){global.QBoot.error+="aux:"+e+";";global.Debug.message("SYSaux_LOAD_FAIL "+e);}
try{Scripts.execStorage("system/qslots.tjs");global.QBoot.qslots=(typeof global.QSlots!="undefined");}catch(e){global.QBoot.error+="qslots:"+e+";";global.Debug.message("QSLOTS_LOAD_FAIL "+e);}
if(global.QBoot.qslots){try{Scripts.execStorage("system/qslots_ops.tjs");global.QBoot.ops=(typeof global.QSlots.ready!="undefined");}catch(e){global.QBoot.error+="ops:"+e+";";global.Debug.message("QSLOTS_OPS_LOAD_FAIL "+e);}}
global.Debug.message("QLIE_BOOT aux="+int(global.QBoot.aux)+" qslots="+int(global.QBoot.qslots)+" ops="+int(global.QBoot.ops)+" ready="+(typeof global.QSlots.ready)+" err="+global.QBoot.error);
global.QReader=%[history:[],current:void,auto:false,armed:false,due:0,start:0,modal:"",logLayers:[],logRows:[],logVoices:[],logPos:0,dialogLayers:[],dialogCallback:void,muted:%[],seen:%[],voiceStorage:"",lastInput:0];
global.QReader.units=function(file){
 if(global.QReaderUnits[file]!==void)return global.QReaderUnits[file];
 if(typeof global.QReaderPaths=="undefined" || global.QReaderPaths[file]===void)return void;
 global.Scripts.execStorage(global.QReaderPaths[file]);global.QReaderUnitCache.push(file);
 while(global.QReaderUnitCache.count>3){var old=global.QReaderUnitCache.shift();delete global.QReaderUnits[old];}
 return global.QReaderUnits[file];
};
// Original MesWait cursor: one Click.b object, anchor 70% and priority 1550.
// The source timeline owns the 500ms entrance, the -10/+10 degree swing and
// the 2500ms jump back to the 500ms key. The clock is never reset per frame.
global.QMesWait=%[mode:"none",start:0,owner:void,key:"",ctx:void];
global.QMesWait.init=function(){
 var q=global.QMesWait,d=global.QMesWaitData;
 if(q.owner!==void)return;
 if(d===void || global.QABMPData===void)throw "MesWait data missing";
 var key=global.QABMPData.aliases["avg/window/click.b"];
 if(key===void)throw "Original Click.b is not staged";
 q.key=key;q.ctx=global.QABMP.data(key);
 q.owner=%[live:true,project:false,priority:950000+d.priority];
};
global.QMesWait.motion=function(name){
 var q=global.QMesWait;for(var i=0;i<q.ctx.motions.count;i++)if(q.ctx.motions[i].name==name)return i;return -1;
};
global.QMesWait.set=function(mode){
 var q=global.QMesWait;if(q.mode==mode)return;
 q.mode=mode;q.start=global.System.getTickCount();
};
global.QMesWait.draw=function(now){
 var q=global.QMesWait;if(q.owner===void)return;
 var d=global.QMesWaitData,show=q.mode!="none" && global.QReader.sourceMessageShow && !global.kag.messageLayerHiding &&
  global.QReader.modal=="" && !(typeof global.CFG!="undefined" && global.CFG.isOpen) &&
  !(typeof global.SL!="undefined" && global.SL.isOpen) && now>=global.QReader.inputUntil;
 if(!show){if(q.owner.root!==void)q.owner.root.visible=false;return;}
 var pos=d.positions[global.QReader.frameMode=="full"?"full":"window"];
 q.owner.matrix=global.QABMP.pose(pos[0],pos[1],0,1,1,1,0,0,0,0,0);
 var motion=q.motion(q.mode);if(motion<0)throw "Click.b motion missing: "+q.mode;
 global.QABMP.render(q.owner,q.key,now-q.start,void,[],%[],motion);
};
// KAG's native ClickGlyphLayer is a second wait marker. Keep its click-wait
// state machine, but suppress only the glyph drawing; QMesWait/Click.b is the
// single original marker in both window and full modes.
if(typeof global.MessageLayer!="undefined"){
 global.MessageLayer.showLineBreakGlyph=function(g){};
 global.MessageLayer.showPageBreakGlyph=function(g){};
}
if(typeof global.kag!="undefined"){
 if(global.kag.lineBreak!==void)global.kag.lineBreak.visible=false;
 if(global.kag.pageBreak!==void)global.kag.pageBreak.visible=false;
 // Existing message instances may already carry the native methods.
 for(var mi=0;mi<global.kag.fore.messages.count;++mi){
  var ml=global.kag.fore.messages[mi];
  ml.showLineBreakGlyph=function(g){};
  ml.showPageBreakGlyph=function(g){};
 }
}
global.QMesWait.tick=function(now){
 var q=global.QMesWait;if(q.ctx===void)q.init();
 var mode="none";
 if(global.kag.skipMode)mode="skip";
 else if(global.QReader.auto)mode="auto";
 else if(global.kag.clickWaiting && global.QReader.armed)mode="click";
 q.set(mode);q.draw(now);
};

global.QReader.sourceMessageShow=false;
// Original Imo_Message_Free deletes the message object at Avg_Free. Keep the
// reader's text/history/current metadata, but hide its live surfaces; the next
// chapter's allset and first reading unit rebuild them.
global.QReader.chapterLeave=function(){
 var q=global.QReader;q.sourceMessageShow=false;
 for(var i=0;i<global.kag.fore.messages.count;i++)global.kag.fore.messages[i].visible=false;
 if(q.frame!==void)q.frame.visible=false;
 if(q.nameLayer!==void)q.nameLayer.visible=false;
};
global.QReader.applyMessage=function(parts,hasText){
 for(var i=0;i<parts.count;i++){var p=parts[i];if(p.clear=="def")global.QReader.sourceMessageShow=false;if(p.show!==void)global.QReader.sourceMessageShow=p.show=="true";}
 if(hasText)global.QReader.sourceMessageShow=true;
 global.kag.fore.messages[0].visible=global.QReader.sourceMessageShow;
 if(!global.QReader.sourceMessageShow)global.QReader.frame.visible=false;
 if(typeof global.QReader.nameLayer!="undefined")global.QReader.nameLayer.visible=global.QReader.sourceMessageShow && global.QReader.frameMode=="window";
};
// Native Imo_Message_DefaultParam starts hidden, independently of the frame
// template. Imo_Message_Refresh_Before shows it when a unit has actual text.
for(var i=0;i<global.kag.fore.messages.count;i++)global.kag.fore.messages[i].visible=global.QReaderData.message_initial_show;
global.QReader.voice=%[serial:0,storage:"",started:0,duration:0,cancelled:true,pausedMs:0,lastPoll:0,lastStatus:"",maxPosition:0];
global.QReader.traceCounts=%[];
global.QReader.traceMax=%[voice_state:12,voice_start:40,voice_stop:40,arm:40,story_click:40,ui_text:30,scene_start:30];
global.QReader.trace=function(event,detail="") {
 if(event!="skip_start" && event!="skip_stop" && event!="skip_unread_stop" && event!="scene_choose" && event!="auto_toggle"){
  var limit=global.QReader.traceMax[event]===void?20:+global.QReader.traceMax[event];
  var n=global.QReader.traceCounts[event]===void?0:+global.QReader.traceCounts[event];
  if(n>=limit)return;global.QReader.traceCounts[event]=n+1;
 }
 global.Debug.message("TSUKI_READER "+event+" "+detail);
};
global.QReader.hash=function(s) {var h=0;for(var i=0;i<s.length;i++)h=(h*33+(#s.charAt(i)))&0x7fffffff;return h;};
global.QReader.codes=function(s) {var a=[];for(var i=0;i<s.length && i<24;i++)a.push(#s.charAt(i));return a.join(",");};
global.QReader.bitmapHash=function(l,w,h){var n=0;for(var y=0;y<h;y++)for(var x=0;x<w;x++)n=(n*33+l.getMainPixel(x,y))&0x7fffffff;return n;};
global.QReader.fontProbed=%[];
global.QReader.probeFont=function(face) {
 if(global.QReader.fontProbed[face])return;global.QReader.fontProbed[face]=true;
 var l=new global.Layer(global.kag,global.kag.fore.base);l.visible=false;l.setImageSize(40,40);l.type=global.ltAlpha;l.face=global.dfAlpha;l.font.face=face;l.font.height=24;l.font.bold=false;
 var values=[],chars=["?","为","亲"];
 for(var i=0;i<chars.count;i++){l.fillRect(0,0,40,40,0);l.drawText(4,4,chars[i],0xffffff,255);var h=0;for(var y=0;y<40;y++)for(var x=0;x<40;x++)h=(h*33+l.getMainPixel(x,y))&0x7fffffff;values.push(h);}
 global.QReader.trace("font_probe","face="+face+" question="+values[0]+" wei="+values[1]+" qin="+values[2]+" differs="+int(values[0]!=values[1] && values[0]!=values[2]));
 invalidate l;
};
global.QReader.capture=function(name) {
 try {var l=new global.Layer(global.kag,global.kag.fore.base);l.visible=false;l.setImageSize(1280,720);l.face=global.dfAlpha;l.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);l.saveLayerImage(global.System.dataPath+"tsuki-"+name+".bmp","bmp24");invalidate l;}
 catch(e){global.QReader.trace("capture_failed",name);}
};
if(global.sf.qReaderSeen!==void)(global.Dictionary.assign incontextof global.QReader.seen)(global.sf.qReaderSeen);
global.sf.qReaderSeen=global.QReader.seen;global.QReader.readDirty=false;global.QReader.lastSeenSave=global.System.getTickCount();
global.QReader.setting=function(key) {
 if(typeof global.CFG!="undefined" && global.CFG.vals[key]!==void)return global.CFG.vals[key];
 return global.SourceConfig.defaults[key];
};
global.QReader.flag=function(key) {return typeof global.Q!="undefined" && global.Q[key]!==void && (+global.Q[key])!=0;};
global.QReader.plain=function(text) {return text.replace(/\[r\]/g,"\n").replace(/\[ruby text="([^"]*)"\]/g,"").replace(/\[[^\]]*\]/g,"");};
global.QReader.voiceName=function(storage) {
 var name=storage.replace(/\\/g,"/").split("/");name=name[name.count-1].toLowerCase();
 var keys=global.QReaderData.voice_prefix_keys;
 for(var i=0;i<keys.count;i++)if(name.indexOf(keys[i].toLowerCase())==0)return global.QReaderData.voice_prefix[keys[i]];
 return "その他";
};
global.QReader.characterVolume=function(name) {
 var value=global.QReader.setting("Voice_"+name),mute=global.QReader.setting("VoiceMute_"+name);
 return (+mute)?0:(value===void?100:+value);
};
global.QReader.playVoice=function(storage) {
 var name=global.QReader.voiceName(storage),vol=global.QReader.characterVolume(name);
 global.QReader.voiceStorage=storage;
 if(typeof global.CFG!="undefined") {global.CFG.vals["VoiceSeen_"+name]=1;}
 global.kag.se[0].play(%[storage:storage]);global.kag.se[0].setOptions(%[volume:vol]);
 var now=global.System.getTickCount(),old=global.QReader.voice;
 global.QReader.voice=%[serial:old.serial+1,storage:storage,started:now,duration:global.kag.se[0].totalTime,cancelled:false,pausedMs:0,lastPoll:now,lastStatus:"",maxPosition:0];
 global.QReader.trace("voice_start","serial="+global.QReader.voice.serial+" storage="+storage+" duration="+global.QReader.voice.duration+" status="+global.kag.se[0].status+" volume="+vol);
};
global.QReader.stopVoice=function(reason) {
 global.QReader.voice.cancelled=true;global.kag.se[0].stop();
 global.QReader.trace("voice_stop","serial="+global.QReader.voice.serial+" reason="+reason);
};
global.QReader.pollVoice=function(now) {
 var v=global.QReader.voice,b=global.kag.se[0];if(v.cancelled)return;
 if(b.paused)v.pausedMs+=global.Math.max(0,now-v.lastPoll);v.lastPoll=now;
 var p=b.position;if(p>v.maxPosition)v.maxPosition=p;
 if(v.lastStatus!=b.status) {global.QReader.trace("voice_state","serial="+v.serial+" status="+b.status+" elapsed="+(now-v.started-v.pausedMs)+" position="+p+" max="+v.maxPosition+" duration="+v.duration);v.lastStatus=b.status;}
};
global.QReader.voiceBusy=function(now) {
 var v=global.QReader.voice;if(v.cancelled)return false;
 var b=global.kag.se[0];if(b.status=="play" || b.paused)return true;
 // Some backends finish filling/consuming their queue before the last samples
 // are audible. The clip's real totalTime is a lower bound, not a fixed delay.
 return now-v.started-v.pausedMs<v.duration;
};
global.QReader.playTestVoice=function(storage) {
 var name=global.QReader.voiceName(storage),v=global.QReader.setting("Voice_"+name);
 global.kag.se[15].play(%[storage:storage]);global.kag.se[15].setOptions(%[volume:v===void?100:+v]);
};
global.QReader.stopButtonSkip=function(reason) {
 if(!global.QReader.skipButtonActive)return;
 global.QReader.skipButtonActive=false;
 global.kag.cancelSkip();
 global.QReader.trace("skip_stop","reason="+reason+" unit="+(global.QReader.current===void?"none":global.QReader.current.key));
};
global.QReader.startButtonSkip=function() {
 if(global.QReader.modal!="" || (typeof global.CFG!="undefined" && global.CFG.isOpen) || (typeof global.SL!="undefined" && global.SL.isOpen))return false;
 global.QReader.auto=false;global.QReader.updateAutoButton();
 if(global.kag.skipMode)global.kag.cancelSkip();
 global.kag.skipMode=3;global.kag.actualChSpeed=0;
 global.QReader.skipButtonActive=true;
 global.QReader.trace("skip_start","unit="+(global.QReader.current===void?"none":global.QReader.current.key)+" mode="+global.QReader.setting("SkipMode")+" seen="+(global.QReader.current!==void && global.QReader.seen[global.QReader.current.key]?1:0)+" waiting="+int(global.kag.clickWaiting));
 // Do not emulate onPrimaryClick: the pointer is still over the Skip button.
 if(global.kag.clickWaiting && global.kag.inStable)global.kag.conductor.trigger("click");
 return true;
};
global.QReader.toggleButtonSkip=function() {
 if(global.QReader.skipButtonActive)global.QReader.stopButtonSkip("button");
 else global.QReader.startButtonSkip();
};
global.QReader.unit=function(file,index) {
 var units=global.QReader.units(file);if(units===void || units[index]===void) {global.Debug.message("QLIE_READER_UNIT_MISSING "+file+":"+index);return;}
 var entry=%[];(global.Dictionary.assign incontextof entry)(units[index]);entry.key=file+":"+index;
 if(global.QReaderData.expected_text_hashes!==void && global.QReaderData.expected_text_hashes[file]!==void)
  if(global.QReader.hash(entry.text)!=global.QReaderData.expected_text_hashes[file][index])global.QReader.trace("text_integrity_failed","unit="+entry.key);
 global.QReader.current=entry;global.QReader.start=global.System.getTickCount();global.QReader.armed=false;
 global.kag.fore.messages[0].visible=true;
 global.QReader.sourceMessageShow=true;
 if(!global.QReader.frame.visible)global.QReader.setFrame(entry.mode);
 global.QReader.setName(entry.name);
 global.QReader.history.push(entry);
 if(typeof global.QPerf!="undefined" && global.QPerf.marks.story_first_unit===void)global.QPerf.mark("story_first_unit");
 if(global.QReader.history.count>global.QReaderData.log_limit)global.QReader.history.shift();
 if(global.kag.skipMode && +global.QReader.setting("SkipMode")==1 && !global.QReader.seen[entry.key]){
  global.QReader.trace("skip_unread_stop","unit="+entry.key+" mode="+global.kag.skipMode);
  if(global.QReader.skipButtonActive)global.QReader.stopButtonSkip("unread");
  else global.kag.cancelSkip();
 }
};
global.QReader.arm=function() {
 if(global.QReader.current===void)return;
 var text=global.QReader.plain(global.QReader.current.text);
 var count=text.replace(/\n/g,"").length;
 if(global.QReader.current.mode=="full" && global.QReader.current.name!="")count+=global.QReader.current.name.length+2;
 global.QReader.due=global.QReader.start+count*(+global.QReader.setting("AutoTextWait"))+(+global.QReader.setting("AutoClickWait"));
 global.QReader.armed=true;
 global.QReader.trace("arm","unit="+global.QReader.current.key+" hash="+global.QReader.hash(global.QReader.current.text)+" wait_voice="+global.QReader.setting("AutoPlayVoiceWait")+" voice="+global.QReader.voice.serial);
};
global.QReader.after=function() {
 global.QReader.armed=false;
 if(global.QReader.current!==void) {global.QReader.seen[global.QReader.current.key]=1;global.QReader.readDirty=true;}
 if(+global.QReader.setting("ClickVoiceStop"))global.QReader.stopVoice("unit_after");
};
global.QReader.toggleAuto=function() {
 if(global.kag.autoMode)global.kag.cancelAutoMode();
 if(global.kag.skipMode)global.kag.cancelSkip();
 if(!global.QReader.auto && global.QReader.skipButtonActive)global.QReader.stopButtonSkip("auto");
 global.QReader.auto=!global.QReader.auto;
 // Remain at the current click wait; the timer resumes its conductor directly,
 // so the system-button hit filter cannot swallow Auto's first advance.
 if(global.QReader.auto && global.QReader.current!==void && !global.QReader.armed)global.QReader.arm();
 global.QReader.updateAutoButton();
 global.QReader.trace("auto_toggle","enabled="+int(global.QReader.auto));
};
global.QReader.choiceStart=function() {
 global.QReader.armed=false;
 if(!(+global.QReader.setting("KeepAutoPlay"))) {global.QReader.auto=false;global.QReader.updateAutoButton();}
 if(!(+global.QReader.setting("KeepSkip")) && global.kag.skipMode){if(global.QReader.skipButtonActive)global.QReader.stopButtonSkip("choice");else global.kag.cancelSkip();}
};
global.QReader.updateAutoButton=function() {
 if(typeof global.SysButtons=="undefined")return;
 if(typeof global.kag.autoModeMenuItem!="undefined")global.kag.autoModeMenuItem.checked=global.QReader.auto;
 for(var i=0;i<global.SysButtons.layers.count;i++)if(global.SysButtons.LIST[i].act=="auto")
  global.SysButtons.layers[i].loadImages(global.QReader.auto?"sys_auto_active.png":"sys_auto.png");
};
global.QReader.tick=function() {
 var now=global.System.getTickCount(),pl=global.kag.primaryLayer;
 if(global.QReader.uiSuppressed){try{global.SysButtons.setVisible(false);}catch(e){}}
 if(typeof global.QTransitions!="undefined" && (global.QTransitions.locked() || global.QTransitions.time>0) && global.kag.skipMode && !global.QReader.skipButtonActive)global.kag.cancelSkip();
 if(global.QReader.modal=="scene" && global.kag.skipMode){if(global.QReader.skipButtonActive)global.QReader.stopButtonSkip("scene_modal");else global.kag.cancelSkip();}
 global.QReader.pollVoice(now);
 if(typeof global.QScenes!="undefined" && global.QScenes.active && global.SysButtons.layers[0].visible)global.SysButtons.setVisible(false);
 if(global.QReader.auto && global.kag.autoMode) {global.kag.cancelAutoMode();global.QReader.trace("native_auto_cancelled");}
 global.QReader.tickUI(now);
 global.QReader.tickToolbar(now,pl.cursorY);
 if(typeof global.QMesWait!="undefined")global.QMesWait.tick(now);
 // Native ClickGlyphLayer is kept for click state, never for drawing.
 if(global.kag.lineBreak!==void)global.kag.lineBreak.visible=false;
 if(global.kag.pageBreak!==void)global.kag.pageBreak.visible=false;
 if(typeof global.CFG!="undefined")global.CFG.tickScroll(now);
 if(global.QReader.readDirty && now-global.QReader.lastSeenSave>5000 && !global.QImages.timer.enabled && !global.QActors.timer.enabled && global.QFx.ruleTime==0) {global.kag.saveSystemVariables();global.QReader.lastSeenSave=now;global.QReader.readDirty=false;}
 var interfaceVisible=global.QReader.sourceMessageShow && !global.kag.messageLayerHiding && global.QReader.modal=="" && !(typeof global.CFG!="undefined" && global.CFG.isOpen) && !(typeof global.SL!="undefined" && global.SL.isOpen);
 global.QReader.frame.visible=interfaceVisible;
 global.QReader.nameLayer.visible=interfaceVisible && global.QReader.frameMode=="window";
 if(typeof global.QFaces!="undefined")global.QFaces.sync();
 if(pl.cursorX!=global.QReader.lastX || pl.cursorY!=global.QReader.lastY) {global.QReader.lastX=pl.cursorX;global.QReader.lastY=pl.cursorY;global.QReader.lastInput=now;}
 var idle=+global.QReader.setting("CursorHideTime");if(idle>0 && now-global.QReader.lastInput>=idle)global.kag.hideMouseCursor();
 if(global.QReader.pendingAutoSave && global.kag.clickWaiting && global.kag.inStable && global.QReader.modal=="" && !global.CFG.isOpen && !(typeof global.QTransitions!="undefined" && (global.QTransitions.locked() || global.QTransitions.time>0)) && now>=(global.QReader.autoSaveRetryAt===void?0:global.QReader.autoSaveRetryAt)) {
  try{
   if(global.SL.saveSlot(101,true)){global.QReader.pendingAutoSave=false;global.QReader.autoSaveRetryAt=0;global.Debug.message("QLIE_AUTO_SAVE scene slot=101 ok");}
   else{global.QReader.autoSaveRetryAt=now+5000;global.Debug.message("QLIE_AUTO_SAVE scene slot=101 failed");}
  }catch(e){global.QReader.autoSaveRetryAt=now+5000;global.Debug.message("QLIE_AUTO_SAVE scene slot=101 error "+e);}
 }
 if(!global.QReader.auto || !global.QReader.armed || global.QReader.modal!="" || now<global.QReader.inputUntil)return;
 if(typeof global.QTransitions!="undefined" && global.QTransitions.locked())return;
 if(typeof global.CFG!="undefined" && global.CFG.isOpen)return;
 if(typeof global.SL!="undefined" && global.SL.isOpen)return;
 if(!global.kag.clickWaiting || !global.kag.inStable)return;
 if(global.System.getTickCount()<global.QReader.due)return;
 if(+global.QReader.setting("AutoPlayVoiceWait") && global.QReader.voiceBusy(now))return;
 global.QReader.trace("auto_advance","unit="+global.QReader.current.key+" voice="+global.QReader.voice.serial+" elapsed="+(now-global.QReader.voice.started-global.QReader.voice.pausedMs)+" duration="+global.QReader.voice.duration+" status="+global.kag.se[0].status);
 global.QReader.armed=false;global.kag.conductor.trigger("click");
};
global.QReader.sceneStart=function(file) {global.QReader.pendingAutoSave=(+global.QReader.setting("AutoSaveScene"))!=0;global.QReader.scene=file;};
global.QReader.toolbar=%[from:0,to:0,start:0,lastCheck:0,time:0];
global.QReader.toolbarOffset=function(now) {
 var b=global.QReader.toolbar,p=b.time<=0?1:(now-b.start)/b.time;
 return b.from+(b.to-b.from)*global.QImages.ease(global.QReaderData.interface_hide.easing,p);
};
global.QReader.setToolbar=function(hidden,now) {
 var b=global.QReader.toolbar,target=hidden?global.QReaderData.interface_hide.offset_y:0;
 if(target==b.to)return;
 b.from=global.QReader.toolbarOffset(now);b.to=target;b.start=now;b.time=(+global.QReader.setting("SysEffectSpeed"))?global.QReaderData.interface_hide.time:0;
};
global.QReader.tickToolbar=function(now,y) {
 var b=global.QReader.toolbar,d=global.QReaderData.interface_hide;
 global.SysButtons.setLayout(global.QReader.frameMode);
 if(now-b.lastCheck>=d.check_interval) {b.lastCheck=now;global.QReader.setToolbar((+global.QReader.setting("InterfaceHide")) && y<=d.threshold_y,now);}
 var dy=global.QReader.toolbarOffset(now);
 for(var i=0;i<global.SysButtons.layers.count;i++)global.SysButtons.layers[i].setPos(global.SysButtons.LEFT+i*global.SysButtons.STEP,int(global.SysButtons.TOP+dy));
 if(global.SysButtons.auxTick)global.SysButtons.auxTick(now,dy);
};
global.QReader.timer=new global.Timer(global.QReader.tick,'');global.QReader.timer.interval=1000.0/60;global.QReader.timer.enabled=true;

global.QReader.textLayer=function(x,y,w,h) {
 var l=new global.MessageLayer(global.kag,global.kag.fore.base,"QLIE source UI",0,true);
 l.setPosition(%[left:x,top:y,width:w,height:h,marginl:0,margint:0,marginr:0,marginb:0,frame:"",opacity:0]);
 l.absolute=2300200;l.visible=false;l.defaultFontSize=24;l.defaultLineSpacing=8;l.defaultChColor=0xffffff;
 l.hitThreshold=256;
 l.userFace=global.kag.chDefaultFace;l.defaultFace=global.kag.chDefaultFace;l.defaultAntialiased=global.kag.chDefaultAntialiased;
 return l;
};
global.QLIESplitR=function(text) {
 var out=[],start=0,idx;
 while((idx=text.indexOf("[r]",start))>=0){out.push(text.substring(start,idx));start=idx+3;}
 out.push(text.substring(start));
 return out;
};
global.QReader.writeText=function(l,name,text,size=24,align=void) {
 var face=typeof global.CFG=="undefined"?global.kag.chDefaultFace:global.CFG.fontFace();
 l.userFace=face;l.defaultFace=face;l.defaultAntialiased=global.kag.chDefaultAntialiased;
 l.setDefaultFont(%[face:face,size:size,color:0xffffff,bold:false]);
 l.clear();l.setFont(%[face:face,size:size,color:0xffffff,bold:false]);l.setStyle(%[linespacing:8,pitch:0,align:align]);
 if(name!="") {l.setFont(%[color:0xffd87b]);var n="【"+name+"】";for(var i=0;i<n.length;i++)l.processCh(n.charAt(i));l.reline();l.setFont(%[color:0xffffff]);}
 var parts=global.QLIESplitR(text);
 for(var j=0;j<parts.count;j++) {
  var s=parts[j],at=0;
  while(at<s.length) {
   if(s.substr(at,12)=='[ruby text="') {var end=s.indexOf('"]',at);if(end>=0){l.setRuby(s.substring(at+12,end));at=end+2;continue;}}
   l.processCh(s.charAt(at++));
  }
  if(j+1<parts.count)l.reline();
 }
 l.commit();
 global.QReader.probeFont(face);
 global.QReader.trace("ui_text","hash="+global.QReader.hash(text)+" codes="+global.QReader.codes(text)+" requested="+face+" font="+l.fontFace+" actual="+l.lineLayer.font.face+" body="+global.kag.fore.messages[0].lineLayer.font.face);
};
class QSourceButton extends Layer {
 var spec,callback,pressed=false;
 function QSourceButton(o,fn) {
  super.Layer(global.kag,global.kag.fore.base);spec=o;callback=fn;
  global.QReader.place(this,o,o.parts[0]);visible=false;absolute=2300000+o.priority;hitType=global.htMask;
 }
 function onMouseEnter(){if(spec.sounds!==void && spec.sounds["0"]!==void)global.SysButtons.se(spec.sounds["0"]);}
 function onMouseDown(x,y,b,shift) {if(b==global.mbLeft){pressed=true;if(spec.selected.count)global.QReader.place(this,spec,spec.selected[0]);}}
 function onMouseUp(x,y,b,shift) {if(b==global.mbLeft && pressed){pressed=false;var hit=x>=0 && y>=0 && x<width && y<height;global.QReader.place(this,spec,spec.parts[0]);if(hit){if(spec.sounds!==void && spec.sounds["1"]!==void)global.SysButtons.se(spec.sounds["1"]);callback(spec);}}}
}
global.QReader.place=function(l,o,p) {
 l.loadImages(p.storage);l.setSize(l.imageWidth,l.imageHeight);
 l.setPos(int(o.x+p.offset[0]-l.imageWidth*p.anchor[0]/100.0),int(o.y+p.offset[1]-l.imageHeight*p.anchor[1]/100.0));l.opacity=p.opacity;
};
global.QReader.makeArt=function(o,z) {
 var result=[];
 for(var i=0;i<o.parts.count;i++) {var l=new global.Layer(global.kag,global.kag.fore.base);global.QReader.place(l,o,o.parts[i]);l.absolute=z+o.priority+i;l.visible=false;l.sourcePart=o.parts[i];result.push(l);if(o.parts[i].enter!==void)global.QReader.startUI(l,o.parts[i]);}
 return result;
};
global.QReader.uiMotions=[];
global.QReader.startUI=function(l,p,leave=false) {
 if(!(+global.QReader.setting("SysEffectSpeed")))return;
 var raw=new global.Layer(global.kag,global.kag.fore.base);raw.visible=false;raw.loadImages(p.storage);
 var r=%[layer:l,raw:raw,part:p,start:global.System.getTickCount(),leave:leave];global.QReader.uiMotions.push(r);global.QReader.drawUI(r,r.start);
};
global.QReader.drawUI=function(r,now) {
 var p=r.part,e=r.leave?p.leave:p.enter,t=global.Math.max(0,global.Math.min(1,(now-r.start)/e.time));
 var power=1+1.4*e.strength/100.0,g=e.mode==3?1-global.Math.pow(1-t,power):(e.mode==4?global.Math.pow(t,power):t);
 var end=r.leave?e.end_scale:[100,100];
 var sx=(e.scale[0]+(end[0]-e.scale[0])*g)/100,sy=(e.scale[1]+(end[1]-e.scale[1])*g)/100;
 var l=r.layer,w=l.imageWidth,h=l.imageHeight;l.face=global.dfAlpha;l.fillRect(0,0,w,h,0);
 l.affineCopy(r.raw,0,0,w,h,true,sx,0,0,sy,w*p.anchor[0]/100.0*(1-sx),h*p.anchor[1]/100.0*(1-sy),global.stLinear);
 l.opacity=e.opacity+((r.leave?e.end_opacity:p.opacity)-e.opacity)*t;
};
global.QReader.tickUI=function(now) {
 var keep=[];
 for(var i=0;i<global.QReader.uiMotions.count;i++) {var r=global.QReader.uiMotions[i];global.QReader.drawUI(r,now);if(now-r.start>=(r.leave?r.part.leave.time:r.part.enter.time))invalidate r.raw;else keep.push(r);}
 global.QReader.uiMotions=keep;
 if(global.QReader.modal=="log" && global.QReader.logThumb!==void)global.QReader.drawLogScroll(now);
};
global.QReader.logBuild=function() {
 if(global.QReader.logLayers.count)return;
 global.QReader.logArrows=[];global.QReader.logMotion=%[from:0,to:0,start:0,time:0,max:-1];
 for(var i=0;i<global.QReaderData.log.count;i++) {
  var o=global.QReaderData.log[i];
  if(o.name.indexOf("Message[")==0) {
   var n=int(o.name.substr(8)),l=global.QReader.textLayer(o.x,o.y,920,240);global.QReader.logRows[n]=l;global.QReader.logLayers.push(l);
  } else if(o.name=="ScrollBar") {
   var spec=%[];(global.Dictionary.assign incontextof spec)(o);spec.parts=o.bar_parts;
   var art=global.QReader.makeArt(spec,2300000);global.QReader.logTrack=art[0];for(var j=0;j<art.count;j++)global.QReader.logLayers.push(art[j]);
   var art=global.QReader.makeArt(o,2300000);for(var j=0;j<art.count;j++)global.QReader.logLayers.push(art[j]);
   global.QReader.logThumb=art[0];global.QReader.logScrollSpec=o;
   // Native TImageScrollBar draws its thumb at track priority +10.
   global.QReader.logThumb.absolute=2300000+o.priority+10;
   var hit=new global.QLogScroll(o);global.QReader.logScroll=hit;global.QReader.logLayers.push(hit);
  } else if(o.name.indexOf("VoiceButton[")==0) {
   var l=new global.QSourceButton(o,function(s){var n=int(s.name.substr(12));var index=global.QReader.history.count-1-global.QReader.logPos-n;if(index>=0){var e=global.QReader.history[index];if(e.voice!=""){global.QReader.playVoice(e.voice);global.QReader.logPlayedVoice=true;}}});
   var n=int(o.name.substr(12));global.QReader.logVoices[n]=l;global.QReader.logLayers.push(l);
  } else if(o.action!="") {
   var l=new global.QSourceButton(o,function(s){
    if(s.action=="Cancel")global.QReader.logClose();
    else if(s.action=="UpDown")global.QReader.logMove(+s.argument);
    else if(s.action=="Quit")global.QReader.confirm("要退出游戏吗？",function(){if(typeof global.QTitle!="undefined")global.QTitle.sequence("quit");else global.System.exit();});
    else if(s.action=="Reset")global.QReader.confirm("返回标题画面吗？",function(){global.QReader.returnTitle();});
   });if(o.action=="UpDown")global.QReader.logArrows.push(l);global.QReader.logLayers.push(l);
  } else {var art=global.QReader.makeArt(o,2300000);for(var j=0;j<art.count;j++)global.QReader.logLayers.push(art[j]);}
 }
};
global.QReader.logMaximum=function(){return global.Math.max(0,global.QReader.history.count-global.QReaderData.log_display_count);};
class QLogSwipe extends Layer {
 var drag=false,startX=0,startY=0,startPos=0,moved=false;
 function QLogSwipe() {
  super.Layer(global.kag,global.kag.fore.base);var r=global.QReaderData.log_touch;
  setImageSize(r.width,r.height);setSize(r.width,r.height);setPos(r.x,r.y);
  type=global.ltAlpha;face=global.dfAlpha;fillRect(0,0,width,height,0);
  absolute=2300150;hitType=global.htMask;hitThreshold=0;visible=false;
 }
 function update(x,y) {
  if(!drag)return;var dx=x-startX,dy=y-startY,r=global.QReaderData.log_touch;
  if(!moved && global.Math.abs(dy)>=r.slop && global.Math.abs(dy)>=global.Math.abs(dx))moved=true;
  if(!moved)return;
  var rows=int(global.Math.abs(dy)/r.row_step+0.5);if(dy<0)rows=-rows;
  var value=global.Math.max(0,global.Math.min(global.QReader.logMaximum(),startPos+rows));
  if(value!=global.QReader.logPos){global.QReader.logPos=value;global.QReader.logRefresh();}
 }
 function onMouseDown(x,y,b,s){if(b==global.mbLeft){drag=true;moved=false;startX=x;startY=y;startPos=global.QReader.logPos;}}
 function onMouseMove(x,y,b,s){update(x,y);}
 function onMouseUp(x,y,b,s){if(b==global.mbLeft && drag){update(x,y);drag=false;global.QReader.trace("log_swipe","moved="+int(moved)+" position="+global.QReader.logPos);}}
 function onMouseWheel(s,delta,x,y){global.QReader.logWheel(delta);}
}
global.QReader.scrollPart=function(l,o,p) {
 global.QReader.place(l,o,p);
 if(p.mulcolor!==void) {
  var m=p.mulcolor,a=p.addcolor;
  l.adjustGamma(1,(a>>16)&255,((a>>16)&255)+((m>>16)&255),1,(a>>8)&255,((a>>8)&255)+((m>>8)&255),1,a&255,(a&255)+(m&255));
 }
 l.hitType=global.htMask;l.hitThreshold=256;
};
global.QReader.drawLogScroll=function(now) {
 var o=global.QReader.logScrollSpec,m=global.QReader.logMotion,max=global.QReader.logMaximum();
 var locked=max==0,state=locked?"locked":global.QReader.logScroll.drag?"pressed":"normal";
 if(global.QReader.logThumbState!=state) {
  global.QReader.scrollPart(global.QReader.logThumb,o,o.thumb_states[state][0]);global.QReader.logThumbState=state;
 }
 if(global.QReader.logLocked!==locked) {
  global.QReader.logLocked=locked;global.QReader.logScroll.enabled=!locked;
  global.QReader.scrollPart(global.QReader.logTrack,o,(locked?o.bar_locked:o.bar_parts)[0]);
  for(var i=0;i<global.QReader.logArrows.count;i++) {
   var l=global.QReader.logArrows[i];l.enabled=!locked;
   global.QReader.scrollPart(l,l.spec,(locked?l.spec.locked_parts:l.spec.parts)[0]);l.hitThreshold=16;
  }
 }
 var t=m.time<=0?1:global.Math.max(0,global.Math.min(1,(now-m.start)/m.time));
 var value=m.from+(m.to-m.from)*(1-global.Math.pow(1-t,global.QReaderData.log_scroll_easing_power));
 var travel=o.extent[1]-o.thumb_extent[1],p=o.thumb_states[state][0];
 var x=o.x+int((o.extent[0]-o.thumb_extent[0])/2),y=o.y+(max?int(travel*value/max+0.5):0);
 global.QReader.logThumb.setPos(x+p.offset[0]-int(p.size[0]*p.anchor[0]/100),y+p.offset[1]-int(p.size[1]*p.anchor[1]/100));
 global.QReader.logThumbTop=y-o.y;
};
global.QReader.updateLogScroll=function(snap=false) {
 var m=global.QReader.logMotion,max=global.QReader.logMaximum(),value=max-global.QReader.logPos,now=global.System.getTickCount();
 if(snap || max==0 || m.max!=max) {m.from=value;m.to=value;m.time=0;}
 else if(m.to!=value) {m.from=m.to;m.to=value;m.start=now;m.time=global.QReader.logScrollSpec.value_time;}
 m.max=max;global.QReader.drawLogScroll(now);
};
class QLogScroll extends Layer {
 var spec,drag=false,offset=0;
 function QLogScroll(o) {super.Layer(global.kag,global.kag.fore.base);spec=o;setImageSize(o.extent[0],o.extent[1]);setSize(o.extent[0],o.extent[1]);setPos(o.x,o.y);face=global.dfAlpha;fillRect(0,0,width,height,0);absolute=2300500;hitType=global.htMask;hitThreshold=0;visible=false;}
 function update(y){
  var max=global.QReader.logMaximum();if(max==0)return;
  var half=int(spec.thumb_extent[1]/2),travel=height-spec.thumb_extent[1];
  var value=int(global.Math.max(0,global.Math.min(1,(y-offset-half)/travel))*max+0.5);
  global.QReader.logPos=max-value;global.QReader.logRefresh();
 }
 function onMouseDown(x,y,b,s){if(b==global.mbLeft && enabled){
  var top=global.QReader.logThumbTop,cx=int((width-spec.thumb_extent[0])/2);
  offset=(x>=cx && x<cx+spec.thumb_extent[0] && y>=top && y<top+spec.thumb_extent[1])?y-top-int(spec.thumb_extent[1]/2):0;
  drag=true;update(y);
 }}
 function onMouseMove(x,y,b,s){if(drag)update(y);}
 function onMouseUp(x,y,b,s){if(b==global.mbLeft && drag){update(y);drag=false;global.QReader.drawLogScroll(global.System.getTickCount());}}
 function onMouseWheel(s,delta,x,y){global.QReader.logWheel(delta);}
}

global.QReader.logRefresh=function(snap=false) {
 for(var i=0;i<global.QReader.logLayers.count;i++)global.QReader.logLayers[i].visible=(global.QReader.modal=="log");
 if(global.QReader.logSwipe!==void)global.QReader.logSwipe.visible=(global.QReader.modal=="log" && typeof global.TsukiTouchInput!="undefined" && global.TsukiTouchInput);
 for(var i=0;i<4;i++) {
  var index=global.QReader.history.count-1-global.QReader.logPos-i,l=global.QReader.logRows[i],button=global.QReader.logVoices[i];
  if(index<0){l.visible=false;button.visible=false;continue;}
  var e=global.QReader.history[index];global.QReader.writeText(l,e.name,e.text);l.visible=(global.QReader.modal=="log");
  button.visible=l.visible && e.voice!="";
  if(button.visible) {
   var file=e.voice.split("/");file=file[file.count-1].toLowerCase();var bank=12;
   for(var pi=0;pi<global.QReaderData.log_voice_keys.count;pi++) {var prefix=global.QReaderData.log_voice_keys[pi];if(file.indexOf(prefix.toLowerCase())==0){bank=+global.QReaderData.log_voice_index[prefix];break;}}
   button.spec.parts=global.QReaderData.log_voice_icons[bank];button.spec.selected=global.QReaderData.log_voice_selected[bank];
   global.QReader.place(button,button.spec,button.spec.parts[0]);
  }
 }
 global.QReader.updateLogScroll(snap);
};
global.QReader.logMove=function(delta) {
 var max=global.Math.max(0,global.QReader.history.count-4);global.QReader.logPos=global.Math.max(0,global.Math.min(max,global.QReader.logPos-delta));global.QReader.logRefresh();
};
global.QReader.logWheel=function(delta) {
 if(global.QReader.logMaximum()==0 || delta==0)return;
 if(delta<0 && global.QReader.logPos==0){global.QReader.logClose();return;}
 global.QReader.logMove(delta>0?-1:1);
};
global.QReader.logOpen=function() {
 if(global.QReader.modal!="" && global.QReader.modal!="scene" && global.QReader.modal!="choice")return;
 global.QReader.logPrevious=global.QReader.modal;
 global.QReader.logBuild();global.QReader.modal="log";global.QReader.logPos=0;
 if(global.QReader.logSwipe===void){global.QReader.logSwipe=new global.QLogSwipe();global.QReader.logLayers.push(global.QReader.logSwipe);}
 global.QReader.logSwipe.drag=false;
 global.QReader.logPlayedVoice=false;
 global.QReader.logSaved=[];
 for(var i=0;i<global.kag.fore.messages.count;i++){var l=global.kag.fore.messages[i];global.QReader.logSaved.push([l,l.visible]);l.visible=false;}
 global.QReader.frame.visible=false;
 global.QReader.nameLayer.visible=false;
 if(typeof global.QFaces!="undefined")global.QFaces.layer.visible=false;
 global.QReader.logScroll.drag=false;global.SysButtons.setVisible(false);global.QReader.logRefresh(true);
 global.QReader.capture("log");
};
global.QReader.logClose=function() {
 if(global.QReader.logSwipe!==void)global.QReader.logSwipe.drag=false;
 if(global.QReader.logScroll!==void)global.QReader.logScroll.drag=false;
 global.QReader.inputUntil=global.System.getTickCount()+200;
 if(global.QReader.logPlayedVoice)global.kag.se[0].fade(%[time:250,volume:0]);
 global.QReader.modal=global.QReader.logPrevious===void?"":global.QReader.logPrevious;global.QReader.logRefresh();
 for(var i=0;i<global.QReader.logSaved.count;i++)global.QReader.logSaved[i][0].visible=global.QReader.logSaved[i][1];
 global.SysButtons.setVisible(true);global.QReader.start=global.System.getTickCount();global.QReader.arm();
 if(global.QReader.frameMode=="full" && global.QReader.modal=="")global.QReader.setFrame("full");
 if(typeof global.QFaces!="undefined")global.QFaces.sync();
};
global.QReader.confirm=function(text,fn,cancel=void) {
 global.QReader.dialogClosing=false;
 global.QReader.dialogPrevious=global.QReader.modal;global.QReader.modal="dialog";global.QReader.dialogCallback=fn;global.QReader.dialogCancel=cancel;global.QReader.dialogText=text;
 global.QReader.dialogKind="yesno";global.QReader.drawDialog(text,global.QReaderData.dialog);
 if(typeof global.QTransitions!="undefined" && +global.QReader.setting("SysEffectSpeed"))global.QTransitions.lock(global.QTransitionData.flow.dialog.enter_wait);
 if(+global.QReader.setting("CursorAutoMove")) {global.QReader.dialogCursor=[global.kag.primaryLayer.cursorX,global.kag.primaryLayer.cursorY];for(var i=0;i<global.QReaderData.dialog.count;i++){var o=global.QReaderData.dialog[i];if(o.action=="yes")global.kag.primaryLayer.setCursorPos(o.x,o.y);}}
};
global.QReader.drawDialog=function(text,objects) {
 for(var i=0;i<objects.count;i++) {
  var o=objects[i];
  if(o.name=="DialogMessage") {var l=global.QReader.textLayer(o.x-400,o.y-25,800,50);l.absolute=2402020;global.QReader.writeText(l,"",text,24,"center");l.visible=true;global.QReader.dialogLayers.push(l);}
  else if(o.action!="") {
   var l=new global.QSourceButton(o,function(s){var yes=s.action=="yes",fn=yes?global.QReader.dialogCallback:global.QReader.dialogCancel;global.QReader.closeDialog(fn);});l.absolute=2400000+o.priority;l.visible=true;global.QReader.dialogLayers.push(l);
  } else {var art=global.QReader.makeArt(o,2400000);for(var j=0;j<art.count;j++){art[j].visible=true;global.QReader.dialogLayers.push(art[j]);}}
 }
};
global.QReader.notice=function(text,time) {
 global.QReader.dialogPrevious=global.QReader.modal;global.QReader.modal="dialog";global.QReader.dialogKind="message";global.QReader.dialogText=text;global.QReader.dialogCancel=void;
 global.QReader.drawDialog(text,global.QReaderData.dialog_message);
 if(typeof global.QReader.noticeTimer=="undefined")global.QReader.noticeTimer=new global.Timer(function(){global.QReader.closeDialog();},"");
 global.QReader.noticeTimer.interval=time+(+global.QReader.setting("SysEffectSpeed")>0?global.QReaderData.dialog_show_wait:0);global.QReader.noticeTimer.enabled=true;
};
global.QReader.finishDialog=function() {
 if(typeof global.QReader.dialogCloseTimer!="undefined")global.QReader.dialogCloseTimer.enabled=false;
 if(typeof global.QReader.noticeTimer!="undefined")global.QReader.noticeTimer.enabled=false;
 var keep=[];
 for(var i=0;i<global.QReader.uiMotions.count;i++) {var r=global.QReader.uiMotions[i];if(global.QReader.dialogLayers.find(r.layer)>=0)invalidate r.raw;else keep.push(r);}global.QReader.uiMotions=keep;
 for(var i=0;i<global.QReader.dialogLayers.count;i++)invalidate global.QReader.dialogLayers[i];global.QReader.dialogLayers=[];global.QReader.modal=global.QReader.dialogPrevious;
 if(global.QReader.dialogCursor!==void){global.kag.primaryLayer.setCursorPos(global.QReader.dialogCursor[0],global.QReader.dialogCursor[1]);global.QReader.dialogCursor=void;}
 global.QReader.dialogClosing=false;var fn=global.QReader.dialogCloseCallback;global.QReader.dialogCloseCallback=void;if(fn!==void)fn();
};
global.QReader.closeDialog=function(fn=void) {
 if(global.QReader.dialogClosing)return;
 global.QReader.dialogClosing=true;global.QReader.dialogCloseCallback=fn;
 if(typeof global.QReader.noticeTimer!="undefined")global.QReader.noticeTimer.enabled=false;
 if(!(+global.QReader.setting("SysEffectSpeed")) || typeof global.QTransitions=="undefined"){global.QReader.finishDialog();return;}
 var keep=[];for(var i=0;i<global.QReader.uiMotions.count;i++){var r=global.QReader.uiMotions[i];if(global.QReader.dialogLayers.find(r.layer)>=0)invalidate r.raw;else keep.push(r);}global.QReader.uiMotions=keep;
 for(var i=0;i<global.QReader.dialogLayers.count;i++){var l=global.QReader.dialogLayers[i];if(typeof l.sourcePart!="undefined" && l.sourcePart.leave!==void)global.QReader.startUI(l,l.sourcePart,true);else l.visible=false;}
 var time=global.QTransitionData.flow.dialog.leave_wait;global.QTransitions.lock(time);
 if(typeof global.QReader.dialogCloseTimer=="undefined")global.QReader.dialogCloseTimer=new global.Timer(global.QReader.finishDialog,"");
 global.QReader.dialogCloseTimer.interval=time;global.QReader.dialogCloseTimer.enabled=true;
};
global.QReader.cancelDialog=function() {if(global.QReader.dialogKind=="message")return;global.QReader.closeDialog(global.QReader.dialogCancel);};
global.QReader.returnTitle=function() {global.QReader.auto=false;global.QReader.modal="";global.QReader.logClose();global.CFG.close();global.QTitle.open();};
global.QReader.frame=new global.Layer(global.kag,global.kag.fore.base);global.QReader.frame.visible=false;global.QReader.frame.absolute=950000;global.QReader.frameMode="window";
global.QReader.frame.type=global.ltAlpha;global.QReader.frame.holdAlpha=false;
// This is only the original visual frame. Let input reach the KAG story layer;
// its default alpha hit test otherwise swallows clicks across the full screen.
global.QReader.frame.hitType=global.htMask;global.QReader.frame.hitThreshold=256;
global.QReader.nameLayer=global.QReader.textLayer(300,530,400,50);global.QReader.nameLayer.absolute=1000010;
global.QReader.setName=function(name){
 var s=global.QSceneData.window_frame.name;
 var l=global.QScenes.text(%[x:s.position[0],y:s.position[1],name:"NameText"],%[area:[0,0,s.size[0],s.size[1]],font_size:s.font_size,align:"left"],name==""?"":"【"+name+"】",global.QFaceData.name_font);
 invalidate global.QReader.nameLayer;global.QReader.nameLayer=l;l.absolute=1000010;
 l.visible=global.QReader.frameMode=="window" && global.QReader.sourceMessageShow;
};
global.QReader.setFrame=function(mode) {
 global.QReader.frameMode=mode;
 if(mode=="full") {
  var l=global.QReader.frame;l.loadImages("image/msgfull_native.png");l.setSize(1280,720);l.setPos(0,0);
  l.opacity=int(global.QSceneData.full_frame.track_alpha*(+global.QReader.setting("WindowAlpha"))/255.0);l.visible=true;
 } else {
  var l=global.QReader.frame;l.setImageSize(1280,720);l.setSize(1280,720);l.setPos(0,0);l.face=global.dfAlpha;l.fillRect(0,0,1280,720,0);l.opacity=255;
  var parts=global.QSceneData.window_frame.parts;
  if(typeof global.QReader.windowArt=="undefined"){global.QReader.windowArt=[];for(var i=0;i<parts.count;i++){var raw=new global.Layer(global.kag,global.kag.fore.base);raw.visible=false;raw.loadImages(parts[i].storage);global.QReader.windowArt.push(raw);}}
  for(var i=0;i<parts.count;i++){var p=parts[i],raw=global.QReader.windowArt[i],x=p.offset[0]-p.size[0]*p.anchor[0]/100,y=p.offset[1]-p.size[1]*p.anchor[1]/100;
   l.operateRect(x,y,raw,0,0,p.size[0],p.size[1],global.omAlpha,int(p.opacity*(p.track=="Back"?(+global.QReader.setting("WindowAlpha"))/255.0:1)));
  }
  l.visible=global.QReader.sourceMessageShow;
 }
 if(typeof global.QReader.nameLayer!="undefined")global.QReader.nameLayer.visible=mode=="window" && global.QReader.sourceMessageShow;
};
global.QReader.copyHistory=function(items) {var a=[];for(var i=0;i<items.count;i++){var e=%[];(global.Dictionary.assign incontextof e)(items[i]);a.push(e);}return a;};
global.QReader.onStore=function(flags,options) {flags.qlieReader=%[history:global.QReader.copyHistory(global.QReader.history),current:global.QReader.current,frameMode:global.QReader.frameMode,sourceMessageShow:global.QReader.sourceMessageShow];};
global.QReader.onRestore=function(flags,clear,options) {
 global.QReader.history=flags.qlieReader===void?[]:global.QReader.copyHistory(flags.qlieReader.history);
 global.QReader.current=flags.qlieReader===void?void:flags.qlieReader.current;global.QReader.start=global.System.getTickCount();global.QReader.armed=false;
 global.QReader.sourceMessageShow=flags.qlieReader===void?false:(flags.qlieReader.sourceMessageShow===void?global.QReader.current!==void:flags.qlieReader.sourceMessageShow);
 global.QReader.auto=false;global.QReader.updateAutoButton();
 if(global.kag.autoMode)global.kag.cancelAutoMode();global.QReader.stopVoice("restore");
 if(flags.qlieReader!==void)global.QReader.setFrame(flags.qlieReader.frameMode);
 global.QReader.setName(global.QReader.current===void?"":global.QReader.current.name);
};
global.kag.addPlugin(global.QReader);
global.kag.leftClickHook.push(function(){
 global.QReader.trace("story_click","unit="+(global.QReader.current===void?"none":global.QReader.current.key)+" modal="+global.QReader.modal+" auto="+int(global.QReader.auto));
 if(global.System.getTickCount()<global.QReader.inputUntil)return true;
 if(global.QReader.modal!="")return true;
 if(typeof global.CFG!="undefined" && global.CFG.isOpen)return false;
 if((+global.QReader.setting("InterfaceHide")) && global.kag.primaryLayer.cursorY>global.QReaderData.interface_hide.threshold_y && global.QReader.toolbarOffset(global.System.getTickCount())>1) {global.QReader.setToolbar(false,global.System.getTickCount());return true;}
 if(global.QReader.auto && !global.SysButtons.hit(global.kag.primaryLayer.cursorX,global.kag.primaryLayer.cursorY)) {global.QReader.auto=false;global.QReader.updateAutoButton();return true;}
 return false;
});
global.QReader.cancelMenu=function() {
 if(typeof global.QTransitions!="undefined" && global.QTransitions.locked())return true;
 if(global.QReader.modal=="dialog"){global.QReader.cancelDialog();return true;}
 if(global.QReader.modal=="view"){global.QSystem.viewClose();return true;}
 if(global.QReader.modal=="log"){global.QReader.logClose();return true;}
 if(global.QReader.modal=="scene"){global.QScenes.choose(false);return true;}
 if(global.QReader.modal!="")return true;
 if(typeof global.CFG!="undefined" && global.CFG.isOpen){global.CFG.close();return true;}
 if(typeof global.SL!="undefined" && global.SL.isOpen){global.SL.onButton("cancel",0);return true;}
 return false;
};
global.kag.rightClickHook.push(function(){return global.QReader.cancelMenu();});
global.kag.keyDownHook.push(function(key,shift){return key==27?global.QReader.cancelMenu():false;});
global.QReader.nativeMouseWheel=global.kag.onMouseWheel;
global.kag.onMouseWheel=function(shift,delta,x,y) {
 if(global.QReader.modal=="log"){global.QReader.logWheel(delta);return;}
 return (global.QReader.nativeMouseWheel incontextof global.kag)(shift,delta,x,y);
};
if(typeof global.kag.showHistoryMenuItem!="undefined")global.kag.showHistoryMenuItem.command=function(sender){global.QReader.logOpen();};
if(typeof global.kag.autoModeMenuItem!="undefined")global.kag.autoModeMenuItem.command=function(sender){global.QReader.toggleAuto();};
if(typeof global.QPerf!="undefined")global.QPerf.mark("reader_loaded");
[endscript]
[call storage="system/qlie_save_state.ks"]
[return]
