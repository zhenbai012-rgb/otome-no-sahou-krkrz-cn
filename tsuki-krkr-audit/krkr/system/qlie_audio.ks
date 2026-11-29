; Original Music/Sound refresh: retained parameters, reset on sound file,
; two music buffers, native volume envelopes, delay and loop conversion.
; R023: fade-out must actually stop the buffer once the fade completes.
; Chapter starts re-send a no-file music01 init (vol 100). In the original
; this does not resurrect a track that was faded out at the previous chapter;
; here a pending stop is kept across the chapter boundary (generation) so the
; init cannot fade the old BGM back up. Same-generation fade-in is preserved.
[iscript]
global.QAudio=%[pending:[],timer:void,last:%[],gen:0,stopPending:[]];
global.QAudio.loop=function(v){return v=="true" || v=="infinity" || +v>1;};
global.QAudio.scheduleStop=function(b,ms){
 global.QAudio.stopPending.push(%[buffer:b,due:global.System.getTickCount()+ms+30,gen:global.QAudio.gen]);
 global.QAudio.timer.enabled=true;
};
global.QAudio.cancelStops=function(b,sameGenOnly){
 var keep=[];
 for(var i=0;i<global.QAudio.stopPending.count;i++){
  var s=global.QAudio.stopPending[i];
  if(s.buffer==b && (!sameGenOnly || s.gen==global.QAudio.gen))continue;
  keep.push(s);
 }
 global.QAudio.stopPending=keep;
};
global.QAudio.hasOldStop=function(b){
 for(var i=0;i<global.QAudio.stopPending.count;i++){
  var s=global.QAudio.stopPending[i];
  if(s.buffer==b && s.gen!=global.QAudio.gen)return true;
 }
 return false;
};
global.QAudio.update=function(flavor,name,props){
 var p=global.QCleanup.state(flavor,name,props),music=name=="music01",b=music?global.kag.bgm:global.kag.se[(+name.charAt(2))*10+(+name.charAt(3))];
 var time=global.QImages.number(p.time),delay=global.QImages.number(p.delay),file=props.storage;
 var keep=[];for(var i=0;i<global.QAudio.pending.count;i++)if(global.QAudio.pending[i].name!=name)keep.push(global.QAudio.pending[i]);global.QAudio.pending=keep;
 if(props.file!==void){
  if(props.file=="none"){
   if(music)global.QAudio.cancelStops(b,false);
   if(time>0){b.fadeOut(%[time:time]);if(music)global.QAudio.scheduleStop(b,time);}else b.stop();
   global.QAudio.last[name]="";return;
  }
  if(file===void)throw "Source audio storage missing: "+name+":"+props.file;
  if(music){
   global.QAudio.cancelStops(b,false);
   var incoming=time;if(props.time===void && (b.currentBuffer.status!="play" || b.currentBuffer.volume==0))incoming=0;
   b.volume=int((+p.vol)*1000);
   if(b.playingStorage==file)b.playingStorage="__qlie_retrigger__";
   b.exchange(%[storage:file,loop:global.QAudio.loop(p.loop),volume:+p.vol,intime:incoming,outtime:time,overlap:time-delay]);
  }else{
   b.setOptions(%[volume:time>0?0:+p.vol,pan:(+p.pan-50)*2]);b.play(%[storage:file,loop:global.QAudio.loop(p.loop)]);
   if(delay>0){global.QAudio.pending.push(%[name:name,buffer:b,due:global.System.getTickCount()+delay,time:time,volume:+p.vol]);global.QAudio.timer.enabled=true;}
   else if(time>0)b.fade(%[time:time,volume:+p.vol]);
  }
  global.QAudio.last[name]=file;
 }else if(props.vol!==void || props.pan!==void || props.loop!==void){
  if(music && props.vol!==void && +p.vol==0 && time>0){
   b.fade(%[time:time,volume:0]);global.QAudio.scheduleStop(b,time);
  }else if(music && props.vol!==void && +p.vol>0 && global.QAudio.hasOldStop(b)){
   global.QAudio.cancelStops(b,false);b.stop();
  }else{
   if(music)global.QAudio.cancelStops(b,true);
   if(time>0)b.fade(%[time:time,volume:+p.vol]);else b.setOptions(%[volume:+p.vol]);
  }
 }
 b.setOptions(%[pan:(+p.pan-50)*2]);
 if(props.seek!==void){if(music)b.currentBuffer.position=+p.seek;else b.position=+p.seek;}
 global.QReader.trace("source_audio",name+" file="+p.file+" vol="+p.vol+" time="+time+" delay="+delay+" loop="+p.loop);
};
// Imo_Sound_Free/Imo_Music_Free drop the per-chapter objects; the underlying
// stream channels keep playing. Cancel only delayed per-object work.
// R023: keep pending music stops across the chapter boundary; bump generation
// so the next chapter's no-file init cannot cancel them.
global.QAudio.resetChapter=function(){global.QAudio.gen++;global.QAudio.pending=[];global.QAudio.last=%[];global.QAudio.timer.enabled=(global.QAudio.pending.count+global.QAudio.stopPending.count)>0;};
global.QAudio.tick=function(){
 var now=global.System.getTickCount(),keep=[];
 for(var i=0;i<global.QAudio.pending.count;i++){var p=global.QAudio.pending[i];if(now<p.due)keep.push(p);else if(p.time>0)p.buffer.fade(%[time:p.time,volume:p.volume]);else p.buffer.setOptions(%[volume:p.volume]);}
 global.QAudio.pending=keep;
 var sk=[];
 for(var j=0;j<global.QAudio.stopPending.count;j++){var s=global.QAudio.stopPending[j];if(now>=s.due){try{s.buffer.stop();}catch(e){}}else sk.push(s);}
 global.QAudio.stopPending=sk;
 global.QAudio.timer.enabled=(keep.count+sk.count)>0;
};
global.QAudio.refresh=function(flavor,events){var merged=%[],names=[];for(var i=0;i<events.count;i++){var e=events[i];if(merged[e.name]===void){merged[e.name]=%[];names.push(e.name);}if(e.props.clear=="def")(global.Dictionary.clear incontextof merged[e.name])();(global.Dictionary.assign incontextof merged[e.name])(e.props,false);}names.sort();for(var i=0;i<names.count;i++)global.QAudio.update(flavor,names[i],merged[names[i]]);};
global.QAudio.onRestore=function(flags,clear,options){global.QAudio.pending=[];global.QAudio.stopPending=[];global.QAudio.timer.enabled=false;};
global.QAudio.timer=new global.Timer(global.QAudio.tick,"");global.QAudio.timer.interval=10;global.QAudio.timer.enabled=false;global.kag.addPlugin(global.QAudio);
[endscript]
[return]