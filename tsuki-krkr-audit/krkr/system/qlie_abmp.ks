; Native ABLayer records, nested images and original timeline clocks.
; Numeric field/curve policies adapted from CrySirror, fixed commit recorded
; in qlie_animation.py. MPL-2.0; see licenses/CrySirror-MPL-2.0.txt.
[iscript]
if(typeof global.QPerf!="undefined")global.QPerf.mark("abmp_start");
if(typeof global.QPerf!="undefined")global.QPerf.mark("abmp_data_before");
Scripts.execStorage("system/qlie_abmp_data.tjs");
if(typeof global.QPerf!="undefined")global.QPerf.mark("abmp_data_loaded");
if(typeof global.Layer.qlieQuad=="undefined")global.Plugins.link("qlieRaster.dll");
if(typeof global.QPerf!="undefined")global.QPerf.mark("abmp_plugin_loaded");
// R012 production candidate entry. Default-off and reversible: startup may set
// global.TsukiShutterPlanned=true, and the setter below is the single supported
// runtime switch. It only flips the flag; it must not reset animation clocks,
// random tables, owners or queued events. The verified shutter key gate in
// QABMP.tree scopes the candidate, so other ABMP containers are untouched.
if(typeof global.TsukiShutterPlanned=="undefined")global.TsukiShutterPlanned=false;
// R016 experimental root-scoped GPU submission. Default false. Only the
// shutter root key below is eligible; every other ABMP container stays on the
// untouched CPU path. The setter flips the flag only and never resets clocks,
// random tables, owners or queued events. A native failure disables the flag
// and replays the same ordered list through the CPU path once.
if(typeof global.TsukiShutterGpu=="undefined")global.TsukiShutterGpu=false;
global.QABMP=%[plannedEnabled:global.TsukiShutterPlanned===true,gpuEnabled:global.TsukiShutterGpu===true,gpuKey:"1be2e8efa5133184d067155f",gpuFailed:false,raw:%[],random:[],instances:[],timer:void,gpuSerial:0,stats:%[raster:0,pixels:0,paint:0,resize:0,loads:0,shared:0,planned:0,gpuFrames:0,gpuQuads:0,gpuFallbacks:0,gpuEmptyFrames:0]];
for(var i=0;i<1024;i++)global.QABMP.random.push(int(global.Math.random()*16777216));
global.QABMP.layer=function(w,h){var l=new global.Layer(global.kag,global.kag.fore.base);l.visible=false;l.hitThreshold=256;l.setImageSize(global.Math.max(1,w),global.Math.max(1,h));l.setSize(global.Math.max(1,w),global.Math.max(1,h));l.face=global.dfAlpha;l.holdAlpha=false;l.qRevision=0;l.qGpuId=++global.QABMP.gpuSerial;return l;};
global.QABMP.setPlannedEnabled=function(enabled){
 enabled=(enabled===true);
 global.TsukiShutterPlanned=enabled;
 global.QABMP.plannedEnabled=enabled;
 return enabled;
};
global.QABMP.setGpuEnabled=function(enabled){
 enabled=(enabled===true);
 global.TsukiShutterGpu=enabled;
 global.QABMP.gpuEnabled=enabled;
 if(enabled)global.QABMP.gpuFailed=false;
 return enabled;
};
global.QABMP.gpuStatsGet=function(){
 if(typeof global.Layer.qlieGpuAtlasStats=="undefined")return [];
 return global.Layer.qlieGpuAtlasStats();
};
global.QABMP.gpuStatsReset=function(){
 if(typeof global.Layer.qlieGpuAtlasReset!="undefined")global.Layer.qlieGpuAtlasReset();
};
global.QABMP.gpuStatsNames=["frames","raster_items","cache_hit_items","draws","fallbacks","empty_frames","upload_calls","upload_bytes","plan_upload_calls","plan_upload_bytes","texture_creates","texture_evictions","readback_calls","readback_bytes","copy_bytes","atlas_bytes","source_cache_bytes","source_cache_peak_bytes","plan_ns","submit_ns","gpu_ns","readback_ns","scatter_ns","total_ns","atlas_w","atlas_h","atlas_used_h"];
global.QABMP.gpuTraceGet=function(owner){return owner.gpuTrace===void?[]:owner.gpuTrace;};
global.QABMP.cache=%[keys:[],used:%[],bytes:0,limit:67108864];
global.QABMP.image=function(storage){var q=global.QABMP,c=q.cache,l=q.raw[storage],now=global.System.getTickCount();c.used[storage]=now;if(l===void){l=q.layer(1,1);l.loadImages(storage);l.qCacheBytes=l.imageWidth*l.imageHeight*4;q.raw[storage]=l;c.keys.push(storage);c.bytes+=l.qCacheBytes;if(c.bytes>c.limit){var keep=[];for(var i=0;i<c.keys.count;i++){var k=c.keys[i],old=q.raw[k];if(k!=storage && now-(+c.used[k])>1000 && c.bytes>c.limit){c.bytes-=old.qCacheBytes;invalidate old;delete q.raw[k];delete c.used[k];}else keep.push(k);}c.keys=keep;}}return l;};
// ABLayer solid rectangles have physical dimensions, not a one-pixel texture.
// Upscaling a 1x1 texture in the legacy rasterizer clips at its half-pixel
// sampling boundary. Allocate its native extent and retain the same geometry.
global.QABMP.solid=function(owner,key,w,h){
 key="solid:"+key;var l=owner.video[key];if(l===void)l=global.QABMP.scratch(owner,key,w,h);
 if(l.imageWidth!=w || l.imageHeight!=h){l.setImageSize(w,h);l.setSize(w,h);l.qRevision++;l.qSolidReady=false;}
 if(typeof l.qSolidReady=="undefined" || !l.qSolidReady){l.fillRect(0,0,w,h,0xffffffff);l.qRevision++;l.qSolidReady=true;}
 return l;
};
global.QABMP.prepared=%[];
global.QABMP.filters=function(){
 var d=global.QABMPData;
 if(d.filterState=="done")return d.filters;
 if(d.filterState=="failed")throw "ABMP filters failed";
 if(d.filterState=="loading")throw "ABMP filters recursive load";
 d.filterState="loading";
 try{
  while(d.filterIndex<d.filterShards){global.Scripts.execStorage("system/abmp-filters-"+("00"+d.filterIndex).substring(("00"+d.filterIndex).length-2)+".tjs");d.filterIndex++;}
  d.filterState="done";return d.filters;
 }catch(e){d.filterState="failed";throw new global.Exception("ABMP filters: "+e);}
};
global.QABMP.alias=function(name){
 var d=global.QABMPData,v=d.aliases[name];
 if(v!==void)return v;
 var st=d.aliasState.story;
 if(st=="done")return void;
 if(st=="failed")throw "ABMP alias shard failed: "+name;
 if(st=="loading")throw "ABMP alias recursive load: "+name;
 d.aliasState.story="loading";
 try{global.Scripts.execStorage("system/abmp-alias-story.tjs");d.aliasState.story="done";return d.aliases[name];}
 catch(e){d.aliasState.story="failed";throw new global.Exception("ABMP alias "+name+": "+e);}
};
global.QABMP.data=function(key){
 var d=global.QABMPData,state=d.shardState[key],shard=d.shards===void?void:d.shards[key];
 if(state=="done"){
  if(d.bundles[key]===void || d.bundles[key].members.count!=d.memberCount[key])throw "ABMP bundle corrupt after done: "+key;
  return d.bundles[key];
 }
 if(state=="failed")throw "ABMP shard previously failed: "+key;
 if(state=="loading")throw "ABMP shard recursive load: "+key;
 if(shard===void)throw "ABMP bundle missing: "+key;
 d.shardState[key]="loading";
 try{
  for(var fi=0;fi<shard.count;fi++){
   var path="system/"+shard[fi];
   global.Debug.message("ABMP_SHARD_BEGIN key="+key+" path="+path+" exists="+int(global.Storages.isExistentStorage(path)));
   global.Scripts.execStorage(path);
   var b=d.bundles[key];
   global.Debug.message("ABMP_SHARD_END key="+key+" path="+path+" present="+int(b!==void)+" members="+(b===void?-1:b.members.count)+"/"+d.memberCount[key]);
  }
  var b=d.bundles[key];
  if(b===void || b.members.count!=d.memberCount[key])throw "ABMP shard incomplete: "+key+" members="+(b===void?-1:b.members.count)+"/"+d.memberCount[key];
  d.shardState[key]="done";return b;
 }catch(e){
  d.shardState[key]="failed";
  d.bundles[key]=void;
  var em="";try{em=(e===void?"void":(typeof e=="String"?e:(e.message===void?"":e.message)));}catch(ignored){em="";}
  throw new global.Exception("ABMP shard failed key="+key+" path="+(shard===void?"?":shard[0])+" error="+em);
 }
};
global.QABMP.prepare=function(key){if(global.QABMP.prepared[key])return;var a=global.QABMP.data(key);for(var i=0;i<a.members.count;i++){var m=a.members[i];if(m.nested!==void)global.QABMP.prepare(m.nested);else if(m.storage!==void)global.QABMP.image(m.storage);else if(m.video!==void && m.video.count)global.QABMP.image(m.video[0]);}global.QABMP.prepared[key]=true;};
global.QABMP.identity=function(){return [1,0,0,0,1,0,0,0,1,0,0,0];};
global.QABMP.mul=function(a,b){var c=[];for(var i=0;i<3;i++)for(var j=0;j<3;j++)c.push(a[i*3]*b[j]+a[i*3+1]*b[3+j]+a[i*3+2]*b[6+j]);for(var i=0;i<3;i++)c.push(a[i*3]*b[9]+a[i*3+1]*b[10]+a[i*3+2]*b[11]+a[9+i]);return c;};
global.QABMP.pose=function(x,y,z,sx,sy,sz,rx,ry,rz,px=0,py=0,pz=0){
 var r=global.Math.PI/180;rx=-rx*r;ry=-ry*r;rz=rz*r;
 var a=global.Math.cos(rx),b=global.Math.sin(rx),c=global.Math.cos(ry),d=global.Math.sin(ry),e=global.Math.cos(rz),f=global.Math.sin(rz);
 var m=[e*c*sx,(e*d*b-f*a)*sy,(e*d*a+f*b)*sz,f*c*sx,(f*d*b+e*a)*sy,(f*d*a-e*b)*sz,-d*sx,c*b*sy,c*a*sz,0,0,z];
 m[9]=x-m[0]*px-m[1]*py-m[2]*pz;m[10]=y-m[3]*px-m[4]*py-m[5]*pz;m[11]=z-m[6]*px-m[7]*py-m[8]*pz;return m;
};
global.QABMP.number=function(n,t,a,b,values,size){
 if(n>=0x10000000 && n<=0x1000001f){var v=values[n-0x10000000];return v===void?0:+v;}
 if(n>=0x10000100 && n<=0x1000011f){var k=n-0x10000100,v=0;
  if(k==0 || k==1 || k==2)v=t;else if(k==3)v=t-a;else if(k==4)v=b>a?(t-a)/(b-a)*255:0;
  else if(k==7)v=size[0];else if(k==8)v=size[1];else if(k==9)v=1280;else if(k==10)v=720;
  else if(k==11)v=size[0]/2;else if(k==12)v=size[1]/2;else if(k==13)v=640;else if(k==14)v=360;
  return v+1;
 }
 if(n>=0x10000000)throw "ABMP value bank requires implementation: "+n;return n;
};
global.QABMP.time=function(track,time,flags){
 var f=track.frames;if(!f.count || time<f[0][0])return -1;
 return global.Math.min(time,f[f.count-1][0]);
};
global.QABMP.curve=function(p,mode,strength){
 var pow=1+1.4*strength/100.0;if(mode==1)return p;
 if(mode==3)return 1-global.Math.pow(1-p,pow);if(mode==4)return global.Math.pow(p,pow);
 if(mode==7)return p<0.5?(1-global.Math.pow(1-2*p,pow))/2:0.5+global.Math.pow(2*p-1,pow)/2;
 if(mode==8)return p<0.5?global.Math.pow(2*p,pow)/2:1-global.Math.pow(2-2*p,pow)/2;
 if(mode==0 || mode==11)return 0;
 if(mode==12)return (int(p*global.Math.max(2,int(strength)&0xffffffe))%2)?1:0;
 var odd=global.Math.max(3,int(strength)|1);
 if(mode==13){var w=p*odd;return (int(w)%2)?1-(w-int(w)):w-int(w);}
 if(mode==14)return (1-global.Math.cos(p*global.Math.PI*odd))/2;
 if(mode>=15 && mode<=20){var q=(mode==16 || mode==18 || mode==20)?1-p:p;var v=global.Math.cos(q*global.Math.PI*((mode==17 || mode==18)?1:4))*global.Math.pow(1-q,pow);if(mode>=19)v=global.Math.abs(v);v=1-v;return (mode==16 || mode==18 || mode==20)?1-v:v;}
 if(mode==21){var n=global.Math.max(1,int(strength))+1;return global.Math.floor(p*n)/n;}
 if(mode==6)return 1-global.Math.pow(1-p,pow); // jitter is added by scalar, not by the shape.
 throw "Unsupported ABMP curve "+mode;
};
global.QABMP.scalar=function(track,t,field,mode,values,size,channel=-1){
 var f=track.frames,i=0;while(i+1<f.count && f[i+1][0]<=t)i++;
 var a=f[i],b=i+1<f.count?f[i+1]:a,prev=i?f[i-1]:a,next=i+2<f.count?f[i+2]:b;
 var x=global.QABMP.number(a[field],t,a[0],b[0],values,size),y=global.QABMP.number(b[field],t,a[0],b[0],values,size),m=a[mode],s=global.QABMP.number(a[mode+1],t,a[0],b[0],values,size);
 if(channel>=0){x=(int(x)>>(16-channel*8))&255;y=(int(y)>>(16-channel*8))&255;}
 if(a[0]==b[0] || m==0 || m==11)return x;
 var p=global.Math.max(0,global.Math.min(1,(t-a[0])/(b[0]-a[0]))),q=1-p,v0=global.QABMP.number(prev[field],t,a[0],b[0],values,size),v3=global.QABMP.number(next[field],t,a[0],b[0],values,size),z=s/100.0;
 if(channel>=0){v0=(int(v0)>>(16-channel*8))&255;v3=(int(v3)>>(16-channel*8))&255;}
 if(m==2 || m==5 || m==9 || m==10){
  var h=q*q*x*(2*p+1)+p*p*y*(3-2*p)+q*q*(y-v0)*z*(x==y?0.25:1)*p+(v3-x)*z*(x==y?0.25:1)*(p-1)*p*p;
  if(m==5)return h;
  if(m==2){var sp=(v0*q*q*q+(3*p*p*p-6*p*p+4)*x+(-3*p*p*p+3*p*p+3*p+1)*y+v3*p*p*p)/6;return z<=1?sp*z+(1-z)*(x+(y-x)*p):sp*(2-z)+(z-1)*(h/z);}
  var first=x+(y-v0)*0.25*z,second=y+(x-v3)*0.25*z,start=x,end=y;
  if(m==10){var odd=i%2;start=odd?v0:x;end=odd?y:v3;var pivot=odd?x:y;p=odd?0.5+0.5*p:0.5*p;q=1-p;first=(1-z)*start+pivot*z;second=(1-z)*end+pivot*z;}
  return q*q*q*start+3*q*q*p*first+3*q*p*p*second+p*p*p*end;
 }
 var v=x+(y-x)*global.QABMP.curve(p,m,s);
 if(m==6 && x!=y)v+=(global.QABMP.random[(int(t/16)+i*37)&1023]/16777215.0-0.5)*20*z;
 return v;
};
global.QABMP.samplePlan=function(track){
 var plans=[],fields=[9,10,13,14,20,21,22,23,24,25,26,27,28,29,33,34,35,36,37,38,39,40,41,42,47,48,49,50,51,97,107,108,109,110,111,112,113,114];
 for(var i=0;i<track.frames.count;i++){
  var a=track.frames[i],b=i+1<track.frames.count?track.frames[i+1]:a,prev=i?track.frames[i-1]:a,next=i+2<track.frames.count?track.frames[i+2]:b;
  var plan=%[base:%[key:a],dynamic:[],colors:[]];
  for(var j=0;j<fields.count;j++){
   var f=fields[j],mode=f>=107?104:((f>=47 && f<=50)?45:((f>=20 && f<=27)?18:((f==13 || f==14)?11:31)));
   var direct=f==9 || f==10 || f==28 || f==29 || f==51 || f==42 || f==47 || f==48;
   var changing=a[f]>=0x10000000 || (!direct && a[0]!=b[0] && a[mode]!=0 && a[mode]!=11 && (a[f]!=b[f] || a[f]!=prev[f] || a[f]!=next[f] || b[f]>=0x10000000 || prev[f]>=0x10000000 || next[f]>=0x10000000 || a[mode+1]>=0x10000000));
   if(changing)plan.dynamic.push([f,direct?-1:mode]);else plan.base["v"+f]=a[f];
  }
  for(var j=0;j<2;j++){var field=j==0?48:47,change=a[field]>=0x10000000 || (a[0]!=b[0] && a[45]!=0 && a[45]!=11 && (a[field]!=b[field] || a[field]!=prev[field] || a[field]!=next[field] || a[46]>=0x10000000));plan.colors.push(change?void:[(a[field]>>16)&255,(a[field]>>8)&255,a[field]&255]);}
  plans.push(plan);
 }
 track.qPlans=plans;return plans;
};
global.QABMP.sample=function(track,time,values,size,flags){
 var t=global.QABMP.time(track,time,flags);if(t<0)return void;
 var i=0;while(i+1<track.frames.count && track.frames[i+1][0]<=t)i++;
 var plans=typeof track.qPlans=="undefined"?global.QABMP.samplePlan(track):track.qPlans,plan=plans[i],s=%[];
 (global.Dictionary.assign incontextof s)(plan.base);s.time=t;
 for(var j=0;j<plan.dynamic.count;j++){
  var d=plan.dynamic[j],f=d[0],k=track.frames[i];
  s["v"+f]=d[1]<0?global.QABMP.number(k[f],t,k[0],k[0],values,size):global.QABMP.scalar(track,t,f,d[1],values,size);
 }
 s.x=s.v33;s.y=s.v34;s.z=s.v35;s.sx=s.v36;s.sy=s.v37;s.sz=s.v38;s.rx=s.v39;s.ry=s.v40;s.rz=s.v41;
 s.rgba=[];s.add=[];for(var j=0;j<3;j++){s.rgba.push(plan.colors[0]===void?global.QABMP.scalar(track,t,48,45,values,size,j):plan.colors[0][j]);s.add.push(plan.colors[1]===void?global.QABMP.scalar(track,t,47,45,values,size,j):plan.colors[1][j]);}s.rgba.push(s.v49);return s;
};
global.QABMP.tint=function(a,b){var c=[];for(var i=0;i<4;i++)c.push(a[i]*b[i]/255.0);return c;};
global.QABMP.normalizeTime=function(a,time){
 // Original 4EBBB4: header +2C is the repeat end, +30 the repeat start.
 time=int(time);if(a.depth<=0)return time;var first=a.extra[0],span=a.depth-first;if(span<1)span=a.depth;
 return time>first?(time-first)%span+first:time%span;
};
global.QABMP.combine=function(s,c){
 // Original 4F966C..4F9789 also adds all eight source/generator slots and
 // both seek values. V18 promotion moved particle slots to 107..114.
 s.x+=c.x;s.y+=c.y;s.z+=c.z;s.sx*=c.sx/100;s.sy*=c.sy/100;s.sz*=c.sz/100;s.rx+=c.rx;s.ry+=c.ry;s.rz+=c.rz;s.rgba=global.QABMP.tint(s.rgba,c.rgba);
 for(var j=0;j<3;j++)s.add[j]=global.Math.min(255,s.add[j]+c.add[j]);
 var from=c.key[1]==20 || c.key[1]==21?107:20,to=s.key[1]==20 || s.key[1]==21?107:20;
 for(var j=0;j<8;j++)s["v"+(to+j)]+=c["v"+(from+j)];s.v13+=c.v13;s.v14+=c.v14;
};
global.QABMP.paint=function(owner,source,rgba,add,key){
 if(rgba[0]==255 && rgba[1]==255 && rgba[2]==255 && add[0]==0 && add[1]==0 && add[2]==0)return source;
 var cache=owner.paint[key],sig=rgba[0]+","+rgba[1]+","+rgba[2]+":"+add.join(",");
 var revision=typeof source.qRevision=="undefined"?global.System.getTickCount():source.qRevision;
 if(cache===void){cache=%[layer:global.QABMP.layer(source.imageWidth,source.imageHeight),sig:"",revision:-1,source:void];owner.paint[key]=cache;if(owner.paintKeys===void)owner.paintKeys=[];owner.paintKeys.push(key);}
 if(cache.sig!=sig || cache.revision!=revision || cache.source!==source){var l=cache.layer;if(l.imageWidth!=source.imageWidth || l.imageHeight!=source.imageHeight)l.setImageSize(source.imageWidth,source.imageHeight);l.face=global.dfAlpha;l.copyRect(0,0,source,0,0,source.imageWidth,source.imageHeight);l.adjustGamma(1,add[0],add[0]+rgba[0],1,add[1],add[1]+rgba[1],1,add[2],add[2]+rgba[2]);l.qRevision++;cache.sig=sig;cache.revision=revision;cache.source=source;global.QABMP.stats.paint++;}
 return cache.layer;
};
global.QABMP.gpuAppend=function(owner,src,rect,mat,opacity,blend,projected,left,top,right,bottom,xy,finalMat,raster,cardId){
 if(owner.gpuSources===void)owner.gpuSources=[];
 if(owner.gpuFlat===void)owner.gpuFlat=[];
 if(owner.gpuReplay===void)owner.gpuReplay=[];
 var index=-1;for(var i=0;i<owner.gpuSources.count;i++)if(owner.gpuSources[i]===src){index=i;break;}
 if(index<0){owner.gpuSources.push(src);index=owner.gpuSources.count-1;}
 // Flat native item: 32 numbers.  finalMat is the exact matrix the CPU node
 // raster would use (project scaling already applied); the replay entry below
 // keeps the original matrix so emit() can apply that scaling exactly once.
 owner.gpuFlat.push(index);
 owner.gpuFlat.push(rect[0]);owner.gpuFlat.push(rect[1]);owner.gpuFlat.push(rect[2]);owner.gpuFlat.push(rect[3]);
 owner.gpuFlat.push(projected?1:0);owner.gpuFlat.push(raster?1:0);owner.gpuFlat.push(cardId);
 owner.gpuFlat.push(left);owner.gpuFlat.push(top);owner.gpuFlat.push(right);owner.gpuFlat.push(bottom);
 for(var i=0;i<12;i++)owner.gpuFlat.push(finalMat[i]);
 for(var i=0;i<8;i++)owner.gpuFlat.push(xy[i]);
 owner.gpuReplay.push([src,[rect[0],rect[1],rect[2],rect[3]],
  [mat[0],mat[1],mat[2],mat[3],mat[4],mat[5],mat[6],mat[7],mat[8],mat[9],mat[10],mat[11]],
  int(opacity),blend,projected?1:0]);
};
global.QABMP.gpuResetOwner=function(owner){
 if(owner.nodes!==void)for(var i=0;i<owner.nodes.count;i++)invalidate owner.nodes[i];
 owner.nodes=[];owner.nodeIndex=0;
 if(owner.root!==void){invalidate owner.root;owner.root=void;}
 owner.gpuList=false;owner.gpuSources=[];owner.gpuFlat=[];owner.gpuReplay=[];
 owner.gpuPending=[];owner.gpuRasterCards=[];owner.gpuTrace=[];owner.gpuHitCount=0;
};
global.QABMP.gpuReplay=function(owner,list){
 // Rendering-only replay after a native failure: clocks/events already ran
 // once in tree(); this must not advance them or duplicate sounds.
 owner.gpuList=false;
 if(owner.nodes===void)owner.nodes=[];
 for(var i=0;i<list.count;i++){
  var r=list[i];
  if(r[5])global.QABMP.emitQuad(owner,r[0],r[1],r[2],r[3],r[4],void);
  else global.QABMP.emit(owner,r[0],r[1],r[2],r[3],r[4],void);
 }
};
global.QABMP.render=function(owner,key,time,dst,values=void,overrides=void,motion=0,rgba=void,add=void){
 if(values===void)values=[];if(overrides===void)overrides=%[];if(rgba===void)rgba=[255,255,255,255];if(add===void)add=[0,0,0];
 owner.paint===void && (owner.paint=%[]);owner.video===void && (owner.video=%[]);
 if(owner.nodes===void)owner.nodes=[];
 var gpu=owner.live && global.QABMP.gpuEnabled && !global.QABMP.gpuFailed && key==global.QABMP.gpuKey && typeof global.Layer.qlieGpuAtlas!="undefined";
 if(owner.live && owner.root===void){
  // R017 keeps the original ltBinder root and real node layers; the GPU only
  // fills each node bitmap.  There is no transparent-root premix.
  var root=new global.Layer(global.kag,global.kag.fore.base);
  root.type=global.ltBinder;root.setSize(1280,720);
  root.setPos(0,0);root.visible=true;root.hitThreshold=256;owner.root=root;
 }
 if(owner.live){owner.root.visible=true;var priority=owner.priority===void?0:owner.priority;if(owner.root.absolute!=priority)owner.root.absolute=priority;}
 owner.nodeIndex=0;
 if(!owner.live){dst.face=global.dfAlpha;dst.fillRect(0,0,dst.imageWidth,dst.imageHeight,0);dst.qRevision++;}
 if(owner.clocks===void)owner.clocks=%[];
 owner.gpuList=gpu;
 if(gpu){owner.gpuSources=[];owner.gpuFlat=[];owner.gpuReplay=[];owner.gpuPending=[];owner.gpuRasterCards=[];owner.gpuTrace=[];owner.gpuHitCount=0;}
 global.QABMP.tree(owner,key,time,dst,values,overrides,motion,owner.matrix===void?global.QABMP.identity():owner.matrix,rgba,add,0,"root");
 if(gpu){
  var status=2;
  if(owner.gpuFlat.count)status=global.Layer.qlieGpuAtlas(owner.nodes,owner.gpuSources,owner.gpuFlat,owner.gpuFlat.count/32,2048);
  if(status==1){
   // Native wrote every miss bitmap.  Only now publish the cache signature;
   // a failure leaves the old signatures intact so the replay re-rasterizes.
   for(var i=0;i<owner.gpuPending.count;i++){
    var p=owner.gpuPending[i],l=owner.nodes[p[0]];
    if(l!==void){l.qSignature=p[1];l.qSource=p[2];l.qSourceRevision=p[3];l.update();}
   }
   global.QABMP.stats.gpuFrames++;global.QABMP.stats.gpuQuads+=owner.gpuRasterCards.count;
   owner.gpuList=false;
  } else if(status==2){
   // Valid empty (no miss items, or no draws): keep the original empty frame.
   global.QABMP.stats.gpuEmptyFrames++;
   owner.gpuList=false;
  } else {
   // Whole-root fallback: replay the same ordered list through the untouched
   // CPU path.  No clock/event/sound is advanced a second time.
   var replay=owner.gpuReplay;
   global.QABMP.stats.gpuFallbacks++;global.QABMP.gpuFailed=true;global.QABMP.setGpuEnabled(false);
   global.QABMP.gpuResetOwner(owner);
   var root2=new global.Layer(global.kag,global.kag.fore.base);
   root2.type=global.ltBinder;root2.setSize(1280,720);root2.setPos(0,0);root2.visible=true;root2.hitThreshold=256;
   owner.root=root2;owner.nodeIndex=0;owner.gpuList=false;
   if(owner.live){var priority2=owner.priority===void?0:owner.priority;root2.absolute=priority2;}
   global.QABMP.gpuReplay(owner,replay);
  }
 }
 if(owner.live)for(var i=owner.nodeIndex;i<owner.nodes.count;i++)owner.nodes[i].visible=false;
};
global.QABMP.emit=function(owner,src,rect,mat,opacity,blend,dst){
 if(owner.project){
  if(mat[6]!=0 || mat[7]!=0){global.QABMP.emitQuad(owner,src,rect,mat,opacity,blend,dst);return;}
  var z=1000+mat[11];if(z<10)return;var factor=1000/z,projected=[];for(var j=0;j<12;j++)projected.push(mat[j]);
  projected[0]*=factor;projected[1]*=factor;projected[3]*=factor;projected[4]*=factor;projected[9]=640+(mat[9]-640)*factor;projected[10]=360+(mat[10]-360)*factor;mat=projected;
 }
 if(!owner.live){dst.operateAffine(src,rect[0],rect[1],rect[2],rect[3],true,mat[0],mat[3],mat[1],mat[4],mat[9],mat[10],blend==0?global.omAlpha:global.omAlpha,int(opacity),global.stLinear);return;}
 var w=rect[2],h=rect[3],xs=[mat[9],mat[9]+mat[0]*w,mat[9]+mat[1]*h,mat[9]+mat[0]*w+mat[1]*h],ys=[mat[10],mat[10]+mat[3]*w,mat[10]+mat[4]*h,mat[10]+mat[3]*w+mat[4]*h];
 var left=global.Math.max(0,int(global.Math.floor(global.Math.min(xs[0],xs[1],xs[2],xs[3])))),top=global.Math.max(0,int(global.Math.floor(global.Math.min(ys[0],ys[1],ys[2],ys[3]))));
 var right=global.Math.min(1280,int(global.Math.ceil(global.Math.max(xs[0],xs[1],xs[2],xs[3])))),bottom=global.Math.min(720,int(global.Math.ceil(global.Math.max(ys[0],ys[1],ys[2],ys[3]))));
 if(right<=left || bottom<=top)return;
 if(owner.gpuList){
  var id=owner.nodeIndex++,l=owner.nodes[id];if(l===void){l=global.QABMP.layer(1,1);l.parent=owner.root;owner.nodes[id]=l;}
  var mode=owner.blend===void?blend:owner.blend;
  var signature=rect.join(",")+":"+[mat[0],mat[3],mat[1],mat[4],mat[9]-left,mat[10]-top,right-left,bottom-top].join(",");
  var revision=typeof src.qRevision=="undefined"?global.System.getTickCount():src.qRevision;
  var gpuHit=(typeof l.qSignature!="undefined" && l.qSignature==signature && l.qSource===src && l.qSourceRevision==revision);
  var assign=(mat[0]==1 && mat[1]==0 && mat[3]==0 && mat[4]==1 && mat[9]==left && mat[10]==top && rect[0]==0 && rect[1]==0 && right-left==w && bottom-top==h && w==src.imageWidth && h==src.imageHeight);
  var gxy=[xs[0],ys[0],xs[1],ys[1],xs[2],ys[2],xs[3],ys[3]];
  owner.gpuReplay.push([src,[rect[0],rect[1],rect[2],rect[3]],
   [mat[0],mat[1],mat[2],mat[3],mat[4],mat[5],mat[6],mat[7],mat[8],mat[9],mat[10],mat[11]],
   int(opacity),mode,0]);
  if(gpuHit){
   owner.gpuHitCount++;
  }else if(assign){
   // Original identity/aligned fast path: share the source bitmap, no raster.
   l.assignImages(src);l.setSize(w,h);
   l.qSignature=signature;l.qSource=src;l.qSourceRevision=revision;
   global.QABMP.stats.shared++;
  }else{
   if(l.imageWidth!=right-left || l.imageHeight!=bottom-top){l.setImageSize(right-left,bottom-top);l.setSize(right-left,bottom-top);}
   l.face=global.dfAlpha;
   owner.gpuPending.push([id,signature,src,revision]);owner.gpuRasterCards.push(id);
   global.QABMP.gpuAppend(owner,src,rect,mat,int(opacity),mode,0,left,top,right,bottom,gxy,mat,true,id);
  }
  if(owner.gpuTrace!==void)owner.gpuTrace.push([id,0,gpuHit?0:(assign?2:1),src,mat,left,top,right,bottom]);
  if(l.left!=left || l.top!=top)l.setPos(left,top);l.opacity=int(opacity);if(l.absolute!=id)l.absolute=id;
  l.type=(mode==7 || mode=="add")?global.ltAdditive:(mode==2?global.ltScreen:(mode==3?global.ltMultiplicative:global.ltAlpha));l.visible=true;
  return;
 }
 var id=owner.nodeIndex++,l=owner.nodes[id];if(l===void){l=global.QABMP.layer(1,1);l.parent=owner.root;owner.nodes[id]=l;}
 var signature=rect.join(",")+":"+[mat[0],mat[3],mat[1],mat[4],mat[9]-left,mat[10]-top,right-left,bottom-top].join(",");
 var revision=typeof src.qRevision=="undefined"?global.System.getTickCount():src.qRevision;
 if(typeof l.qSignature=="undefined" || l.qSignature!=signature || l.qSource!==src || l.qSourceRevision!=revision){
  if(mat[0]==1 && mat[1]==0 && mat[3]==0 && mat[4]==1 && mat[9]==left && mat[10]==top && rect[0]==0 && rect[1]==0 && right-left==w && bottom-top==h && w==src.imageWidth && h==src.imageHeight){
   l.assignImages(src);l.setSize(w,h);global.QABMP.stats.shared++;
  }else{
   if(l.imageWidth!=right-left || l.imageHeight!=bottom-top){l.setImageSize(right-left,bottom-top);l.setSize(right-left,bottom-top);global.QABMP.stats.resize++;}
   l.face=global.dfAlpha;l.fillRect(0,0,l.imageWidth,l.imageHeight,0);
   l.affineCopy(src,rect[0],rect[1],w,h,true,mat[0],mat[3],mat[1],mat[4],mat[9]-left,mat[10]-top,global.stLinear);
   global.QABMP.stats.raster++;global.QABMP.stats.pixels+=l.imageWidth*l.imageHeight;
  }
  l.qSignature=signature;l.qSource=src;l.qSourceRevision=revision;
 }
 if(l.left!=left || l.top!=top)l.setPos(left,top);l.opacity=int(opacity);if(l.absolute!=id)l.absolute=id;
 var mode=owner.blend===void?blend:owner.blend;
 l.type=(mode==7 || mode=="add")?global.ltAdditive:(mode==2?global.ltScreen:(mode==3?global.ltMultiplicative:global.ltAlpha));l.visible=true;
};

global.QABMP.emitQuad=function(owner,src,rect,mat,opacity,blend,dst){
 if(!owner.live)throw "Projected quad requires retained owner";
 var xy=global.QABMP.projectQuad(mat,rect[2],rect[3]);if(xy===void)return;
 var left=global.Math.max(0,int(global.Math.floor(global.Math.min(xy[0],xy[2],xy[4],xy[6])))),top=global.Math.max(0,int(global.Math.floor(global.Math.min(xy[1],xy[3],xy[5],xy[7]))));
 var right=global.Math.min(1280,int(global.Math.ceil(global.Math.max(xy[0],xy[2],xy[4],xy[6])))),bottom=global.Math.min(720,int(global.Math.ceil(global.Math.max(xy[1],xy[3],xy[5],xy[7]))));if(right<=left || bottom<=top)return;
 if(owner.gpuList){
  var id=owner.nodeIndex++,l=owner.nodes[id];if(l===void){l=global.QABMP.layer(1,1);l.parent=owner.root;owner.nodes[id]=l;}
  var rel=[];for(var i=0;i<4;i++){rel.push(xy[i*2]-left);rel.push(xy[i*2+1]-top);}
  var signature=rect.join(",")+":"+rel.join(",")+":"+(right-left)+","+(bottom-top),revision=typeof src.qRevision=="undefined"?-1:src.qRevision;
  var gpuHit=(typeof l.qSignature!="undefined" && l.qSignature==signature && l.qSource===src && l.qSourceRevision==revision);
  owner.gpuReplay.push([src,[rect[0],rect[1],rect[2],rect[3]],
   [mat[0],mat[1],mat[2],mat[3],mat[4],mat[5],mat[6],mat[7],mat[8],mat[9],mat[10],mat[11]],
   int(opacity),blend,1]);
  if(gpuHit){
   owner.gpuHitCount++;
  }else{
   if(l.imageWidth!=right-left || l.imageHeight!=bottom-top){l.setImageSize(right-left,bottom-top);l.setSize(right-left,bottom-top);}
   l.face=global.dfAlpha;
   owner.gpuPending.push([id,signature,src,revision]);owner.gpuRasterCards.push(id);
   global.QABMP.gpuAppend(owner,src,rect,mat,int(opacity),blend,1,left,top,right,bottom,xy,mat,true,id);
  }
  if(owner.gpuTrace!==void)owner.gpuTrace.push([id,1,gpuHit?0:1,src,mat,left,top,right,bottom]);
  if(l.left!=left || l.top!=top)l.setPos(left,top);l.opacity=int(opacity);if(l.absolute!=id)l.absolute=id;
  l.type=blend==7?global.ltAdditive:(blend==2?global.ltScreen:(blend==3?global.ltMultiplicative:global.ltAlpha));l.visible=true;
  return;
 }
 var id=owner.nodeIndex++,l=owner.nodes[id];if(l===void){l=global.QABMP.layer(1,1);l.parent=owner.root;owner.nodes[id]=l;}
 for(var i=0;i<4;i++){xy[i*2]-=left;xy[i*2+1]-=top;}
 var signature=rect.join(",")+":"+xy.join(",")+":"+(right-left)+","+(bottom-top),revision=typeof src.qRevision=="undefined"?-1:src.qRevision;
 if(typeof l.qSignature=="undefined" || l.qSignature!=signature || l.qSource!==src || l.qSourceRevision!=revision){
  if(l.imageWidth!=right-left || l.imageHeight!=bottom-top){l.setImageSize(right-left,bottom-top);l.setSize(right-left,bottom-top);global.QABMP.stats.resize++;}
  global.Layer.qlieQuad(l.mainImageBufferForWrite,l.mainImageBufferPitch,l.imageWidth,l.imageHeight,src.mainImageBuffer,src.mainImageBufferPitch,src.imageWidth,src.imageHeight,rect[0],rect[1],rect[2],rect[3],xy[0],xy[1],xy[2],xy[3],xy[4],xy[5],xy[6],xy[7]);l.update();
  l.qSignature=signature;l.qSource=src;l.qSourceRevision=revision;global.QABMP.stats.raster++;global.QABMP.stats.pixels+=l.imageWidth*l.imageHeight;
 }
 if(l.left!=left || l.top!=top)l.setPos(left,top);l.opacity=int(opacity);if(l.absolute!=id)l.absolute=id;l.type=blend==7?global.ltAdditive:(blend==2?global.ltScreen:(blend==3?global.ltMultiplicative:global.ltAlpha));l.visible=true;
};

global.QABMP.emitImage=function(owner,src,mat,opacity,blend){
 if(owner.nodes===void)owner.nodes=[];
 if(owner.root===void){owner.root=new global.Layer(global.kag,global.kag.fore.base);owner.root.type=global.ltBinder;owner.root.setSize(1280,720);owner.root.setPos(0,0);owner.root.hitThreshold=256;}
 owner.live=true;owner.project=true;owner.root.visible=true;owner.root.absolute=owner.priority;owner.nodeIndex=0;
 global.QABMP.emit(owner,src,[0,0,src.imageWidth,src.imageHeight],mat,opacity,blend,void);
 for(var i=owner.nodeIndex;i<owner.nodes.count;i++)owner.nodes[i].visible=false;
};
global.QABMP.projectQuad=function(mat,w,h){
 // Original 4EA96C emits depth=1000-nativeZ; 4DC4F0 projects around W/2,H/2.
 var xy=[],inside=false,uv=[0,0,w,0,w,h,0,h];
 for(var i=0;i<4;i++){var u=uv[i*2],v=uv[i*2+1],z=1000+mat[6]*u+mat[7]*v+mat[11];if(z>=10)inside=true;var scale=1000/global.Math.max(10,z);xy.push(640+(mat[0]*u+mat[1]*v+mat[9]-640)*scale);xy.push(360+(mat[3]*u+mat[4]*v+mat[10]-360)*scale);}
 return inside?xy:void;
};
global.QABMP.release=function(owner){
 if(owner.nodes!==void)for(var i=0;i<owner.nodes.count;i++)invalidate owner.nodes[i];owner.nodes=[];
 if(owner.root!==void){invalidate owner.root;owner.root=void;}
 if(owner.sounds!==void)for(var i=0;i<owner.sounds.count;i++){owner.sounds[i].stop();invalidate owner.sounds[i];}owner.sounds=[];
 if(owner.paint!==void){var keys=owner.paintKeys===void?[]:owner.paintKeys;for(var i=0;i<keys.count;i++)invalidate owner.paint[keys[i]].layer;}owner.paint=%[];
 if(owner.video!==void){var keys=owner.videoKeys===void?[]:owner.videoKeys;for(var i=0;i<keys.count;i++)invalidate owner.video[keys[i]];}owner.video=%[];owner.videoKeys=[];owner.paintKeys=[];owner.clocks=%[];
 if(owner.subKeys!==void)for(var i=0;i<owner.subKeys.count;i++)global.QABMP.release(owner.subOwners[owner.subKeys[i]]);owner.subOwners=%[];owner.subKeys=[];
 // Explicit owner-release cleanup for the native GPU source cache; no texture
 // outlives the owner and the cache has its own bytes cap.
 owner.gpuList=false;owner.gpuSources=[];owner.gpuFlat=[];owner.gpuReplay=[];owner.gpuPending=[];owner.gpuRasterCards=[];owner.gpuTrace=[];
 if(typeof global.Layer.qlieGpuAtlasPurge!="undefined")global.Layer.qlieGpuAtlasPurge();
};
global.QABMP.clockStep=function(owner,path,m,time,values,size){
 var c=owner.clocks[path];
 if(c===void || c.motion!==m || time<c.input){c=%[motion:m,input:0,tracks:[]];for(var i=0;i<m.layers.count;i++)c.tracks.push(%[time:0,delay:0,key:-1]);owner.clocks[path]=c;}
 var delta=time-c.input;c.input=time;
 for(var i=0;i<c.tracks.count;i++){var v=c.tracks[i],f=m.layers[i].frames,end=f[f.count-1][0];if(v.time>=end)v.time=end;else if(delta>0){if(v.delay<delta){v.time+=delta-v.delay;v.delay=0;}else v.delay-=delta;}}
 for(var i=0;i<c.tracks.count;i++){
  var v=c.tracks[i],f=m.layers[i].frames,n=-1;while(n+1<f.count && f[n+1][0]<=v.time)n++;if(n<0)continue;
  var k=f[n],entered=v.key!=n,over=v.time-k[0];
  // This game's ABLayer18 controller (original 4E8AA9..4E8BC9):
  // +89 = target key, +8B = skip flag, +8D = target-table selector.
  // Later QLIE versions use a different order; do not apply that ABI here.
  if(k[52]==1 && !(owner.flags!==void && k[54]>0 && k[54]<32 && owner.flags[k[54]])){
   var target=owner.targets!==void && k[55]>0 && k[55]<32?owner.targets[k[55]]:255;
   if(target===void || target<0 || target>=f.count)target=k[53];
   if(target<0 || target>=f.count)target=0;v.time=f[target][0]+(target==n?0:over);
  }
  if((k[52]==3 || k[52]==9 || k[52]==14) && entered)v.delay=int(global.QABMP.random[(i+n*37)&1023]/16777215.0*global.QABMP.number(k[53],v.time,k[0],k[0],values,size)*(k[52]==3?1000:(k[52]==9?10:1)));
  if((k[52]==6 || k[52]==10 || k[52]==15) && entered)v.delay=global.QABMP.number(k[53],v.time,k[0],k[0],values,size)*(k[52]==6?1000:(k[52]==10?10:1));
  if(k[52]==7)for(var j=0;j<c.tracks.count;j++)c.tracks[j].time=m.layers[j].frames[m.layers[j].frames.count-1][0];
  if((k[52]==12 || k[52]==13) && entered)for(var j=0;j<c.tracks.count;j++)c.tracks[j].time=k[52]==12?k[53]+over:v.time;
  if(k[52]==8 && entered && owner.soundBundle!==void){var sound=owner.soundBundle.sounds[k[53]];if(sound!==void && sound.storage!==void){if(owner.sounds===void)owner.sounds=[];var b=new global.WaveSoundBuffer(global.kag);b.open(sound.storage);b.volume=int((k[54]?k[54]:256)*100000/256);b.play();owner.sounds.push(b);}}
  v.key=n;if(k[52]!=0)v.time=global.Math.min(v.time,f[f.count-1][0]);
 }
 return c;
};
global.QABMP.clock=function(owner,path,m,time,values,size){
 var c=owner.clocks[path],start=c===void || c.motion!==m || time<c.input?0:c.input;
 if(start==0)c=global.QABMP.clockStep(owner,path,m,0,values,size);
 while(start<time){start=global.Math.min(time,start+16);c=global.QABMP.clockStep(owner,path,m,start,values,size);}
 return c;
};
global.QABMP.tree=function(owner,key,time,dst,values,overrides,motion,parent,rgba,add,depth,path="tree",direct=false){
 if(depth>12)throw "ABMP recursive depth exceeded";
 var a=global.QABMP.data(key);if(a===void)throw "ABMP bundle missing: "+key;
 var m=a.motions[motion];if(m===void)m=a.motions[0];var common=[],queue=[];
 if(owner.clocks===void)owner.clocks=%[];owner.soundBundle=a;
 var clocks=direct?void:global.QABMP.clock(owner,path+key+motion,m,time,values,a.size);
 for(var i=0;i<m.layers.count;i++){
  var track=m.layers[i],s=global.QABMP.sample(track,direct?time:clocks.tracks[i].time,values,a.size,owner.flags===void?[]:owner.flags);if(s===void)continue;
  if(common.count)global.QABMP.combine(s,common[common.count-1]);
  if(track.channel==1 || track.channel==3){common.push(s);continue;}if(track.channel==2)common.pop();
  if(!track.enabled || !s.key[1])continue;s.ordinal=i;queue.push(s);
 }
 queue.sort(function(a,b){return a.v42==b.v42?a.ordinal<b.ordinal:a.v42<b.v42;});
 for(var i=0;i<queue.count;i++){
  var s=queue[i],k=s.key,kind=k[1];if(kind==6 || kind==15 || kind==16 || kind==17)continue;
  var color=global.QABMP.tint(rgba,s.rgba),plus=[];for(var j=0;j<3;j++)plus.push(global.Math.min(255,add[j]+s.add[j]));
  if(kind==20 || kind==21){
   if(global.QABMP.plannedEnabled && key=="1be2e8efa5133184d067155f" && global.QABMP.particlesPlanned(owner,a,s,dst,values,overrides,parent,color,plus,depth,path+"/"+s.ordinal))continue;
   global.QABMP.particles(owner,a,s,dst,values,overrides,parent,color,plus,depth,path+"/"+s.ordinal);continue;
  }
  var member=a.members[int(s.v9)],source=void,storage="",nested=void;
  if(kind==1 || kind==14){source=global.QABMP.white;}
  else if(member!==void){
   storage=overrides[int(s.v9)];
   if(storage!==void){if(typeof storage=="String"){if(storage.substr(0,6)=="@abmp:")nested=storage.substr(6);else source=global.QABMP.image(storage);}else{source=storage;storage="dynamic:"+key+":"+s.ordinal;}}
   else if(member.video!==void){storage="video:"+key+":"+int(s.v9);var v=owner.video[storage];if(v===void){v=global.QABMP.scratch(owner,storage,1,1);}var frame=int(s.v13*member.fps[0]/(1000.0*member.fps[1]));frame=global.Math.max(0,global.Math.min(member.video.count-1,frame));if(v.frame!=frame){v.loadImages(member.video[frame]);v.frame=frame;v.qRevision++;global.QABMP.stats.loads++;}source=v;}
   else if(member.nested!==void)nested=member.nested;
   else if(member.storage!==void){storage=member.storage;source=global.QABMP.image(storage);}
  }
  if(source===void && nested===void)continue;
  if(nested!==void && kind!=3 && kind!=4 && kind!=7 && kind!=13)continue;
  var size=nested===void?[source.imageWidth,source.imageHeight]:global.QABMP.data(nested).size;
  var cw=s.v22>0?s.v22:size[0],ch=s.v23>0?s.v23:size[1];
  if(kind==1 || kind==14){cw=global.Math.max(1,int(global.Math.ceil(global.Math.abs(s.sx))));ch=global.Math.max(1,int(global.Math.ceil(global.Math.abs(s.sy))));storage="solid:"+key+":"+s.ordinal;source=global.QABMP.solid(owner,key+":"+s.ordinal,cw,ch);}
  var sx=(kind==1 || kind==14)?s.sx/cw:(kind==2?1:s.sx/100.0),sy=(kind==1 || kind==14)?s.sy/ch:(kind==2?1:s.sy/100.0);
  var pose=global.QABMP.pose(s.x,s.y,s.z,sx,sy,s.sz/100.0,s.rx,s.ry,s.rz,cw*s.v28/100.0,ch*s.v29/100.0),mat=global.QABMP.mul(parent,pose);
  if(nested!==void){global.QABMP.tree(owner,nested,global.QABMP.normalizeTime(global.QABMP.data(nested),s.v13),dst,values,%[],int(s.v97),mat,color,plus,depth+1,path+"/"+s.ordinal,direct);continue;}
  if(color[3]<=0 || (!owner.project && global.Math.abs(mat[0]*mat[4]-mat[1]*mat[3])<0.000001))continue;
  var op=global.omAlpha;
  if(k[2]==7)op=global.omPsAdditive;else if(k[2]==2)op=global.omPsScreen;else if(k[2]==3)op=global.omPsMultiplicative;
  else if(k[2]!=0 && k[2]!=1)throw "ABMP blend requires implementation: "+k[2];
  if(kind==10){var bank=a.rule_variants[int(s.v9)+":"+int(s.v10)+":"+int(s.v51)];if(bank===void)throw "Original ABMP rule bank missing";storage=bank[global.Math.max(0,global.Math.min(255,int(s.v50)))];source=global.QABMP.image(storage);}
  if(kind==24){source=global.QABMP.dual(owner,a,s,source,time,values,key+":"+s.ordinal);storage="dual:"+key+":"+s.ordinal+":"+int(s.v50);}
  var paint=global.QABMP.paint(owner,source,color,plus,(storage==""?key+":"+s.ordinal:storage));
  global.QABMP.emit(owner,paint,[int(s.v20),int(s.v21),int(cw),int(ch)],mat,color[3],k[2],dst);
  if(owner.trace)global.Debug.message("ABMP_DRAW kind="+kind+" op="+op+" alpha="+color[3]+" matrix="+mat.join(",")+" raw="+paint.getMainPixel(0,0)+" center="+dst.getMainPixel(640,360));
 }
};
global.QABMP.scratch=function(owner,key,w,h){if(owner.video===void)owner.video=%[];if(owner.videoKeys===void)owner.videoKeys=[];var l=global.QABMP.layer(w,h);l.frame=-1;owner.video[key]=l;owner.videoKeys.push(key);return l;};
global.QABMP.simpleParticlePlan=function(a){
 if(typeof a.qParticlePlan!="undefined")return a.qParticlePlan;
 a.qParticlePlan=false;if(a.depth<=0 || a.extra[0]!=0)return false;var plans=[];
 for(var i=0;i<a.motions.count;i++){
  var m=a.motions[i];if(m.layers.count!=1)return false;var t=m.layers[0];if(!t.enabled || t.channel!=0)return false;
  var f=t.frames,k=f[0];if(k[0]!=0 || k[1]!=4 || k[52]!=0)return false;
  var member=a.members[k[9]];if(member===void || member.storage===void)return false;
  for(var j=0;j<f.count && f[j][0]<=a.depth;j++){
   if(f[j][1]!=4 || f[j][52]!=0)return false;
   for(var v=9;v<115;v++){if(v==11 || v==12 || v==18 || v==19 || v==31 || v==32 || (v>=39 && v<=41) || (v>=57 && v<=96) || (v>=103))continue;if(f[j][v]!=k[v])return false;}
  }
  var base=global.QABMP.sample(t,0,[],a.size,[]);for(var v=9;v<115;v++)if(k[v]>=0x10000000)return false;
  plans.push(%[track:t,base:base,member:member,raw:global.QABMP.image(member.storage),w:base.v22>0?base.v22:member.size[0],h:base.v23>0?base.v23:member.size[1]]);
 }
 a.qParticlePlan=plans;return plans;
};
global.QABMP.particleLeaf=function(owner,a,motion,t,mat,rgba,add,dst){
 var plans=global.QABMP.simpleParticlePlan(a);if(plans===false || owner.genericParticles)return false;
 var p=plans[motion];p.raw=global.QABMP.image(p.member.storage);var s=p.base,track=p.track,rx=global.QABMP.scalar(track,t,39,31,[],a.size),ry=global.QABMP.scalar(track,t,40,31,[],a.size),rz=global.QABMP.scalar(track,t,41,31,[],a.size);
 var pose=global.QABMP.pose(s.x,s.y,s.z,s.sx/100.0,s.sy/100.0,s.sz/100.0,rx,ry,rz,p.w*s.v28/100.0,p.h*s.v29/100.0),world=global.QABMP.mul(mat,pose),color=global.QABMP.tint(rgba,s.rgba),plus=[];
 for(var j=0;j<3;j++)plus.push(global.Math.min(255,add[j]+s.add[j]));
 if(color[3]>0 && (owner.project || global.Math.abs(world[0]*world[4]-world[1]*world[3])>=0.000001)){var paint=global.QABMP.paint(owner,p.raw,color,plus,p.member.storage);global.QABMP.emit(owner,paint,[int(s.v20),int(s.v21),int(p.w),int(p.h)],world,color[3],s.key[2],dst);}
 return true;
};
global.QABMP.particleLeafFast=function(owner,p,t,mat,rgba,add,dst,col,plus){
 var s=p.base,track=p.track,rx=global.QABMP.scalar(track,t,39,31,[],p.size0),ry=global.QABMP.scalar(track,t,40,31,[],p.size0),rz=global.QABMP.scalar(track,t,41,31,[],p.size0);
 var pose=global.QABMP.pose(s.x,s.y,s.z,s.sx/100.0,s.sy/100.0,s.sz/100.0,rx,ry,rz,p.w*s.v28/100.0,p.h*s.v29/100.0),world=global.QABMP.mul(mat,pose);
 for(var j=0;j<4;j++)col[j]=rgba[j]*s.rgba[j]/255.0;
 for(var j=0;j<3;j++)plus[j]=global.Math.min(255,add[j]+s.add[j]);
 if(col[3]>0 && (owner.project || global.Math.abs(world[0]*world[4]-world[1]*world[3])>=0.000001)){var paint=global.QABMP.paint(owner,p.raw,col,plus,p.member.storage);global.QABMP.emit(owner,paint,[int(s.v20),int(s.v21),int(p.w),int(p.h)],world,col[3],s.key[2],dst);}
};
global.QABMP.particlesPlanned=function(owner,a,s,dst,values,overrides,parent,rgba,add,depth,path){
 var member=a.members[int(s.v9)];if(member===void || member.nested===void)return false;
 var child=global.QABMP.data(member.nested),plans=global.QABMP.simpleParticlePlan(child);
 if(plans===false || plans.count!=child.motions.count)return false;
 for(var i=0;i<plans.count;i++){var pl=plans[i];var live=global.QABMP.raw[pl.member.storage];if(live!==pl.raw){pl.raw=global.QABMP.image(pl.member.storage);}if(pl.raw===void)return false;pl.size0=child.size;}
 var n=[];for(var i=0;i<8;i++)n.push(s["v"+(107+i)]);
 var count=global.Math.min(1024,global.Math.ceil(n[0])),cells=global.Math.max(1,int(n[2]+0.5)),seed=int(n[3]+0.5)*777;
 var ext=[s.sx,s.sy,s.sz],anchor=[s.sx*s.v28/100.0,s.sy*s.v29/100.0,s.sz*50/100.0];
 var root=global.QABMP.mul(parent,global.QABMP.pose(s.x,s.y,s.z,1,1,1,s.rx,s.ry,s.rz,anchor[0],anchor[1],anchor[2]));
 var noise=function(k){return global.QABMP.random[k&1023]/16777215.0;},frac=function(v){return v-global.Math.floor(v);};
 var p=[0,0,0],cell=[0,0,0],col=[0,0,0,0],plus=[0,0,0],size=child.size,nm=child.motions.count;
 for(var i=0;i<count;i++){
  var base=100-100%cells;p[0]=noise(i+seed+234)+base+n[4]/100.0;p[1]=noise(i+seed+555)+base+n[5]/100.0;p[2]=noise(i+seed+777)+base+n[6]/100.0;
  for(var j=0;j<3;j++)cell[j]=int(global.Math.floor(p[j]))%cells;
  if(cell[0]>0){p[1]+=noise(cell[0]+i+123);p[2]+=noise(cell[0]+i+678);}if(cell[1]>0){p[0]+=noise(cell[1]+i+789);p[2]+=noise(cell[1]+i+234);}if(cell[2]>0){p[0]+=noise(cell[2]+i+345);p[1]+=noise(cell[2]+i+899);}
  for(var j=0;j<3;j++)p[j]=frac(p[j]);var alpha=255,edge=n[1]/100.0;
  if(edge>0)for(var j=0;j<3;j++)alpha=global.Math.min(alpha,global.Math.min(1,p[j]/edge,(1-p[j])/edge)*255);
  if(i==count-1 && n[0]!=int(n[0]))alpha=global.Math.min(alpha,(n[0]-int(n[0]))*255);
  if(alpha<=0)continue;
  var code=(cell[2]*16)|cell[0]|(cell[1]*4),t=(s.v14-s.v13)*noise(code^(i+seed))+s.v13,factor=1+n[7]/100.0;
  var pose=global.QABMP.pose(p[0]*ext[0],p[1]*ext[1],p[2]*ext[2],factor,factor,factor,0,0,0,size[0]/2,size[1]/2),mat=global.QABMP.mul(root,pose);
  col[0]=rgba[0];col[1]=rgba[1];col[2]=rgba[2];col[3]=rgba[3]*(alpha/255.0);
  var motion=global.Math.min(nm-1,int(nm*noise(code^(i+seed+999))+0.5)),sampleTime=global.QABMP.normalizeTime(child,t);
  global.QABMP.particleLeafFast(owner,plans[motion],sampleTime,mat,col,add,dst,col,plus);
 }
 if(global.QABMP.stats.planned===void)global.QABMP.stats.planned=0;global.QABMP.stats.planned++;
 return true;
};
global.QABMP.particles=function(owner,a,s,dst,values,overrides,parent,rgba,add,depth,path){
 var member=a.members[int(s.v9)];if(member===void)return;
 var n=[];for(var i=0;i<8;i++)n.push(s["v"+(107+i)]);
 var count=global.Math.min(1024,global.Math.ceil(n[0])),cells=global.Math.max(1,int(n[2]+0.5)),seed=int(n[3]+0.5)*777;
 var ext=[s.sx,s.sy,s.sz],anchor=[s.sx*s.v28/100.0,s.sy*s.v29/100.0,s.sz*50/100.0];
 var root=global.QABMP.mul(parent,global.QABMP.pose(s.x,s.y,s.z,1,1,1,s.rx,s.ry,s.rz,anchor[0],anchor[1],anchor[2]));
 var noise=function(k){return global.QABMP.random[k&1023]/16777215.0;};
 var frac=function(v){return v-global.Math.floor(v);};
 for(var i=0;i<count;i++){
  var base=100-100%cells,p=[noise(i+seed+234)+base+n[4]/100.0,noise(i+seed+555)+base+n[5]/100.0,noise(i+seed+777)+base+n[6]/100.0],cell=[];
  for(var j=0;j<3;j++)cell.push(int(global.Math.floor(p[j]))%cells);
  if(cell[0]>0){p[1]+=noise(cell[0]+i+123);p[2]+=noise(cell[0]+i+678);}if(cell[1]>0){p[0]+=noise(cell[1]+i+789);p[2]+=noise(cell[1]+i+234);}if(cell[2]>0){p[0]+=noise(cell[2]+i+345);p[1]+=noise(cell[2]+i+899);}
  for(var j=0;j<3;j++)p[j]=frac(p[j]);var alpha=255,edge=n[1]/100.0;
  if(edge>0)for(var j=0;j<3;j++)alpha=global.Math.min(alpha,global.Math.min(1,p[j]/edge,(1-p[j])/edge)*255);
  if(i==count-1 && n[0]!=int(n[0]))alpha=global.Math.min(alpha,(n[0]-int(n[0]))*255);
  if(alpha<=0)continue;
  var code=(cell[2]*16)|cell[0]|(cell[1]*4),t=(s.v14-s.v13)*noise(code^(i+seed))+s.v13,factor=1+n[7]/100.0;
  var size=member.nested!==void?global.QABMP.data(member.nested).size:member.size;
  var pose=global.QABMP.pose(p[0]*ext[0],p[1]*ext[1],p[2]*ext[2],factor,factor,factor,0,0,0,size[0]/2,size[1]/2),mat=global.QABMP.mul(root,pose),color=[rgba[0],rgba[1],rgba[2],rgba[3]];color[3]*=alpha/255.0;
  if(member.nested!==void){var child=global.QABMP.data(member.nested),nm=child.motions.count,motion=global.Math.min(nm-1,int(nm*noise(code^(i+seed+999))+0.5)),sampleTime=global.QABMP.normalizeTime(child,t);if(!global.QABMP.particleLeaf(owner,child,motion,sampleTime,mat,color,add,dst))global.QABMP.tree(owner,member.nested,sampleTime,dst,values,%[],motion,mat,color,add,depth+1,path+"/particle"+i,true);}
  else if(member.storage!==void){var raw=global.QABMP.image(member.storage),paint=global.QABMP.paint(owner,raw,color,add,member.storage);global.QABMP.emit(owner,paint,[0,0,size[0],size[1]],mat,color[3],s.key[2],dst);}
 }
};
global.QABMP.dual=function(owner,a,s,source,time,values,key){
 var other=a.members[int(s.v10)];if(other===void)return source;
 var l=owner.video["dual:"+key],overlay=owner.video["dual-mask:"+key];
 if(l===void){l=global.QABMP.scratch(owner,"dual:"+key,source.imageWidth,source.imageHeight);overlay=global.QABMP.scratch(owner,"dual-mask:"+key,source.imageWidth,source.imageHeight);}
 l.face=global.dfAlpha;l.copyRect(0,0,source,0,0,source.imageWidth,source.imageHeight);l.holdAlpha=true;
 overlay.fillRect(0,0,overlay.imageWidth,overlay.imageHeight,0);
 if(other.nested!==void){
  if(owner.subOwners===void){owner.subOwners=%[];owner.subKeys=[];}var sub=owner.subOwners[key];
  if(sub===void){sub=%[live:false,paint:%[],video:%[],clocks:%[]];owner.subOwners[key]=sub;owner.subKeys.push(key);}
  global.QABMP.render(sub,other.nested,s.v14,overlay,values,%[],int(s.v97));
 }
 else if(other.storage!==void)overlay.copyRect(0,0,global.QABMP.image(other.storage),0,0,overlay.imageWidth,overlay.imageHeight);
 l.operateRect(0,0,overlay,0,0,l.imageWidth,l.imageHeight,global.omPsNormal,int(s.v50));l.holdAlpha=false;l.qRevision++;return l;
};
global.QABMP.white=global.QABMP.layer(1,1);global.QABMP.white.fillRect(0,0,1,1,0xffffffff);
if(typeof global.QPerf!="undefined")global.QPerf.mark("abmp_loaded");
[endscript]
[return]
