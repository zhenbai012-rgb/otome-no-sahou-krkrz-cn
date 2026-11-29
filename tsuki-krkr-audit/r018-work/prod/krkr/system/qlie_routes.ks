; Original root/select label programs, including real branch fall-through.
[iscript]
Scripts.execStorage("system/qlie_route_data.tjs");
// Original AVG/header.s -> Avg_Create and AVG/footer.s -> Avg_Free. The
// converter emits enter/leave at those real positions. Avg_InitFlag is the
// model for initialized; object state is released only at a chapter boundary.
global.QChapter=%[initialized:false,restored:false,flavor:""];
global.QChapter.enter=function(flavor){
 var q=global.QChapter;if(q.initialized)return;
 if(q.restored){q.restored=false;q.initialized=true;q.flavor=flavor;global.Debug.message("QLIE_CHAPTER enter_restored flavor="+flavor);return;}
 if(typeof global.QFx!="undefined")global.QFx.resetChapter();
 if(typeof global.QImages!="undefined")global.QImages.resetChapter();
 if(typeof global.QActors!="undefined")global.QActors.resetChapter();
 if(typeof global.QAudio!="undefined")global.QAudio.resetChapter();
 if(typeof global.QFaces!="undefined")global.QFaces.resetChapter();
 if(typeof global.QCleanup!="undefined")global.QCleanup.resetChapter();
 q.initialized=true;q.flavor=flavor;
 global.Debug.message("QLIE_CHAPTER enter flavor="+flavor+" oldScene="+int(typeof global.QFx!="undefined" && global.QFx.oldScene!==void));
};
global.QChapter.leave=function(flavor){
 var q=global.QChapter;if(!q.initialized)return;
 if(typeof global.QFaces!="undefined")global.QFaces.resetChapter();
 if(typeof global.QReader!="undefined")global.QReader.chapterLeave();
 if(typeof global.QAudio!="undefined")global.QAudio.resetChapter();
 if(typeof global.QActors!="undefined")global.QActors.resetChapter();
 if(typeof global.QImages!="undefined")global.QImages.resetChapter();
 if(typeof global.QFx!="undefined")global.QFx.resetChapter();
 if(typeof global.QCleanup!="undefined")global.QCleanup.resetChapter();
 q.initialized=false;q.restored=false;
 global.Debug.message("QLIE_CHAPTER leave flavor="+flavor+" oldScene="+int(typeof global.QFx!="undefined" && global.QFx.oldScene!==void));
};
// Title/new-game entry must not inherit the previous chapter's init flag.
global.QChapter.resetHard=function(){global.QChapter.initialized=true;global.QChapter.leave("reset");};
global.QChapter.onRestore=function(flags,clear,options){global.QChapter.initialized=true;global.QChapter.restored=true;global.Debug.message("QLIE_CHAPTER restore");};
global.QRoutes=%[route:"root",home:"",selectFile:"select",selectLabel:"",branchLabel:"",params:[],keys:[],persistent:[],stack:[],ui:[],buttons:[],active:false,exists:0];
global.QRoutes.norm=function(s){s=s.replace(/\\/g,"/").toLowerCase();s=s.replace(/^scenario\//,"").replace(/\.s$/,"" ).replace(/\.ks$/,"");return s;};
global.QRoutes.label=function(s){return s.replace(/^@@?/,"").toLowerCase();};
global.QRoutes.value=function(s){if(s===void || s=="")return "";if(s.charAt(0)=='"')return s.substr(1,s.length-2);return global.Scripts.eval("global."+s.replace(/^#/,"Q."));};
global.QRoutes.eval=function(s){return global.Scripts.eval(s.replace(/\bQ\./g,"global.Q.").replace(/global.Q.ResultInt\[0\]/g,"global.QRoutes.exists"));};
global.QRoutes.declare=function(args,shared=false){
 var q=global.QRoutes,typ=args[0];for(var i=1;i<args.count;i++){var raw=args[i].replace(/^#/,""),m=raw.indexOf("[")>=0?[raw,raw.substring(raw.indexOf("[")+1,raw.indexOf("]"))]:null,name=raw.replace(/\[.*$/," ").replace(/\s/g,"");if(name=="AfterOpen")name="Afteropen";
  if(q.keys.find(name)<0)q.keys.push(name);if(shared && q.persistent.find(name)<0)q.persistent.push(name);
  if(global.Q[name]!==void)continue;if(shared && global.sf.routeValues!==void && global.sf.routeValues[name]!==void){global.Q[name]=global.sf.routeValues[name];continue;}
  if(m!==null){var a=[];for(var j=0;j<+m[1];j++)a.push(0);global.Q[name]=a;}else global.Q[name]=typ=="str"?"":0;
 }
};
global.QRoutes.persist=function(){var q=global.QRoutes,d=%[];for(var i=0;i<q.persistent.count;i++){var n=q.persistent[i];d[n]=global.Q[n];}global.sf.routeValues=d;global.kag.saveSystemVariables();};
global.QRoutes.move=function(file,label="MAIN"){
 var q=global.QRoutes;file=q.norm(file);if(file=="script/apriltitle/main"){global.QMedia.openApril();return;}if(global.QRouteData.programs[file]!==void){q.run(file,label);return;}
 if(global.QReader.units(file)===void)throw "Original route chapter is absent: "+file;
 var labels=global.QRouteData.chapter_labels[file],exact=labels===void?void:labels[q.label(label)];if(exact===void)throw "Original chapter label is absent: "+file+":"+label;
 q.home=file;global.QReader.modal="";global.SysButtons.setVisible(true);global.kag.process("scenario/"+file+".ks","*"+exact,false);
};
global.QRoutes.run=function(file,label=void,from=void){
 var q=global.QRoutes,p=global.QRouteData.programs[file];if(p===void)throw "Missing original route program: "+file;
 var pc=from!==void?from:p.labels[q.label(label===void?"MAIN":label)],caseValue=void;
 if(pc===void)throw "Missing original route label: "+file+":"+label;
 for(var steps=0;pc<p.ops.count && steps<4096;steps++){
  var o=p.ops[pc++],a=o.args;
  if(o.tag=="eval"){q.eval(o.expr);if(o.expr.indexOf("Q.SystemVoice=")==0 && typeof global.QSysVoice!="undefined")global.QSysVoice.adoptRoute(global.Q.SystemVoice);continue;}
  if(o.tag=="if"){if(!q.eval(o.expr))pc=o.end;continue;}
  if(o.tag=="else"){pc=o.end;continue;}
  if(o.tag=="end" || o.tag=="caseelse")continue;
  if(o.tag=="case"){caseValue=q.eval(o.expr);continue;}
  if(o.tag=="ans"){var match=false;for(var i=0;i<a.count;i++)if(q.value('"'+a[i]+'"')==caseValue)match=true;if(!match){while(pc<p.ops.count && p.ops[pc].tag!="ans" && p.ops[pc].tag!="caseelse" && p.ops[pc].tag!="end")pc++;}continue;}
  if(o.tag=="gvar" || o.tag=="svar" || o.tag=="var"){q.declare(a,o.tag=="svar");continue;}
  if(o.tag=="vexs"){q.exists=global.Q[a[0].replace(/^#/,"")]===void?0:1;continue;}
  if(o.tag=="del"){delete global.Q[a[0].replace(/^#/,"")];continue;}
  if(o.tag=="init"){for(var i=0;i<a.count;i++){var n=a[i].replace(/^#/,""),v=global.Q[n];if(typeof v=="Object")for(var j=0;j<v.count;j++)v[j]=0;else global.Q[n]=0;}continue;}
  if(o.tag=="ret"){if(q.stack.count){var r=q.stack.pop();q.run(r.file,void,r.pc);}return;}
  if(o.tag=="scp" && a[0]=="sys"){q.persist();global.QTitle.open(false);return;}
  if(o.tag=="r"){q.persist();global.QTitle.open(false);return;}
  if(o.tag=="sub" || o.tag=="jmp"){
   var target=a[0],native=target.indexOf("@@!")==0?target.substr(3):"";
   if(native=="Avg_SetRouteParam"){q.params=[];for(var i=2;i<a.count;i++)q.params.push(a[i]);continue;}
   if(native=="SelectReturn"){var i=+global.Q.ResultBtnInt[0],lab=q.selectLabel+"_"+i;if(q.params.count>1 && q.params[1]!="")lab+="_"+q.params[1];var f=q.params[0]=="Route"?q.route:q.params[0]=="Home" || q.params[0]==""?q.home:q.norm(q.params[0]);q.move(f,lab);return;}
   if(native=="BranchReturn"){var f=q.params[1]=="Route"?q.route:q.home;q.move(f,q.branchLabel+"_"+(+q.params[0]));return;}
   if(native=="GameValueInit" || native=="GameValueReset"){q.run("value","!"+native);continue;}
   if(native=="Avg_Free" || native=="Avg_Create")continue;
   if(native=="SubTop" && a[1].indexOf("RouteSelect")>=0){q.uiReturn=%[file:file,pc:pc];q.openSelect();return;}
   if(native=="RouteSelect"){pc=p.labels["!routeselect"];continue;}
   if(target.indexOf("@@")==0){
    var dst=a.count>1 && a[1]!="" && a[1]!="self"?q.norm(a[1]):file;
    if(target=="@@TOP" && (dst=="ed_movie" || dst=="aftered_movie")){q.stack.push(%[file:file,pc:pc]);q.endrollName=a.count>2?a[2]:"";q.move(dst,"MAIN");return;}
    if(dst==file){pc=p.labels[q.label(target)];if(pc===void)throw "Unresolved route label: "+target;continue;}
    q.move(dst,target=="@@TOP"?"MAIN":target);return;
   }
   var lab=global.Q[target],dst=a[1]=="_RouteFile"?q.route:a[1]=="_SelectFile"?q.selectFile:q.norm(a[1]);q.move(dst,lab);return;
  }
  throw "Unimplemented original route instruction: "+o.source;
 }
};
global.QRoutes.start=function(kind="root",reset=false){var q=global.QRoutes;if(typeof global.QChapter!="undefined")global.QChapter.resetHard();q.route=kind;q.selectFile=kind=="root"?"select":"selectafter";q.stack=[];q.run("value","!GameValueInit");if(reset){var names=["lunflag","minflag","mizflag","yurflag"];for(var i=0;i<names.count;i++)global.Q[names[i]]=0;global.Q.RouteName="";}q.run(kind,"MAIN");};
global.QRoutes.advance=function(file){var q=global.QRoutes;file=q.norm(file);if(file.indexOf("アフター/")==0){q.route="rootafter";q.selectFile="selectafter";}else if(file.indexOf("エイプリル/")==0)q.route="rootapril";q.run(q.route,file.split("/").pop()+"_end");};
global.QRoutes.choose=function(file,group,index){var q=global.QRoutes;q.home=file;q.route=file.indexOf("アフター/")==0?"rootafter":"root";q.selectFile=q.route=="root"?"select":"selectafter";q.selectLabel=file.split("/").pop()+"_sel"+group;q.params=[];global.Q.ResultBtnInt[0]=index;q.run(q.selectFile,q.selectLabel+"_"+index);};
global.QRoutes.branch=function(file,n=1){var q=global.QRoutes;q.home=file;q.route=file.indexOf("アフター/")==0?"rootafter":"root";q.selectFile=q.route=="root"?"select":"selectafter";q.branchLabel=file.split("/").pop()+"_Branch"+n;q.params=[];q.run(q.selectFile,q.branchLabel);};
global.QRoutes.routeSplit=function(){global.QRoutes.run(global.QRoutes.selectFile,"RouteBunki");};
global.QRoutes.onStore=function(flags,options){var q=global.QRoutes,d=%[];for(var i=0;i<q.keys.count;i++)d[q.keys[i]]=global.Q[q.keys[i]];flags.qlieRoute=%[values:d,keys:q.keys,persistent:q.persistent,route:q.route,home:q.home,selectFile:q.selectFile,stack:q.stack];};
global.QRoutes.onRestore=function(flags,clear,options){var q=global.QRoutes;if(flags.qlieRoute===void){q.run("value","!GameValueInit");q.route=global.QReader.current!==void && global.QReader.current.key.indexOf("アフター/")==0?"rootafter":"root";return;}var d=flags.qlieRoute;q.keys=d.keys;q.persistent=d.persistent;q.route=d.route;q.home=d.home;q.selectFile=d.selectFile;q.stack=d.stack;for(var i=0;i<q.keys.count;i++)global.Q[q.keys[i]]=d.values[q.keys[i]];};
global.QRoutes.closeSelect=function(){var q=global.QRoutes;q.active=false;q.timer.enabled=false;for(var i=0;i<q.buttons.count;i++){global.QABMP.release(q.buttons[i].owner);invalidate q.buttons[i].surface;invalidate q.buttons[i];}q.buttons=[];if(q.back!==void){global.QABMP.release(q.back);q.back=void;}for(var i=0;i<q.ui.count;i++)invalidate q.ui[i];q.ui=[];};
global.QRoutes.chooseAfter=function(code){var q=global.QRoutes;q.closeSelect();global.QReader.modal="";if(code=="Back"){q.persist();global.QTitle.open(false);return;}global.Q.ResultBtnStr[0]=code;var r=q.uiReturn;q.run(r.file,void,r.pc);};
class QRouteButton extends Layer {
 var spec,owner,surface,state=0,at=0,shownAt=0,pressed=false;
 function QRouteButton(o,time){super.Layer(global.kag,global.kag.fore.base);spec=o;var h=o.hit;setImageSize(h.size[0],h.size[1]);setSize(h.size[0],h.size[1]);setPos(o.x+h.offset[0]-width*h.anchor[0]/100,o.y+h.offset[1]-height*h.anchor[1]/100);face=global.dfAlpha;fillRect(0,0,width,height,0);hitThreshold=0;absolute=2401000+o.priority;visible=false;shownAt=time;at=time;owner=%[live:true,project:true,priority:2400000+o.priority,matrix:global.QABMP.pose(o.x,o.y,0,1,1,1,0,0,0)];surface=global.QABMP.layer(1,1);}
 function draw(now){if(now<shownAt)return;visible=true;if(state==0 && now-at>=spec.enter_time){state=1;at+=spec.enter_time;}var motion=state==0?0:spec.motions[state==1?"*OffMouse":state==2?"*OnMouse":"*OnMouseDown"];if(motion===void)motion=0;global.QABMP.render(owner,global.QABMPData.aliases[spec.alias],now-at,surface,[],spec.replacements,motion);}
 function setState(n){state=n;at=global.System.getTickCount();}
 function onMouseEnter(){setState(2);}function onMouseLeave(){pressed=false;setState(1);}
 function onMouseDown(x,y,b,s){if(b==global.mbLeft){pressed=true;setState(3);}}
 function onMouseUp(x,y,b,s){if(b==global.mbLeft && pressed){pressed=false;if(x>=0 && y>=0 && x<width && y<height)global.QRoutes.chooseAfter(spec.action=="Back"?"Back":spec.argument);else setState(1);}}
}
global.QRoutes.openSelect=function(){var q=global.QRoutes;q.closeSelect();q.active=true;global.QReader.modal="route";global.SysButtons.setVisible(false);q.started=global.System.getTickCount();q.back=%[live:true,project:true,priority:2399999,matrix:global.QABMP.pose(0,0,0,1,1,1,0,0,0)];q.surface=global.QABMP.layer(1280,720);q.ui.push(q.surface);var ordinal=0;for(var i=0;i<global.QRouteData.route_select.count;i++){var o=global.QRouteData.route_select[i];if(o.action!="")q.buttons.push(new global.QRouteButton(o,q.started+2000+100*(ordinal++)));}q.timer.enabled=true;};
global.QRoutes.tick=function(){var q=global.QRoutes;if(!q.active)return;var now=global.System.getTickCount();global.QABMP.render(q.back,global.QABMPData.aliases['script/routeselect/back.b'],now-q.started,q.surface);for(var i=0;i<q.buttons.count;i++)q.buttons[i].draw(now);};
global.QRoutes.timer=new global.QFrameClock(global.QRoutes.tick);global.QRoutes.timer.interval=1000.0/30;global.QRoutes.timer.enabled=false;
global.kag.addPlugin(global.QChapter);
global.kag.addPlugin(global.QRoutes);
[endscript]
[return]
