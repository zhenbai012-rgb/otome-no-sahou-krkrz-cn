; Original SceneSkipjudge -> source menu -> original FilejumpName branch.
[iscript]
global.QScenes=%[current:"",lock:0,layers:[],file:"",resume:"",active:false];
if(global.sf.qSceneSeen===void)global.sf.qSceneSeen=%[];
global.QScenes.complete=function(){
 var q=global.QScenes;if(q.current!=""){global.sf.qSceneSeen[q.current]=1;global.kag.saveSystemVariables();}
};
global.QScenes.checkpoint=function(file,lock){
 global.QScenes.complete();global.QScenes.current=file;global.QScenes.lock=+lock;
};
global.QScenes.judge=function(file){
 var q=global.QScenes;
 if(q.current!="" && q.current!=file)global.QScenes.complete();
 q.current=file;global.QReader.sceneStart(file);
 global.Q.ResultInt=(+global.QReader.setting("SceneSkipMenu")) && global.sf.qSceneSeen[file] && global.QScenes.lock==0?1:0;
 global.Q.ResultBtnInt[0]=0;
 global.QReader.trace("scene_judge","file="+file+" eligible="+global.Q.ResultInt);
};
global.kag.tagHandlers.qscene=function(elm){global.QScenes.open(elm.file,"");return -2;};
global.QScenes.close=function(){
 var q=global.QScenes;for(var i=0;i<q.layers.count;i++)invalidate q.layers[i];q.layers=[];q.active=false;
 if(global.QReader.modal=="scene")global.QReader.modal="";
};
global.QScenes.choose=function(skip){
 if(typeof global.QTransitions!="undefined"){
  if(global.QTransitions.locked())return;
  // No 之后接的是剧情侧 fade:anime（シャッターオープン縦），它会走 QFx.beginScene，
  // 把这里的捕获当成 oldScene。所以必须用 QFx.snapshot()——它会先隐藏消息框、
  // 系统按钮和阅读器框体再抓图；用 QTransitions.before() 会把消息框一起拍进去，
  // 结果快门开后上半屏是空的、下半屏露出一条紫色消息框（实机复现）。
  if(!skip && +global.QReader.setting("EffectSpeed"))
   global.QTransitions.sceneOld=(typeof global.QFx!="undefined" && global.QFx.snapshot!==void)
    ?global.QFx.snapshot():global.QTransitions.before();
 }
 global.Q.ResultBtnInt[0]=skip?1:0;
 global.QScenes.close();global.SysButtons.setVisible(true);global.kag.conductor.trigger("scene_menu");
};
global.QScenes.open=function(file,resume){
 var previous=typeof global.QTransitions=="undefined"?void:global.QTransitions.before();
 var q=global.QScenes;global.QScenes.close();q.file=file;q.resume=resume;q.active=true;global.QReader.modal="scene";
 var scene=global.QReaderData.scenes[file];
 if(scene===void)throw "Scene metadata missing: "+file;
 global.QReader.auto=false;global.QReader.updateAutoButton();global.QReader.stopVoice("scene_menu");
 global.SysButtons.setVisible(false);
 if(scene.background!=""){
  var l=new global.Layer(global.kag,global.kag.fore.base);l.loadImages(scene.background);l.setPos(0,0);l.setSize(1280,720);l.absolute=2000900;l.visible=true;l.hitThreshold=256;q.layers.push(l);
 }
 for(var i=0;i<global.QReaderData.scene_menu.count;i++){
  var o=global.QReaderData.scene_menu[i],name=o.name;
  if(name=="SkipMenu_Date" || name=="SkipMenu_Scene" || name=="SkipMenu_Text"){
   var text=name=="SkipMenu_Date"?scene.date:(name=="SkipMenu_Scene"?scene.title:scene.summary.join("[r]"));
   var l=global.QReader.textLayer(o.x,o.y,name=="SkipMenu_Text"?700:900,name=="SkipMenu_Text"?300:50);
   global.QReader.writeText(l,"",text,name=="SkipMenu_Text"?24:28);l.absolute=2002000;l.visible=true;q.layers.push(l);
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
