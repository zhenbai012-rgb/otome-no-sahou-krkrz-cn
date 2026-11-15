; Shared desktop/Android functional fixture, explicitly outside the original plot.
*MAIN
[cm]
[eval exp='global.QReader.setFrame("window")']
[iscript]
global.Diag=%[failures:[],savedCFG:%[],savedChoice:%[],savedScenes:%[],savedCurrent:global.QScenes.current,savedHistory:global.QReader.copyHistory(global.QReader.history),savedReader:global.QReader.current];
(global.Dictionary.assign incontextof global.Diag.savedCFG)(global.CFG.vals);
global.CFG.vals.SysEffectSpeed=0;
(global.Dictionary.assign incontextof global.Diag.savedChoice)(global.sf.qChoiceSeen);
(global.Dictionary.assign incontextof global.Diag.savedScenes)(global.sf.qSceneSeen);
global.Diag.check=function(ok,name){global.QReader.trace(ok?"diag_pass":"diag_fail",name);if(!ok)global.Diag.failures.push(name);};
global.Diag.snapshot=function(name){global.QReader.capture(name);};
global.Diag.tap=function(l){
 var x=int(l.left+l.width/2),y=int(l.top+l.height/2);
 var hit=global.kag.primaryLayer.getLayerAt(x,y);
 global.Diag.check(hit===l,"native_hit_target");
 if(hit===l){hit.onMouseDown(int(l.width/2),int(l.height/2),global.mbLeft,0);hit.onMouseUp(int(l.width/2),int(l.height/2),global.mbLeft,0);}
};
global.Diag.later=function(fn){global.Diag.pending=fn;global.Diag.timer=new global.Timer(function(){global.Diag.timer.enabled=false;global.Diag.pending();},"");global.Diag.timer.interval=100;global.Diag.timer.enabled=true;};
global.Diag.tapScene=function(yes){
 var layers=global.QScenes.layers;
 for(var i=0;i<layers.count;i++){var l=layers[i];if(l instanceof "QSourceButton")if(l.spec.name==(yes?"SkipMenu_Button[0]":"SkipMenu_Button[1]")){global.Diag.tap(l);return;}}
 global.Diag.check(false,"scene_button_found");
};
global.CFG.vals.InterfaceHide=0;global.CFG.vals.AutoSaveScene=0;
global.CFG.vals.SelectedColor=1;global.CFG.vals.SceneSkipMenu=1;
global.QReader.auto=false;if(global.kag.autoMode)global.kag.cancelAutoMode();
var frameMode=global.QReader.frameMode,frameVisible=global.QReader.frame.visible;
global.QReader.setFrame("full");
global.Diag.check(global.kag.primaryLayer.getLayerAt(640,360)!==global.QReader.frame,"story_frame_does_not_block_input");
global.QReader.setFrame(frameMode);global.QReader.frame.visible=frameVisible;
global.QReader.history=[];
for(var i=0;i<4;i++)global.QReader.history.push(global.QReaderUnits["本編/c00_01a"][i]);
global.QReader.logOpen();global.Diag.check(global.QReader.logRows[0].defaultFace==global.CFG.fontFace(),"log_default_font_initialized");
var e=global.QReaderUnits["本編/c00_01a"][1],row=global.QReader.logRows[2],mask="";
global.Diag.check(global.QReader.hash(e.text)==global.QReaderData.expected_text_hashes["本編/c00_01a"][1],"production_text_numeric_hash");
for(var i=0;i<e.text.length;i++){var c=e.text.charAt(i),n=#c;mask+=(n>=0x3400 && n<=0x9fff)?"?":c;}
var questionRow=global.QReader.textLayer(0,0,920,240);global.QReader.writeText(questionRow,"",mask);
var actualHash=global.QReader.bitmapHash(row,920,50),questionHash=global.QReader.bitmapHash(questionRow,920,50);
global.Diag.check(actualHash!=questionHash,"log_pixels_not_question_fallback");global.QReader.trace("log_pixel_probe","actual="+actualHash+" question="+questionHash);invalidate questionRow;
global.QReader.logClose();
[endscript]
[call storage="scenario/log_scroll_diagnostics.ks" target="*MAIN"]
[iscript]
global.QReader.inputUntil=0;
global.CFG.open();global.CFG.page="basic";global.CFG.refresh();
for(var i=0;i<global.CFG.buttons.count;i++){
 var a=global.CFG.buttons[i];
 if(a.source.action=="SelectedColor" && a.source.argument=="0"){global.Diag.tap(a.layer);break;}
}
global.Diag.check(+global.CFG.vals.SelectedColor==0,"selected_color_toggle_applied");
global.CFG.close();global.CFG.vals.SelectedColor=1;
global.QChoice.open("reader_diagnostics",1,["诊断选项甲","诊断选项乙"],"avg");
global.Diag.snapshot("choice-fresh");
global.Diag.later(function(){global.Diag.tap(global.QChoice.hits[0]);});
[endscript]
[s]

*Qsel1_0
[iscript]
global.Diag.check(+global.sf.qChoiceSeen["reader_diagnostics#1:0"]==1,"choice_selection_persisted");
global.QChoice.open("reader_diagnostics",1,["诊断选项甲","诊断选项乙"],"avg");
global.Diag.snapshot("choice-visited");
global.CFG.vals.SelectedColor=0;global.CFG.apply("SelectedColor",false);
global.Diag.snapshot("choice-disabled");
global.QChoice.close();global.CFG.vals.SelectedColor=1;
global.sf.qSceneSeen["本編/c00_01a"]=0;global.QScenes.judge("本編/c00_01a");
global.Diag.check(global.Q.ResultInt==0,"unread_scene_no_menu");
global.sf.qSceneSeen["本編/c00_01a"]=1;global.QScenes.lock=1;global.QScenes.judge("本編/c00_01a");
global.Diag.check(global.Q.ResultInt==0,"locked_checkpoint_no_menu");global.QScenes.lock=0;
global.CFG.vals.SceneSkipMenu=0;global.QScenes.judge("本編/c00_01a");
global.Diag.check(global.Q.ResultInt==0,"scene_setting_off");
global.CFG.vals.SceneSkipMenu=1;global.QScenes.judge("本編/c00_01a");
global.Diag.check(global.Q.ResultInt==1,"read_scene_menu_eligible");
global.Diag.later(function(){global.Diag.snapshot("scene-menu");global.Diag.tapScene(false);});
[endscript]
[if exp="Q.ResultInt==1"]
[qscene file="本編/c00_01a"]
[eval exp='global.Diag.check(Q.ResultBtnInt[0]==0,"scene_no_resumes_same_if_stack")']
[endif]
[eval exp='global.Diag.later(function(){global.Diag.tapScene(true);})']
[if exp="Q.ResultInt==1"]
[qscene file="本編/c00_01a"]
[eval exp='global.Diag.check(Q.ResultBtnInt[0]==1,"scene_yes_result")']
[endif]
[cm]
接下来自动检查原游戏语音的等待，约需数秒，请先不要触摸。
[iscript]
global.Diag.savedUnits=global.QReaderUnits.reader_diag;
var voiceEntry=void,source=global.QReaderUnits["本編/c00_01a"];
for(var i=0;i<source.count;i++)if(voiceEntry===void && source[i].voice!="")voiceEntry=source[i];
global.QReaderUnits.reader_diag=[voiceEntry];
global.CFG.vals.AutoTextWait=0;global.CFG.vals.AutoClickWait=25;global.CFG.vals.AutoPlayVoiceWait=1;
global.QReader.playVoice(global.QReaderUnits.reader_diag[0].voice);
global.Diag.voiceDuration=global.kag.se[0].totalTime;global.Diag.voiceStart=System.getTickCount();
global.Diag.check(global.Diag.voiceDuration>300,"original_ogg_loaded");
global.QReader.unit("reader_diag",0);global.QReader.auto=true;global.QReader.arm();
[endscript]
[l]
[iscript]
global.Diag.check(System.getTickCount()-global.Diag.voiceStart+40>=global.Diag.voiceDuration,"auto_on_waits_original_voice");
global.QReader.after();global.CFG.vals.AutoPlayVoiceWait=0;
global.QReader.playVoice(global.QReaderUnits.reader_diag[0].voice);global.Diag.voiceStart=System.getTickCount();global.QReader.unit("reader_diag",0);global.QReader.arm();
[endscript]
[l]
[iscript]
global.Diag.check(System.getTickCount()-global.Diag.voiceStart<global.Diag.voiceDuration-60,"auto_off_does_not_wait_voice");
global.QReader.after();global.QReader.auto=false;global.QReader.updateAutoButton();
var now=System.getTickCount();global.QReader.voice.cancelled=false;global.QReader.voice.started=now;global.QReader.voice.pausedMs=0;global.QReader.voice.duration=500;
global.Diag.check(global.QReader.voiceBusy(now),"early_native_stop_guard");
global.Diag.check(!global.QReader.voiceBusy(now+501),"native_stop_guard_expires_at_real_duration");
global.QReader.voice.cancelled=true;
(global.Dictionary.assign incontextof global.CFG.vals)(global.Diag.savedCFG);
(global.Dictionary.assign incontextof global.sf.qChoiceSeen)(global.Diag.savedChoice);
(global.Dictionary.assign incontextof global.sf.qSceneSeen)(global.Diag.savedScenes);
global.QScenes.current=global.Diag.savedCurrent;global.CFG.apply("FontName",false);global.CFG.apply("MasterVolume",false);global.CFG.apply("TextSpeed",false);global.CFG.persist();
global.QReader.history=global.Diag.savedHistory;global.QReader.current=global.Diag.savedReader;global.QReaderUnits.reader_diag=global.Diag.savedUnits;
global.QReader.trace("diagnostics_done","failures="+global.Diag.failures.count);
if(System.getArgument("-reader-fixture")=="1")System.exit();
[endscript]
[cm]
检查已完成，失败项目：[emb exp="global.Diag.failures.count"]。[r]
返回应用入口后可导出诊断日志，包含文字层和语音记录及截图。[r]
[link storage="scenario/android_checks.ks" target="*MAIN"]返回兼容性测试[endlink]
[s]

*Qsel1_1
[eval exp='global.Diag.check(false,"unexpected_choice");global.QChoice.close()']
[jump target="*Qsel1_0"]
