; Source ABLayer18 keyframes and original QLIE rule masks.
[iscript]
Scripts.execStorage("system/qlie_animation_data.tjs");
Scripts.execStorage("system/qlie_scene_data.tjs");
global.QFx = %[timer:void, flashLayer:void, flashStart:0, oldScene:void, newScene:void, ruleStart:0, ruleTime:0, rulePending:false,
              crossfade:false,unitWait:0,unitFade:[],imageProps:[],sentenceAbs:%[autowait:"false"]];

global.QFx.prepareUnit = function(flavor,events,sentences)
{
    var merged=%[],keys=[],p=%[],best=-1,chosen="",table=global.QSceneData.fade_events[flavor];
    global.QFx.unitWait=0;global.QFx.unitFade=[];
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
        if(time>0 && (f[0]=="overlap" || f[0]=="rule" || f[0]=="anime")) {
            var rule=f.count>2?"rule/qlie_"+f[2].toLowerCase()+".png":"";
            var power=f.count>3?global.QImages.number(f[3]):4;
            if(p.wait===void && global.QFx.sentenceAbs.autowait=="true")global.QFx.unitWait=time;
            if(effects) {
                global.QFx.unitFade=[f[0]=="rule"?"universal":(f[0]=="anime"?"anime":"crossfade"),time,f[0]=="anime"?f[2]:rule,power];
                global.QFx.beginScene();
            }
        }
    }
    if(p.wait!==void) {
        var w=p.wait.split(":");
        if(w.count>1 && (w[0]=="click" || w[0]=="wait" || w[0]=="waitonly"))global.QFx.unitWait=global.QImages.number(w[1]);
    }
    // Decode every referenced portrait/BG before the common animation start.
    for(var i=0;i<keys.count;i++) {
        var e=merged[keys[i]];
        if(e.kind=="actor")global.QActors.prepare(e.id,e.props.storage,flavor);
        else if(e.id==1 && e.render!==false)global.QImages.prepare(e.id,e.props.file);
    }
    var now=global.System.getTickCount();
    global.QImages.unitTick=now;global.QActors.unitTick=now;
    global.Debug.message("QLIE_UNIT: eventPriority="+best+" selected="+chosen+" explicit="+sentences.count+" wait="+global.QFx.unitWait);
};
global.QFx.endUnit = function()
{
    global.QImages.unitTick=void;global.QActors.unitTick=void;
    var f=global.QFx.unitFade;
    if(f.count) {
        if(f[0]=="anime") {
            var old=global.QFx.oldScene;global.QFx.oldScene=void;global.QFx.rulePending=false;
            global.QTransitions.story(f[2],f[1],old);
        }else global.QFx.finishScene(f[0],f[1],f[2],f[3]);
    }
};
global.QFx.layer = function()
{
    var l = new global.Layer(global.kag, global.kag.fore.base);
    l.visible=false; l.setImageSize(1280,720); l.setSize(1280,720);
    l.setPos(0,0); l.absolute=900000;
    return l;
};
global.QFx.clearBase = function()
{
    if(typeof global.QImages!="undefined") {global.QImages.clear(1);return;}
    var l=global.kag.fore.base;
    l.setImageSize(1280,720); l.setSize(1280,720); l.setPos(0,0);
    l.face=global.dfOpaque; l.fillRect(0,0,1280,720,0xff000000);
    l.visible=true;
};
global.QFx.deferEffect = function(source)
{
    global.Debug.message("QLIE_EFFECT_DEFERRED: "+source);
};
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
    if(typeof global.QReader!="undefined") {l=global.QReader.frame;hidden.push([l,l.visible]);l.visible=false;}
    var snap=global.QFx.layer(); snap.face=global.dfOpaque; snap.type=global.ltOpaque;
    snap.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);
    for(i=0;i<hidden.count;i++) hidden[i][0].visible=hidden[i][1];
    return snap;
};
global.QFx.beginScene = function()
{
    global.QFx.tick();
    if(global.QFx.oldScene!==void) {if(!global.QFx.crossfade)global.QFx.oldScene.stopTransition();invalidate global.QFx.oldScene;}
    if(global.QFx.newScene!==void) invalidate global.QFx.newScene;
    global.QFx.ruleTime=0;
    if(typeof global.QTransitions!="undefined" && global.QTransitions.sceneOld!==void){global.QFx.oldScene=global.QTransitions.sceneOld;global.QTransitions.sceneOld=void;}
    else global.QFx.oldScene=global.QFx.snapshot();
    global.QFx.rulePending=true;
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
    (global.Dictionary.assign incontextof flags.qlieScene.sentence)(global.QFx.sentenceAbs);
    for(var i=0;i<global.QFx.imageProps.count;i++)if(global.QFx.imageProps[i]!==void) {
        var p=%[];(global.Dictionary.assign incontextof p)(global.QFx.imageProps[i]);flags.qlieScene.images[i]=p;
    }
};
global.QFx.onRestore=function(flags,clear,options) {
    global.QFx.imageProps=[];global.QFx.sentenceAbs=%[autowait:"false"];
    if(flags.qlieScene!==void) {
        for(var i=0;i<flags.qlieScene.images.count;i++)if(flags.qlieScene.images[i]!==void) {
            var p=%[];(global.Dictionary.assign incontextof p)(flags.qlieScene.images[i]);global.QFx.imageProps[i]=p;
        }
        (global.Dictionary.assign incontextof global.QFx.sentenceAbs)(flags.qlieScene.sentence);
    }
};
if(global.kag.addPlugin!==void)global.kag.addPlugin(global.QFx);
[endscript]
[return]
