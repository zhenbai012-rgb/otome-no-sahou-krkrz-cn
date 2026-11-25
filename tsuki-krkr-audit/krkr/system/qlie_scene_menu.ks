; Original SceneSkipjudge -> source menu -> original FilejumpName branch.
[iscript]
global.QScenes=%[current:"",lock:0,layers:[],file:"",resume:"",active:false,exiting:false,visit:0,exitVisit:0,visitLocked:false,prevSkip:0,prevAuto:false,snapshotVisit:0];
if(global.sf.qSceneSeen===void)global.sf.qSceneSeen=%[];

// UI-only QLIE font cells. KAG MessageLayer places first-line leading above
// its text; QLIE's [pi,0,8] is inter-line pitch, with the first cell at y=0.
// Rasterize binary at 2^FontAA and average back, then apply native style passes.
global.QScenes.text=function(o,f,text,spec=void){
 var a=f.area,w=a[2]-a[0],h=a[3]-a[1],l=new global.Layer(global.kag,global.kag.fore.base);
 l.setImageSize(w,h);l.setSize(w,h);l.setPos(o.x+a[0],o.y+a[1]);l.face=global.dfAlpha;l.fillRect(0,0,w,h,0);l.hitThreshold=256;l.qSourceName=o.name;
 if(spec===void)spec=global.QReaderData.scene_menu_font;
 var flags=spec.style,aa=spec.antialias,factor=1<<aa;
 if(aa<0 || aa>3 || (flags&~15))throw "Unsupported source menu font style";
 var face=global.CFG.fontFace(),size=f.font_size,pitch=spec.pitch;
 var color=spec.style_color;
 l.qFontStyle=flags;l.qFontAA=aa;l.qFontFactor=factor;l.qFontColor=color;l.qFirstLeading=spec.first_line_leading;
 if(text=="")return l;
 var high=new global.Layer(global.kag,global.kag.fore.base);high.visible=false;high.setImageSize(w*factor,h*factor);high.setSize(w*factor,h*factor);high.face=global.dfAlpha;high.fillRect(0,0,w*factor,h*factor,0);
 high.font.face=face;high.font.height=size*factor;high.font.bold=(flags&spec.style_bits.bold)!=0;
 var rows=global.QLIESplitR(text);
 for(var j=0;j<rows.count;j++){
  var s=rows[j],length=0;
  for(var i=0;i<s.length;i++){var code=#s.charAt(i);length+=size*((code<0x80 || (code>=0xff61 && code<=0xff9f))?0.5:1)+pitch[0];}
  var x=f.align=="center"?int((w-length)/2):0,y=j*(size+pitch[1])+spec.first_line_leading;
  for(var i=0;i<s.length;i++){
   var ch=s.charAt(i),code=#ch;high.drawText(int(x*factor),int(y*factor),ch,0xffffff,255,false);
   x+=size*((code<0x80 || (code>=0xff61 && code<=0xff9f))?0.5:1)+pitch[0];
  }
 }
 var ink=new global.Layer(global.kag,global.kag.fore.base);ink.visible=false;ink.setImageSize(w,h);ink.setSize(w,h);ink.face=global.dfAlpha;ink.fillRect(0,0,w,h,0);
 ink.stretchCopy(0,0,w,h,high,0,0,w*factor,h*factor,global.stAreaAvg);invalidate high;
 ink.holdAlpha=true;ink.face=global.dfMain;ink.fillRect(0,0,w,h,0xffffff);ink.face=global.dfAlpha;
 var border=new global.Layer(global.kag,global.kag.fore.base);border.visible=false;border.setImageSize(w,h);border.setSize(w,h);border.face=global.dfAlpha;border.copyRect(0,0,ink,0,0,w,h);border.holdAlpha=true;
 if(flags&spec.style_bits.shadow){border.face=global.dfMain;border.fillRect(0,0,w,h,0);border.face=global.dfAlpha;l.operateRect(spec.shadow_offset[0],spec.shadow_offset[1],border,0,0,w,h,global.omAlpha,spec.shadow_alpha);}
 if(flags&spec.style_bits.outline){
  border.face=global.dfMain;border.fillRect(0,0,w,h,color);border.face=global.dfAlpha;
  var radius=(flags&spec.style_bits.wide_outline)?2:1;
  for(var dy=-radius;dy<=radius;dy++)for(var dx=-radius;dx<=radius;dx++)if((dx || dy) && (radius==1 || dx*dx+dy*dy<=radius*radius))l.operateRect(dx,dy,border,0,0,w,h,global.omAlpha,255);
 }
 l.operateRect(0,0,ink,0,0,w,h,global.omAlpha,255);invalidate ink;invalidate border;
 return l;
};
global.QScenes.resetFlow=function(){
 var q=global.QScenes;q.current="";q.pending="";q.lock=0;q.exiting=false;global.QReader.uiSuppressed=false;
 if(typeof global.QTransitions!="undefined"){
  global.QTransitions.pendingResume=void;
  if(global.QTransitions.sceneOldHeld && global.QTransitions.sceneOld!==void)invalidate global.QTransitions.sceneOld;
  global.QTransitions.sceneOld=void;global.QTransitions.sceneOldVisit=void;global.QTransitions.sceneOldHeld=false;
 }
};
global.QScenes.complete=function(){
 var q=global.QScenes;if(q.pending!=""){global.sf.qSceneSeen[q.pending]=1;global.kag.saveSystemVariables();global.QReader.trace("scene_complete",q.pending);q.pending="";}
};
global.QScenes.checkpoint=function(file,lock,index=0){
 var q=global.QScenes,key=file+"#"+index;
 // Only a subsequent checkpoint in the same normal flow completes the
 // previous segment. Returning to title/load/replay clears pending first.
 q.complete();q.current=key;q.pending=key;q.lock=+lock;
 global.QReader.trace("scene_checkpoint",key+" lock="+q.lock);
};
global.QScenes.judge=function(file){
 var q=global.QScenes,key=q.current!=""?q.current:file+"#0";
 global.QReader.sceneStart(file);
 global.Q.ResultInt=(+global.QReader.setting("SceneSkipMenu")) && global.sf.qSceneSeen[key] && q.lock==0?1:0;
 global.Q.ResultBtnInt[0]=0;
 global.QReader.trace("scene_judge","key="+key+" eligible="+global.Q.ResultInt);
};
global.kag.tagHandlers.qscene=function(elm){global.QScenes.open(elm.file,"");return -2;};
global.QScenes.close=function(){
 var q=global.QScenes;for(var i=0;i<q.layers.count;i++)invalidate q.layers[i];q.layers=[];q.active=false;
 if(global.QReader.modal=="scene")global.QReader.modal="";
};
global.QScenes.choose=function(skip){
 var q=global.QScenes;
 if(!q.active || q.visitLocked)return;
 q.visitLocked=true;var exitOld=void,visit=q.visit;q.exitVisit=visit;
 if(typeof global.QTransitions!="undefined"){
  if(global.QTransitions.locked()){q.visitLocked=false;return;}
  // Hold the complete menu visibly across the script's initialization/wait.
  if(!skip && +global.QReader.setting("EffectSpeed")){
   exitOld=global.QTransitions.before();exitOld.absolute=4000000;exitOld.hitThreshold=256;exitOld.visible=true;
   global.QTransitions.sceneOld=exitOld;global.QTransitions.sceneOldVisit=visit;global.QTransitions.sceneOldHeld=true;
   exitOld=void;
  }
 }
 global.Q.ResultBtnInt[0]=skip?1:0;
 global.QScenes.close();global.QScenes.exiting=true;global.QReader.uiSuppressed=true;
 global.QReader.inputUntil=global.System.getTickCount();
 // Misc_RestoryPlayState after the owned exit transaction, not before it.
 if(typeof global.QTransitions!="undefined"){
  global.QTransitions.pendingResume=function(){
   var s=global.QScenes;if(s.visit!=s.exitVisit)return;
   s.exiting=false;global.QReader.uiSuppressed=false;
   if(global.QReader.modal=="" && !(typeof global.QTitle!="undefined" && global.QTitle.active))global.SysButtons.setVisible(true);
   if(+global.QReader.setting("KeepSkip") && s.prevSkip && (s.prevSkip!=4 || global.kag.skipKeyPressing()))global.kag.skipMode=s.prevSkip;
   if(+global.QReader.setting("KeepAutoPlay") && s.prevAuto){global.QReader.auto=true;global.QReader.updateAutoButton();}
  };
  global.QTransitions.timer.enabled=true;
 }
 global.QReader.trace("scene_choose","visit="+q.visit+" skip="+int(skip)+" restoreSkip="+q.prevSkip+" restoreAuto="+int(q.prevAuto));
 global.kag.conductor.trigger("scene_menu");
};
global.QScenes.open=function(file,resume){
 var previous=typeof global.QTransitions=="undefined"?void:global.QTransitions.before();
 var q=global.QScenes;global.QScenes.close();q.visit++;q.visitLocked=false;q.file=file;q.resume=resume;q.active=true;global.QReader.modal="scene";
 var scene=global.QReaderData.scenes[file];
 if(scene===void)throw "Scene metadata missing: "+file;
 q.prevSkip=global.kag.skipMode;q.prevAuto=global.QReader.auto;
 if(global.QReader.skipButtonActive)global.QReader.stopButtonSkip("scene");else if(global.kag.skipMode)global.kag.cancelSkip();
 global.QReader.auto=false;global.QReader.updateAutoButton();global.QReader.stopVoice("scene_menu");
 global.SysButtons.setVisible(false);
 if(scene.background!=""){
  var l=new global.Layer(global.kag,global.kag.fore.base);l.loadImages(scene.background);l.setPos(0,0);l.setSize(1280,720);l.absolute=2000900;l.visible=true;l.hitThreshold=256;q.layers.push(l);
 }
 for(var i=0;i<global.QReaderData.scene_menu.count;i++){
  var o=global.QReaderData.scene_menu[i],name=o.name;
  if(name=="SkipMenu_Date" || name=="SkipMenu_Scene" || name=="SkipMenu_Text"){
   var text=name=="SkipMenu_Date"?scene.date:(name=="SkipMenu_Scene"?scene.title:scene.summary.join("[r]"));
   var f=global.QReaderData.scene_text[name],a=f.area;
   var l=global.QScenes.text(o,f,text);l.absolute=2000000+o.priority;l.visible=true;q.layers.push(l);
  }else if(o.action!=""){
   var l=new global.QSourceButton(o,function(s){
    if(s.name.indexOf("SkipMenu_Button[")==0){global.QScenes.choose((+s.argument)==1);}
    else if(s.name=="SkipMenu_SysButton[0]")global.SysButtons.exec("qsave");
    else if(s.name=="SkipMenu_SysButton[1]")global.SysButtons.exec("qload");
    else if(s.name=="SkipMenu_SysButton[2]")global.SysButtons.exec("back");
    else if(s.name=="SkipMenu_SysButton[3]")global.SysButtons.exec("save");
    else if(s.name=="SkipMenu_SysButton[4]")global.SysButtons.exec("loadmenu");
    else if(s.name=="SkipMenu_SysButton[5]")global.SysButtons.exec("config");
    else if(s.name=="SkipMenu_SysButton[6]")global.SysButtons.exec("log");
   });l.absolute=2000000+o.priority;q.layers.push(l);l.visible=true;
  }else{
   var arts=global.QReader.makeArt(o,2000000);
   for(var j=0;j<arts.count;j++){arts[j].visible=true;arts[j].hitThreshold=256;q.layers.push(arts[j]);}
  }
 }
 for(var i=0;i<scene.icons.count;i++){var l=new global.Layer(global.kag,global.kag.fore.base);l.loadImages(scene.icons[i]);l.setSize(l.imageWidth,l.imageHeight);l.setPos(620-(scene.icons.count-1)*28+i*56,105);l.absolute=2000920;l.visible=true;l.hitThreshold=256;q.layers.push(l);}
 global.kag.conductor.wait(%[scene_menu:function(){global.kag.notifyRun();}]);
 global.kag.notifyStable();
 if(previous!==void)global.QTransitions.play("scene_enter",global.QTransitionData.flow.scene.enter_time,previous,void,0);
};
[endscript]
[return]
