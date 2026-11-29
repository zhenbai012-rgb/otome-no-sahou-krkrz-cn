; Original single Face object; exact file chosen after Chara8e refresh.
[iscript]
Scripts.execStorage("system/qlie_face_data.tjs");
global.QFaces=%[props:%[],pending:%[],flavor:"avg",loaded:"",sourceFile:"",shown:false,name:"",start:0,time:0,from:[0,0,100,100],to:[0,0,100,100]];
global.QFaces.layer=new global.Layer(global.kag,global.kag.fore.base);global.QFaces.layer.visible=false;global.QFaces.layer.type=global.ltAlpha;global.QFaces.layer.hitThreshold=256;
global.QFaces.raw=new global.Layer(global.kag,global.kag.fore.base);global.QFaces.raw.visible=false;
global.QFaces.resetChapter=function() {
 var q=global.QFaces;q.timer.enabled=false;
 q.layer.visible=false;q.raw.visible=false;
 q.props=%[];q.pending=[];q.loaded="";q.sourceFile="";q.shown=false;q.name="";q.start=0;q.time=0;
 q.from=[0,0,100,100];q.to=[0,0,100,100];
};
global.QFaces.identity=function(s,f){if(s=="")return "";var a=global.QFaceData.flavors[f].aliases;if(a[s]!==void)s=a[s];s=s.replace(/仐/g,"＠").split("＠")[0];if(a[s]!==void)s=a[s];return s;};
global.QFaces.sample=function(now){var q=global.QFaces,t=q.time<=0?1:global.QImages.ease(q.props.move,(now-q.start)/q.time),v=[];for(var i=0;i<q.from.count;i++)v.push(q.from[i]+(q.to[i]-q.from[i])*t);return v;};
global.QFaces.sync=function(){var q=global.QFaces;if(typeof global.QReader=="undefined")return;q.layer.visible=q.shown && global.QReader.sourceMessageShow && !global.kag.messageLayerHiding && global.QReader.modal=="" && !(typeof global.CFG!="undefined" && global.CFG.isOpen) && !(typeof global.SL!="undefined" && global.SL.isOpen);};
global.QFaces.draw=function(now){
 var q=global.QFaces,l=q.layer,p=q.props;q.sync();if(q.loaded=="")return;
 var v=q.sample(now),w=q.raw.imageWidth,h=q.raw.imageHeight,sx=v[2]/100,sy=v[3]/100;
 l.setImageSize(1280,720);l.setSize(1280,720);l.setPos(0,0);l.face=global.dfAlpha;l.holdAlpha=false;l.fillRect(0,0,1280,720,0);
 l.affineCopy(q.raw,0,0,w,h,true,sx,0,0,sy,v[0]-w*sx*global.QImages.anchor(p.alignx),v[1]-h*sy*global.QImages.anchor(p.aligny),p.texfilter=="linear"?global.stLinear:global.stNearest);
 l.opacity=global.QImages.number(p.alpha);l.absolute=950000+global.QImages.number(p.pri);
};
global.QFaces.refresh=function(commands,name,flavor){
 var q=global.QFaces,def=global.QFaceData.flavors[flavor],p=q.props,changed=%[];q.flavor=flavor;q.name=name;
 if(p.show===void)(global.Dictionary.assign incontextof p)(def.defaults);
 for(var i=0;i<commands.count;i++){var c=commands[i];if(c.clear=="def"){(global.Dictionary.assign incontextof p)(def.defaults);(global.Dictionary.assign incontextof changed)(def.defaults);}(global.Dictionary.assign incontextof p)(c,false);(global.Dictionary.assign incontextof changed)(c,false);}
 if(changed.align!==void){var a=changed.align.split(":");p.alignx=a[0];p.aligny=a[1];}
 var file=changed.file===void?"":changed.file;
 if(p.show=="true" && p.mode=="auto" && file==""){
  var id=q.identity(name,flavor),found="";
  if(id!="")for(var i=0;i<global.QActors.records.count;i++){var r=global.QActors.records[i];if(r===void)continue;var candidate="";for(var j=0;j<7;j++){var s=r.props["file"+j];if(s===void || s=="none")break;candidate+=s;}
   if(r.props.id==id || candidate.indexOf(id)>=0){found=candidate;break;}
  }
  if(found!=""){for(var i=0;i<def.replace_keys.count;i++){var old=def.replace_keys[i];found=found.replace(new global.RegExp(old,"gi"),def.replace[old]);}var exact=global.QFaceData.files[found.toLowerCase()];if(exact!==void)file=found;}
 }
 // Native disp:once draws only when this sentence supplied/resolved a file.
 q.shown=p.show=="true" && (p.disp=="keep" || file!="");
 if(file!=""){
  p.file=file;q.sourceFile=file;var entry=global.QFaceData.files[file.replace(/\\/g,"/").toLowerCase()];
  if(file=="none"){q.loaded="";q.shown=false;}
  else if(entry===void)throw "Exact QLIE Face file not staged: "+file;
  else if(q.loaded!=entry.storage){q.raw.loadImages(entry.storage);q.loaded=entry.storage;}
 }
 var now=global.System.getTickCount();q.from=q.sample(now);q.to=[global.QImages.number(p.x)+global.QImages.number(p.ax),global.QImages.number(p.y)+global.QImages.number(p.ay),global.QImages.number(p.scalex),global.QImages.number(p.scaley)];q.start=now;q.time=global.QImages.number(changed.time);
 q.draw(now);q.timer.enabled=q.time>0;
};
global.QFaces.tick=function(){var q=global.QFaces,now=global.System.getTickCount();q.draw(now);if(now-q.start>=q.time)q.timer.enabled=false;};
global.QFaces.timer=new global.Timer(global.QFaces.tick,"");global.QFaces.timer.interval=1000.0/60.0;global.QFaces.timer.enabled=false;
global.QFaces.onStore=function(flags,options){var q=global.QFaces,p=%[];(global.Dictionary.assign incontextof p)(q.props);flags.qlieFace=%[props:p,flavor:q.flavor,sourceFile:q.sourceFile,shown:q.shown,geo:q.sample(global.System.getTickCount())];};
global.QFaces.onRestore=function(flags,clear,options){
 var q=global.QFaces;q.timer.enabled=false;q.props=%[];q.loaded="";q.shown=false;
 if(flags.qlieFace!==void){var s=flags.qlieFace;q.refresh([s.props],"",s.flavor);q.shown=s.shown;q.from=s.geo;q.to=s.geo;q.time=0;q.draw(global.System.getTickCount());}
 else if(global.QReader.current!==void && global.QReader.current.mode=="window"){var p=%[];(global.Dictionary.assign incontextof p)(global.QFaceData.flavors.avg.entry_defaults);p.file="";q.refresh([p],global.QReader.current.name,"avg");}
 else q.sync();
};
global.kag.addPlugin(global.QFaces);
[endscript]
[return]
