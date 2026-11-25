; Source ABLayer18 keyframes and original QLIE rule masks.
[iscript]
Scripts.execStorage("system/qlie_animation_data.tjs");
Scripts.execStorage("system/qlie_scene_data.tjs");
global.QFx = %[timer:void, flashLayer:void, flashStart:0, oldScene:void, newScene:void, ruleStart:0, ruleTime:0, rulePending:false,
              crossfade:false,unitWait:0,unitFade:[],unitCut:false,imageProps:[],sentenceAbs:%[autowait:"false"]];

global.QFx.prepareUnit = function(flavor,events,sentences)
{
    var merged=%[],keys=[],p=%[],best=-1,chosen="",table=global.QSceneData.fade_events[flavor];
    global.QFx.unitWait=0;global.QFx.unitWaitCanSkip=false;global.QFx.unitFade=[];global.QFx.unitCut=false;
    // The native hook merges this unit's pending fields with persistent state;
    // file/show events, not changes in visual appearance, select the fade.
    for(var i=0;i<events.count;i++) {
        var e=events[i],key=e.kind+e.id;
        if(merged[key]===void) {merged[key]=%[kind:e.kind,id:e.id,props:%[]];keys.push(key);}
        merged[key].render=e.render;
        if(e.props.clear=="def") {
            merged[key].props=%[];
            (global.Dictionary.assign incontextof merged[key].props)(e.kind=="actor"?global.QActorData.defaults[flavor]:global.QSceneData.image_defaults[flavor]);
        }
        (global.Dictionary.assign incontextof merged[key].props)(e.props,false);
    }
    for(var i=0;i<keys.count;i++) {
        var e=merged[keys[i]],v=e.props,old,c=%[],prefix=(e.kind=="actor"?"chara":"bg")+(e.id<10?"0":"")+e.id;
        if(e.kind=="actor")old=global.QActors.get(e.id,flavor).props;
        else {
            old=global.QFx.imageProps[e.id];
            if(old===void)old=global.QSceneData.image_defaults[flavor];
        }
        (global.Dictionary.assign incontextof c)(old);(global.Dictionary.assign incontextof c)(v,false);
        var names=[];
        if(e.kind!="actor" || old.hide=="false") {
            if(v.show=="true")names.push(prefix+"_show");
            if(v.show=="false")names.push(prefix+"_hide");
            if(c.show=="true") {
                if(e.kind=="actor") {
                    for(var j=0;j<8;j++)if(v["file"+j]!==void && v["file"+j]!="") {names.push(prefix+"_file");break;}
                    if(v.extmotion!==void && v.extmotion!="")names.push(prefix+"_motion");
                } else {
                    if(v.file!==void && v.file!="")names.push(prefix+"_file");
                    for(var j=0;j<4;j++)if(v["rep"+j]!==void && v["rep"+j]!="") {names.push(prefix+"_file");break;}
                }
                if(v.motion!==void && v.motion!="")names.push(prefix+"_motion");
            }
        }
        for(var j=0;j<names.count;j++) {
            var def=table[names[j]];
            if(def!==void && def.priority>=best) {best=def.priority;chosen=def.params;}
        }
        if(e.kind=="image")global.QFx.imageProps[e.id]=c;
    }
    // Any explicit sentence parameter suppresses the automatic event, including
    // wait-only or cut. ApplyFadeEvent checks the pending table's count.
    for(var i=0;i<sentences.count;i++)(global.Dictionary.assign incontextof p)(sentences[i],false);
    var effects=typeof global.QReader=="undefined" || (+global.QReader.setting("EffectSpeed"))!=0;
    if(sentences.count==0 && chosen!="" && effects) {
        var parts=chosen.split(",");
        for(var i=0;i<parts.count;i++) {var pair=parts[i].split(":"),name=pair.shift();p[name]=pair.join(":");}
    }
    if(p.clear=="def")global.QFx.sentenceAbs=%[autowait:"false"];
    if(p.autowait!==void)global.QFx.sentenceAbs.autowait=p.autowait;
    if(p.fade!==void) {
        var f=p.fade.split(":"),time=f.count>1?global.QImages.number(f[1]):0;
        if(f[0]=="catch")global.QFx.beginScene();
        if(f[0]=="cut")global.QFx.unitCut=true;
        if(time>0 && (f[0]=="overlap" || f[0]=="rule" || f[0]=="anime")) {
            var rule=f.count>2?"rule/qlie_"+f[2].toLowerCase()+".png":"";
            var power=f.count>3?global.QImages.number(f[3]):4;
            if(p.wait===void && global.QFx.sentenceAbs.autowait=="true"){global.QFx.unitWait=time;global.QFx.unitWaitCanSkip=true;}
            if(effects) {
                global.QFx.unitFade=[f[0]=="rule"?"universal":(f[0]=="anime"?"anime":"crossfade"),time,f[0]=="anime"?f[2]:rule,power];
                global.QFx.beginScene();
            }
        }
    }
    if(p.wait!==void) {
        var w=p.wait.split(":");
        if(w.count>1 && (w[0]=="click" || w[0]=="clickonly" || w[0]=="wait" || w[0]=="waitonly")){global.QFx.unitWait=global.QImages.number(w[1]);global.QFx.unitWaitCanSkip=w[0]=="click" || w[0]=="clickonly";}
    }
    // Decode every referenced portrait/BG before the common animation start.
    for(var i=0;i<keys.count;i++) {
        var e=merged[keys[i]];
        if(e.kind=="actor")global.QActors.prepare(e.id,e.props.storage,flavor);
        else if(e.render!==false)global.QImages.prepare(e.id,e.props.file);
    }
    var now=global.System.getTickCount();
    global.QImages.unitTick=now;global.QActors.unitTick=now;
    global.Debug.message("QLIE_UNIT: eventPriority="+best+" selected="+chosen+" explicit="+sentences.count+" wait="+global.QFx.unitWait);
};
global.QFx.endUnit = function()
{
    global.QImages.unitTick=void;global.QActors.unitTick=void;
    var f=global.QFx.unitFade;
    if(global.QFx.unitCut) {
        // Imo_Sentence_Refresh: fade=cut executes eff.i, resetting the whole
        // capture/effect object, including an interrupted ABLayer transition.
        global.QFx.releaseScene();
        if(typeof global.QTransitions!="undefined"){
            global.QTransitions.stop();
            if(global.QTransitions.sceneOld!==void){invalidate global.QTransitions.sceneOld;global.QTransitions.sceneOld=void;}
        }
    }
    if(f.count) {
        if(f[0]=="anime") {
            var old=global.QFx.oldScene;old.visible=false;global.QFx.oldScene=void;global.QFx.rulePending=false;
            global.QTransitions.story(f[2],f[1],old);
        }else global.QFx.finishScene(f[0],f[1],f[2],f[3]);
    }
};
global.QFx.layer = function()
{
    var l = new global.Layer(global.kag, global.kag.fore.base);
    l.visible=false; l.setImageSize(1280,720); l.setSize(1280,720);
    l.setPos(0,0); l.absolute=900000;
    l.hitThreshold=256;return l;
};
global.QFx.clearBase = function()
{
    if(typeof global.QImages!="undefined") {global.QImages.clear(1);return;}
    var l=global.kag.fore.base;
    l.setImageSize(1280,720); l.setSize(1280,720); l.setPos(0,0);
    l.face=global.dfOpaque; l.fillRect(0,0,1280,720,0xff000000);
    l.visible=true;
};

global.QFx.positionSecondary = function(id)
{
    var p=global.QFx.imageProps[id];if(p===void || p.file===void || p.file=="none")return;
    if(!(p.show=="true" || p.show===true))return;
    var l=global.kag.fore.layers[id+9],ax=p.alignx,ay=p.aligny;
    if(p.align!==void){var a=p.align.split(":");ax=a[0];ay=a[1];}
    var x=global.QImages.number(p.x)+global.QImages.number(p.ax);
    var y=global.QImages.number(p.y)+global.QImages.number(p.ay);
    l.setPos(int(x-l.imageWidth*global.QImages.anchor(ax)),int(y-l.imageHeight*global.QImages.anchor(ay)));
};
global.QFx.deferEffect = function(source)
{
    global.Debug.message("QLIE_EFFECT_DEFERRED: "+source);
};
global.QFx.effects=%[];global.QFx.effectNames=[];
global.QFx.effectProps=%[file:"none",motion:"def",show:"false",speed:"100",pri:"-10",x:"0",y:"0"];global.QFx.effectOwner=%[live:true];global.QFx.effectStart=0;
global.QFx.clearEffects=function(){var q=global.QFx;for(var i=0;i<q.effectNames.count;i++){var r=q.effects[q.effectNames[i]];global.QABMP.release(r.owner);if(r.surface!==void)invalidate r.surface;}q.effects=%[];q.effectNames=[];q.effectTimer.enabled=false;q.effectProps=%[file:"none",motion:"def",show:"false",speed:"100",pri:"-10",x:"0",y:"0"];q.effectOwner=%[live:true];};
// ImoScripter_Free deletes the per-chapter Image/Sentence/effect objects but
// leaves the engine's eff capture object alive. Do not releaseScene() or stop
// QTransitions here: a footer fade:catch is consumed by the next chapter.
global.QFx.resetChapter=function(){
 var q=global.QFx;
 q.clearEffects();
 if(q.flashLayer!==void){invalidate q.flashLayer;q.flashLayer=void;}
 q.imageProps=[];q.sentenceAbs=%[autowait:"false"];
 q.unitWait=0;q.unitWaitCanSkip=false;q.unitFade=[];q.unitCut=false;
};
global.QFx.effectUpdate=function(props,name="effect"){
 var q=global.QFx,r=q.effects[name];if(r===void){r=%[name:name,props:%[file:"none",motion:"def",show:"true",speed:"100",pri:"-10",x:"0",y:"0"],owner:%[live:true],start:0,motionName:"0"];q.effects[name]=r;q.effectNames.push(name);}
 if(props.clear=="def"){global.QABMP.release(r.owner);r.owner=%[live:true];r.props=%[file:"none",motion:"def",show:"false",speed:"100",pri:"-10",x:"0",y:"0"];r.motionName="0";}
 if(props.file!==void){r.motionName="0";r.start=global.System.getTickCount();}
 if(props.motion!==void && props.motion!="def"){r.motionName=props.motion;r.start=global.System.getTickCount();}
 if(props.file!==void || (props.motion!==void && props.motion!="def")){global.QABMP.release(r.owner);r.owner=%[live:true];}
 (global.Dictionary.assign incontextof r.props)(props,false);
 if(name=="effect"){q.effectProps=r.props;q.effectOwner=r.owner;q.effectStart=r.start;}
 if(r.props.file=="none" || r.props.show=="false"){global.QABMP.release(r.owner);return;}
 q.effectTimer.enabled=true;global.QFx.effectDraw(r);
};
global.QFx.effectDraw=function(r){
 var p=r.props,owner=r.owner,key=global.QABMP.alias(p.file),image=void,a=void;
 if(key===void && global.QABMPData.effect_images!==void && global.QABMPData.effect_images[p.file]!==void)image=global.QABMP.image(global.QABMPData.effect_images[p.file]);
 if(key===void && image===void)throw "Source effect container missing: "+p.file;
 if(key!==void)a=global.QABMP.data(key);
 var x=global.QImages.number(p.x)+global.QImages.number(p.ax),y=global.QImages.number(p.y)+global.QImages.number(p.ay),align=p.align===void?["left","top"]:p.align.split(":"),w=image===void?a.size[0]:image.imageWidth,h=image===void?a.size[1]:image.imageHeight;
 owner.priority=global.QImages.number(p.pri)+(r.name=="effect"?900:0);owner.project=true;owner.matrix=global.QABMP.pose(x,y,global.QImages.number(p.z),p.scalex===void?1:global.QImages.number(p.scalex)/100.0,p.scaley===void?1:global.QImages.number(p.scaley)/100.0,1,global.QImages.number(p.rotx),global.QImages.number(p.roty),global.QImages.number(p.rotz),w*global.QImages.anchor(align[0]),h*global.QImages.anchor(align[1]));
 var alpha=p.alpha===void?255:global.QImages.number(p.alpha);
 if(image!==void){global.QABMP.emitImage(owner,image,owner.matrix,alpha,p.blend);return;}
 var mi=-1,text=""+r.motionName;if(text=="0")mi=0;else for(var i=0;i<a.motions.count;i++)if(a.motions[i].name==text)mi=i;
 if(mi<0)throw "Source effect motion missing: container="+p.file+" motion="+text+" unit="+(global.QReader.current===void?"none":global.QReader.current.key)+" script="+(global.kag.currentPageName===void?"":global.kag.currentPageName)+" line="+(global.kag.curLine+1);
 var values=[],replacements=%[];for(var i=0;i<16;i++)values.push(p["value"+i]===void?0:global.QImages.number(p["value"+i]));for(var i=0;i<4;i++)if(p["rep"+i]!==void && p["rep"+i]!="pass" && p["rep"+i]!="none")replacements[i]=p["rep"+i];
 if(r.surface===void)r.surface=global.QABMP.layer(1280,720);
 var mul=global.QActors.rgb(p.mulcolor===void?"$FFFFFF":p.mulcolor),add=global.QActors.rgb(p.addcolor===void?"$000000":p.addcolor);
 global.QABMP.render(owner,key,(global.System.getTickCount()-r.start)*global.QImages.number(p.speed)/100.0,r.surface,values,replacements,mi,[mul[0],mul[1],mul[2],alpha],add);
};
global.QFx.effectTick=function(){var q=global.QFx,busy=false;for(var i=0;i<q.effectNames.count;i++){var r=q.effects[q.effectNames[i]];if(r.props.file=="none" || r.props.show=="false")continue;busy=true;global.QFx.effectDraw(r);}q.effectTimer.enabled=busy;};
global.QFx.effectTimer=new global.Timer(global.QFx.effectTick,"");global.QFx.effectTimer.interval=1000.0/60;global.QFx.effectTimer.enabled=false;
global.QFx.key = function(track, time)
{
    var i=0;
    while(i+1<track.frames.count && track.frames[i+1][0]<=time) i++;
    return i;
};
global.QFx.scalar = function(track,time,field,mode)
{
    var i=global.QFx.key(track,time), a=track.frames[i], b=a;
    if(i+1<track.frames.count) b=track.frames[i+1];
    if(a[field]>=0x10000000 || b[field]>=0x10000000) throw "Animation value bank requires resolution";
    if(a[mode]==0 || a[0]==b[0] || a[field]==b[field]) return a[field];
    if(a[mode]!=1) throw "Animation interpolation mode not implemented";
    return a[field]+(b[field]-a[field])*(time-a[0])/(b[0]-a[0]);
};
global.QFx.tick = function()
{
    var now=global.System.getTickCount(), busy=false;
    if(global.QFx.flashLayer!==void)
    {
        var t=now-global.QFx.flashStart;
        var m=global.QAnimation.flash.motions[0], common=1.0, visible=false;
        for(var i=0;i<m.layers.count;i++)
        {
            var track=m.layers[i], key=track.frames[global.QFx.key(track,t)];
            var alpha=global.QFx.scalar(track,t,49,45);
            if(track.channel==1 || track.channel==3) { common=common*alpha/255.0; continue; }
            if(track.enabled && key[1]==1)
            {
                global.QFx.flashLayer.opacity=alpha*common;
                visible=true;
            }
        }
        global.QFx.flashLayer.visible=visible;
        if(visible) busy=true;
        else { invalidate global.QFx.flashLayer; global.QFx.flashLayer=void; }
    }
    if(global.QFx.ruleTime>0)
    {
        if(global.QFx.crossfade)global.QFx.oldScene.opacity=255*global.Math.max(0,1-(now-global.QFx.ruleStart)/global.QFx.ruleTime);
        if(now-global.QFx.ruleStart>=global.QFx.ruleTime)
        {
            if(!global.QFx.crossfade)global.QFx.oldScene.stopTransition();
            invalidate global.QFx.oldScene;
            if(global.QFx.newScene!==void)invalidate global.QFx.newScene;
            global.QFx.oldScene=void; global.QFx.newScene=void; global.QFx.ruleTime=0;
        }
        else busy=true;
    }
    if(!busy) global.QFx.timer.enabled=false;
};
global.QFx.playFlash = function()
{
    if(global.QFx.flashLayer!==void) invalidate global.QFx.flashLayer;
    var l=global.QFx.layer();
    l.face=global.dfAlpha; l.fillRect(0,0,1280,720,0xffffffff); l.visible=true;
    global.QFx.flashLayer=l; global.QFx.flashStart=global.System.getTickCount();
    global.QFx.tick(); global.QFx.timer.enabled=true;
    global.Debug.message("QLIE_FLASH: source ABLayer18, keys 0/120/260ms");
};
global.QFx.snapshot = function()
{
    var hidden=[], i, l;
    for(i=0;i<global.kag.fore.messages.count;i++)
    { l=global.kag.fore.messages[i]; hidden.push([l,l.visible]); l.visible=false; }
    if(global.SysButtons!==void)
        for(i=0;i<global.SysButtons.layers.count;i++)
        { l=global.SysButtons.layers[i]; hidden.push([l,l.visible]); l.visible=false; }
    // SaveThumPriority=999 also excludes the newer independent ABMP UI roots.
    // Hide only for this synchronous capture, retaining each visibility state.
    if(typeof global.QMesWait!="undefined" && global.QMesWait.owner!==void && global.QMesWait.owner.root!==void)
    { l=global.QMesWait.owner.root;hidden.push([l,l.visible]);l.visible=false; }
    if(global.SysButtons!==void && global.SysButtons.auxLayers!==void)
        for(i=0;i<global.SysButtons.auxLayers.count;i++)
        { var aux=global.SysButtons.auxLayers[i];if(aux.animOwner!==void && aux.animOwner.root!==void){l=aux.animOwner.root;hidden.push([l,l.visible]);l.visible=false;} }
    if(typeof global.QReader!="undefined") {l=global.QReader.frame;hidden.push([l,l.visible]);l.visible=false;if(typeof global.QReader.nameLayer!="undefined"){l=global.QReader.nameLayer;hidden.push([l,l.visible]);l.visible=false;}}
    if(global.QFx.oldScene!==void){l=global.QFx.oldScene;hidden.push([l,l.visible]);l.visible=false;}
    if(typeof global.QFaces!="undefined"){l=global.QFaces.layer;hidden.push([l,l.visible]);l.visible=false;}
    var extras=[];
    if(typeof global.SL!="undefined")extras.push(global.SL.layers);
    if(typeof global.CFG!="undefined"){var lists=[global.CFG.layers,global.CFG.extraLayers];for(var z=0;z<lists.count;z++)for(var j=0;j<lists[z].count;j++){l=lists[z][j].layer;hidden.push([l,l.visible]);l.visible=false;}}
    if(typeof global.QScenes!="undefined")extras.push(global.QScenes.layers);
    if(typeof global.QReader!="undefined"){extras.push(global.QReader.dialogLayers);extras.push(global.QReader.logLayers);}
    for(var z=0;z<extras.count;z++)for(var j=0;j<extras[z].count;j++){l=extras[z][j];hidden.push([l,l.visible]);l.visible=false;}
    if(typeof global.QTransitions!="undefined"){
     var qt=global.QTransitions,ts=[qt.canvas,qt.old,qt.newer,qt.sink,qt.sceneOld];
     for(var z=0;z<ts.count;z++)if(ts[z]!==void){hidden.push([ts[z],ts[z].visible]);ts[z].visible=false;}
     for(var z=0;z<qt.planes.count;z++){var pl=qt.planes[z];if(pl===void)continue;if(pl.tile!==void){hidden.push([pl.tile,pl.tile.visible]);pl.tile.visible=false;}if(pl.plane!==void){hidden.push([pl.plane,pl.plane.visible]);pl.plane.visible=false;}}
    }
    var snap=global.QFx.layer(); snap.face=global.dfOpaque; snap.type=global.ltOpaque;
    snap.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);
    snap.face=global.dfMask;snap.fillRect(0,0,1280,720,255);snap.face=global.dfAlpha;
    for(i=0;i<hidden.count;i++) hidden[i][0].visible=hidden[i][1];
    return snap;
};
global.QFx.beginScene = function()
{
    // Native BufferCapture retains the first pending old scene. A second
    // sentence must not replace it with the already-cleared destination.
    if(global.QFx.rulePending && global.QFx.oldScene!==void)return;
    global.QFx.tick();
    if(global.QFx.oldScene!==void) {if(!global.QFx.crossfade)global.QFx.oldScene.stopTransition();invalidate global.QFx.oldScene;}
    if(global.QFx.newScene!==void) invalidate global.QFx.newScene;
    global.QFx.oldScene=void;global.QFx.newScene=void;
    global.QFx.ruleTime=0;
    var held=false;
    if(typeof global.QTransitions!="undefined" && global.QTransitions.sceneOld!==void){
     var sv=global.QTransitions.sceneOldVisit;
     if(typeof global.QScenes!="undefined" && sv!==void && sv==global.QScenes.visit){global.QFx.oldScene=global.QTransitions.sceneOld;held=global.QTransitions.sceneOldHeld;}
     else invalidate global.QTransitions.sceneOld;
     global.QTransitions.sceneOld=void;global.QTransitions.sceneOldVisit=void;global.QTransitions.sceneOldHeld=false;
    }
    else global.QFx.oldScene=global.QFx.snapshot();
    global.QFx.rulePending=true;
    // A held menu continues to display until this receiving transaction has
    // its first prepared frame; a normal capture stays hidden until finish.
    global.QFx.oldScene.visible=held;
};
global.QFx.releaseScene=function(){
    if(global.QFx.oldScene!==void){if(global.QFx.ruleTime>0 && !global.QFx.crossfade)global.QFx.oldScene.stopTransition();invalidate global.QFx.oldScene;}
    if(global.QFx.newScene!==void)invalidate global.QFx.newScene;
    global.QFx.oldScene=void;global.QFx.newScene=void;global.QFx.ruleTime=0;global.QFx.rulePending=false;
};
global.QFx.finishScene = function(method,time,rule,power)
{
    if(!global.QFx.rulePending) throw "Scene snapshot not initialized";
    global.QFx.crossfade=method=="crossfade";
    if(!global.QFx.crossfade) {
        global.QFx.newScene=global.QFx.snapshot();
        var options=%[time:time];
        if(method=="universal") { options.rule=rule; options.qlie_power=power; }
        global.QFx.oldScene.beginTransition(method,false,global.QFx.newScene,options);
    }
    global.QFx.oldScene.visible=true;
    global.QFx.ruleStart=global.System.getTickCount(); global.QFx.ruleTime=time;
    global.QFx.rulePending=false; global.QFx.timer.enabled=true;
    global.Debug.message("QLIE_SCENE: "+method+" time="+time+" rule="+rule+" power="+power);
};
global.QFx.timer=new global.Timer(global.QFx.tick, '');
global.QFx.timer.enabled=false; global.QFx.timer.interval=1000.0/60.0;
global.QFx.onStore=function(flags,options) {
    flags.qlieScene=%[images:[],sentence:%[]];
    flags.qlieScene.effects=[];for(var i=0;i<global.QFx.effectNames.count;i++){var name=global.QFx.effectNames[i],r=global.QFx.effects[name],props=%[];(global.Dictionary.assign incontextof props)(r.props);flags.qlieScene.effects.push(%[name:name,props:props,motion:r.motionName,elapsed:global.System.getTickCount()-r.start]);}
    flags.qlieScene.effect=%[];(global.Dictionary.assign incontextof flags.qlieScene.effect)(global.QFx.effectProps);flags.qlieScene.effectElapsed=global.System.getTickCount()-global.QFx.effectStart;
    (global.Dictionary.assign incontextof flags.qlieScene.sentence)(global.QFx.sentenceAbs);
    for(var i=0;i<global.QFx.imageProps.count;i++)if(global.QFx.imageProps[i]!==void) {
        var p=%[];(global.Dictionary.assign incontextof p)(global.QFx.imageProps[i]);flags.qlieScene.images[i]=p;
    }
};
global.QFx.onRestore=function(flags,clear,options) {
    global.QFx.releaseScene();
    if(typeof global.QABMP!="undefined")global.QFx.clearEffects();
    global.QFx.imageProps=[];global.QFx.sentenceAbs=%[autowait:"false"];
    if(flags.qlieScene!==void) {
        for(var i=0;i<flags.qlieScene.images.count;i++)if(flags.qlieScene.images[i]!==void) {
            var p=%[];(global.Dictionary.assign incontextof p)(flags.qlieScene.images[i]);global.QFx.imageProps[i]=p;
        }
        (global.Dictionary.assign incontextof global.QFx.sentenceAbs)(flags.qlieScene.sentence);
        if(flags.qlieScene.effects!==void){for(var i=0;i<flags.qlieScene.effects.count;i++){var e=flags.qlieScene.effects[i];global.QFx.effectUpdate(e.props,e.name);var r=global.QFx.effects[e.name];r.motionName=e.motion;r.start=global.System.getTickCount()-e.elapsed;}}
        else if(flags.qlieScene.effect!==void && typeof global.QABMP!="undefined"){global.QFx.effectUpdate(flags.qlieScene.effect);global.QFx.effectStart=global.System.getTickCount()-flags.qlieScene.effectElapsed;global.QFx.effects["effect"].start=global.QFx.effectStart;}
        // Old probe bookmarks stored the same source anchor state but KAG's
        // misplaced top-left. Reapply the source anchor after native restore.
        if(global.QImages.records[2]===void)global.QFx.positionSecondary(2);
    }
};
if(global.kag.addPlugin!==void)global.kag.addPlugin(global.QFx);
[endscript]
[return]
