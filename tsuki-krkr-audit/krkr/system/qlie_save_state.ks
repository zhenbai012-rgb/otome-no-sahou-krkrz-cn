; Destination-engine adapter for original dat save/load semantics.
; Capture real MessageLayer operations; never redraw from guessed screenshots.
[iscript]
global.QSave=%[original:%[],pages:%[],keys:[],depth:%[],replaying:false];
// Generated recovery labels have no QLIE page/read/speed semantics. Native
// KAG's normal label callback resets nowait and its separate read tracking.
global.QSave.nativeLabel=global.kag.onConductorLabel;
global.kag.onConductorLabel=function(label,page){
 if(label.indexOf("*__tsuki_read_")==0){global.kag.currentLabel=label;return true;}
 return global.QSave.nativeLabel(label,page);
};
global.QSave.clone=function(d){var c=%[];(global.Dictionary.assignStruct incontextof c)(d);return c;};
global.QSave.base=function(l) {
 return %[base:l.store(),commands:[],font:%[face:l.fontFace,size:l._fontSize,bold:l.bold,color:l.chColor,shadow:l.shadow,edge:l.edge,shadowcolor:l.shadowColor,edgecolor:l.edgeColor,antialiased:l.antialiased],style:%[align:l.align<0?"left":(l.align>0?"right":"center"),linespacing:l.lineSpacing,pitch:l.pitch,autoret:l.autoReturn,linesize:l.reserveLineSize]];
};
global.QSave.invoke=function(key,name,a=void,b=void) {
 var o=global.QSave.original[key],nested=+global.QSave.depth[key];global.QSave.depth[key]=nested+1;
 var arg=typeof a=="Object"?global.QSave.clone(a):a,result=void;
 try {result=o[name](a,b);}catch(e){global.QSave.depth[key]=nested;throw e;}
 global.QSave.depth[key]=nested;
 if(global.QSave.replaying || nested>0)return result;
 if(name=="clear" || name=="clear2")global.QSave.pages[key]=global.QSave.base(o.layer);
 else if(!((name=="processCh" || name=="processGraph" || name=="putHorizonCh") && result)) {
  var p=global.QSave.pages[key];
  if(name=="processCh" && p.commands.count>0 && p.commands[p.commands.count-1].name=="processCh")p.commands[p.commands.count-1].a+=arg;
  else p.commands.push(%[name:name,a:arg,b:b]);
 }
 return result;
};
global.QSave.bind=function(key,l) {
 if(global.QSave.original[key]!==void && global.QSave.original[key].layer===l)return;
 if(global.QSave.keys.find(key)<0)global.QSave.keys.push(key);
 var methods=["clear","clear2","processCh","processReturn","setFont","resetFont","setStyle","resetStyle","setDefaultFont","setDefaultStyle","setRuby","setPosition","processGraph","putHorizonCh","setIndent","locate"];
 var original=%[layer:l];global.QSave.original[key]=original;global.QSave.depth[key]=0;global.QSave.pages[key]=global.QSave.base(l);
 for(var i=0;i<methods.count;i++){var m=methods[i];original[m]=l[m];l[m]=global.Scripts.eval('function(a=void,b=void){return global.QSave.invoke("'+key+'","'+m+'",a,b);}');}
};
global.QSave.bindAll=function(){for(var i=0;i<global.kag.fore.messages.count;i++){global.QSave.bind("fore"+i,global.kag.fore.messages[i]);global.QSave.bind("back"+i,global.kag.back.messages[i]);}};
global.QSave.draw=function(l,c) {
 if(c.name=="processCh") {for(var i=0;i<c.a.length;i++)if(l.processCh(c.a.charAt(i))) {l.clear2();l.processCh(c.a.charAt(i));}}
 else l[c.name](c.a,c.b);
};
global.QSave.restorePage=function(key,page) {
 var l=global.QSave.original[key].layer;l.restore(page.base);l.clear();l.setFont(page.font);l.setStyle(page.style);
 for(var i=0;i<page.commands.count;i++)global.QSave.draw(l,page.commands[i]);
};
class QSaveTextParser extends KAGParser {
 var content;
 function QSaveTextParser(text){super.KAGParser();ignoreCR=global.ignoreCR;content=text;loadScenario("tsuki-restored-text");}
 function onScenarioLoad(name){return content;}
}
global.QSave.legacyText=function(current) {
 var sep=current.key.indexOf(":"),file=current.key.substr(0,sep),index=+current.key.substr(sep+1),units=global.QReaderUnits[file];
 if(units===void || units[index]===void || units[index].text!=current.text)throw new global.Exception("Legacy save text does not match source");
 var l=global.kag.current;l.clear();
 for(var i=+units[index].pageStart;i<=index;i++) {
  var text=units[i].display+(i<index && units[i].mode=="full"?"[r]":""),parser=new global.QSaveTextParser(text),tag=void;
  while((tag=parser.getNextTag())!==void) {
   var name=tag.tagname;
   if(name=="ch")global.QSave.draw(l,%[name:"processCh",a:tag.text]);
   else if(name=="r"){if(l.processReturn())l.clear2();}
   else if(name=="font")l.setFont(tag);
   else if(name=="resetfont")l.resetFont();
   else if(name=="ruby")l.setRuby(tag.text);
   else throw new global.Exception("Unsupported legacy text tag: "+name);
  }
  invalidate parser;
 }
};
global.QSave.onStore=function(flags,options) {
 global.QSave.bindAll();
 flags.qlieText=global.QSave.clone(%[schema:1,pages:global.QSave.pages,keys:global.QSave.keys]);
};
global.QSave.onRestore=function(flags,clear,options) {
 global.QSave.bindAll();
 if(flags.qlieReader===void || flags.qlieReader.current===void)return;
 var current=flags.qlieReader.current,sep=current.key.indexOf(":"),label="*__tsuki_read_"+current.key.substr(sep+1);
 // KAG restore intentionally seeks a label, not saved curLine/curPos. Keep
 // the original saved conditional/call stacks, but seek the stable read wait.
 var conductor=global.QSave.clone(flags.mainConductor);conductor.curLabel=label;
 global.kag.mainConductor.restore(conductor);global.kag.currentLabel=label;
 if(flags.qlieText!==void && flags.qlieText.schema==1) {
  var saved=global.QSave.clone(flags.qlieText);global.QSave.replaying=true;
  try{for(var i=0;i<saved.keys.count;i++){var key=saved.keys[i];global.QSave.restorePage(key,saved.pages[key]);}}
  catch(e){global.QSave.replaying=false;throw e;}
  global.QSave.replaying=false;global.QSave.pages=saved.pages;
 } else global.QSave.legacyText(current);
 global.QReader.trace("read_restore","unit="+current.key+" label="+label+" schema="+(flags.qlieText===void?0:flags.qlieText.schema));
};
global.QSave.bindAll();global.kag.addPlugin(global.QSave);
[endscript]
[return]
