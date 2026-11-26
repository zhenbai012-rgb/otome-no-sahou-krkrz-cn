; R019 budgeted static preload (production).
;
; Narrow cooperative prefetch for assets that are certain to be needed:
;   * title static bundles and button replacement images, while the original
;     logo is playing;
;   * the shutter root's shared Light / P_Light / P_Sakura static members
;     once the title has produced its first complete frame.
;
; It deliberately does NOT preload scene captures, dynamic rep0 replacement
; images, videos or random/event state.  It reuses QABMP.raw / QABMP.cache and
; never creates a second bitmap copy.  QABMP.prepared is not used as a
; residency claim: readiness is checked against QABMP.raw, and eviction clears
; the prepared flags of the owning bundles so the normal on-demand path really
; reloads.
;
; One unit of work is one ABMP container load (QABMP.data) or one image decode
; (QABMP.image).  pump() checks the 2.5ms slice after every unit and yields.
; A single non-preemptible decode can exceed the slice; that is recorded as
; overBudget rather than described as a hard realtime guarantee.
[iscript]
// R019 review: experimental only. Frame/cancellation/memory evidence does not
// justify enabling prefetch by default; retain the original demand path.
if(typeof global.TsukiBudgetPreload=="undefined")global.TsukiBudgetPreload=false;
global.QPreload=%[
 enabled:global.TsukiBudgetPreload===true,
 limit:134217728,
 sliceMs:2.5,
 maxFrameMs:20.0,
 pinMaxMs:180000,
 gen:0,
 phase:"idle",
 queue:[],
 head:0,
 seen:%[],
 retained:%[],
 order:[],
 bytes:0,
 aliasWanted:%[],
 aliasKeys:%[],
 lastFrameMs:0,
 lastPumpMs:0,
 prevDeactivate:void,
 stats:%[queued:0,deduped:0,bundles:0,images:0,units:0,bytes:0,peakBytes:0,
        slices:0,overBudget:0,maxUnitMs:0,cancel:0,evicted:0,frameSkip:0,
        failed:0,pins:0,demand:0,loads:0,dropRaw:0,dropMissing:0,dropBytes:0]
];
global.QPreload.has=function(list,value){for(var i=0;i<list.count;i++)if(list[i]==value)return true;return false;};
global.QPreload.pushUnique=function(list,value){if(!global.QPreload.has(list,value))list.push(value);return true;};
global.QPreload.setEnabled=function(enabled){
 var p=global.QPreload;enabled=(enabled===true);p.enabled=enabled;global.TsukiBudgetPreload=enabled;
 if(!enabled)global.QPreload.cancel("disabled",false);
 return enabled;
};
global.QPreload.begin=function(name){
 var p=global.QPreload;
 p.gen++;p.phase=name;p.queue=[];p.head=0;p.seen=%[];p.aliasWanted=%[];p.aliasKeys=%[];
 return p.gen;
};
global.QPreload.cancel=function(reason,touch){
 var p=global.QPreload;
 if(p.queue.count>0 || p.phase!="idle"){
  p.stats.cancel++;global.Debug.message("QPRELOAD_CANCEL reason="+reason+" gen="+p.gen+" left="+global.Math.max(0,p.queue.count-p.head));
 }
 p.gen++;p.phase="idle";p.queue=[];p.head=0;p.seen=%[];p.aliasWanted=%[];p.aliasKeys=%[];
 if(touch)global.QPreload.touchPinned();
 return true;
};
global.QPreload.release=function(reason){
 var p=global.QPreload;
 global.QPreload.cancel(reason,false);
 for(var i=0;i<p.order.count;i++){var r=p.retained[p.order[i]];if(r!==void)r.pin=false;}
 return true;
};
global.QPreload.touchPinned=function(){
 var p=global.QPreload,q=global.QABMP,now=global.System.getTickCount();
 for(var i=0;i<p.order.count;i++){
  var st=p.order[i],r=p.retained[st];
  if(r!==void && r.pin && q.raw[st]!==void){r.used=now;q.cache.used[st]=now;}
 }
 return true;
};
global.QPreload.aliasReady=function(alias){
 var p=global.QPreload,w=p.aliasWanted[alias];
 if(w===void)return false;
 for(var i=0;i<w.count;i++)if(global.QABMP.raw[w[i]]===void)return false;
 var k=p.aliasKeys[alias];
 if(k!==void)for(var i=0;i<k.count;i++)if(global.QABMPData.shardState[k[i]]!="done")return false;
 return true;
};
global.QPreload.enqueueImage=function(storage,owner,alias){
 var p=global.QPreload;if(!p.enabled || storage===void || storage=="")return false;
 var id="i:"+storage;
 if(p.seen[id]){p.stats.deduped++;return false;}
 p.seen[id]=true;
 p.queue.push(%[kind:"image",storage:storage,owner:owner===void?"":owner,alias:alias===void?"":alias]);
 p.stats.queued++;
 if(alias!==void && alias!=""){
  if(p.aliasWanted[alias]===void)p.aliasWanted[alias]=[];
  global.QPreload.pushUnique(p.aliasWanted[alias],storage);
 }
 return true;
};
global.QPreload.enqueueBundle=function(key,alias,allow){
 var p=global.QPreload;if(!p.enabled || key===void)return false;
 var id="b:"+key+":"+(allow===void?"*":allow.join(","));
 if(p.seen[id]){p.stats.deduped++;return false;}
 p.seen[id]=true;
 p.queue.push(%[kind:"bundle",key:key,alias:alias===void?"":alias,allow:allow]);
 p.stats.queued++;
 if(alias!==void && alias!=""){
  if(p.aliasKeys[alias]===void)p.aliasKeys[alias]=[];
  global.QPreload.pushUnique(p.aliasKeys[alias],key);
 }
 return true;
};
global.QPreload.enqueueAlias=function(alias,allow){
 var key=global.QABMPData.aliases[alias];
 if(key===void)return false;
 return global.QPreload.enqueueBundle(key,alias,allow);
};
global.QPreload.addRetained=function(storage,owner,alias){
 var p=global.QPreload,q=global.QABMP,raw=q.raw[storage];if(raw===void)return false;
 var b=raw.qCacheBytes===void?raw.imageWidth*raw.imageHeight*4:raw.qCacheBytes;
 var now=global.System.getTickCount(),r=p.retained[storage],fresh=false;
 if(r===void){r=%[bytes:b,used:now,pin:true,owners:[],aliases:[]];p.retained[storage]=r;p.order.push(storage);fresh=true;p.bytes+=b;}
 r.bytes=b;r.used=now;r.pin=true;
 if(owner!==void && owner!="")global.QPreload.pushUnique(r.owners,owner);
 if(alias!==void && alias!="")global.QPreload.pushUnique(r.aliases,alias);
 if(fresh){p.stats.pins++;if(p.bytes>p.stats.peakBytes)p.stats.peakBytes=p.bytes;}
 return true;
};
global.QPreload.drop=function(storage){
 var p=global.QPreload,q=global.QABMP,r=p.retained[storage];if(r===void)return false;
 var raw=q.raw[storage];
 if(raw!==void){
  q.cache.bytes-=r.bytes;if(q.cache.bytes<0)q.cache.bytes=0;
  p.stats.dropRaw++;p.stats.dropBytes+=r.bytes;
  invalidate raw;delete q.raw[storage];
 }else p.stats.dropMissing++;
 delete q.cache.used[storage];
 if(q.cache.keys.count){
  var keep=[];for(var i=0;i<q.cache.keys.count;i++)if(q.cache.keys[i]!=storage)keep.push(q.cache.keys[i]);q.cache.keys=keep;
 }
 for(var i=0;i<r.owners.count;i++)if(q.prepared[r.owners[i]]!==void)delete q.prepared[r.owners[i]];
 for(var i=0;i<r.aliases.count;i++)if(q.prepared[r.aliases[i]]!==void)delete q.prepared[r.aliases[i]];
 delete p.retained[storage];p.bytes-=r.bytes;if(p.bytes<0)p.bytes=0;
 p.stats.evicted++;
 return true;
};
global.QPreload.trim=function(){
 var p=global.QPreload;if(p.bytes<=p.limit)return 0;
 var evicted=0,keep=[];
 for(var i=0;i<p.order.count;i++){
  var st=p.order[i],r=p.retained[st];
  if(r===void)continue;
  // Budget enforcement wins over prefetch pinning: evict oldest retained
  // entries first.  pin only keeps QABMP.image's own age-based eviction from
  // dropping a not-yet-demanded prefetched entry.
  if(p.bytes>p.limit){global.QPreload.drop(st);evicted++;}else keep.push(st);
 }
 p.order=keep;
 return evicted;
};
global.QPreload.pump=function(budgetMs){
 var p=global.QPreload;if(!p.enabled)return true;
 var start=global.System.getTickCount(),end=start+budgetMs;
 while(p.head<p.queue.count){
  var now=global.System.getTickCount();if(now>=end)break;
  var it=p.queue[p.head++],t0=now;
  try{
   if(it.kind=="bundle"){
    var a=global.QABMP.data(it.key);p.stats.bundles++;
    for(var i=0;i<a.members.count;i++){
     var m=a.members[i];
     if(it.allow!==void && !global.QPreload.has(it.allow,m.name))continue;
     if(m.nested!==void)global.QPreload.enqueueBundle(m.nested,it.alias,void);
     else if(m.storage!==void && (m.video===void || !m.video.count))global.QPreload.enqueueImage(m.storage,it.key,it.alias);
    }
   }else if(it.kind=="image"){
    var before=global.QABMP.raw[it.storage];
    var layer=global.QABMP.image(it.storage);p.stats.images++;
    if(before===void){
     var b=layer.qCacheBytes===void?layer.imageWidth*layer.imageHeight*4:layer.qCacheBytes;
     p.stats.bytes+=b;p.stats.loads=p.stats.loads+1;
    }
    global.QPreload.addRetained(it.storage,it.owner,it.alias);
   }
  }catch(e){
   p.stats.failed++;global.Debug.message("QPRELOAD_FAIL kind="+it.kind+" key="+(it.key===void?it.storage:it.key)+" error="+e);
  }
  var dt=global.System.getTickCount()-t0;
  p.stats.units++;if(dt>p.stats.maxUnitMs)p.stats.maxUnitMs=dt;if(dt>budgetMs)p.stats.overBudget++;
  if(p.bytes>p.limit)global.QPreload.trim();
 }
 p.stats.slices++;
 p.lastPumpMs=global.System.getTickCount()-start;
 if(p.head>=p.queue.count){p.queue=[];p.head=0;p.seen=%[];}
 return p.head>=p.queue.count;
};
global.QPreload.pumpFrame=function(budgetMs,maxFrameMs){
 var p=global.QPreload;
 if(!p.enabled || p.head>=p.queue.count)return true;
 var limit=maxFrameMs===void?p.maxFrameMs:maxFrameMs;
 if(p.lastFrameMs>limit){p.stats.frameSkip++;return false;}
 var slice=p.sliceMs;if(budgetMs!==void && budgetMs<slice)slice=budgetMs;
 return global.QPreload.pump(slice);
};
global.QPreload.statusText=function(label){
 var p=global.QPreload,q=global.QABMP;
 var s="QPRELOAD_STATUS "+label+
  " enabled="+int(p.enabled)+" phase="+p.phase+" gen="+p.gen+
  " pending="+global.Math.max(0,p.queue.count-p.head)+" retained="+p.order.count+
  " bytes="+p.bytes+" limit="+p.limit+" cacheBytes="+q.cache.bytes+
  " slices="+p.stats.slices+" units="+p.stats.units+" bundles="+p.stats.bundles+
  " images="+p.stats.images+" loads="+p.stats.loads+" newBytes="+p.stats.bytes+
  " peakBytes="+p.stats.peakBytes+" overBudget="+p.stats.overBudget+
  " maxUnitMs="+p.stats.maxUnitMs+" cancel="+p.stats.cancel+" evicted="+p.stats.evicted+
  " frameSkip="+p.stats.frameSkip+" failed="+p.stats.failed+" deduped="+p.stats.deduped+
  " dropRaw="+p.stats.dropRaw+" dropMissing="+p.stats.dropMissing+" dropBytes="+p.stats.dropBytes+
  " lastFrameMs="+p.lastFrameMs+" lastPumpMs="+p.lastPumpMs;
 global.Debug.message(s);return s;
};
global.QPreload.emitStatus=function(label){return global.QPreload.statusText(label);};
// App background: drop ownership/queue, never invalidate resources still being
// used by the active scene.  System.onDeactivate is a plain function property
// fired by the engine; chain any previous handler.  If this engine build does
// not expose the property as writable, explicit release call sites still cover
// title/menu/exit.
try{
 if(typeof global.System.onDeactivate!="undefined")global.QPreload.prevDeactivate=global.System.onDeactivate;
 global.System.onDeactivate=function(){
  if(global.QPreload.prevDeactivate!==void){try{global.QPreload.prevDeactivate();}catch(e){global.Debug.message("QPRELOAD_PREV_DEACTIVATE_FAIL "+e);}}
  global.QPreload.release("background");
 };
}catch(e){global.Debug.message("QPRELOAD_DEACTIVATE_HOOK_FAIL "+e);}
[endscript]
[return]
