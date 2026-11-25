; Original Imo_Image object parameters. Render into bitmap, never scale UI.
[iscript]
if(typeof global.QImages!="undefined") {
 global.QImages.timer.enabled=false;
 for(var oldi=0;oldi<global.QImages.records.count;oldi++)
  if(global.QImages.records[oldi]!==void) {
   invalidate global.QImages.records[oldi].raw;
   if(global.QImages.records[oldi].paint!==void)invalidate global.QImages.records[oldi].paint;
   if(typeof global.QABMP!="undefined")global.QABMP.release(global.QImages.records[oldi].animOwner);
   if(global.QImages.records[oldi].prepared!==void)invalidate global.QImages.records[oldi].prepared;
  }
 global.kag.removePlugin(global.QImages);
}
global.QImages=%[records:[],timer:void,unitTick:void];
global.QImages.defaults=function() {
 return %[file:"none",show:"false",x:0,y:0,ax:0,ay:0,scalex:100,scaley:100,
          alignx:"left",aligny:"top",time:0,move:"linear",movepow:100,
          alpha:255,texfilter:"pass",mulcolor:"$FFFFFF",addcolor:"$000000",blend:"normal",pri:0,addpri:0,speed:100,imgfilter:"none",z:0,rotx:0,roty:0,rotz:0];
};
global.QImages.number=function(v) {
 var text=""+v;
 if(text.substr(0,1)=="$")return int("0x"+text.substr(1));
 return +v;
};
global.QImages.get=function(id) {
 if(global.QImages.records[id]!==void)return global.QImages.records[id];
 var raw=new global.Layer(global.kag,global.kag.fore.base);raw.visible=false;
 var paint=new global.Layer(global.kag,global.kag.fore.base);paint.visible=false;paint.hitThreshold=256;
 var rec=%[id:id,raw:raw,paint:paint,loaded:"",props:global.QImages.defaults(),from:[0,0,100,100],to:[0,0,100,100],duration:0,start:0,
           colorFrom:[255,255,255,255,0,0,0],colorTo:[255,255,255,255,0,0,0],colorTime:0,colorStart:0,animStart:0,animOwner:%[live:true],paintSig:""];
 global.QImages.records[id]=rec;return rec;
};
global.QImages.resetChapter=function() {
 var q=global.QImages;q.timer.enabled=false;q.unitTick=void;
 for(var i=0;i<q.records.count;i++) {
  var r=q.records[i];if(r===void)continue;
  if(r.raw!==void){r.raw.visible=false;invalidate r.raw;}
  if(r.paint!==void){r.paint.visible=false;invalidate r.paint;}
  if(r.prepared!==void){r.prepared.visible=false;invalidate r.prepared;}
  if(typeof global.QABMP!="undefined")global.QABMP.release(r.animOwner);
 }
 q.records=[];
 // Keep the primary base bitmap until the next chapter's bg01 update; the
 // captured fade:catch scene is a separate layer. Auxiliary layers must not
 // survive.
 for(var id=2;id<=4;id++) {
  var l=global.kag.fore.layers[id+9];
  if(l!==void)l.visible=false;
 }
};
global.QImages.prepare=function(id,file) {
 var r=global.QImages.get(id);
 if(file===void || file=="none" || file==r.loaded)return;
 if(file.substr(0,6)=="@abmp:"){global.QABMP.prepare(file.substr(6));return;}
 if(r.prepared!==void)invalidate r.prepared;
 r.prepared=new global.Layer(global.kag,global.kag.fore.base);r.prepared.visible=false;
 r.prepared.loadImages(file);r.preparedStorage=file;
};
global.QImages.ease=function(mode,p) {
 if(p<=0)return 0;if(p>=1)return 1;
 if(mode=="linear")return p;
 if(mode=="outquart")return 1-global.Math.pow(1-p,4);
 if(mode=="inquart")return global.Math.pow(p,4);
 if(mode=="inoutquart")return p<0.5?8*global.Math.pow(p,4):1-global.Math.pow(-2*p+2,4)/2;
 if(mode=="outinquart")return p<0.5?(1-global.Math.pow(1-2*p,4))/2:0.5+global.Math.pow(2*p-1,4)/2;
 if(mode=="step" || mode=="---")return 0;
 if(mode=="outelastic")return global.QABMP.curve(p,15,100);
 throw "QLIE image move mode requires implementation: "+mode;
};
global.QImages.sample=function(rec,now) {
 var p=rec.duration<=0?1:(now-rec.start)/rec.duration;
 var w=global.QImages.ease(rec.props.move,p),v=[];
 for(var i=0;i<8;i++){var a=rec.from[i]===void?0:rec.from[i],b=rec.to[i]===void?0:rec.to[i];v.push(a+(b-a)*w);}
 return v;
};
global.QImages.anchor=function(v) {
 if(v=="center")return 0.5;if(v=="right" || v=="bottom")return 1;return 0;
};
global.QImages.draw=function(rec,now) {
 var dst=rec.id==1?global.kag.fore.base:global.kag.fore.layers[rec.id+9],p=rec.props;
 dst.setImageSize(1280,720);dst.setSize(1280,720);dst.face=global.dfAlpha;
 dst.fillRect(0,0,1280,720,rec.id==1?0xff000000:0);
 if(rec.id==1)dst.visible=true;
 else {dst.setPos(0,0);dst.visible=rec.loaded!="" && (p.show=="true" || p.show===true);}
 if(rec.animOwner.root!==void)rec.animOwner.root.visible=false;
 if(rec.loaded=="" || !(p.show=="true" || p.show===true))return;
 var color=global.QImages.color(rec,now);
 if(rec.loaded.substr(0,6)=="@abmp:"){
  if(rec.id!=1)dst.visible=false;
  var a=global.QABMP.data(rec.loaded.substr(6)),v=global.QImages.sample(rec,now),sx=v[2]/100.0,sy=v[3]/100.0;
  var owner=rec.animOwner;owner.priority=global.QImages.number(p.pri)+global.QImages.number(p.addpri);
  owner.project=true;owner.matrix=global.QABMP.pose(v[0],v[1],v[4],sx,sy,1,v[5],v[6],v[7],a.size[0]*global.QImages.anchor(p.alignx),a.size[1]*global.QImages.anchor(p.aligny));
  if(p.blend=="add")owner.blend="add";else owner.blend=void;
  var replacements=%[];for(var i=0;i<4;i++){var val=p["rep"+i];if(val!==void && val!="none" && val!="pass")replacements[i]=val;}
  var values=[];for(var i=0;i<16;i++)values.push(p["value"+i]===void?0:global.QImages.number(p["value"+i]));
  global.QABMP.render(owner,rec.loaded.substr(6),(now-rec.animStart)*global.QImages.number(p.speed)/100.0,rec.raw,values,replacements,0,[color[1],color[2],color[3],color[0]],[color[4],color[5],color[6]]);
  return;
 }
 if(rec.animOwner.root!==void)rec.animOwner.root.visible=false;
 var v=global.QImages.sample(rec,now),sx=v[2]/100.0,sy=v[3]/100.0;
 var x=v[0]-rec.raw.imageWidth*sx*global.QImages.anchor(p.alignx);
 var y=v[1]-rec.raw.imageHeight*sy*global.QImages.anchor(p.aligny);
 var filter=p.texfilter=="linear"?global.stLinear:global.stNearest;
 var sig=color[1]+","+color[2]+","+color[3]+","+color[4]+","+color[5]+","+color[6]+":"+rec.loaded+":"+p.imgfilter;
 if(rec.paintSig!=sig){var source=global.QImages.filtered(rec.raw,rec.loaded,p.imgfilter),paint=rec.paint;paint.setImageSize(source.imageWidth,source.imageHeight);paint.face=global.dfAlpha;paint.copyRect(0,0,source,0,0,source.imageWidth,source.imageHeight);paint.adjustGamma(1,color[4],color[4]+color[1],1,color[5],color[5]+color[2],1,color[6],color[6]+color[3]);rec.paintSig=sig;}
 if(v[4]!=0 || v[5]!=0 || v[6]!=0 || v[7]!=0){rec.animOwner.priority=global.QImages.number(p.pri)+global.QImages.number(p.addpri);global.QABMP.emitImage(rec.animOwner,rec.paint,global.QABMP.pose(v[0],v[1],v[4],sx,sy,1,v[5],v[6],v[7],rec.raw.imageWidth*global.QImages.anchor(p.alignx),rec.raw.imageHeight*global.QImages.anchor(p.aligny)),color[0],p.blend);if(rec.id!=1)dst.visible=false;return;}
 if(rec.id!=1){dst.absolute=global.QImages.number(p.pri)+global.QImages.number(p.addpri);dst.type=p.blend=="add"?global.ltAdditive:global.ltAlpha;}
 if(rec.id==1)dst.operateAffine(rec.paint,0,0,rec.paint.imageWidth,rec.paint.imageHeight,true,sx,0,0,sy,x,y,global.omAlpha,int(color[0]),filter);
 else {dst.affineCopy(rec.paint,0,0,rec.paint.imageWidth,rec.paint.imageHeight,true,sx,0,0,sy,x,y,filter);dst.opacity=int(color[0]);}
};
global.QImages.color=function(rec,now){var p=rec.colorTime<=0?1:(now-rec.colorStart)/rec.colorTime,w=global.QImages.ease(rec.props.move,p),v=[];for(var i=0;i<7;i++)v.push(rec.colorFrom[i]+(rec.colorTo[i]-rec.colorFrom[i])*w);return v;};
global.QImages.rgb=function(v){var n=global.QImages.number(v);return [(n>>16)&255,(n>>8)&255,n&255];};
global.QImages.filtered=function(l,storage,filter){
 if(filter===void || filter=="none")return l;
 var file=global.QABMP.filters()[storage+"|"+filter];if(file===void)throw "Source image filter was not compiled: "+storage+"|"+filter;
 return global.QABMP.image(file);
};
global.QImages.tick=function() {
 var now=global.System.getTickCount(),busy=false;
 for(var i=0;i<global.QImages.records.count;i++) {
  var r=global.QImages.records[i];if(r===void || (r.duration<=0 && r.colorTime<=0 && r.loaded.substr(0,6)!="@abmp:"))continue;
  // Hidden/unloaded objects retain their clock without continuously clearing
  // the base bitmap beneath an unrelated native transition.
  if(r.loaded=="" || !(r.props.show=="true" || r.props.show===true)) {
   if(now-r.start>=r.duration)r.duration=0;
   continue;
  }
  var cost=global.System.getTickCount();global.QImages.draw(r,now);
  global.QImages.recordFrame(r,now,global.System.getTickCount()-cost);
  if(now-r.start>=r.duration) {r.duration=0;global.QImages.reportFrames(r,"bg"+r.id);}else busy=true;
  if(now-r.colorStart>=r.colorTime)r.colorTime=0;else busy=true;
  if(r.loaded.substr(0,6)=="@abmp:")busy=true;
 }
 global.QImages.timer.enabled=busy;
};
global.QImages.recordFrame=function(r,now,cost) {
 if(r.profile===void)return;
 var p=r.profile;p.frames++;
 if(p.frames==1)p.first=now-p.start;
 else p.maxGap=global.Math.max(p.maxGap,now-p.last);
 p.last=now;p.maxDraw=global.Math.max(p.maxDraw,cost);
};
global.QImages.reportFrames=function(r,name) {
 if(r.profile===void)return;
 var p=r.profile;global.Debug.message("QLIE_PERF "+name+" duration="+p.duration+" frames="+p.frames+" first_delay="+p.first+" max_gap="+p.maxGap+" max_draw="+p.maxDraw);
};
global.QImages.startFrames=function(r,now,time) {
 r.profile=%[start:now,duration:time,frames:0,first:0,last:now,maxGap:0,maxDraw:0];
};
global.QImages.update=function(id,props) {
 var rec=global.QImages.get(id),now=global.QImages.unitTick===void?global.System.getTickCount():global.QImages.unitTick;
 var current=global.QImages.sample(rec,now);
 var color=global.QImages.color(rec,now);
 var reset=(props.clear=="def");
 if(reset) {rec.props=global.QImages.defaults();rec.duration=0;current=[0,0,100,100];}
 (global.Dictionary.assign incontextof rec.props)(props,false);
 var p=rec.props;
 if(props.align!==void) {var a=props.align.split(":");p.alignx=a[0];p.aligny=a[1];}
 if(props.file!==void && props.file!="none" && props.show===void)p.show="true";
 if(p.file=="none"){rec.loaded="";if(typeof global.QABMP!="undefined")global.QABMP.release(rec.animOwner);}
 else if(rec.loaded!=p.file) {
  if(typeof global.QABMP!="undefined")global.QABMP.release(rec.animOwner);rec.animOwner=%[live:true];
  if(p.file.substr(0,6)=="@abmp:"){var a=global.QABMP.data(p.file.substr(6));if(a===void)throw "Source animation not packaged: "+p.file;rec.raw.setImageSize(global.Math.max(1,a.size[0]),global.Math.max(1,a.size[1]));rec.animStart=now;}
  else if(rec.prepared!==void && rec.preparedStorage==p.file) {invalidate rec.raw;rec.raw=rec.prepared;rec.prepared=void;}
  else rec.raw.loadImages(p.file);
  rec.loaded=p.file;
 }
 if(reset || props.alpha!==void || props.mulcolor!==void || props.addcolor!==void){var mul=global.QImages.rgb(p.mulcolor),add=global.QImages.rgb(p.addcolor);rec.colorFrom=color;rec.colorTo=[global.QImages.number(p.alpha),mul[0],mul[1],mul[2],add[0],add[1],add[2]];rec.colorStart=now;rec.colorTime=global.QImages.number(p.time);}
 if(reset || props.x!==void || props.y!==void || props.ax!==void || props.ay!==void || props.scalex!==void || props.scaley!==void || props.z!==void || props.rotx!==void || props.roty!==void || props.rotz!==void) {
  rec.from=current;
  rec.to=[global.QImages.number(p.x)+global.QImages.number(p.ax),global.QImages.number(p.y)+global.QImages.number(p.ay),
          global.QImages.number(p.scalex),global.QImages.number(p.scaley),global.QImages.number(p.z),global.QImages.number(p.rotx),global.QImages.number(p.roty),global.QImages.number(p.rotz)];
  rec.duration=global.QImages.number(p.time);rec.start=now;
  if(rec.duration>0)global.QImages.startFrames(rec,now,rec.duration);
  // All non-default powers in this corpus use linear interpolation. Native
  // mode 1 does not consult the strength operand.
  if(global.QImages.number(p.movepow)!=100 && p.move!="linear")throw "QLIE nonlinear move power requires implementation";
 }
 global.QImages.draw(rec,now);
 if(rec.duration>0 || rec.colorTime>0 || rec.loaded.substr(0,6)=="@abmp:")global.QImages.timer.enabled=true;
 global.Debug.message("QLIE_IMAGE: bg"+id+" file="+p.file+" scale="+p.scalex+","+p.scaley+" time="+p.time+" move="+p.move);
};
global.QImages.clear=function(id) {global.QImages.update(id,%[file:"none"]);};
global.QImages.onStore=function(flags,options) {
 flags.qlieImages=[];var now=global.System.getTickCount();
 for(var i=0;i<global.QImages.records.count;i++) {
  var r=global.QImages.records[i];if(r===void)continue;
  var p=%[];(global.Dictionary.assign incontextof p)(r.props);
  flags.qlieImages.push(%[id:i,props:p,from:r.from,to:r.to,duration:r.duration,elapsed:now-r.start,colorFrom:r.colorFrom,colorTo:r.colorTo,colorTime:r.colorTime,colorElapsed:now-r.colorStart,animElapsed:now-r.animStart]);
 }
};
global.QImages.onRestore=function(flags,clear,options) {
 global.QImages.timer.enabled=false;
 for(var i=0;i<global.QImages.records.count;i++)
  if(global.QImages.records[i]!==void) {
   invalidate global.QImages.records[i].raw;
   invalidate global.QImages.records[i].paint;if(typeof global.QABMP!="undefined")global.QABMP.release(global.QImages.records[i].animOwner);
   if(global.QImages.records[i].prepared!==void)invalidate global.QImages.records[i].prepared;
  }
 global.QImages.records=[];
 if(flags.qlieImages===void)return;
 var now=global.System.getTickCount(),busy=false;
 for(var i=0;i<flags.qlieImages.count;i++) {
  var saved=flags.qlieImages[i],p=%[];(global.Dictionary.assign incontextof p)(saved.props);p.time=0;
  global.QImages.update(saved.id,p);
  var r=global.QImages.records[saved.id];r.props.time=saved.props.time;
  r.from=saved.from;r.to=saved.to;r.duration=saved.duration;r.start=now-saved.elapsed;
  if(saved.colorFrom!==void){r.colorFrom=saved.colorFrom;r.colorTo=saved.colorTo;r.colorTime=saved.colorTime;r.colorStart=now-saved.colorElapsed;}
  if(saved.animElapsed!==void)r.animStart=now-saved.animElapsed;
  global.QImages.draw(r,now);if(r.duration>0 || r.colorTime>0 || r.loaded.substr(0,6)=="@abmp:")busy=true;
 }
 global.QImages.timer.enabled=busy;
};
global.QImages.timer=new global.Timer(global.QImages.tick,'');global.QImages.timer.interval=1000.0/60.0;global.QImages.timer.enabled=false;
global.kag.addPlugin(global.QImages);
[endscript]
[return]
