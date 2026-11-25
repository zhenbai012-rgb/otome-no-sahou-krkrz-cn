; Original shutter-end programs. No chapter-specific cleanup shortcuts.
[iscript]
Scripts.execStorage("system/qlie_cleanup_data.tjs");
global.QCleanup=%[states:%[],stateKeys:[],lastOrder:[]];
global.QCleanup.copy=function(p){var v=%[];(global.Dictionary.assign incontextof v)(p);return v;};
global.QCleanup.state=function(flavor,name,props){
 var key=flavor+":"+name,kind=global.QCleanupData.objects[flavor][name];
 if(kind===void)return void; // e.g. AVG's legacy env name has no project object.
 var old=global.QCleanup.states[key];
 if(old===void)global.QCleanup.stateKeys.push(key);
 if(old===void || props.clear=="def")old=global.QCleanup.copy(global.QCleanupData.defaults[flavor][kind]);
 // Sound file changes explicitly reset transient values in Sound_Refresh_Main.
 if(kind=="sound" && props.file!==void){
  var d=global.QCleanupData.defaults[flavor].sound;
  for(var i=0;i<7;i++){var k=["vol","pan","time","delay","loop","seek","file"][i];old[k]=d[k];}
 }
 (global.Dictionary.assign incontextof old)(props,false);global.QCleanup.states[key]=old;return old;
};
global.QCleanup.noteAudio=function(flavor,name,props){global.QCleanup.state(flavor,name,props);};
global.QCleanup.audio=function(flavor,name,props){
 var p=global.QCleanup.state(flavor,name,props);if(p.file!="none")throw "Cleanup audio only supports original none/reset requests";
 var time=global.QImages.number(p.time),delay=global.QImages.number(p.delay);
 if(delay!=0)throw "Cleanup stop delay requires implementation";
 if(name=="music01"){
  if(time>0)global.kag.bgm.fadeOut(%[time:time]);else global.kag.bgm.stop();
 }else{
  var b=global.kag.se[+name.substr(2)];if(time>0)b.fadeOut(%[time:time]);else b.stop();
 }
 global.QReader.trace("cleanup_audio",name+" time="+time);
};
global.QCleanup.message=function(props,hasText){
 var m=global.kag.fore.messages[0];
 if(props.clear=="def" || props.trans=="cls")m.clear();
 if(props.fontsize!==void){var size=props.fontsize.split(":");if(size.count>1 && size[0]!=size[1])throw "Non-square cleanup font";m.setFont(%[size:+size[0]]);}
 if(props.show!==void || props.clear=="def"){
  var show=hasText || props.show=="true";
  global.QReader.sourceMessageShow=show;
  m.visible=show;
  if(!show)global.QReader.frame.visible=false;
  else if(global.QReader.frameMode=="full")global.QReader.setFrame("full");
 }
};
global.QCleanup.clearImage=function(flavor,name){
 if(name.substr(0,2)=="bg"){
  var id=+name.substr(2),p=global.QCleanup.copy(global.QCleanupData.defaults[flavor].image);p.clear="def";
  global.QImages.update(id,p);global.QFx.imageProps[id]=global.QCleanup.copy(p);
  var r=global.QImages.get(id);if(r.prepared!==void){invalidate r.prepared;r.prepared=void;}
  if(id==4 && global.QFx.flashLayer!==void){invalidate global.QFx.flashLayer;global.QFx.flashLayer=void;}
 }else{
  // Owned presentation layers can be registered by later source renderers.
  // Unimplemented face/ABM renderers are not declared complete by this reset.
  var l=global.QCleanup.layers[name];if(l!==void)l.visible=false;
  if(name=="effect" || name=="ef01" || name=="ef02" || name=="textani"){global.kag.fore.layers[15].visible=false;if(typeof global.QFx.effectUpdate!="undefined")global.QFx.effectUpdate(%[clear:"def"],name);}
 }
};
global.QCleanup.layers=%[];
global.QCleanup.refresh=function(flavor,names,hasText){
 var merged=%[],order=global.QCleanupData.refresh_order[flavor];global.QCleanup.lastOrder=[];
 for(var i=0;i<names.count;i++){
  var commands=global.QCleanupData.programs[flavor][names[i]].commands;
  for(var j=0;j<commands.count;j++){
   var c=commands[j];if(c.name=="sentence")continue;
   if(merged[c.name]===void)merged[c.name]=%[];
   // clear resets this object's pending table at its original source position.
   if(c.props.clear=="def")(global.Dictionary.clear incontextof merged[c.name])();
   (global.Dictionary.assign incontextof merged[c.name])(c.props,false);
  }
 }
 for(var step=0;step<order.count;step++){
  var kind=order[step],objects=global.QCleanupData.objects[flavor],keys=[],all=global.QCleanupData.object_names[flavor];
  for(var n=0;n<all.count;n++)if(objects[all[n]]==kind && merged[all[n]]!==void)keys.push(all[n]);
  for(var i=0;i<keys.count;i++){
   var name=keys[i],p=merged[name];global.QCleanup.lastOrder.push(name);
   if(kind=="music" || kind=="sound"){global.QCleanup.audio(flavor,name,p);continue;}
   if(kind=="chara8e"){
    // TJS interprets "08"/"09" as octal strings. Parse decimal digits.
    global.QActors.update((+name.charAt(5))*10+(+name.charAt(6)),%[clear:"def",storage:""],flavor);continue;
   }
   var value=global.QCleanup.state(flavor,name,p);
   if(kind=="format"){
    global.QReader.formatProps=global.QCleanup.copy(value);
    if(value.trans=="mute")global.QReader.stopVoice("source_format_reset");
    global.kag.se[0].pan=int((global.QImages.number(value.pan)-50)*2);
   }else if(kind=="message")global.QCleanup.message(p,hasText);
   else if(kind=="image" || kind=="face")global.QCleanup.clearImage(flavor,name);
   else if(kind=="camera")global.kag.tagHandlers.stopquake(%[]);
   else throw "Unimplemented original cleanup object: "+name;
  }
 }
 global.QReader.trace("cleanup",flavor+" "+names.join("/")+" order="+global.QCleanup.lastOrder.join(","));
};
global.QCleanup.resetChapter=function(){global.QCleanup.states=%[];global.QCleanup.stateKeys=[];global.QCleanup.lastOrder=[];};
global.QCleanup.onStore=function(flags,options){
 flags.qlieCleanup=[];
 for(var i=0;i<global.QCleanup.stateKeys.count;i++){var k=global.QCleanup.stateKeys[i];flags.qlieCleanup.push([k,global.QCleanup.copy(global.QCleanup.states[k])]);}
};
global.QCleanup.onRestore=function(flags,clear,options){
 global.QCleanup.states=%[];global.QCleanup.stateKeys=[];
 if(flags.qlieCleanup!==void)for(var i=0;i<flags.qlieCleanup.count;i++){var pair=flags.qlieCleanup[i];global.QCleanup.stateKeys.push(pair[0]);global.QCleanup.states[pair[0]]=global.QCleanup.copy(pair[1]);}
};
global.kag.addPlugin(global.QCleanup);
[endscript]
[return]
