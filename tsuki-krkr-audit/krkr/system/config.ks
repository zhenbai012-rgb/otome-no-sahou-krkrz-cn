; Source-backed config; bitmaps, centers and offsets are read from original data.
[iscript]
Scripts.execStorage("system/source_config_data.tjs");
global.CFG=%[isOpen:false,built:false,page:"basic",layers:[],saved:[],vals:%[],sliders:[],buttons:[],voiceScroll:0,termPage:0,extraLayers:[],previewTexts:[],voiceRoot:void];
global.CFG.number=function(x) { return +x; };
global.CFG.integer=function(x) { return int(x); };
global.CFG.valueKey=function(action) {
    if(action=="Quality") return "Interlace";
    if(action=="AutoSpeed") return "AutoTextWait";
    return action;
};
global.CFG.canOperate=function(o) {
    var a=o.action;
    if(a=="PageInit" && global.CFG.page=="term")return false;
    if(a=="PageChange" && +o.argument==4)return global.QReader.flag("TermPageEnable");
    if(a=="InterfaceDesign")return o.argument=="def";
    if(a=="SystemVoice"){
        // Original config/main.s: the four character buttons are enabled by
        // \vexs,#SystemVoiceEnable_<role> (existence; a declared 0 counts),
        // Original sums the four lock states and locks random when any is
        // locked: all four roles must exist. none is always available.
        if(o.argument=="none")return true;
        if(typeof global.QSysVoice=="undefined")return false;
        if(o.argument=="random")return global.QSysVoice.allUnlocked();
        var code=global.QSysVoiceData.names[o.argument];
        return code!==void && code!="" && global.QSysVoice.unlocked(code);
    }
    if(a=="VoiceCharaTest")return global.QReaderData.initial_voice_enabled.find(o.argument)>=0 || +global.CFG.vals["VoiceSeen_"+o.argument];
    return o.action=="PageChange" || o.action=="Cancel" || o.action=="Screen" ||
           o.action=="TextSpeed" || o.action=="MasterVolumeMute" ||
           o.action=="MasterVolume" || o.action=="BGMVolume" || o.action=="SEVolume" ||
           o.action=="VoiceVolume" || o.action=="SysSEVolume" || o.action=="MovieVolume" ||
           a=="PageInit" || a=="Quit" || a=="AutoSpeed" || a=="WindowAlpha" || a=="SetFont" ||
           a=="ClickVoiceStop" || a=="AutoPlayVoiceWait" || a=="EffectSpeed" || a=="SysEffectSpeed" ||
           a=="SkipMode" || a=="SKipMode" || a=="KeepSkip" || a=="AutoSaveScene" || a=="CursorHideTime" || a=="CursorAutoMove" || a=="InterfaceHide" ||
           a=="VoiceCharaMute" || a=="VoiceCharaVolume" || a=="VoiceAllMute" || a=="VoiceScrollInc" || a=="VoiceScroll" ||
           a=="TermPageNext" || a=="TermPagePrev" || a=="SelectedColor" || a=="SceneSkipMenu";
};
for(var di=0;di<global.SourceConfig.defaultKeys.count;di++) {
    var key=global.SourceConfig.defaultKeys[di];global.CFG.vals[key]=global.SourceConfig.defaults[key];
    if(global.sf.sourceConfig!==void && global.sf.sourceConfig[key]!==void) global.CFG.vals[key]=global.sf.sourceConfig[key];
}
// Host family names can be localized, unlike Android's registered aliases.
// Keep the accepted default until an explicit font choice (or a saved nondefault).
global.CFG.vals.FontChosen=global.sf.sourceConfig!==void && +global.sf.sourceConfig.FontChosen?1:0;
global.CFG.voiceScroll=+global.CFG.vals.VoiceScrollIndex;global.CFG.termPage=+global.CFG.vals.ConfigTermPage;
global.CFG.scrollFrom=global.CFG.voiceScroll;global.CFG.scrollStart=0;global.CFG.scrollTime=0;
global.CFG.persist=function() {
    global.CFG.vals.VoiceScrollIndex=global.CFG.voiceScroll;global.CFG.vals.ConfigTermPage=global.CFG.termPage;
    global.sf.sourceConfig=global.CFG.vals;
    global.kag.saveSystemVariables();
};
global.CFG.apply=function(action,save=true) {
    var v=+global.CFG.vals[global.CFG.valueKey(action)];
    if(action=="TextSpeed") { global.kag.userChSpeed=v; global.kag.setUserSpeed(); }
    if(action=="Screen") global.kag.fullScreen=(v!=0);
    if(action=="WindowAlpha")global.QReader.setFrame(global.QReader.frameMode);
    if(action=="FontName") {
        global.kag.chDefaultFace=global.CFG.fontFace();global.kag.setMessageLayerUserFont();
        for(var mi=0;mi<global.kag.fore.messages.count;mi++)global.kag.fore.messages[mi].setFont(%[face:global.CFG.fontFace()]);
    }
    if(action=="KeepSkip")global.CFG.vals.KeepAutoPlay=global.CFG.vals.KeepSkip;
    if(action=="SelectedColor" && global.QChoice.active)for(var i=0;i<global.QChoice.items.count;i++)global.QChoice.draw(i);
    if(action=="VoiceCharaVolume" || action=="VoiceCharaMute" || action=="VoiceAllMute") {
        if(global.QReader.voiceStorage!="")global.kag.se[0].setOptions(%[volume:global.QReader.characterVolume(global.QReader.voiceName(global.QReader.voiceStorage))]);
    }
    if(action=="MasterVolumeMute" || action=="MasterVolume" || action=="BGMVolume" || action=="SEVolume" || action=="VoiceVolume" || action=="SysSEVolume" || action=="MovieVolume") {
        var master=(+global.CFG.vals.MasterVolume)/100.0;
        if(+global.CFG.vals.MasterVolumeMute)master=0;
        global.kag.bgm.setOptions(%[gvolume:(+global.CFG.vals.BGMVolume)*master]);
        for(var i=0;i<global.kag.se.count;i++) {
            var name=(i==0 || i==15)?"VoiceVolume":(i==5?"SysSEVolume":"SEVolume");
            global.kag.se[i].setOptions(%[gvolume:(+global.CFG.vals[name])*master]);
        }
        for(var i=0;i<global.kag.movies.count;i++)global.kag.movies[i].audioVolume=(+global.CFG.vals.MovieVolume)*master*1000;
    }
    if(save)global.CFG.persist();
};
global.CFG.action=function(o) {
    global.QReader.trace("config_action","page="+global.CFG.page+" action="+o.action+" argument="+o.argument+" enabled="+int(global.CFG.canOperate(o)));
    if(!global.CFG.canOperate(o))return;
    var action=o.action;
    if(action=="Cancel") { global.CFG.close(); return; }
    if(action=="PageChange") {
        global.CFG.page=["basic","text","sound","voice","term"][+o.argument];global.CFG.refresh();return;
    }
    if(action=="PageInit") {
        var prompts=%[basic:"要将图像设定初始化吗？",text:"要将文本设置初始化吗？",sound:"要将声音设置初始化吗？",voice:"要将语音设置初始化吗？"];
        global.QReader.confirm(prompts[global.CFG.page],function(){global.CFG.resetPage();});return;
    }
    if(action=="Quit") {if(typeof global.QSysVoice!="undefined")global.QSysVoice.play("quit");global.QReader.confirm("要退出游戏吗？",function(){if(typeof global.QSysVoice!="undefined")global.QSysVoice.stop(200);global.System.exit();});return;}
    if(action=="SetFont") {global.CFG.chooseFont();return;}
    if(action=="VoiceCharaTest") {var file=global.QReaderData.voice_tests[o.argument];if(file!="")global.QReader.playTestVoice(file);return;}
    if(action=="VoiceCharaMute") {var k="VoiceMute_"+o.argument;global.CFG.vals[k]=(+global.CFG.vals[k])?0:1;global.CFG.apply(action);global.CFG.refresh();return;}
    if(action=="VoiceAllMute") {for(var i=0;i<global.SourceConfig.voice_names.count;i++)global.CFG.vals["VoiceMute_"+global.SourceConfig.voice_names[i]]=+o.argument;global.CFG.apply(action);global.CFG.refresh();return;}
    if(action=="VoiceScrollInc") {global.CFG.setVoiceScroll(global.CFG.voiceScroll+(+o.argument)*440);return;}
    if(action=="TermPageNext" || action=="TermPagePrev") {global.CFG.termPage=(global.CFG.termPage+(action=="TermPageNext"?1:8))%9;global.CFG.refresh();return;}
    // Flow actions requiring the original title/confirmation screens are not
    // substituted with another destination. They remain in the deferred list.
    if(action=="InterfaceDesign" || action=="SystemVoice") {
        if(action=="SystemVoice" && typeof global.QSysVoice!="undefined")global.QSysVoice.setSelected(o.argument);
        else global.CFG.vals[action]=o.argument;
        global.CFG.apply(action);global.CFG.refresh();return;
    }
    if(o.argument!==void && o.argument!="") {
        var k=global.CFG.valueKey(action=="SKipMode"?"SkipMode":action);
        if(global.SourceConfig.defaults[k]!==void) {
            global.CFG.vals[k]=+o.argument;global.CFG.apply(action);global.CFG.refresh();
        }
    }
};
class SourceConfigButton extends Layer {
    var source,normal,selected,pressed=false,statePart;
    function SourceConfigButton(o) {
        super.Layer(global.kag,global.kag.fore.base);source=o;normal=o.storage;selected=o.selected;
        visible=false;absolute=2200000+o.priority+200;loadImages(normal);
        setSize(imageWidth,imageHeight);
        setPos(global.CFG.integer(o.x+o.offset[0]-imageWidth*o.anchor[0]/100.0),
               global.CFG.integer(o.y+o.offset[1]-imageHeight*o.anchor[1]/100.0));
        opacity=o.opacity;hitType=global.htMask;enabled=global.CFG.canOperate(o);
    }
    function positionState() {
        var p=statePart===void?source:statePart;
        var yy=source.y+p.offset[1]-imageHeight*p.anchor[1]/100.0;
        if(parent===global.CFG.voiceRoot)yy-=global.SourceConfig.voice_clip.top+global.CFG.scrollValue();
        setPos(int(source.x+p.offset[0]-imageWidth*p.anchor[0]/100.0),int(yy));
    }
    function setSourceState(state) {
        statePart=source.button_states===void?source:source.button_states[state];
        loadImages(statePart.storage);setSize(imageWidth,imageHeight);positionState();opacity=statePart.opacity;
    }
    function onMouseDown(x,y,button,shift) { if(button==global.mbLeft) {global.QReader.trace("config_touch","action="+source.action+" argument="+source.argument);pressed=true;setSourceState("pressed");for(var i=0;i<global.CFG.buttons.count;i++)if(global.CFG.buttons[i].layer===this)global.CFG.buttons[i].lastStorage=void;} }
    function onMouseUp(x,y,button,shift) {
        if(button==global.mbLeft && pressed) {
            pressed=false;
            if(x>=0 && y>=0 && x<width && y<height)global.CFG.action(source);
            global.CFG.refresh();
        }
    }
}
class SourceConfigSlider extends Layer {
    var source;
    function SourceConfigSlider(o) {
        super.Layer(global.kag,global.kag.fore.base);source=o;
        visible=false;absolute=2200000+o.priority+400;
        var w=o.vertical?o.extent[0]:(o.mode=="knob"?o.extent[0]:300),h=o.vertical?o.extent[1]:24;
        setImageSize(w,h);setSize(w,h);face=global.dfAlpha;
        fillRect(0,0,w,h,0);hitType=global.htMask;hitThreshold=0;setPos(o.x,o.y);enabled=global.CFG.canOperate(o);
    }
    function setValue(x) {
        if(!global.CFG.canOperate(source))return;
        var extent=source.vertical?height:width;
        if(x<0)x=0;if(x>extent)x=extent;
        var step=global.CFG.integer((x*source.maximum)/extent+0.5);
        if(source.action=="VoiceScroll") {global.CFG.setVoiceScroll(step);return;}
        var k=global.CFG.valueKey(source.action),v=step;
        if(k=="TextSpeed")v=step*50.0/10;
        else if(k=="AutoTextWait") {v=step*100.0/10;global.CFG.vals.AutoClickWait=step*3000.0/10;}
        else if(k=="WindowAlpha")v=step*255.0/10;
        else v=step*100.0/10;
        if(source.action=="VoiceCharaVolume")k="Voice_"+source.argument;
        global.CFG.vals[k]=v;global.CFG.apply(source.action,false);global.CFG.refresh();
    }
    function onMouseDown(x,y,button,shift) { if(button==global.mbLeft) {global.CFG.drag=this;setValue(source.vertical?y:x);} }
    function onMouseMove(x,y,button,shift) { if(global.CFG.drag===this)setValue(source.vertical?y:x); }
    function onMouseUp(x,y,button,shift) { if(global.CFG.drag===this){global.QReader.trace("config_slider","action="+source.action+" argument="+source.argument);global.CFG.persist();}global.CFG.drag=void; }
}
global.CFG.drag=void;
// ---------------------------------------------------------------------------
// 移植クレジット行 (r056)
//
// 以前は `QReader.textLayer()` + `setFont(%[size:12,color:...])` + `drawText()`
// だった。MessageLayer.setFont() が設定するのは lineLayer のフォントで、
// drawText() が使うのは「レイヤ自身の font」(= 生成時のエンジン既定フェイス
// "Noto Sans JP Regular,Roboto") だったため、クレジットだけが UI フォント
// (CFG.fontFace() = SimHei) 以外で描かれていた。既定フェイスが解決できない
// 状況では全字形がフォールバック (いわゆる「左矢印」) になる。
// → ここでは他の UI テキストと同じく face を明示して描く。
//
// 見た目は設定画面のフォント選択ダイアログ (QFontChoice) と同じ
// `QReaderData.choice.avg.states` の 3 分割ストレッチで、他項目と同じ
// 金縁・角丸のピル + 押下で pressed 画像に切り替わる。
// クリックで System.shellExecute(url) → 端末の既定ブラウザ。
// ---------------------------------------------------------------------------
global.CFG.CREDIT_TEXT="移植：kdktheworld1";
global.CFG.CREDIT_URL="https://github.com/zhenbai012-rgb/otome-no-sahou-krkrz-cn";
global.CFG.creditOpen=function() {
    var url=global.CFG.CREDIT_URL,ok=0,err="";
    global.QReader.trace("credit_click","url="+url);
    // 古い APK (System.shellExecute が無い) でも落ちないように必ず catch する。
    try { ok=global.System.shellExecute(url)?1:0; }
    catch(e) { err=(typeof e=="String")?e:(""+(e.message===void?"":e.message)); }
    global.QReader.trace("credit_click","result="+ok+(err!=""?" err="+err:""));
    if(!ok && err!="")global.QReader.notice("无法打开浏览器："+err,1500);
};
class CFGCreditRow extends Layer {
    var label,creditUrl,down=false;
    function CFGCreditRow(text,url,w,h) {
        super.Layer(global.kag,global.kag.fore.base);
        label=text;creditUrl=url;
        setImageSize(w,h);setSize(w,h);
        absolute=2300000;hitType=global.htMask;hitThreshold=0;enabled=true;
        face=global.dfAlpha;draw(false);visible=true;
    }
    // ダイアログより下・設定項目より上の絕對値にする (フォント選択等の
    // ダイアログが開いたときはクレジットが隠れる)。
    function draw(pressed) {
        var st=global.QReaderData.choice.avg.states[pressed?"pressed":"normal"][0][0];
        var raw=global.QABMP.image(st.storage);
        var edge=global.Math.min(height,int(width/3));
        fillRect(0,0,width,height,0);
        stretchCopy(0,0,edge,height,raw,0,0,raw.imageHeight,raw.imageHeight,global.stLinear);
        stretchCopy(edge,0,width-edge*2,height,raw,raw.imageHeight,0,raw.imageWidth-raw.imageHeight*2,raw.imageHeight,global.stLinear);
        stretchCopy(width-edge,0,edge,height,raw,raw.imageWidth-raw.imageHeight,0,raw.imageHeight,raw.imageHeight,global.stLinear);
        var f=global.CFG.fontFace(),size=12;
        font.face=f;font.height=-size;font.bold=false;
        var tw=font.getTextWidth(label);
        drawText(int((width-tw)/2),int((height-size)/2)-1,label,0xffffff,255);
    }
    function onMouseDown(x,y,b,shift) {
        if(b!=global.mbLeft)return;
        global.QReader.trace("config_touch","action=Credit");
        down=true;draw(true);
    }
    function onMouseLeave() { if(down){down=false;draw(false);} }
    function onMouseUp(x,y,b,shift) {
        if(b!=global.mbLeft || !down)return;
        down=false;draw(false);
        if(x<0 || y<0 || x>=width || y>=height)return;
        global.CFG.creditOpen();
    }
}
global.CFG.build=function() {
    if(global.CFG.built)return;
    var clip=global.SourceConfig.voice_clip;
    global.CFG.voiceRoot=new global.Layer(global.kag,global.kag.fore.base);global.CFG.voiceRoot.setImageSize(clip.width,clip.height);global.CFG.voiceRoot.setSize(clip.width,clip.height);global.CFG.voiceRoot.setPos(clip.left,clip.top);global.CFG.voiceRoot.type=global.ltAlpha;global.CFG.voiceRoot.face=global.dfAlpha;global.CFG.voiceRoot.fillRect(0,0,clip.width,clip.height,0);global.CFG.voiceRoot.absolute=2200140;global.CFG.voiceRoot.visible=false;
    for(var i=0;i<global.SourceConfig.controls.count;i++) {
        var o=global.SourceConfig.controls[i],l;
        if(o.kind=="slider") {
            var bar=new global.Layer(global.kag,global.kag.fore.base);
            bar.loadImages(o.background.storage);bar.setSize(bar.imageWidth,bar.imageHeight);
            bar.setPos(o.x+o.background.offset[0],o.y+o.background.offset[1]);bar.absolute=2200000+o.priority+100;bar.visible=false;
            var prog=new global.Layer(global.kag,global.kag.fore.base);
            prog.loadImages(o.progress.storage);prog.setSize(prog.imageWidth,prog.imageHeight);
            prog.setPos(o.x+o.progress.offset[0]-prog.imageWidth*o.progress.anchor[0]/100.0,o.y+o.progress.offset[1]-prog.imageHeight*o.progress.anchor[1]/100.0);prog.absolute=2200000+o.priority+200;prog.visible=false;
            var hit=new global.SourceConfigSlider(o);
            global.CFG.sliders.push(%[source:o,bar:bar,progress:prog,hit:hit]);
            global.CFG.layers.push(%[source:o,layer:bar]);global.CFG.layers.push(%[source:o,layer:prog]);global.CFG.layers.push(%[source:o,layer:hit]);
        } else {
            if(o.kind=="button") {l=new global.SourceConfigButton(o);global.CFG.buttons.push(%[source:o,layer:l]);}
            else {
                l=new global.Layer(global.kag,global.kag.fore.base);l.loadImages(o.storage);l.setSize(l.imageWidth,l.imageHeight);
                l.setPos(global.CFG.integer(o.x+o.offset[0]-l.imageWidth*o.anchor[0]/100.0),global.CFG.integer(o.y+o.offset[1]-l.imageHeight*o.anchor[1]/100.0));
                l.absolute=2200000+o.priority;l.opacity=o.opacity;l.visible=false;
            }
            global.CFG.layers.push(%[source:o,layer:l]);
        }
    }
    for(var i=0;i<global.CFG.layers.count;i++) {
        var a=global.CFG.layers[i];a.baseX=a.layer.left;a.baseY=a.layer.top;
        if(a.source.page=="voice" && a.source.scrolls) {a.layer.parent=global.CFG.voiceRoot;a.layer.setPos(a.baseX,a.baseY-global.SourceConfig.voice_clip.top);}
    }
    global.CFG.buildPreviews();
    global.CFG.built=true;
};
global.CFG.refresh=function() {
    var scroll=global.CFG.scrollValue();
    for(var i=0;i<global.CFG.layers.count;i++) {
        var a=global.CFG.layers[i];a.layer.visible=global.CFG.isOpen && (a.source.page=="common" || a.source.page==global.CFG.page);
        if(a.source.page=="voice" && a.source.scrolls)a.layer.setPos(a.baseX,a.baseY-global.SourceConfig.voice_clip.top-scroll);
    }
    global.CFG.voiceRoot.visible=global.CFG.isOpen && global.CFG.page=="voice";
    for(var i=0;i<global.CFG.buttons.count;i++) {
        var a=global.CFG.buttons[i],o=a.source,checked=false;
        if(o.action=="PageChange")checked=(global.CFG.page==["basic","text","sound","voice","term"][+o.argument]);
        else if(o.action=="VoiceCharaMute")checked=(+global.CFG.vals["VoiceMute_"+o.argument])!=0;
        else {var value=global.CFG.vals[global.CFG.valueKey(o.action=="SKipMode"?"SkipMode":o.action)];checked=value!==void && (""+value)==(""+o.argument);}
        var state=a.layer.pressed?"pressed":(checked?"checked":"normal"),storage=o.button_states===void?o.storage:o.button_states[state].storage,enabled=global.CFG.canOperate(o);
        if(a.lastState!=state || a.lastStorage!=storage || a.lastEnabled!=enabled) {
            a.layer.setSourceState(state);
            if(!enabled && o.locked_mul!==void) {var n=o.locked_mul;a.layer.adjustGamma(1,0,(n>>16)&255,1,0,(n>>8)&255,1,0,n&255);}
            else if(enabled && o.locked_mul!==void) a.layer.adjustGamma(1,0,255,1,0,255,1,0,255);
            a.lastStorage=storage;a.lastEnabled=enabled;a.lastState=state;
        }
        a.layer.positionState();
        a.layer.enabled=enabled;
    }
    for(var i=0;i<global.CFG.sliders.count;i++) {
        var a=global.CFG.sliders[i],k=global.CFG.valueKey(a.source.action),v=+global.CFG.vals[k],max=100;
        if(k=="TextSpeed")max=50;else if(k=="WindowAlpha")max=255;
        if(a.source.action=="VoiceCharaVolume")v=+global.CFG.vals["Voice_"+a.source.argument];
        if(a.source.action=="VoiceScroll") {v=scroll;max=110;}
        if(v<0)v=0;if(v>max)v=max;
        if(a.source.mode=="progress")a.progress.width=global.CFG.integer(a.source.progress.size[0]*v/max);
        else {
            var p=a.source.progress,o=a.source;
            a.progress.setPos(o.x+p.offset[0]-p.size[0]*p.anchor[0]/100.0+(o.vertical?0:o.extent[0]*v/max),
                              o.y+p.offset[1]-p.size[1]*p.anchor[1]/100.0+(o.vertical?o.extent[1]*v/max:0)-(o.page=="voice" && o.scrolls?global.SourceConfig.voice_clip.top+scroll:0));
        }
    }
    for(var i=0;i<global.CFG.layers.count;i++) {
        var a=global.CFG.layers[i],o=a.source;
        if(o.page=="voice" && o.name.indexOf("CImage[")==0) {
            var n=int(o.name.substr(7));if(n<16) {var name=global.SourceConfig.voice_names[n],enabled=global.QReaderData.initial_voice_enabled.find(name)>=0 || +global.CFG.vals["VoiceSeen_"+name],storage=global.SourceConfig.voice_portraits[name][enabled?1:0];if(a.portraitStorage!=storage){a.layer.loadImages(storage);a.portraitStorage=storage;}}
        }
        if(o.page=="term" && o.name=="Image[3]") {var storage=global.SourceConfig.term_pages[global.CFG.termPage];if(a.portraitStorage!=storage){a.layer.loadImages(storage);a.portraitStorage=storage;}}
    }
    global.CFG.refreshPreviews();
};
global.CFG.scrollValue=function(now=void) {
 if(now===void)now=global.System.getTickCount();
 if(global.CFG.scrollTime<=0)return global.CFG.voiceScroll;
 var p=(now-global.CFG.scrollStart)/global.CFG.scrollTime;
 return global.CFG.scrollFrom+(global.CFG.voiceScroll-global.CFG.scrollFrom)*global.QImages.ease("outquart",p);
};
global.CFG.setVoiceScroll=function(value) {
 global.CFG.scrollFrom=global.CFG.scrollValue();global.CFG.voiceScroll=global.Math.max(0,global.Math.min(110,value));global.CFG.scrollStart=global.System.getTickCount();global.CFG.scrollTime=150;global.CFG.refresh();
};
global.CFG.tickScroll=function(now) {
 if(!global.CFG.isOpen || global.CFG.page!="voice" || global.CFG.scrollTime<=0)return;
 var scroll=global.CFG.scrollValue(now);
 for(var i=0;i<global.CFG.layers.count;i++) {var a=global.CFG.layers[i];if(a.source.page=="voice" && a.source.scrolls)a.layer.top=int(a.baseY-global.SourceConfig.voice_clip.top-scroll);}
 for(var i=0;i<global.CFG.sliders.count;i++) {var a=global.CFG.sliders[i],o=a.source;if(o.action=="VoiceScroll")a.progress.top=int(o.y+o.progress.offset[1]-o.progress.size[1]*o.progress.anchor[1]/100.0+o.extent[1]*scroll/110.0);}
 if(now-global.CFG.scrollStart>=global.CFG.scrollTime)global.CFG.scrollTime=0;
};
global.CFG.open=function() {
    if(global.CFG.isOpen)return;
    // Original config/main.s InterfaceCreate: SystemVoice_Play "config".
    if(typeof global.QSysVoice!="undefined")global.QSysVoice.play("config");
    global.CFG.build();global.CFG.saved=[];
    for(var i=0;i<global.kag.fore.messages.count;i++) {
        var l=global.kag.fore.messages[i];global.CFG.saved.push([l,l.visible]);l.visible=false;
    }
    global.SysButtons.setVisible(false);global.CFG.isOpen=true;global.CFG.refresh();
    global.QReader.frame.visible=false;
    // Port credit row, bottom-right, above every config page (r056: clickable
    // link row drawn with the same gold-outlined pill art as the other items).
    global.CFG.credit=new global.CFGCreditRow(global.CFG.CREDIT_TEXT,global.CFG.CREDIT_URL,200,28);
    global.CFG.credit.setPos(1020,656);
    global.CFG.credit.opacity=255;
    global.CFG.credit.visible=true;
    global.QReader.trace("config_credit","x="+global.CFG.credit.left+" y="+global.CFG.credit.top+" w="+global.CFG.credit.width+" h="+global.CFG.credit.height+" face="+global.CFG.fontFace()+" url="+global.CFG.CREDIT_URL);
};
global.CFG.close=function() {
    global.QReader.inputUntil=global.System.getTickCount()+200;
    global.CFG.persist();
    if(global.kag.se[15].status=="play")global.kag.se[15].fade(%[time:200,volume:0]);
    global.CFG.isOpen=false;global.CFG.refresh();
    if(global.CFG.credit!==void){invalidate global.CFG.credit;global.CFG.credit=void;}
    for(var i=0;i<global.CFG.saved.count;i++)global.CFG.saved[i][0].visible=global.CFG.saved[i][1];
    global.SysButtons.setVisible(true);
    if(global.QReader.frameMode=="full")global.QReader.setFrame("full");
};

global.CFG.fontFace=function() {
 var n=global.CFG.vals.FontName,alias=n;
 if(n=="黑体")alias="SimHei";if(n=="宋体")alias="SimSun";if(n=="微软雅黑")alias="Microsoft YaHei";
 if(!+global.CFG.vals.FontChosen && n==global.SourceConfig.defaults.FontName)return alias;
 if(global.CFG.fontFamilies===void)global.CFG.fontFamilies=global.kag.fore.base.font.getList(0);
 if(global.CFG.fontFamilies.find(alias)>=0)return alias;
 if(global.CFG.fontFamilies.find(n)>=0)return n;
 return alias;
};
global.CFG.resetPage=function() {
 var groups=%[basic:["Interlace","FPS","SysEffectSpeed","EffectSpeed","SceneSkipMenu","SkipMode","AutoSaveScene","SelectedColor","KeepSkip","KeepAutoPlay","CursorAutoMove","CursorHideTime","InterfaceHide"],
 text:["ClickVoiceStop","AutoPlayVoiceWait","TextSpeed","AutoTextWait","AutoClickWait","WindowAlpha","InterfaceDesign","FontName","FontStyle","FontAA","FontStyleColor"],
 sound:["MasterVolume","BGMVolume","VoiceVolume","SEVolume","SysSEVolume","MovieVolume","MasterVolumeMute","SystemVoice"]];
 if(global.CFG.page=="voice") {
  for(var i=0;i<global.SourceConfig.voice_names.count;i++) {var n=global.SourceConfig.voice_names[i];global.CFG.vals["Voice_"+n]=100;global.CFG.vals["VoiceMute_"+n]=0;}
 } else {var keys=groups[global.CFG.page];for(var i=0;i<keys.count;i++)global.CFG.vals[keys[i]]=global.SourceConfig.defaults[keys[i]];if(global.CFG.page=="text")global.CFG.vals.FontChosen=0;}
 if(global.CFG.page=="sound" && typeof global.QSysVoice!="undefined")global.QSysVoice.setSelected(global.CFG.vals.SystemVoice);
 global.CFG.apply("TextSpeed",false);global.CFG.apply("MasterVolume",false);global.CFG.apply("WindowAlpha",false);global.CFG.apply("FontName",false);
 global.CFG.persist();global.CFG.refresh();
};
global.CFG.buildPreviews=function() {
 var xy=[[235,540],[675,190]];
 for(var i=0;i<2;i++) {
  var parts=global.SourceConfig.preview_parts[i],origin=xy[i];
  for(var j=0;j<parts.count;j++) {
   var p=parts[j];if(p.track=="Text")continue;
   var o=%[x:origin[0],y:origin[1],priority:100+j,parts:[p]],l=global.QReader.makeArt(o,2200000)[0];
   global.CFG.extraLayers.push(%[page:"text",layer:l,window:p.track=="Window"]);
  }
  var p=parts[parts.count-1],l=global.QReader.textLayer(origin[0]+p.offset[0],origin[1]+p.offset[1],400,100);l.absolute=2200300;
  global.CFG.previewTexts.push(l);global.CFG.extraLayers.push(%[page:"text",layer:l,window:false]);
 }
 var l=global.QReader.textLayer(590,190,200,50);l.absolute=2200300;global.CFG.termCounter=l;global.CFG.extraLayers.push(%[page:"term",layer:l,window:false]);
};
global.CFG.refreshPreviews=function() {
 if(!global.CFG.built)return;
 for(var i=0;i<global.CFG.extraLayers.count;i++) {var a=global.CFG.extraLayers[i];a.layer.visible=global.CFG.isOpen && global.CFG.page==a.page;if(a.window)a.layer.opacity=+global.CFG.vals.WindowAlpha;}
 if(global.CFG.page=="text" && global.CFG.previewFont!=global.CFG.fontFace()) {
  global.QReader.writeText(global.CFG.previewTexts[0],"","字体预览",global.SourceConfig.preview_sizes[0]);
  global.QReader.writeText(global.CFG.previewTexts[1],"","窗口预览[r]请选择框架设定",global.SourceConfig.preview_sizes[1]);
  global.CFG.previewFont=global.CFG.fontFace();
 }
 if(global.CFG.page=="term" && global.CFG.previewTerm!=global.CFG.termPage) {global.QReader.writeText(global.CFG.termCounter,"",""+(global.CFG.termPage+1)+"/9");global.CFG.previewTerm=global.CFG.termPage;}
};
// The original SetFont calls dlgs.f (a Windows system font dialog).
// Mobile adaptation: original game dialog/choice art, real rectangular hits,
// packaged font families and a separate cancel action; no Yes/No placeholders.
class QFontChoice extends Layer {
 var fontName,label,down=false;
 function QFontChoice(n,text,x,y,w,h) {
  super.Layer(global.kag,global.kag.fore.base);fontName=n;label=text;
  setImageSize(w,h);setSize(w,h);setPos(int(x-w/2),int(y-h/2));absolute=2402050;
  face=global.dfAlpha;hitType=global.htMask;hitThreshold=0;enabled=true;draw(false);visible=true;
 }
 function draw(pressed){
  var parts=global.QReaderData.choice.avg.states[pressed?"pressed":"normal"][0],raw=global.QABMP.image(parts[0].storage);
  var edge=global.Math.min(height,int(width/3));fillRect(0,0,width,height,0x01000000);
  stretchCopy(0,0,edge,height,raw,0,0,raw.imageHeight,raw.imageHeight,global.stLinear);
  stretchCopy(edge,0,width-edge*2,height,raw,raw.imageHeight,0,raw.imageWidth-raw.imageHeight*2,raw.imageHeight,global.stLinear);
  stretchCopy(width-edge,0,edge,height,raw,raw.imageWidth-raw.imageHeight,0,raw.imageHeight,raw.imageHeight,global.stLinear);
  font.face=global.CFG.fontFace();font.height=global.SourceConfig.preview_sizes[1];font.bold=false;
  drawText(int((width-label.length*font.height)/2),int((height-font.height)/2),label,0xffffff,255);
 }
 function onMouseDown(x,y,b,shift){if(b==global.mbLeft && !global.QReader.dialogClosing && !global.QTransitions.locked()){down=true;draw(true);}}
 function onMouseLeave(){down=false;draw(false);}
 function onMouseUp(x,y,b,shift){
  if(b!=global.mbLeft || !down)return;down=false;draw(false);
  if(x<0 || y<0 || x>=width || y>=height)return;
  if(fontName==""){global.QReader.closeDialog();return;}
  global.CFG.pendingFont=fontName;
  global.QReader.closeDialog(function(){global.CFG.vals.FontName=global.CFG.pendingFont;global.CFG.vals.FontChosen=1;global.CFG.apply("FontName");global.CFG.previewFont=void;global.CFG.refresh();});
 }
}

global.CFG.chooseFont=function() {
 var objects=[],frame=void,row=void;
 for(var i=0;i<global.QReaderData.dialog.count;i++){
  var o=global.QReaderData.dialog[i];if(o.name=="DialogWindow")frame=o;if(o.action=="yes")row=o;
 }
 var fw=frame.parts[0].size[0],fh=frame.parts[0].size[1];
 for(var i=0;i<global.QReaderData.dialog.count;i++){
  var o=global.QReaderData.dialog[i];if(o.action!="")continue;
  if(o.name=="DialogMessage"){var copy=%[];(global.Dictionary.assign incontextof copy)(o);copy.y=frame.y-fh/4;objects.push(copy);}else objects.push(o);
 }
 global.QReader.dialogClosing=false;global.QReader.dialogPrevious=global.QReader.modal;global.QReader.modal="dialog";global.QReader.dialogKind="font";
 global.QReader.dialogCallback=void;global.QReader.dialogCancel=void;global.QReader.dialogText="请选择字体";
 global.QReader.drawDialog("请选择字体",objects);
 var names=["黑体","宋体","微软雅黑"],step=fw/names.count,width=int(step-row.parts[0].size[1]/2),height=row.parts[0].size[1];
 for(var i=0;i<names.count;i++)global.QReader.dialogLayers.push(new global.QFontChoice(names[i],names[i],frame.x+(i-1)*step,frame.y,width,height));
 global.QReader.dialogLayers.push(new global.QFontChoice("","取消",frame.x,frame.y+fh/3,width,height));
 if(+global.QReader.setting("SysEffectSpeed"))global.QTransitions.lock(global.QTransitionData.flow.dialog.enter_wait);
};

global.kag.leftClickHook.push(function() {return global.CFG.isOpen;});
global.CFG.apply("TextSpeed",false);
global.CFG.apply("MasterVolume",false);
global.CFG.apply("Screen",false);
global.CFG.apply("FontName",false);
[endscript]
[return]