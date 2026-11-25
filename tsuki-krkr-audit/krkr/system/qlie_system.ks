; Original auxiliary SysButton callbacks: Voice / View / Suspend / SceneTop / Reset.
[iscript]
global.QSystem=%[view:void,suspendFile:"SystemSuspend.svd",failed:false];

global.QSystem.dispatch=function(callback){
 var name=(""+callback).replace(/^@+!?/,"");
 if(name=="Avg_OnSysButton_Voice")return global.QSystem.replayVoice();
 if(name=="View")return global.QSystem.viewOpen();
 if(name=="SystemSuspend")return global.QSystem.suspendAsk();
 if(name=="SceneTop")return global.QSystem.sceneTopAsk();
 if(name=="Reset")return global.QSystem.resetAsk();
 global.Debug.message("QLIE_SYS unknown callback: "+callback);
};

// Avg_OnSysButton_Voice: original Log index 0, i.e. the current reading entry.
// A missing voice is not replaced by a cached previous clip and must not
// touch QReader.voice, Auto wait, history or the reading position.
global.QSystem.replayVoice=function(){
 var h=global.QReader.history;if(h.count==0)return;
 var e=h[h.count-1];if(e.voice===void || e.voice=="")return;
 global.QReader.playVoice(e.voice);
 global.QReader.trace("sys_voice","storage="+e.voice);
};

global.QSystem.sceneFile=function(){
 var dir=global.kag.saveDataLocation;
 var names=["SceneSaveData.svd","SelectSaveData.svd"];
 for(var i=0;i<names.count;i++){var f=dir+"/"+names[i];if(global.Storages.isExistentStorage(f))return f;}
 return "";
};

global.QSystem.sceneCheckpoint=function(file){
 if(global.QReader.modal!="" || (typeof global.QScenes!="undefined" && global.QScenes.active) || global.kag.skipMode)return;
 try{
  global.QSave.storeKind="scene";
  global.kag.storeFlags();
  var fn=global.kag.saveDataLocation+"/SceneSaveData.svd";
  if(!global.kag.saveBookMarkToFile(fn,true))global.Debug.message("QLIE_SYS scene_top_save_failed "+file);
  else global.Debug.message("QLIE_SYS scene_top_saved "+file);
  global.QSave.storeKind="read";
 }catch(e){global.QSave.storeKind="read";global.Debug.message("QLIE_SYS scene_top_save_error "+e);}
};

global.QSystem.sceneTopAsk=function(){
 var fn=global.QSystem.sceneFile();
 if(fn==""){global.QReader.notice("没有找到文件。",1000);return;}
 global.QSystem.scenePath=fn;
 global.Debug.message("QLIE_SYS scene_top_ask "+fn);
 global.QReader.confirm("返回章节开头吗？",function(){
  try{
   var path=global.QSystem.scenePath;
   global.Debug.message("QLIE_SYS scene_top_load "+path);
   if(typeof global.QTransitions!="undefined")global.QTransitions.prepareLoad();
   global.QReader.modal="";
   if(!global.kag.loadBookMarkFromFile(path,true)){
    if(typeof global.QTransitions!="undefined")global.QTransitions.stop();
    global.QReader.inputUntil=0;global.QReader.notice("读取失败。",1000);
   }
  }catch(e){if(typeof global.QTransitions!="undefined")global.QTransitions.stop();global.QReader.inputUntil=0;global.QReader.notice("读取失败。",1000);global.Debug.message("QLIE_SYS scene_top_load_error "+e);}
 });
};

global.QSystem.suspendAsk=function(){
 global.QReader.confirm("保持游戏状态结束吗？",function(){global.QSystem.suspendNow();});
};

global.QSystem.suspendNow=function(){
 try{
  global.QSave.storeKind="read";
  global.kag.storeFlags();
  var fn=global.kag.saveDataLocation+"/"+global.QSystem.suspendFile;
  if(!global.kag.saveBookMarkToFile(fn,true)){global.QReader.notice("保存失败，不能退出。",1200);return;}
  global.sf.tsukiSuspendFlag=1;global.kag.saveSystemVariables();
  global.Debug.message("QLIE_SYS suspend_saved "+fn);
 }catch(e){global.QReader.notice("保存失败，不能退出。",1200);global.Debug.message("QLIE_SYS suspend_error "+e);return;}
 // Original OnQuit fades the sound and the screen, then exits.
 if(typeof global.QTitle!="undefined" && global.QTitle.sequence!==void){global.QTitle.sequence("quit");return;}
 global.System.exit();
};

global.QSystem.resumePending=function(){
 return (+global.sf.tsukiSuspendFlag)==1 && global.Storages.isExistentStorage(global.kag.saveDataLocation+"/"+global.QSystem.suspendFile);
};

// Do not load synchronously inside the startup tag handler: the original
// handler has not returned yet. Stop the startup script, then run the load
// from an idle timer after that handler is gone.
global.QSystem.resumeArrange=function(){
 global.QSystem.resumeArrangeNow=global.System.getTickCount();
 global.QSystem.resumeTimer=new global.Timer(function(){
  global.QSystem.resumeTimer.enabled=false;
  global.QSystem.resumeNow();
 },"");
 global.QSystem.resumeTimer.interval=1;global.QSystem.resumeTimer.enabled=true;
};

global.QSystem.resumeNow=function(){
 var fn=global.kag.saveDataLocation+"/"+global.QSystem.suspendFile;
 if((+global.sf.tsukiSuspendFlag)!=1 || !global.Storages.isExistentStorage(fn))return false;
 try{
  // Consume the persistent flag before loading; the interrupt file stays
  // for diagnosis and is never the resume switch by itself.
  global.sf.tsukiSuspendFlag=0;global.kag.saveSystemVariables();
  global.QReader.modal="";global.SysButtons.setVisible(true);
  var ok=global.kag.loadBookMarkFromFile(fn,true);
  if(ok)global.Debug.message("QLIE_SYS suspend_resumed");
  else{global.Debug.message("QLIE_SYS suspend_resume_failed");if(typeof global.QTitle!="undefined")global.QTitle.open(false);}
  return ok;
 }catch(e){global.Debug.message("QLIE_SYS suspend_resume_error "+e);if(typeof global.QTitle!="undefined")global.QTitle.open(false);return false;}
};

global.QSystem.resetAsk=function(){
 var q=global.QTitleData===void?"返回标题吗？":global.QTitleData.reset_question;
 global.QReader.confirm(q,function(){global.QTitle.sequence("reset");});
};

// View/main.s semantics: capture the full game image, hide the interface,
// tap/click toggles 2x zoom, drag pans, back restores the same reading wait.
class QViewLayer extends Layer
{
 var system;
 function QViewLayer(sys){super.Layer(global.kag,global.kag.fore.base);system=sys;setImageSize(1280,720);setSize(1280,720);setPos(0,0);face=global.dfAlpha;hitType=global.htMask;hitThreshold=0;fillRect(0,0,1280,720,0);}
 function onMouseDown(x,y,b,s){if(b==global.mbLeft){system.drag=true;system.moved=0;system.lastX=x;system.lastY=y;}}
 function onMouseMove(x,y,s){if(!system.drag)return;var dx=x-system.lastX,dy=y-system.lastY;system.moved+=global.Math.abs(dx)+global.Math.abs(dy);system.lastX=x;system.lastY=y;if(system.moved>4)system.viewPan(dx,dy);}
 function onMouseUp(x,y,b,s){if(b!=global.mbLeft)return;system.drag=false;if(system.moved<=4)system.viewToggle();}
}
class QViewButton extends Layer
{
 var action;
 function QViewButton(storage,x,y,fn){super.Layer(global.kag,global.kag.fore.base);action=fn;loadImages(storage);setSize(imageWidth,imageHeight);setPos(x,y);face=global.dfAlpha;hitType=global.htMask;hitThreshold=0;visible=true;}
 function onMouseUp(x,y,b,s){if(b==global.mbLeft && x>=0 && y>=0 && x<width && y<height)action();}
}
global.QViewLayer = QViewLayer;
global.QViewButton = QViewButton;
global.QSystem.viewButton=function(storage,x,y,fn){
 var l=new global.QViewButton(storage,x,y,fn);l.absolute=2100010+global.QSystem.view.buttons.count;global.QSystem.view.buttons.push(l);return l;
};
global.QSystem.viewOpen=function(){
 if(global.QReader.modal!="" || (typeof global.QTransitions!="undefined" && global.QTransitions.locked()))return;
 var snap=typeof global.QTransitions!="undefined"?global.QTransitions.snapshot():global.QFx.snapshot();
 var l=new global.QViewLayer(global.QSystem);l.visible=true;l.absolute=2100000;
 global.QSystem.view=%[layer:l,raw:snap,zoom:1,ox:0,oy:0,drag:false,moved:0,lastX:0,lastY:0,buttons:[]];
 global.QReader.modal="view";global.SysButtons.setVisible(false);
 if(typeof global.SysButtons.refreshAux!="undefined")global.SysButtons.refreshAux(global.System.getTickCount(),global.QReader.toolbarOffset(global.System.getTickCount()));
 global.QSystem.viewDraw();
 var z=global.Storages.isExistentStorage("image/view_zoom.png")?"image/view_zoom.png":"";
 var b=global.Storages.isExistentStorage("image/view_back.png")?"image/view_back.png":"";
 if(z!="")global.QSystem.viewButton(z,1080,650,function(){global.QSystem.viewToggle();});
 if(b!="")global.QSystem.viewButton(b,1160,650,function(){global.QSystem.viewClose();});
 global.QReader.trace("view_open");
};
global.QSystem.viewDraw=function(){
 var v=global.QSystem.view;if(v===void)return;
 var l=v.layer;l.face=global.dfAlpha;l.holdAlpha=false;l.fillRect(0,0,1280,720,0);
 l.affineCopy(v.raw,0,0,1280,720,true,v.zoom,0,0,v.zoom,v.ox,v.oy,global.stLinear);
};
global.QSystem.viewClamp=function(){
 var v=global.QSystem.view,z=v.zoom;
 v.ox=global.Math.max(1280-1280*z,global.Math.min(0,v.ox));
 v.oy=global.Math.max(720-720*z,global.Math.min(0,v.oy));
};
global.QSystem.viewToggle=function(){var v=global.QSystem.view;if(v===void)return;v.zoom=v.zoom==1?2:1;v.ox=640-640*v.zoom;v.oy=360-360*v.zoom;global.QSystem.viewClamp();global.QSystem.viewDraw();};
global.QSystem.viewPan=function(dx,dy){var v=global.QSystem.view;if(v===void)return;v.ox+=dx;v.oy+=dy;global.QSystem.viewClamp();global.QSystem.viewDraw();};
global.QSystem.viewClose=function(){
 var v=global.QSystem.view;if(v===void)return;
 invalidate v.layer;invalidate v.raw;for(var i=0;i<v.buttons.count;i++)invalidate v.buttons[i];
 global.QSystem.view=void;global.QReader.modal="";
 global.SysButtons.setVisible(true);
 if(typeof global.SysButtons.refreshAux!="undefined")global.SysButtons.refreshAux(global.System.getTickCount(),global.QReader.toolbarOffset(global.System.getTickCount()));
 global.QReader.updateAutoButton();
 global.QReader.inputUntil=global.System.getTickCount();
 global.QReader.trace("view_close");
};
global.QReader.cancelView=function(){if(global.QSystem.view!==void){global.QSystem.viewClose();return true;}return false;};
if(typeof global.QPerf!="undefined")global.QPerf.mark("system_loaded");
[endscript]
[return]