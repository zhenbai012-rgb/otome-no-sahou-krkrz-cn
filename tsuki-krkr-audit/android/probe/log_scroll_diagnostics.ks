; Shared source-backed scrollbar regression, outside the original story.
*MAIN
[iscript]
global.Diag.scrollHistory=global.QReader.copyHistory(global.QReader.history);
global.Diag.scrollEffect=global.CFG.vals.SysEffectSpeed;global.CFG.vals.SysEffectSpeed=0;
global.QReader.history=[];
for(var i=0;i<12;i++)global.QReader.history.push(global.QReaderUnits["本編/c00_01a"][i]);
global.QReader.logOpen();
var o=global.QReader.logScrollSpec,l=global.QReader.logThumb;
global.Diag.check(l.top+l.height<=o.y+o.extent[1],"scrollbar_newest_inside_track");
global.Diag.check(l.left==1125 && l.top==548,"scrollbar_native_newest_position");
global.Diag.snapshot("log-scroll-bottom");
global.QReader.logThumb.visible=false;global.Diag.snapshot("log-scroll-without-thumb");global.QReader.logThumb.visible=true;
global.Diag.check(o.thumb_extent[0]==20 && o.thumb_extent[1]==38 && o.extent[0]==30 && o.extent[1]==436 && o.value_time==200,"scrollbar_original_canvas_and_time");
var b=global.kag.primaryLayer.getLayerAt(1135,125);
global.Diag.check(b instanceof "QSourceButton" && b.spec.argument=="-4","scrollbar_native_up_arrow_hit");
b.onMouseDown(13,11,global.mbLeft,0);b.onMouseUp(13,11,global.mbLeft,0);
global.Diag.check(global.QReader.logPos==4,"scrollbar_arrow_updates_history");
global.QReader.drawLogScroll(global.QReader.logMotion.start+100);
global.Diag.check(global.QReader.logThumb.top==363,"scrollbar_native_easing_midpoint");
[endscript]
[wait time=250 canskip=false]
[iscript]
global.Diag.check(global.QReader.logThumb.top==349,"scrollbar_middle_tracks_history");
global.Diag.snapshot("log-scroll-middle");
global.QReader.logMove(-500);
[endscript]
[wait time=250 canskip=false]
[iscript]
global.Diag.check(global.QReader.logThumb.top==150 && global.QReader.logPos==8,"scrollbar_oldest_at_top");
global.Diag.snapshot("log-scroll-top");
var h=global.kag.primaryLayer.getLayerAt(1135,152);
global.Diag.check(h===global.QReader.logScroll,"scrollbar_native_thumb_hit");
global.Diag.scrollNormal=global.QReader.bitmapHash(global.QReader.logThumb,19,38);
h.onMouseDown(15,2,global.mbLeft,0);
global.Diag.check(global.QReader.logPos==8,"scrollbar_grab_does_not_jump");
global.Diag.check(global.QReader.bitmapHash(global.QReader.logThumb,19,38)!=global.Diag.scrollNormal,"scrollbar_original_pressed_pixels");
h.onMouseMove(15,-500,global.mbLeft,0);
global.Diag.check(global.QReader.logPos==8,"scrollbar_drag_clamps_top");
h.onMouseMove(15,936,global.mbLeft,0);
global.Diag.check(global.QReader.logPos==0,"scrollbar_drag_clamps_bottom");
h.onMouseUp(15,936,global.mbLeft,0);
global.Diag.check(!h.drag,"scrollbar_release_ends_drag");
global.Diag.check(global.QReader.bitmapHash(global.QReader.logThumb,19,38)==global.Diag.scrollNormal,"scrollbar_release_restores_pixels");
[endscript]
[wait time=250 canskip=false]
[iscript]
global.Diag.check(global.QReader.logThumb.top==548,"scrollbar_drag_updates_visible_thumb");
var h=global.kag.primaryLayer.getLayerAt(1135,610);
global.Diag.check(h instanceof "QSourceButton" && h.spec.name=="Button[2]","scrollbar_does_not_cover_down_arrow");
var h=global.kag.primaryLayer.getLayerAt(1135,368);
global.Diag.check(h===global.QReader.logScroll,"scrollbar_native_track_hit");
h.onMouseDown(15,218,global.mbLeft,0);h.onMouseUp(15,218,global.mbLeft,0);
global.Diag.check(global.QReader.logPos==4,"scrollbar_track_click_maps_to_center");
global.QReader.logClose();global.QReader.logOpen();
global.Diag.check(global.QReader.logPos==0 && global.QReader.logThumb.top==548,"scrollbar_reopen_resets_newest");
// Mobile text-area drag shares SDL's primary-finger mouse path, leaving
// portrait voice taps and every source navigation button outside the hit area.
if(typeof global.TsukiTouchInput!="undefined" && global.TsukiTouchInput) {
 var r=global.QReaderData.log_touch,h=global.kag.primaryLayer.getLayerAt(600,320);
 global.Diag.check(h===global.QReader.logSwipe,"log_swipe_native_text_hit");
 var x=600-r.x,y=320-r.y;
 h.onMouseDown(x,y,global.mbLeft,0);h.onMouseMove(x,y+300,global.mbLeft,0);h.onMouseUp(x,y+300,global.mbLeft,0);
 global.Diag.check(global.QReader.logPos==2,"log_swipe_down_older");
 h.onMouseDown(x,y,global.mbLeft,0);h.onMouseMove(x,y-300,global.mbLeft,0);h.onMouseUp(x,y-300,global.mbLeft,0);
 global.Diag.check(global.QReader.logPos==0 && global.QReader.modal=="log","log_swipe_up_newer_keeps_log_open");
 h.onMouseDown(x,y,global.mbLeft,0);h.onMouseMove(x+1,y+6,global.mbLeft,0);h.onMouseUp(x+1,y+6,global.mbLeft,0);
 global.Diag.check(global.QReader.logPos==0,"log_swipe_small_jitter_ignored");
 h.onMouseDown(x,y,global.mbLeft,0);h.onMouseMove(x,y+30000,global.mbLeft,0);h.onMouseUp(x,y+30000,global.mbLeft,0);
 global.Diag.check(global.QReader.logPos==8,"log_swipe_clamps_oldest");
 h.onMouseDown(x,y,global.mbLeft,0);h.onMouseMove(x,y-30000,global.mbLeft,0);h.onMouseUp(x,y-30000,global.mbLeft,0);
 global.Diag.check(global.QReader.logPos==0 && global.QReader.modal=="log","log_swipe_clamps_newest");
 var v=global.QReader.logVoices[2],vh=global.kag.primaryLayer.getLayerAt(v.left+int(v.width/2),v.top+int(v.height/2));
 global.Diag.check(vh===v,"log_swipe_keeps_portrait_native_hit");
 var serial=global.QReader.voice.serial;
 v.onMouseDown(int(v.width/2),int(v.height/2),global.mbLeft,0);v.onMouseUp(int(v.width/2),int(v.height/2),global.mbLeft,0);
 global.Diag.check(global.QReader.voice.serial==serial+1,"log_swipe_keeps_voice_tap");global.QReader.stopVoice("gesture_diagnostic");
}
for(var ci=0;ci<5;ci++) {
 var count=[0,1,4,5,100][ci];global.QReader.history=[];
 for(var i=0;i<count;i++)global.QReader.history.push(global.QReaderUnits["本編/c00_01a"][i%12]);
 global.QReader.logRefresh(true);
 var locked=count<=4;
 global.Diag.check(global.QReader.logScroll.enabled==!locked,"scrollbar_short_history_lock_"+count);
 for(var j=0;j<global.QReader.logArrows.count;j++)global.Diag.check(global.QReader.logArrows[j].enabled==!locked,"scrollbar_arrow_lock_"+count+"_"+j);
 global.Diag.check(global.QReader.logThumb.top==(locked?150:548),"scrollbar_count_bounds_"+count);
 if(locked)global.Diag.check(global.QReader.logThumb.opacity==63,"scrollbar_original_locked_alpha_"+count);
 if(count==4)global.Diag.snapshot("log-scroll-locked");
}
global.QReader.logScroll.onMouseWheel(0,120,15,200);
global.Diag.check(global.QReader.logPos==1,"scrollbar_wheel_older");
global.kag.onMouseWheel(0,-120,300,300);
global.Diag.check(global.QReader.logPos==0 && global.QReader.modal=="log","scrollbar_wheel_newer_over_text");
global.kag.onMouseWheel(0,-120,300,300);
global.Diag.check(global.QReader.modal=="","scrollbar_source_wheel_exit_at_newest");
global.QReader.history=global.Diag.scrollHistory;
global.CFG.vals.SysEffectSpeed=global.Diag.scrollEffect;
global.QReader.trace("scrollbar_diagnostics_done");
[endscript]
[return]
