; Original Imo_Image object parameters. Render into bitmap, never scale UI.
[iscript]
if(typeof global.QImages!="undefined") {
 global.QImages.timer.enabled=false;
 for(var oldi=0;oldi<global.QImages.records.count;oldi++)
  if(global.QImages.records[oldi]!==void) {
   invalidate global.QImages.records[oldi].raw;
   if(global.QImages.records[oldi].prepared!==void)invalidate global.QImages.records[oldi].prepared;
  }
 global.kag.removePlugin(global.QImages);
}
global.QImages=%[records:[],timer:void,unitTick:void];
global.QImages.defaults=function() {
 return %[file:"none",show:"false",x:0,y:0,ax:0,ay:0,scalex:100,scaley:100,
          alignx:"left",aligny:"top",time:0,move:"linear",movepow:100,
          alpha:255,texfilter:"pass"];
};
global.QImages.number=function(v) {
 var text=""+v;
 if(text.substr(0,1)=="$")return int("0x"+text.substr(1));
 return +v;
};
global.QImages.get=function(id) {
 if(global.QImages.records[id]!==void)return global.QImages.records[id];
 var raw=new global.Layer(global.kag,global.kag.fore.base);raw.visible=false;
 var rec=%[id:id,raw:raw,loaded:"",props:global.QImages.defaults(),from:[0,0,100,100],to:[0,0,100,100],duration:0,start:0];
 global.QImages.records[id]=rec;return rec;
};
global.QImages.prepare=function(id,file) {
 var r=global.QImages.get(id);
 if(file===void || file=="none" || file==r.loaded)return;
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
 if(mode=="step")return 0;
 throw "QLIE image move mode requires implementation: "+mode;
};
global.QImages.sample=function(rec,now) {
 var p=rec.duration<=0?1:(now-rec.start)/rec.duration;
 var w=global.QImages.ease(rec.props.move,p),v=[];
 for(var i=0;i<4;i++)v.push(rec.from[i]+(rec.to[i]-rec.from[i])*w);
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
 else {dst.setPos(0,0);dst.visible=(p.show=="true" || p.show===true);}
 if(rec.loaded=="" || !(p.show=="true" || p.show===true))return;
 var v=global.QImages.sample(rec,now),sx=v[2]/100.0,sy=v[3]/100.0;
 var x=v[0]-rec.raw.imageWidth*sx*global.QImages.anchor(p.alignx);
 var y=v[1]-rec.raw.imageHeight*sy*global.QImages.anchor(p.aligny);
 var filter=p.texfilter=="linear"?global.stLinear:global.stNearest;
 dst.operateAffine(rec.raw,0,0,rec.raw.imageWidth,rec.raw.imageHeight,true,sx,0,0,sy,x,y,
                   global.omAlpha,global.QImages.number(p.alpha),filter);
};
global.QImages.tick=function() {
 var now=global.System.getTickCount(),busy=false;
 for(var i=0;i<global.QImages.records.count;i++) {
  var r=global.QImages.records[i];if(r===void || r.duration<=0)continue;
  // Hidden/unloaded objects retain their clock without continuously clearing
  // the base bitmap beneath an unrelated native transition.
  if(r.loaded=="" || !(r.props.show=="true" || r.props.show===true)) {
   if(now-r.start>=r.duration)r.duration=0;
   continue;
  }
  var cost=global.System.getTickCount();global.QImages.draw(r,now);
  global.QImages.recordFrame(r,now,global.System.getTickCount()-cost);
  if(now-r.start>=r.duration) {r.duration=0;global.QImages.reportFrames(r,"bg"+r.id);}else busy=true;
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
 var reset=(props.clear=="def");
 if(reset) {rec.props=global.QImages.defaults();rec.duration=0;current=[0,0,100,100];}
 (global.Dictionary.assign incontextof rec.props)(props,false);
 var p=rec.props;
 if(props.align!==void) {var a=props.align.split(":");p.alignx=a[0];p.aligny=a[1];}
 if(props.file!==void && props.file!="none" && props.show===void)p.show="true";
 if(p.file=="none")rec.loaded="";
 else if(rec.loaded!=p.file) {
  if(rec.prepared!==void && rec.preparedStorage==p.file) {invalidate rec.raw;rec.raw=rec.prepared;rec.prepared=void;}
  else rec.raw.loadImages(p.file);
  rec.loaded=p.file;
 }
 if(reset || props.x!==void || props.y!==void || props.ax!==void || props.ay!==void || props.scalex!==void || props.scaley!==void) {
  rec.from=current;
  rec.to=[global.QImages.number(p.x)+global.QImages.number(p.ax),global.QImages.number(p.y)+global.QImages.number(p.ay),
          global.QImages.number(p.scalex),global.QImages.number(p.scaley)];
  rec.duration=global.QImages.number(p.time);rec.start=now;
  if(rec.duration>0)global.QImages.startFrames(rec,now,rec.duration);
  if(global.QImages.number(p.movepow)!=100)throw "QLIE image move power requires implementation";
 }
 global.QImages.draw(rec,now);
 if(rec.duration>0)global.QImages.timer.enabled=true;
 global.Debug.message("QLIE_IMAGE: bg"+id+" file="+p.file+" scale="+p.scalex+","+p.scaley+" time="+p.time+" move="+p.move);
};
global.QImages.clear=function(id) {global.QImages.update(id,%[file:"none"]);};
global.QImages.onStore=function(flags,options) {
 flags.qlieImages=[];var now=global.System.getTickCount();
 for(var i=0;i<global.QImages.records.count;i++) {
  var r=global.QImages.records[i];if(r===void)continue;
  var p=%[];(global.Dictionary.assign incontextof p)(r.props);
  flags.qlieImages.push(%[id:i,props:p,from:r.from,to:r.to,duration:r.duration,elapsed:now-r.start]);
 }
};
global.QImages.onRestore=function(flags,clear,options) {
 global.QImages.timer.enabled=false;
 for(var i=0;i<global.QImages.records.count;i++)
  if(global.QImages.records[i]!==void) {
   invalidate global.QImages.records[i].raw;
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
  global.QImages.draw(r,now);if(r.duration>0)busy=true;
 }
 global.QImages.timer.enabled=busy;
};
global.QImages.timer=new global.Timer(global.QImages.tick,'');global.QImages.timer.interval=1000.0/60.0;global.QImages.timer.enabled=false;
global.kag.addPlugin(global.QImages);
[endscript]
[return]
