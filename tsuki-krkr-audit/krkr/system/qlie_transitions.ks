; Original eff fdi capture planes and ABLayer18 numeric interpolation.
[iscript]
Scripts.execStorage("system/qlie_transition_data.tjs");
global.QTransitions=%[old:void,newer:void,canvas:void,sink:void,animation:void,started:0,time:0,until:0,pending:void,sceneOld:void,last:%[],planes:[]];
class QTransitionSink extends Layer {
 function QTransitionSink(){super.Layer(global.kag,global.kag.fore.base);setImageSize(1280,720);setSize(1280,720);face=global.dfAlpha;fillRect(0,0,1280,720,0);hitType=global.htMask;hitThreshold=0;absolute=9000000;visible=true;}
 function onMouseDown(x,y,b,s){} function onMouseUp(x,y,b,s){}
}
global.QTransitions.locked=function(){return global.System.getTickCount()<global.QTransitions.until;};
global.QTransitions.snapshot=function(){
 var l=new global.Layer(global.kag,global.kag.fore.base);l.visible=false;l.setImageSize(1280,720);l.setSize(1280,720);l.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);
 // Original $$$GameThreadImageZ BMP captures the opaque display. KAG's
 // Complete() may retain meaningless mask bytes even on an opaque base.
 l.face=global.dfMask;l.fillRect(0,0,1280,720,255);l.face=global.dfAlpha;l.hitThreshold=256;return l;
};
global.QTransitions.stop=function(keepLock=false){
 var q=global.QTransitions;
 if(q.old!==void)invalidate q.old;if(q.newer!==void)invalidate q.newer;if(q.canvas!==void)invalidate q.canvas;if(!keepLock && q.sink!==void)invalidate q.sink;
 for(var i=0;i<q.planes.count;i++)if(q.planes[i]!==void){invalidate q.planes[i].tile;invalidate q.planes[i].plane;}q.planes=[];
 q.old=void;q.newer=void;q.canvas=void;q.animation=void;q.time=0;if(!keepLock){q.sink=void;q.until=0;}
};
global.QTransitions.before=function(){var l=global.QTransitions.snapshot();global.QTransitions.stop();return l;};
global.QTransitions.scalar=function(track,time,field,mode,strength){
 var i=0;while(i+1<track.frames.count && track.frames[i+1][0]<=time)i++;
 var a=track.frames[i],b=i+1<track.frames.count?track.frames[i+1]:a;
 if(a[field]>=0x10000000 || b[field]>=0x10000000)throw "Transition value bank not implemented";
 if(a[0]==b[0] || a[field]==b[field] || a[mode]==0)return a[field];
 var t=(time-a[0])/(b[0]-a[0]),p=1+1.4*a[strength]/100.0;
 if(a[mode]==3)t=1-global.Math.pow(1-t,p);
 else if(a[mode]==4)t=global.Math.pow(t,p);
 else if(a[mode]!=1)throw "Transition interpolation not implemented";
 return a[field]+(b[field]-a[field])*t;
};
global.QTransitions.draw=function(now){
 var q=global.QTransitions;if(q.canvas===void)return;
 var elapsed=global.Math.max(0,global.Math.min(q.time,now-q.started)),l=q.canvas;
 l.face=global.dfAlpha;l.fillRect(0,0,1280,720,0);
 if(q.animation===void){l.copyRect(0,0,q.old,0,0,1280,720);l.opacity=int(255*(1-elapsed/q.time));return;}
 var a=q.animation,t=elapsed*a.depth/q.time,m=a.motions[0];
 for(var i=0;i<m.layers.count;i++){
  var track=m.layers[i],n=0;while(n+1<track.frames.count && track.frames[n+1][0]<=t)n++;
  var k=track.frames[n];if(!track.enabled || track.channel!=0 || k[1]!=4)continue;
  var src=k[9]==0?q.old:q.newer;if(src===void)throw "Original capture plane unavailable";
  var cw=k[22]>0?k[22]:src.imageWidth,ch=k[23]>0?k[23]:src.imageHeight;
  var x=global.QTransitions.scalar(track,t,33,31,32),y=global.QTransitions.scalar(track,t,34,31,32);
  var sx=global.QTransitions.scalar(track,t,36,31,32)/100,sy=global.QTransitions.scalar(track,t,37,31,32)/100;
  var alpha=global.QTransitions.scalar(track,t,49,45,46);
  var cache=q.planes[i],signature=""+k[9]+","+k[20]+","+k[21]+","+cw+","+ch;
  if(cache===void || cache.signature!=signature){
   if(cache!==void){invalidate cache.tile;invalidate cache.plane;}
   var tile=new global.Layer(global.kag,global.kag.fore.base);tile.visible=false;tile.setImageSize(cw,ch);tile.setSize(cw,ch);tile.face=global.dfAlpha;tile.copyRect(0,0,src,k[20],k[21],cw,ch);
   var plane=new global.Layer(global.kag,global.kag.fore.base);plane.visible=false;plane.setImageSize(1280,720);plane.face=global.dfAlpha;
   q.planes[i]=%[tile:tile,plane:plane,signature:signature];cache=q.planes[i];
  }
  var tile=cache.tile,plane=cache.plane;plane.fillRect(0,0,1280,720,0);
  plane.affineCopy(tile,0,0,cw,ch,true,sx,0,0,sy,x-cw*k[28]/100.0*sx,y-ch*k[29]/100.0*sy,global.stLinear);
  l.operateRect(0,0,plane,0,0,1280,720,global.omAlpha,int(alpha));
 }
};
global.QTransitions.lock=function(time){var q=global.QTransitions;if(time<=0)return;q.until=global.System.getTickCount()+time;if(q.sink!==void)invalidate q.sink;q.sink=new global.QTransitionSink();q.timer.enabled=true;};
global.QTransitions.tick=function(){
 var q=global.QTransitions,now=global.System.getTickCount();
 if(q.sink!==void && now>=q.until){invalidate q.sink;q.sink=void;}
 if(q.time>0){if(now-q.started>=q.time)global.QTransitions.stop(true);else global.QTransitions.draw(now);}
 q.timer.enabled=q.time>0 || q.sink!==void;
};
global.QTransitions.play=function(name,time,old,animation=void,lock=0,setting="SysEffectSpeed",priority=4000000){
 var q=global.QTransitions;global.QTransitions.stop();
 if(time<=0 || (setting!="" && !(+global.QReader.setting(setting)))){if(old!==void)invalidate old;return;}
 old.face=global.dfMask;old.fillRect(0,0,1280,720,255);old.face=global.dfAlpha;
 q.old=old;q.animation=animation;q.time=time;q.started=global.System.getTickCount();q.until=q.started+lock;
 if(animation!==void && animation.memo.indexOf("*CaptureFadein=1")>=0)q.newer=global.QTransitions.snapshot();
 var l=new global.Layer(global.kag,global.kag.fore.base);l.visible=false;l.setImageSize(1280,720);l.setSize(1280,720);l.hitThreshold=256;l.absolute=priority;q.canvas=l;
 q.last=%[name:name,time:time,lock:lock,source_depth:animation===void?0:animation.depth];
 global.QTransitions.draw(q.started);l.visible=true;
 if(lock>0)q.sink=new global.QTransitionSink();q.timer.enabled=true;
 global.QReader.trace("transition","name="+name+" time="+time+" lock="+lock);
};
global.QTransitions.ui=function(mode,enter,old){
 var f=global.QTransitionData.flow[mode],s=enter?f.enter:f.leave;
 global.QTransitions.play(mode+(enter?"_enter":"_leave"),s.time,old,global.QTransitionData.ui[s.file],enter?f.enter_wait:f.leave_wait);
};
global.QTransitions.story=function(name,time,old){
 var a=global.QTransitionData.anime[name];
 if(a===void){
  global.QReader.trace("transition_deferred","name="+name+" reason="+global.QTransitionData.deferred[name]);
  if(old!==void)invalidate old;return;
 }
 global.QTransitions.play(name,time,old,a,0,"EffectSpeed",900000);
};
global.QTransitions.prepareLoad=function(){
 var q=global.QTransitions;if(q.pending===void)q.pending=global.QTransitions.before();
};
global.QTransitions.nativeLoad=global.kag.loadBookMark;
global.kag.loadBookMark=function(n){
 global.QTransitions.prepareLoad();
 var ok=global.QTransitions.nativeLoad(n);
 if(!ok && global.QTransitions.pending!==void){invalidate global.QTransitions.pending;global.QTransitions.pending=void;}
 return ok;
};
global.QTransitions.onRestore=function(flags,clear,options){
 var q=global.QTransitions;if(q.pending===void)return;
 var old=q.pending;q.pending=void;
 if(global.QReader.modal=="log")global.QReader.logClose();
 if(global.QScenes.active)global.QScenes.close();global.QReader.modal="";
 global.SL.isOpen=false;global.SL.setVisible(false);
 if(global.CFG.isOpen)global.CFG.close();
 global.QTransitions.play("read_restore",global.QTransitionData.flow.read_restore.time,old,void,global.QTransitionData.flow.read_restore.wait,"");
};
global.QTransitions.timer=new global.Timer(global.QTransitions.tick,"");global.QTransitions.timer.interval=1000.0/60.0;global.QTransitions.timer.enabled=false;
global.QTransitions.nativeSaveOpen=global.SL.open;global.QTransitions.nativeSaveClose=global.SL.close;
global.SL.open=function(mode){if(global.SL.isOpen)return;var old=global.QTransitions.before();global.QTransitions.nativeSaveOpen(mode);global.QTransitions.ui(mode,true,old);};
global.SL.close=function(animate=true){var mode=global.SL.mode,old=animate && global.SL.isOpen?global.QTransitions.before():void;global.QTransitions.nativeSaveClose();if(old!==void)global.QTransitions.ui(mode,false,old);};
global.QTransitions.nativeSaveButton=global.SL.onButton;
global.SL.onButton=function(act,arg){
 if(global.QTransitions.locked())return;
 var old=(act=="page" || act=="prev" || act=="next" || act=="change")?global.QTransitions.before():void;
 global.QTransitions.nativeSaveButton(act,arg);
 if(old!==void){if(act=="change")global.QTransitions.ui(global.SL.mode,true,old);else global.QTransitions.play("save_page",global.QTransitionData.flow[global.SL.mode][act=="page"?"page_time":"page_step_time"],old,void,0);}
};
global.QTransitions.nativeConfigOpen=global.CFG.open;global.QTransitions.nativeConfigClose=global.CFG.close;
global.CFG.open=function(){if(global.CFG.isOpen)return;var old=global.QTransitions.before();global.QTransitions.nativeConfigOpen();global.QTransitions.ui("config",true,old);};
global.CFG.close=function(){var old=global.CFG.isOpen?global.QTransitions.before():void;global.QTransitions.nativeConfigClose();if(old!==void)global.QTransitions.ui("config",false,old);};
global.QTransitions.nativeConfigAction=global.CFG.action;
global.CFG.action=function(o){
 if(global.QTransitions.locked())return;
 var old=o.action=="PageChange" && global.CFG.canOperate(o)?global.QTransitions.before():void;
 global.QTransitions.nativeConfigAction(o);
 if(old!==void)global.QTransitions.play("config_page",global.QTransitionData.flow.config.page_time,old,void,0);
};
global.QTransitions.nativeLogOpen=global.QReader.logOpen;global.QTransitions.nativeLogClose=global.QReader.logClose;
global.QReader.logOpen=function(){var old=global.QTransitions.before();global.QTransitions.nativeLogOpen();if(global.QReader.modal=="log")global.QTransitions.ui("log",true,old);else invalidate old;};
global.QReader.logClose=function(){var old=global.QReader.modal=="log"?global.QTransitions.before():void;global.QTransitions.nativeLogClose();if(old!==void)global.QTransitions.ui("log",false,old);};
global.kag.addPlugin(global.QTransitions);
[endscript]
[return]
