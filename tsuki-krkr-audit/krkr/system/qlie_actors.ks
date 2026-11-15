; Original Chara8e retained object, default base geometry and colour timelines.
[iscript]
Scripts.execStorage("system/qlie_actor_data.tjs");
if(typeof global.QActors!="undefined") {
 global.QActors.timer.enabled=false;
 for(var oi=0;oi<global.QActors.records.count;oi++)if(global.QActors.records[oi]!==void) {
  invalidate global.QActors.records[oi].raw;invalidate global.QActors.records[oi].paint;
  if(global.QActors.records[oi].prepared!==void)invalidate global.QActors.records[oi].prepared;
 }
 global.kag.removePlugin(global.QActors);
}
global.QActors=%[records:[],timer:void,unitTick:void];
global.QActors.get=function(id,flavor) {
 if(global.QActors.records[id]!==void)return global.QActors.records[id];
 var p=%[];(global.Dictionary.assign incontextof p)(global.QActorData.defaults[flavor]);
 var raw=new global.Layer(global.kag,global.kag.fore.base),paint=new global.Layer(global.kag,global.kag.fore.base);
 raw.visible=false;paint.visible=false;
 var r=%[id:id,flavor:flavor,props:p,raw:raw,paint:paint,loaded:"",dirty:true,lastColor:[],
         geoFrom:[0,0,100,100],geoTo:[0,0,100,100],geoStart:0,geoTime:0,
         colorFrom:[255,255,255,255,0,0,0],colorTo:[255,255,255,255,0,0,0],colorStart:0,colorTime:0];
 global.QActors.records[id]=r;return r;
};
global.QActors.sample=function(r,lane,now) {
 var from=r[lane+"From"],to=r[lane+"To"],time=r[lane+"Time"];
 var p=time<=0?1:(now-r[lane+"Start"])/time;
 var t=global.QImages.ease(r.props.move,p),v=[];
 for(var i=0;i<from.count;i++)v.push(from[i]+(to[i]-from[i])*t);
 return v;
};
global.QActors.rgb=function(value) {
 var n=global.QImages.number(value);return [(n>>16)&255,(n>>8)&255,n&255];
};
global.QActors.prepare=function(id,storage,flavor) {
 var r=global.QActors.get(id,flavor);
 if(storage==="" || storage===void || r.loaded==storage)return;
 if(r.prepared!==void)invalidate r.prepared;
 r.prepared=new global.Layer(global.kag,global.kag.fore.base);r.prepared.visible=false;
 r.prepared.loadImages(storage);r.preparedStorage=storage;
};
global.QActors.box=function(r,now) {
 var p=r.props,v=global.QActors.sample(r,"geo",now),sx=v[2]/100.0,sy=v[3]/100.0;
 var w=r.raw.imageWidth,h=r.raw.imageHeight,ox,oy;
 if(p.base=="none" || p.base=="") {
  ox=-w*global.QImages.anchor(p.alignx);oy=-h*global.QImages.anchor(p.aligny);
 } else {
  var key=p.base.replace(/\\/g,"/").toLowerCase(),base=global.QActorData.bases[key];
  if(base===void)throw "QLIE actor base requires decoding: "+p.base;
  ox=base.offset[0]-w*base.anchor[0]/100.0-base.size[0]*global.QImages.anchor(p.alignx);
  oy=base.offset[1]-h*base.anchor[1]/100.0-base.size[1]*global.QImages.anchor(p.aligny);
 }
 return [v[0]+ox*sx,v[1]+oy*sy,w*sx,h*sy,sx,sy];
};
global.QActors.draw=function(r,now) {
 var dst=global.kag.fore.layers[r.id],p=r.props;
 var visible=(p.show=="true" && p.hide!="true" && r.loaded!="");
 dst.visible=visible;if(!visible)return;
 var color=global.QActors.sample(r,"color",now),changed=r.dirty;
 for(var i=0;i<color.count;i++)if(color[i]!=r.lastColor[i])changed=true;
 if(changed) {
  var w=r.raw.imageWidth,h=r.raw.imageHeight;r.paint.setImageSize(w,h);r.paint.face=global.dfAlpha;
  r.paint.copyRect(0,0,r.raw,0,0,w,h);
  r.paint.adjustGamma(1,color[4],color[4]+color[1],1,color[5],color[5]+color[2],1,color[6],color[6]+color[3]);
  r.lastColor=color;r.dirty=false;
 }
 var box=global.QActors.box(r,now);
 dst.setImageSize(1280,720);dst.setSize(1280,720);dst.setPos(0,0);dst.face=global.dfAlpha;
 dst.fillRect(0,0,1280,720,0);dst.type=global.ltAlpha;
 dst.opacity=global.QImages.number(color[0]);dst.absolute=global.QImages.number(p.pri)+global.QImages.number(p.addpri);
 var filter=p.texfilter=="linear"?global.stLinear:global.stNearest;
 // Copy RGBA, including its alpha plane. omAlpha would retain the cleared
 // destination alpha and make an otherwise correct portrait invisible.
 dst.affineCopy(r.paint,0,0,r.paint.imageWidth,r.paint.imageHeight,true,box[4],0,0,box[5],box[0],box[1],filter);
};
global.QActors.tick=function() {
 var now=global.System.getTickCount(),busy=false;
 for(var i=0;i<global.QActors.records.count;i++) {
  var r=global.QActors.records[i];if(r===void || (r.geoTime<=0 && r.colorTime<=0))continue;
  if(r.loaded=="" || r.props.show!="true" || r.props.hide=="true") {
   if(now-r.geoStart>=r.geoTime)r.geoTime=0;
   if(now-r.colorStart>=r.colorTime)r.colorTime=0;
   continue;
  }
  var cost=global.System.getTickCount();global.QActors.draw(r,now);
  global.QImages.recordFrame(r,now,global.System.getTickCount()-cost);
  if(now-r.geoStart>=r.geoTime)r.geoTime=0;
  if(now-r.colorStart>=r.colorTime)r.colorTime=0;
  if(r.geoTime>0 || r.colorTime>0)busy=true;
  else global.QImages.reportFrames(r,"actor"+r.id);
 }
 global.QActors.timer.enabled=busy;
};
global.QActors.update=function(id,props,flavor) {
 var r=global.QActors.get(id,flavor),now=global.QActors.unitTick===void?global.System.getTickCount():global.QActors.unitTick;
 var geo=global.QActors.sample(r,"geo",now),color=global.QActors.sample(r,"color",now);
 var reset=props.clear=="def";
 if(reset) {
  r.props=%[];(global.Dictionary.assign incontextof r.props)(global.QActorData.defaults[flavor]);
  r.loaded="";r.geoTime=0;r.colorTime=0;geo=[0,0,100,100];color=[255,255,255,255,0,0,0];
 }
 (global.Dictionary.assign incontextof r.props)(props,false);
 var p=r.props;
 if(props.align!==void) {var a=props.align.split(":");p.alignx=a[0];p.aligny=a[1];}
 if(props.storage!==void) {
  if(props.storage=="")r.loaded="";
  else if(r.loaded!=props.storage) {
   if(r.prepared!==void && r.preparedStorage==props.storage) {invalidate r.raw;r.raw=r.prepared;r.prepared=void;}
   else r.raw.loadImages(props.storage);
   r.loaded=props.storage;r.dirty=true;
  }
 }
 if(reset || props.x!==void || props.y!==void || props.ax!==void || props.ay!==void || props.scalex!==void || props.scaley!==void) {
  r.geoFrom=geo;r.geoTo=[global.QImages.number(p.x)+global.QImages.number(p.ax),global.QImages.number(p.y)+global.QImages.number(p.ay),global.QImages.number(p.scalex),global.QImages.number(p.scaley)];
  r.geoStart=now;r.geoTime=global.QImages.number(p.time);
 }
 if(reset || props.mulcolor!==void || props.addcolor!==void || props.alpha!==void) {
  var mul=global.QActors.rgb(p.mulcolor),add=global.QActors.rgb(p.addcolor);
  r.colorFrom=color;r.colorTo=[global.QImages.number(p.alpha),mul[0],mul[1],mul[2],add[0],add[1],add[2]];
  r.colorStart=now;r.colorTime=global.QImages.number(p.time);r.dirty=true;
 }
 if(props.motion!==void && props.motion!="0" && props.motion!="def")
  global.Debug.message("QLIE_ACTOR_MOTION_DEFERRED: "+props.motion);
 global.QActors.draw(r,now);
 if(r.geoTime>0 || r.colorTime>0)global.QImages.startFrames(r,now,global.Math.max(r.geoTime,r.colorTime));
 if(r.geoTime>0 || r.colorTime>0)global.QActors.timer.enabled=true;
 global.Debug.message("QLIE_ACTOR: "+id+" storage="+r.loaded+" x="+p.x+" y="+p.y+" scale="+p.scalex+","+p.scaley+" mul="+p.mulcolor+" time="+p.time);
};
global.QActors.onStore=function(flags,options) {
 flags.qlieActors=[];var now=global.System.getTickCount();
 for(var i=0;i<global.QActors.records.count;i++) {
  var r=global.QActors.records[i];if(r===void)continue;
  var p=%[];(global.Dictionary.assign incontextof p)(r.props);
  flags.qlieActors.push(%[id:i,flavor:r.flavor,props:p,geoFrom:r.geoFrom,geoTo:r.geoTo,geoTime:r.geoTime,geoElapsed:now-r.geoStart,
                        colorFrom:r.colorFrom,colorTo:r.colorTo,colorTime:r.colorTime,colorElapsed:now-r.colorStart]);
 }
};
global.QActors.onRestore=function(flags,clear,options) {
 global.QActors.timer.enabled=false;
 for(var i=0;i<global.QActors.records.count;i++)if(global.QActors.records[i]!==void) {
  global.kag.fore.layers[i].visible=false;invalidate global.QActors.records[i].raw;invalidate global.QActors.records[i].paint;
  if(global.QActors.records[i].prepared!==void)invalidate global.QActors.records[i].prepared;
 }
 global.QActors.records=[];if(flags.qlieActors===void)return;
 var now=global.System.getTickCount(),busy=false;
 for(var i=0;i<flags.qlieActors.count;i++) {
  var saved=flags.qlieActors[i],p=%[];(global.Dictionary.assign incontextof p)(saved.props);p.time=0;
  global.QActors.update(saved.id,p,saved.flavor);
  var r=global.QActors.records[saved.id];r.props.time=saved.props.time;
  r.geoFrom=saved.geoFrom;r.geoTo=saved.geoTo;r.geoTime=saved.geoTime;r.geoStart=now-saved.geoElapsed;
  r.colorFrom=saved.colorFrom;r.colorTo=saved.colorTo;r.colorTime=saved.colorTime;r.colorStart=now-saved.colorElapsed;r.dirty=true;
  global.QActors.draw(r,now);if(r.geoTime>0 || r.colorTime>0)busy=true;
 }
 global.QActors.timer.enabled=busy;
};
global.QActors.timer=new global.Timer(global.QActors.tick,'');global.QActors.timer.interval=1000.0/60.0;global.QActors.timer.enabled=false;
global.kag.addPlugin(global.QActors);
[endscript]
[return]
