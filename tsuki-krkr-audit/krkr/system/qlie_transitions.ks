; Original eff fdi capture planes and ABLayer18 numeric interpolation.
[iscript]
Scripts.execStorage("system/qlie_transition_data.tjs");
// Render once per native continuous-event cycle. Queued Timer catch-up may
// otherwise run six expensive frames before the compositor can present one.
class QFrameClock {
 var running=false,callback=void,handler=void,last=-1,next=-1,interval=1000.0/60,pumping=false;
 function QFrameClock(fn){callback=fn;handler=frame;}
 property enabled {
  getter(){return running;}
  setter(b){b=b?true:false;if(b==running)return;running=b;if(b){last=-1;next=-1;global.System.addContinuousHandler(handler);}else global.System.removeContinuousHandler(handler);}
 }
 function frame(tick){if(!running || pumping)return;var now=global.System.getTickCount();if(next>=0 && now+0.5<next)return;if(next<0)next=now;next+=(global.Math.floor(global.Math.max(0,now-next)/interval)+1)*interval;last=now;pumping=true;try{callback();}catch(e){pumping=false;throw e;}pumping=false;}
 function finalize(){if(running)global.System.removeContinuousHandler(handler);running=false;}
}
global.QTransitions=%[old:void,newer:void,canvas:void,sink:void,animation:void,started:0,time:0,until:0,pending:void,sceneOld:void,sceneOldVisit:void,sceneOldHeld:false,pendingResume:void,last:%[],planes:[]];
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
 for(var i=0;i<q.planes.count;i++)if(q.planes[i]!==void){invalidate q.planes[i].tile;if(q.planes[i].plane!==void)invalidate q.planes[i].plane;}q.planes=[];
 if(q.sceneOld!==void){invalidate q.sceneOld;q.sceneOld=void;}q.sceneOldVisit=void;q.sceneOldHeld=false;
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
 if(q.animation===void){l.opacity=int(255*(1-elapsed/q.time));return;}
 l.face=global.dfAlpha;l.fillRect(0,0,1280,720,0);
 var a=q.animation,t=elapsed*a.depth/q.time,m=a.motions[0];
 q.drawStats=%[referencePixels:0,compositePixels:0];
 for(var i=0;i<m.layers.count;i++){
  var track=m.layers[i],n=0;while(n+1<track.frames.count && track.frames[n+1][0]<=t)n++;
  var k=track.frames[n];if(!track.enabled || track.channel!=0 || k[1]!=4){var dead=q.planes[i];if(dead!==void){if(dead.tile!==void)dead.tile.visible=false;if(dead.plane!==void)dead.plane.visible=false;}continue;}
  var src=k[9]==0?q.old:q.newer;if(src===void)throw "Original capture plane unavailable";
  var cw=k[22]>0?k[22]:src.imageWidth,ch=k[23]>0?k[23]:src.imageHeight;
  var x=global.QTransitions.scalar(track,t,33,31,32),y=global.QTransitions.scalar(track,t,34,31,32);
  var sx=global.QTransitions.scalar(track,t,36,31,32)/100,sy=global.QTransitions.scalar(track,t,37,31,32)/100;
  var alpha=global.QTransitions.scalar(track,t,49,45,46);
  var cache=q.planes[i],signature=""+k[9]+","+k[20]+","+k[21]+","+cw+","+ch;
  if(cache===void || cache.signature!=signature){
   if(cache!==void){invalidate cache.tile;if(cache.plane!==void)invalidate cache.plane;}
   var tile=new global.Layer(global.kag,global.kag.fore.base);tile.visible=false;tile.setImageSize(cw,ch);tile.setSize(cw,ch);tile.face=global.dfAlpha;tile.copyRect(0,0,src,k[20],k[21],cw,ch);
   var plane=new global.Layer(global.kag,global.kag.fore.base);plane.visible=false;plane.setImageSize(1280,720);plane.face=global.dfAlpha;plane.fillRect(0,0,1280,720,0);
   q.planes[i]=%[tile:tile,plane:plane,signature:signature,box:[0,0,0,0]];cache=q.planes[i];
  }
  var tile=cache.tile,plane=cache.plane,box=cache.box;
  // AVG declares no camera object. Sample the actual XYZ Euler pose and
  // project its transformed image plane on the unchanged screen XY basis.
  var rx=-global.QTransitions.scalar(track,t,39,31,32)*global.Math.PI/180;
  var ry=-global.QTransitions.scalar(track,t,40,31,32)*global.Math.PI/180;
  var rz=global.QTransitions.scalar(track,t,41,31,32)*global.Math.PI/180;
  var cx=global.Math.cos(rx),ssx=global.Math.sin(rx),cy=global.Math.cos(ry),ssy=global.Math.sin(ry),cz=global.Math.cos(rz),ssz=global.Math.sin(rz);
  var aa=sx*cz*cy,bb=sx*ssz*cy,cc=sy*(cz*ssy*ssx-ssz*cx),dd=sy*(ssz*ssy*ssx+cz*cx);
  var px=cw*k[28]/100.0,py=ch*k[29]/100.0;
  // Preserve the original two-step alpha/raster rounding, but touch only the
  // transformed crop's bounding rectangle instead of a full screen per plane.
  var tx=x-px*aa-py*cc,ty=y-px*bb-py*dd;
  var xs=[tx,tx+cw*aa,tx+ch*cc,tx+cw*aa+ch*cc],ys=[ty,ty+cw*bb,ty+ch*dd,ty+cw*bb+ch*dd];
  var left=1280,right=0,top=720,bottom=0;
  for(var j=0;j<4;j++){left=global.Math.min(left,xs[j]);right=global.Math.max(right,xs[j]);top=global.Math.min(top,ys[j]);bottom=global.Math.max(bottom,ys[j]);}
  left=global.Math.max(0,global.Math.floor(left)-2);top=global.Math.max(0,global.Math.floor(top)-2);right=global.Math.min(1280,global.Math.ceil(right)+2);bottom=global.Math.min(720,global.Math.ceil(bottom)+2);
  var bw=global.Math.max(0,right-left),bh=global.Math.max(0,bottom-top);cache.box=[left,top,bw,bh];
  var pure=global.Math.abs(aa-1)<0.0001 && global.Math.abs(dd-1)<0.0001 && global.Math.abs(bb)<0.0001 && global.Math.abs(cc)<0.0001;
  var nm=q.last.name;
  // UI scale/fade transitions must stay on one composite canvas for their
  // whole duration. Only the original shutter split keeps the direct-tile path.
  if(pure && (nm.indexOf("シャッター")>=0 || nm.indexOf("shutter")>=0 || nm.indexOf("split")>=0)){
   plane.visible=false;tile.absolute=l.absolute;tile.hitThreshold=256;tile.setPos(tx,ty);tile.opacity=int(alpha);tile.visible=true;
   q.drawStats.referencePixels+=1280*720;q.drawStats.compositePixels+=bw*bh;continue;
  }
  plane.visible=true;tile.visible=false;plane.fillRect(box[0],box[1],box[2],box[3],0);
  if(global.Math.abs(aa*dd-bb*cc)>0.000001)plane.affineCopy(tile,0,0,cw,ch,true,aa,bb,cc,dd,tx,ty,global.stLinear);
  if(bw>0 && bh>0)l.operateRect(left,top,plane,left,top,bw,bh,global.omAlpha,int(alpha));
  q.drawStats.referencePixels+=1280*720;q.drawStats.compositePixels+=bw*bh;
 }
};
global.QTransitions.lock=function(time){var q=global.QTransitions;if(time<=0)return;q.until=global.System.getTickCount()+time;if(q.sink!==void)invalidate q.sink;q.sink=new global.QTransitionSink();q.timer.enabled=true;};
global.QTransitions.tick=function(){
 var q=global.QTransitions,now=global.System.getTickCount();
 if(q.sink!==void && now>=q.until){invalidate q.sink;q.sink=void;}
 if(q.time>0){if(now-q.started>=q.time)global.QTransitions.stop(true);else global.QTransitions.draw(now);}
 if(q.pendingResume!==void && q.time==0 && q.sceneOld===void && !(typeof global.QFx!="undefined" && (global.QFx.oldScene!==void || global.QFx.rulePending))){var resume=q.pendingResume;q.pendingResume=void;try{resume();}catch(e){global.Debug.message("TRANSITION_RESUME_FAIL "+(typeof e=="String"?e:(e.message===void?"":e.message)));}}
 q.timer.enabled=q.time>0 || q.sink!==void || q.pendingResume!==void;
};
global.QTransitions.play=function(name,time,old,animation=void,lock=0,setting="SysEffectSpeed",priority=4000000){
 var q=global.QTransitions;global.QTransitions.stop();
 if(time<=0 || (setting!="" && !(+global.QReader.setting(setting)))){if(old!==void)invalidate old;return;}
 // Prepare every owned surface before the playback clock starts.
 old.face=global.dfMask;old.fillRect(0,0,1280,720,255);old.face=global.dfAlpha;
 var newer=void;
 if(animation!==void && animation.memo.indexOf("*CaptureFadein=1")>=0)newer=global.QTransitions.snapshot();
 var l=new global.Layer(global.kag,global.kag.fore.base);l.visible=false;l.setImageSize(1280,720);l.setSize(1280,720);l.hitThreshold=256;l.absolute=priority;
 if(animation===void){l.face=global.dfAlpha;l.copyRect(0,0,old,0,0,1280,720);}
 q.old=old;q.newer=newer;q.animation=animation;q.time=time;q.canvas=l;
 q.started=global.System.getTickCount();q.until=q.started+lock;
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
global.QTransitions.timer=new global.QFrameClock(global.QTransitions.tick);global.QTransitions.timer.interval=1000.0/60.0;global.QTransitions.timer.enabled=false;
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
