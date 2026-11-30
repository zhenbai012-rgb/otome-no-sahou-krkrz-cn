; Title menu, TSR 2026-11-29 title-only video build (r054: full 4.2 GB game).
; r054 = r053 behaviour (verified on the 486 MB test dataset) with ONE change:
; the movie now lives at "system/title_main.mp4" inside patch.xp3 instead of
; "movie/title_main.mp4", because the full game's data.xp3 startup.tjs adds
; autopaths for patch.xp3>  system/  system/reader/  scenario/ ... but NOT for
; "movie/".  TVPGetPlacedPath() therefore never saw the added movie/ entry and
; returned an empty string (this was the r053 full-game "load error").
; A loose override is still honoured: if a file named movie/title_main.mp4 sits
; next to data.xp3, this script adds "<gamedir>movie/" as an autopath and plays
; that one instead (so the video can be replaced without repacking patch.xp3).
; Scope: only the main-menu background becomes the title movie (looping).
; r057: no ABMP fallback - a failed video open throws (hard stop).
; The company-logo sequence and its ABMP animation are untouched; the six menu
; buttons are the untouched original QSourceButton/QABMP implementation.
; Composition: the movie is bound to an ordinary KAG layer at the bottom of
; the layer tree (vomLayer), so the untouched button layers composite above it.
;
; r053 changes vs r052:
;  - removed the per-tick "fillRect black + opacity 254/255 toggle" hack.
;    The app loop already requests a redraw every iteration, and the opacity
;    toggle made every other KAG frame take the dithered/alpha blend path at
;    30 Hz (visible as a slight strobing on the real device).
;  - added the opening zoom (1.25x -> 1.0x, ease-out) on the video layer.
;  - added TSR_DIAG_* / TSR_BTN_* logs so the click path can be checked from
;    logcat without touching the screen (layer hit test + Agent-injected click).

[iscript]

Scripts.execStorage("system/qlie_title_data.tjs");
global.Debug.message("TSR_TITLE_V3_LOADED");

global.QTitleVideo=%[main:"system/title_main.mp4"];

global.QTitle=%[active:false,phase:"",started:0,owner:void,surface:void,buttons:[],layers:[],timer:void,pending:"",due:0,video:void,videoLayer:void,noVideo:false,zoomLayer:void,zoomBegin:0,zoomDur:1400,zoomDone:false,diagAt:0,diagDone:false,aliveAt:0,introSkipped:false,introDone:false,newAt:0];

class QTitleButton extends QSourceButton {

 var showAt=0,shown=false,hover=false,animOwner=void,animSurface=void,state=0,stateStart=0;

 function QTitleButton(o,at){super.QSourceButton(o,global.QTitle.action);absolute=2000001+o.priority;showAt=at;visible=false;enabled=false;opacity=0;hitType=global.htMask;animOwner=%[live:true,project:true,priority:2000000+o.priority,matrix:global.QABMP.pose(o.x,o.y,0,1,1,1,0,0,0)];animSurface=global.QABMP.layer(1,1);}

 function finalize(){global.QABMP.release(animOwner);invalidate animSurface;super.finalize();}

 function display(n,at=void){state=n;stateStart=at===void?global.System.getTickCount():at;}

 function tick(now){if(state==0 && now-stateStart>=global.QTitleData.button_enter_time)display(hover?2:1,stateStart+global.QTitleData.button_enter_time);global.QABMP.render(animOwner,global.QABMPData.aliases['script/title/button.b'],now-stateStart,animSurface,[],spec.replacements,state);}

 function onMouseEnter(){hover=true;if(state!=0)display(2);super.onMouseEnter();}

 function onMouseLeave(){hover=false;pressed=false;if(state!=0)display(1);}

 function onMouseDown(x,y,b,shift){global.Debug.message("TSR_BTN_DOWN "+spec.action+" x="+x+" y="+y+" b="+b+" en="+enabled+" shown="+shown);if(b==global.mbLeft && enabled){pressed=true;display(3);}}

 function onMouseUp(x,y,b,shift){global.Debug.message("TSR_BTN_UP "+spec.action+" x="+x+" y="+y+" b="+b+" pressed="+pressed+" en="+enabled);if(b==global.mbLeft && pressed){pressed=false;display(hover?2:1);if(x>=0 && y>=0 && x<width && y<height){global.SysButtons.se("sys_onclick.wav");global.QTitle.action(spec);}}}

}

global.QTitle.errText=function(e){
 if(typeof e=="String")return e;
 if(e===void)return "(void)";
 if(e.message===void)return "(no message) "+e;
 return e.message;
};

global.QTitle.closeVideo=function(){
 var q=global.QTitle;
 if(q.video!==void){
  try{q.video.visible=false;}catch(e){}
  try{q.video.stop();}catch(e){}
  try{q.video.close();}catch(e){}
  q.video=void;
 }
 if(q.zoomLayer!==void){try{invalidate q.zoomLayer;}catch(e){}q.zoomLayer=void;}
 q.zoomDone=false;q.zoomBegin=0;
 if(q.videoLayer!==void){invalidate q.videoLayer;q.videoLayer=void;}
};

global.QTitle.startVideo=function(storage){
 var q=global.QTitle;
 global.QTitle.closeVideo();
 // r054: show exactly how the movie name resolves, so logcat alone can tell
 // "not placed" (empty path) from "placed but the player failed".
 try{
  global.Debug.message("TSR_PLACED main="+storage+" placed="+global.Storages.getPlacedPath(storage)+" exist="+int(global.Storages.isExistentStorage(storage)));
  global.Debug.message("TSR_PLACED probe_movie="+global.Storages.getPlacedPath("movie/title_main.mp4")+" probe_system="+global.Storages.getPlacedPath("system/title_main.mp4")+" self="+global.Storages.getPlacedPath("system/qlie_title.ks")+" startup="+global.Storages.getPlacedPath("startup.tjs"));
 }catch(e){global.Debug.message("TSR_PLACED_FAIL "+global.QTitle.errText(e));}
 var vl=void,v=void;
 try{
  // The movie becomes an ordinary KAG layer at the bottom of the layer tree
  // (same slot the original ABMP background used), so the untouched button
  // layers simply composite above it.  vomLayer avoids the overlay presenter.
  vl=global.QABMP.layer(1280,720);
  vl.absolute=1899999;vl.visible=true;vl.face=global.dfAlpha;
  vl.fillRect(0,0,1280,720,0xff000000);
 }catch(e){global.Debug.message("TSR_VIDEO_LAYER_FAIL "+global.QTitle.errText(e));return false;}
 try{v=new global.VideoOverlay(global.kag);}catch(e){global.Debug.message("TSR_VIDEO_CTOR_FAIL "+global.QTitle.errText(e));invalidate vl;return false;}
 try{v.mode=global.vomLayer;}catch(e){global.Debug.message("TSR_VIDEO_STEP_FAIL mode "+global.QTitle.errText(e));invalidate vl;return false;}
 try{v.layer1=vl;}catch(e){global.Debug.message("TSR_VIDEO_STEP_FAIL layer1 "+global.QTitle.errText(e));invalidate vl;return false;}
 try{v.open(storage);}catch(e){global.Debug.message("TSR_VIDEO_STEP_FAIL open "+storage+" "+global.QTitle.errText(e));invalidate vl;return false;}
 // r055: the old `+v.status` probe threw every time (VideoOverlay.status is not
 // readable right after open(); TJS then dumped a disassembled VM listing to
 // logcat, ~50 ms per title entry).  open()/play() already throw on failure and
 // the player logs its own errors, so the probe is gone.
 try{v.loop=true;}catch(e){global.Debug.message("TSR_VIDEO_STEP_FAIL loop "+global.QTitle.errText(e));}
 try{v.visible=true;}catch(e){}
 try{v.play();}catch(e){global.Debug.message("TSR_VIDEO_STEP_FAIL play "+global.QTitle.errText(e));return false;}
 q.video=v;q.videoLayer=vl;
 // Opening zoom surface: the movie layer is hidden while this layer holds a
 // scaled copy of the current movie frame (1.25x -> 1.0x, ease-out).
 try{
  var zl=global.QABMP.layer(1280,720);
  zl.absolute=1899999;zl.visible=false;zl.face=global.dfAlpha;
  q.zoomLayer=zl;
 }catch(e){global.Debug.message("TSR_ZOOM_LAYER_FAIL "+global.QTitle.errText(e));q.zoomLayer=void;}
 q.zoomBegin=0;q.zoomDone=false;
 global.Debug.message("TSR_VIDEO_START "+storage+" mode=layer loop="+v.loop+" zoom="+(q.zoomLayer!==void));
 return true;
};

global.QTitle.close=function(){

 var q=global.QTitle;q.active=false;q.timer.enabled=false;

 global.QTitle.closeVideo();

 if(q.owner!==void)global.QABMP.release(q.owner);q.owner=void;if(q.newOwner!==void)global.QABMP.release(q.newOwner);q.newOwner=void;

 for(var i=0;i<q.buttons.count;i++)invalidate q.buttons[i];q.buttons=[];

 for(var i=0;i<q.layers.count;i++)invalidate q.layers[i];q.layers=[];

 if(q.surface!==void)invalidate q.surface;q.surface=void;

 q.noVideo=false;
 q.diagAt=0;q.diagDone=false;

};

global.QTitle.clearStory=function(){

 global.QReader.auto=false;global.QReader.armed=false;global.QReader.stopVoice("title");global.QReader.sourceMessageShow=false;

 global.QReader.frame.visible=false;for(var i=0;i<global.kag.fore.messages.count;i++)global.kag.fore.messages[i].visible=false;

 global.QFx.releaseScene();global.QTransitions.stop();

 if(typeof global.QFx.effectUpdate!="undefined")global.QFx.effectUpdate(%[file:"none"]);

 for(var i=1;i<=4;i++)global.QImages.update(i,%[clear:"def",file:"none"]);

 for(var i=1;i<=10;i++)global.QActors.update(i,%[clear:"def",storage:""],"avg");

 global.SysButtons.setVisible(false);global.QScenes.close();

};

// r055: click-to-skip the "buttons appear one by one" entrance, restored from
// the pre-r053 title script.  r052..r054 had dropped skipIntro() together with
// the rest of the QPreload rewrite, so a tap did nothing until intro_wait(5s)
// plus 6*button_step(50ms) had elapsed.  A tap now brings all six buttons up
// at once (each still plays its own 500 ms button_enter_time fade), and the
// background movie keeps playing untouched.
global.QTitle.skipIntro=function(){
 var q=global.QTitle;
 if(!q.active || q.phase!="title" || q.introSkipped || q.introDone)return false;
 var now=global.System.getTickCount();
 var naturalEnd=q.started+global.QTitleData.intro_wait+q.buttons.count*global.QTitleData.button_step+global.QTitleData.new_delay;
 if(now>=naturalEnd){q.introDone=true;return false;}
 q.introSkipped=true;
 for(var i=0;i<q.buttons.count;i++){var b=q.buttons[i];b.shown=false;b.visible=false;b.enabled=false;b.showAt=now;b.display(0,now);}
 q.newAt=now+global.QTitleData.new_delay;
 global.Debug.message("TSR_TITLE_SKIP at="+(now-q.started)+" buttons="+q.buttons.count+" newIn="+global.QTitleData.new_delay);
 return true;
};
global.QTitle.open=function(logo=false){

 var captured=logo?void:global.QTransitions.before();

 if(global.QTitle.phase=="logo")global.kag.se[15].stop();

 var q=global.QTitle;global.QTitle.close();global.QTitle.clearStory();q.active=true;q.phase=logo?"logo":"title";q.started=global.System.getTickCount();q.pending="";q.introSkipped=false;q.introDone=false;q.newAt=0;

 global.QReader.modal="title";q.owner=%[live:true,project:!logo,priority:1900000];q.surface=global.QABMP.layer(1280,720);

 q.mouseX=640;q.logoVoice=false;q.pausedAt=0;

 if(logo){

  // Company logo: original ABMP animation over the original black backdrop.
  var back=global.QABMP.layer(1280,720);back.fillRect(0,0,1280,720,0xff000000);back.absolute=1899999;back.visible=true;q.layers.push(back);

 }else{

  // Main menu: the movie is a normal KAG layer at the bottom; the original
  // button/New layers stay untouched above it.
  try{global.kag.fore.base.fillRect(0,0,1280,720,0xff000000);}catch(e){global.Debug.message("TSR_BASE_CLEAR_FAIL "+global.QTitle.errText(e));}
  // r054: prefer a loose override next to data.xp3 (movie/title_main.mp4) if
  // present.  The data.xp3 startup only registers autopaths for the script
  // directories, so "movie/" has to be registered here before the lookup.
  var movieStorage=global.QTitleVideo.main;
  try{
   var m=global.Storages.getPlacedPath("startup.tjs"),outer="",localMovie=false,lp="";
   if(m!="" && m.indexOf(">")>0)outer=global.Storages.extractStoragePath(m.substr(0,m.indexOf(">")));
   if(outer!=""){
    global.Storages.addAutoPath(outer+"movie/");
    // The autopath table is keyed by *basename*, so a bare isExistentStorage()
    // also matches the embedded patch.xp3>system/title_main.mp4.  Compare the
    // resolved path instead: only a real file under <gamedir>movie/ is loose.
    lp=global.Storages.getPlacedPath("movie/title_main.mp4");
    localMovie=(lp.indexOf(outer+"movie/")>=0);
    if(localMovie)movieStorage="movie/title_main.mp4";
   }
   global.Debug.message("TSR_LOCAL_MOVIE root="+outer+" loose="+int(localMovie)+" placed="+lp+" use="+movieStorage);
  }catch(e){global.Debug.message("TSR_LOCAL_MOVIE_FAIL "+global.QTitle.errText(e));}
  // r057: the title movie is mandatory.  If it cannot be opened the script
  // fails loudly instead of silently falling back to the ABMP background.
  if(!global.QTitle.startVideo(movieStorage)){
   global.Debug.message("TSR_VIDEO_HARD_FAIL movie="+movieStorage+" placed="+global.Storages.getPlacedPath(movieStorage));
   throw new Exception("title video unavailable: "+movieStorage);
  }
  q.noVideo=false;

 }

 if(!logo){

  global.kag.bgm.volume=100000;global.kag.bgm.play(%[storage:global.QTitleData.music,loop:true]);

  global.sf.qTitleVisits=(+global.sf.qTitleVisits)+1;

  for(var i=0;i<global.QTitleData.buttons.count;i++)q.buttons.push(new global.QTitleButton(global.QTitleData.buttons[i],q.started+global.QTitleData.intro_wait+i*global.QTitleData.button_step));

 }

 // Prepare the next interface before starting the logo clock, rather than
 // blocking on PNG decoding at the final white logo frame.
 if(logo){global.QABMP.prepare(global.QABMPData.aliases['script/logo/logo.b']);global.QABMP.prepare(global.QABMPData.aliases['script/title/back.b']);global.QABMP.prepare(global.QABMPData.aliases['script/title/button.b']);global.QABMP.prepare(global.QABMPData.aliases['script/title/new.b']);for(var i=0;i<global.QTitleData.buttons.count;i++){var replacements=global.QTitleData.buttons[i].replacements;for(var j=0;j<16;j++)if(replacements[j]!==void)global.QABMP.image(replacements[j]);}}
 else{global.QABMP.prepare(global.QABMPData.aliases['script/title/button.b']);global.QABMP.prepare(global.QABMPData.aliases['script/title/new.b']);for(var i=0;i<global.QTitleData.buttons.count;i++){var replacements=global.QTitleData.buttons[i].replacements;for(var j=0;j<16;j++)if(replacements[j]!==void)global.QABMP.image(replacements[j]);}}

 var ready=global.System.getTickCount(),setup=ready-q.started;q.started=ready;for(var i=0;i<q.buttons.count;i++)q.buttons[i].showAt+=setup;

 q.timer.interval=1000.0/(logo?60:30);global.QTitle.tick();

 var displayed=global.System.getTickCount(),firstDraw=displayed-q.started;q.started=displayed;for(var i=0;i<q.buttons.count;i++)q.buttons[i].showAt+=firstDraw;

 if(!logo)global.QTransitions.play("title_intro",global.QTitleData.intro_fade,captured,void,0,"");

 // Opening zoom starts with the very first video frame (after the layer setup).
 // The hit-test diagnostic runs after all six buttons are shown (intro_wait=5s).
 if(!logo && q.video!==void){q.zoomBegin=0;q.diagAt=q.started+7000;q.diagDone=false;}


 q.timer.enabled=true;

};

// Opening zoom: scaled copy of the current movie frame 1.25x -> 1.0x.
// Returns true while the zoom layer is in charge of drawing the movie.
global.QTitle.tickZoom=function(elapsed){
 var q=global.QTitle,zl=q.zoomLayer;
 if(zl===void || q.videoLayer===void)return false;
 if(q.zoomDone){return false;}
 // 開始時刻は「実際に最初に描いた tick」を基準にする。 open() の q.started は
 // 途中で何度か再設定されるので、 それを基準にすると t がずれる事がある。
 if(q.zoomBegin==0){q.zoomBegin=elapsed;global.Debug.message("TSR_ZOOM_BEGIN at="+elapsed+" dur="+q.zoomDur);}
 var t=(elapsed-q.zoomBegin)/q.zoomDur;if(t<0)t=0;
 if(t>=1){
  // finish: drop the zoom surface and let the movie layer show itself again
  q.zoomDone=true;zl.visible=false;invalidate zl;q.zoomLayer=void;q.videoLayer.visible=true;
  global.Debug.message("TSR_ZOOM_DONE at="+elapsed);
  return false;
 }
 var g=1-global.Math.pow(1-t,3);   // ease-out cubic
 var s=1.25-0.25*g;
 try{
  zl.face=global.dfAlpha;
  zl.affineCopy(q.videoLayer,0,0,1280,720,true,s,0,0,s,int(640*(1-s)),int(360*(1-s)),global.stLinear);
  zl.visible=true;q.videoLayer.visible=false;
 }catch(e){
  global.Debug.message("TSR_ZOOM_FAIL "+global.QTitle.errText(e));
  q.zoomDone=true;zl.visible=false;invalidate zl;q.zoomLayer=void;q.videoLayer.visible=true;
  return false;
 }
 return true;
};

// Click-path diagnostic: what the layer hit test returns at each button centre,
// with and without the "disabled/modal" filter, plus one injected click.
global.QTitle.diag=function(now){
 var q=global.QTitle;
 if(q.diagDone || q.diagAt==0 || now<q.diagAt)return;
 q.diagDone=true;
 try{
  var base=global.kag.fore.base,out=[];
  for(var i=0;i<q.buttons.count;i++){
   var b=q.buttons[i];
   var cx=b.left+int(b.width/2),cy=b.top+int(b.height/2);
   var a=base.getLayerAt(cx,cy,false,false);
   var d=base.getLayerAt(cx,cy,false,true);
   var as=a===void?"none":(a===b?"SELF":("other(abs="+a.absolute+",th="+a.hitThreshold+",vis="+a.visible+")"));
   var ds=d===void?"none":(d===b?"SELF":("other(abs="+d.absolute+")"));
   out.push(b.spec.action+"@"+cx+","+cy+" hit="+as+" hitDis="+ds);
  }
  global.Debug.message("TSR_DIAG_HIT "+out.join(" | "));
  global.Debug.message("TSR_DIAG_STATE modal="+global.QReader.modal+" active="+q.active+" phase="+q.phase+" sink="+(global.QTransitions.sink===void?"-":"YES")+" canvas="+(global.QTransitions.canvas===void?"-":"YES")+" locked="+global.QTransitions.locked()+" kw="+global.kag.width+" kh="+global.kag.height+" sw="+global.System.screenWidth+" sh="+global.System.screenHeight);
 }catch(e){global.Debug.message("TSR_DIAG_FAIL "+global.QTitle.errText(e));}
 // r055: the "inject one click with Agent" probe was removed here.  There is no
 // `Agent` object in this build, so the call threw and TJS dumped a disassembled
 // VM listing to logcat once per title entry (another ~100 ms hitch at
 // title+7 s).  The hit-test line above stays; it is cheap and was the useful
 // part.  See the r054 README for its readings.
};

global.QTitle.tick=function(){

 var q=global.QTitle;
 if(!q.active)return;var now=global.System.getTickCount(),elapsed=now-q.started;


 if(q.pending!="" && now>=q.due){var pending=q.pending;q.pending="";if(pending=="start"){global.kag.bgm.stop();global.QTitle.close();global.QTitle.clearStory();global.QReader.modal="";global.QReader.history=[];global.QReader.current=void;global.QScenes.current="";global.SysButtons.setVisible(true);global.kag.process("scenario/本編/c00_01a.ks","*MAIN",false);return;}if(pending=="quit"){global.System.exit();return;}if(pending=="reset"){global.QTitle.open(false);return;}}

 if(q.pending!="")return;

 // Source Config/Load/Continue/Quit use system thread 1. Keep the game
 // animation clock frozen while that thread owns input, including transitions.
 if(global.QReader.modal!="title" || global.CFG.isOpen || global.SL.isOpen || global.QTransitions.locked() || global.QTransitions.sink!==void){if(q.pausedAt==0)q.pausedAt=now;return;}

 if(q.pausedAt!=0){var pause=now-q.pausedAt;q.started+=pause;if(q.newAt>0)q.newAt+=pause;for(var i=0;i<q.buttons.count;i++){q.buttons[i].showAt+=pause;q.buttons[i].stateStart+=pause;}q.pausedAt=0;elapsed=now-q.started;}

 if(q.phase=="logo" && elapsed>=global.QTitleData.logo_duration){global.QTitle.open(false);return;}

 if(q.phase=="logo" && !q.logoVoice && elapsed>=global.QTitleData.logo_voice_at){q.logoVoice=true;global.kag.se[15].play(%[storage:global.QTitleData.logo_voices[int(global.Math.random()*4)],loop:false]);}

 if(q.phase=="title" && q.noVideo===false){

  // The movie layer refreshes itself every frame (VideoOverlay::Update ->
  // AssignMainImage).  The app loop already requests a redraw each iteration,
  // so no per-tick repaint / opacity poke is needed here: the old
  // "fillRect black + opacity 254/255" pair was what made the screen strobe.
  global.QTitle.tickZoom(elapsed);
  global.QTitle.diag(now);

  // 入力が届いているかの観測: 3 秒ごとにカーソル位置 (プライマリ座標) を出す。
  if(now>=q.aliveAt){q.aliveAt=now+3000;try{global.Debug.message("TSR_ALIVE elapsed="+elapsed+" cur="+global.kag.primaryLayer.cursorX+","+global.kag.primaryLayer.cursorY+" vis="+global.kag.visible+" modal="+global.QReader.modal);}catch(e){global.Debug.message("TSR_ALIVE_FAIL "+global.QTitle.errText(e));}}

 }else{

  var alias=q.phase=="logo"?"script/logo/logo.b":"script/title/back.b";

  var values=[0,0,0];if(q.phase=="title"){var n=global.QTitleData.mouse_smoothing;q.mouseX=int((q.mouseX*n+global.kag.primaryLayer.cursorX)/(n+1));values[0]=(q.mouseX-640)*global.QTitleData.mouse_value_scale;}

  global.QABMP.render(q.owner,global.QABMPData.aliases[alias],elapsed,q.surface,values);

 }

 if(q.phase=="title"){

  for(var i=0;i<q.buttons.count;i++){var b=q.buttons[i];if(!b.shown && now>=b.showAt){b.shown=true;b.visible=true;b.enabled=true;b.display(0);}if(b.shown)b.tick(now);}

  var start=global.QTitleData.intro_wait+q.buttons.count*global.QTitleData.button_step+global.QTitleData.new_delay;
  var newStart=q.introSkipped?q.newAt:(q.started+start);

  if(now>=newStart && +global.sf.qTitleVisits<global.QTitleData.new_visit_limit){var o=global.QTitleData.arts[0];if(q.newOwner===void)q.newOwner=%[live:true,project:true,priority:2000000+o.priority,matrix:global.QABMP.pose(o.x,o.y,0,1,1,1,0,0,0)];global.QABMP.render(q.newOwner,global.QABMPData.aliases['script/title/new.b'],now-newStart,q.surface);}
  if(!q.introDone && now>=newStart)q.introDone=true;

 }

 global.SysButtons.setVisible(false);

};

global.QTitle.latest=function(){

 var best=-1,date="";for(var i=0;i<=100;i++){var d=global.kag.bookMarkDates[i];if(d!==void && d!="" && (best<0 || d>date)){best=i;date=d;}}return best;

};

global.QTitle.action=function(o){

 var q=global.QTitle;if(!q.active || q.pending!="" || global.QReader.modal!="title")return;
 global.Debug.message("TSR_ACTION "+o.action+" modal="+global.QReader.modal);

 if(o.action=="Start"){

  var old=global.QTransitions.before();global.kag.bgm.fadeOut(%[time:global.QTitleData.start_fade]);

  global.QTitle.hide();

  global.QTransitions.play("title_start",global.QTitleData.start_fade,old,void,global.QTitleData.start_wait,"");

  q.pending="start";q.due=global.System.getTickCount()+global.QTitleData.start_wait;return;

 }

 if(o.action=="Config"){global.QReader.modal="config";global.CFG.open();return;}

 if(o.action=="Load"){global.QReader.modal="load";global.SL.open("load");return;}

 if(o.action=="Continue"){

  var slot=global.QTitle.latest();

  if(slot<0){global.QReader.notice(global.QTitleData.no_save,1000);return;}

  q.continueSlot=slot;global.QReader.confirm(global.QTitleData.continue_question,function(){global.kag.loadBookMark(global.QTitle.continueSlot);});return;

 }

 if(o.action=="Quit"){global.QReader.confirm(global.QTitleData.quit_question,function(){global.QTitle.sequence("quit");});return;}

 if(o.action=="After"){global.QReader.notice("本版本尚未收录 AfterStory。",1000);return;}

};

global.QTitle.hide=function(){
 var q=global.QTitle;
 if(q.video!==void)q.video.visible=false;
 if(q.videoLayer!==void)q.videoLayer.visible=false;
 if(q.zoomLayer!==void)q.zoomLayer.visible=false;
 if(q.owner!==void && q.owner.root!==void)q.owner.root.visible=false;
 if(q.newOwner!==void && q.newOwner.root!==void)q.newOwner.root.visible=false;
 for(var i=0;i<q.buttons.count;i++){q.buttons[i].enabled=false;q.buttons[i].visible=false;if(q.buttons[i].animOwner.root!==void)q.buttons[i].animOwner.root.visible=false;}
};

global.QTitle.sequence=function(action){

 var old=global.QTransitions.before();global.kag.bgm.fadeOut(%[time:300]);for(var i=0;i<global.kag.se.count;i++)global.kag.se[i].fadeOut(%[time:300]);

 global.QTitle.hide();global.QTitle.clearStory();

 global.QTitle.active=true;global.QTitle.pending=action;global.QTitle.due=global.System.getTickCount()+500;global.QTitle.timer.enabled=true;

 if(action=="quit")global.kag.fore.base.fillRect(0,0,1280,720,0xffffffff);else global.kag.fore.base.fillRect(0,0,1280,720,0xff000000);

 global.QTransitions.play("sequence_"+action,500,old,void,500,"");

};

global.QTitle.returnToTitle=function(){global.QReader.confirm(global.QTitleData.reset_question,function(){global.QTitle.sequence("reset");});};

global.QReader.returnTitle=function(){global.QTitle.sequence("reset");};

global.QTitle.nativeConfigAction=global.CFG.action;global.CFG.action=function(o){if(o.action=="Quit"){global.QReader.confirm(global.QTitleData.quit_question,function(){global.QTitle.sequence("quit");});return;}global.QTitle.nativeConfigAction(o);};

global.QTitle.nativeCFGClose=global.CFG.close;global.CFG.close=function(){global.QTitle.nativeCFGClose();if(global.QTitle.active){global.QReader.modal="title";global.SysButtons.setVisible(false);}};

global.QTitle.nativeSLClose=global.SL.close;global.SL.close=function(animate=true){global.QTitle.nativeSLClose(animate);if(global.QTitle.active){global.QReader.modal="title";global.SysButtons.setVisible(false);}};

global.QTitle.nativeButtons=global.SysButtons.exec;global.SysButtons.exec=function(action){if(action=="back"){global.QTitle.returnToTitle();return;}global.QTitle.nativeButtons(action);};

global.QTitle.onRestore=function(flags,clear,options){if(global.QTitle.active)global.QTitle.close();global.QReader.modal="";global.SysButtons.setVisible(true);};

global.QTitle.tickSafe=function(){try{global.QTitle.tick();}catch(e){global.Debug.message("TSR_TICK_FAIL "+global.QTitle.errText(e));}};
global.QTitle.timer=new global.QFrameClock(global.QTitle.tickSafe);global.QTitle.timer.interval=1000.0/60;global.QTitle.timer.enabled=false;

global.kag.addPlugin(global.QTitle);

global.kag.leftClickHook.push(function(){if(global.QTitle.active && global.QTitle.phase=="logo"){global.QTitle.open(false);return true;}if(global.QTitle.active && global.QTitle.phase=="title"){if(!global.QTitle.introDone)global.QTitle.skipIntro();return true;}return global.QTitle.active;});

// r055: the r053 "input observability" overrides that lived here are removed.
// They replaced kag.onMouseDown/onMouseUp/onClick/onTouchDown/onTouchUp, and the
// onMouseDown one chained with `.call(global.kag,...)`; the saved handler is a
// bound native member without a `call` property, so *every single click* threw,
// TJS disassembled the whole function into logcat (~100 ms hitch right at the
// click, visible as 130-175 ms frame gaps while reading), and the original
// handler never ran.  The title's own click path is logged by TSR_TITLE_SKIP /
// TSR_BTN_* / TSR_ACTION, which is enough evidence and costs nothing per click.

[endscript]

[return]