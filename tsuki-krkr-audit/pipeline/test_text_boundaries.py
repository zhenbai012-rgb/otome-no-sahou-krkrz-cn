"""Regressions for QLIE sentence grouping, checked against the PC Chinese game."""
from pathlib import Path
import re
import unittest

from convert_s3 import Converter, convert_text

ROOT = Path(__file__).resolve().parents[1]


def convert(text):
    out = []
    Converter({}, {}).convert_lines(text, out, "text_contract")
    return out


def visible_at_waits(lines):
    """Interpret only text/return/clear/wait for readable page assertions."""
    visible, waits = "", []
    for line in lines:
        if line.startswith(('[eval ','*')):continue
        for piece in re.split(r"(\[[^\]]*\])", line):
            if piece == "[cm]":
                visible = ""
            elif piece == "[r]":
                visible += "\n"
            elif piece == "[l]" or piece == "[p]" or piece.startswith("[p "):
                waits.append(visible)
            elif piece and not piece.startswith("["):
                visible += piece
    return waits


class TextBoundaries(unittest.TestCase):
    def test_pc_opening_page_groups(self):
        # Observed in 近月少女的礼仪_v1.0.exe: opening paragraphs 1..4
        # accumulate with blank lines; paragraph 5 starts a fresh page.
        source = (ROOT / "scenario_cn/本編/c00_01a.s").read_bytes().decode("utf-8")
        pages = visible_at_waits(convert(source))
        self.assertEqual(pages[0], "　前略。\n")
        self.assertEqual(pages[1], "　前略。\n\n　因为母亲去世了，我也不想活了。\n")
        self.assertIn("前略。", pages[3])
        self.assertIn("虽然还残留着些许的恐惧", pages[3])
        self.assertEqual(pages[4], "　长期与病魔斗争的母亲已经辞世一个月了。\n")
        self.assertTrue(pages[5].startswith(pages[4] + "\n　现在无论是谁"))

    def test_full_mode_without_explicit_return_still_separates(self):
        pages = visible_at_waits(convert('^message,$full01\n\n　甲。\n\n　乙。\n'))
        self.assertEqual(pages, ["　甲。", "　甲。\n　乙。"])

    def test_multiline_dialogue_is_one_click_with_a_return(self):
        pages = visible_at_waits(convert('【小仓朝日】\n「第一行\n第二行。」\n\n　旁白。\n'))
        self.assertEqual(pages, ["【小仓朝日】\n「第一行\n第二行。」", "　旁白。"])

    def test_inline_n_is_a_return_and_does_not_add_a_click(self):
        pages = visible_at_waits(convert('　甲[n]　乙[n]\n\n'))
        self.assertEqual(pages, ["　甲\n　乙\n"])

    def test_post_text_clear_applies_to_that_sentence(self):
        pages = visible_at_waits(convert('^message,$full01\n\n　甲[n]\n\n　乙[n]\n^message,trans:cls\n\n　丙[n]\n'))
        self.assertEqual(pages, ["　甲\n", "　乙\n", "　乙\n\n　丙\n"])

    def test_post_text_command_does_not_split_a_multiline_sentence(self):
        pages = visible_at_waits(convert('　甲\n^message,fontsize:24\n　乙\n\n'))
        self.assertEqual(pages, ["　甲\n　乙"])

    def test_exported_line_endings_do_not_split_names_and_commands(self):
        source = '^message,$full01\n\n【史丹利＠法语的声音】\n「呼——」[n]\n^message,trans:cls\n\n　突然。[n]\n'
        baseline = convert(source)
        for newline in ("\r\n", "\r\r\n"):
            self.assertEqual(convert(source.replace("\n", newline)), baseline)

    def test_indent_and_ruby_are_kept(self):
        self.assertEqual(convert_text('　[rb,一月,ひとつき]。[n]'), '　[ruby text="ひとつき"]一月。[r]')

    def test_flash_preserves_the_previous_sentence(self):
        lines = convert('^message,$full01\n\n【大藏游星】\n「呜！」[n]\n\n^sentence,fade:cut,wait:click:500\n^bg04,file:effect/フラッシュ,pri:1100\n\n')
        flash = lines.index('[eval exp="global.QFx.playFlash()"]')
        dialogue = next(i for i,l in enumerate(lines) if '「呜！」[r]' in l)
        self.assertNotIn('[cm]', lines[dialogue + 1:flash])
        self.assertTrue(any('"wait" => "click:500"' in l and 'prepareUnit' in l for l in lines))
        self.assertIn('[wait time=&global.QFx.unitWait canskip=false]',lines[flash+1:])

    def test_rule_transition_wraps_background_change_before_next_text(self):
        lines = convert('警告。[n]\n\n^sentence,fade:rule:300:wipe_02\n^message,show:false,trans:cls\n^bg01,file:none\n\n下一句。[n]\n\n')
        begin = next(i for i,l in enumerate(lines) if 'QFx.prepareUnit' in l)
        clear = next(i for i,l in enumerate(lines) if 'QImages.update(1' in l and '"file" => "none"' in l)
        finish = next(i for i,l in enumerate(lines) if 'QFx.endUnit' in l)
        self.assertLess(begin, clear)
        self.assertLess(clear, finish)
        self.assertIn('"fade" => "rule:300:wipe_02"',lines[begin])
        self.assertIn('[wait time=&global.QFx.unitWait canskip=false]',lines[finish+1:])
        self.assertLess(finish, lines.index('下一句。[r]'))
        self.assertNotIn('[layopt layer=base page=fore visible=false]', lines)

    def test_fade_after_object_commands_still_captures_the_previous_scene(self):
        lines = convert('^bg01,file:none\n^sentence,fade:overlap:1200\n\n')
        self.assertLess(next(i for i,l in enumerate(lines) if 'QFx.prepareUnit' in l),
                        next(i for i,l in enumerate(lines) if 'QImages.update(1' in l))

    def test_interface_hide_does_not_clear_stacked_text(self):
        pages=visible_at_waits(convert('^message,$full01\n\n　甲[n]\n\n　乙[n]\n^message,show:false\n\n'))
        self.assertEqual(pages,['　甲\n','　甲\n\n　乙\n'])

    def test_pc_five_paragraphs_stay_on_the_same_page(self):
        source=(ROOT/'scenario_cn/本編/c00_01a.s').read_bytes().decode('utf-8')
        pages=visible_at_waits(convert(source))
        page=next(p for p in pages if '所以不要等到' in p)
        self.assertTrue(page.startswith('　长期与病魔斗争'))
        for phrase in ['现在无论是谁','我虽然不曾去过','家主大人']:self.assertIn(phrase,page)

    def test_original_zoom_template_reaches_background_handler(self):
        from qlie_templates import expand
        expanded,used=expand('image','$zoom_near,file:bg/BG34d')
        self.assertIn('$zoom_near',used)
        self.assertIn('scalex:130,scaley:130,move:outquart,time:500',expanded)
        # Transform-only commands must retain the existing image.
        lines=convert('^bg01,scalex:140,scaley:140,time:300\n\n^bg01,y:283,time:1000\n\n')
        self.assertEqual(sum('QImages.update(1' in l for l in lines),2)
        self.assertFalse(any('clearBase' in l or '"file" => "none"' in l for l in lines))

    def test_avg_and_avg2_use_their_own_original_tables_and_includes(self):
        from qlie_templates import definitions,include_files,driver
        self.assertEqual(driver('@@@AVG\\header.s'),'avg')
        self.assertEqual(driver('@@@AVG2\\header.s'),'avg2')
        self.assertIn('$base_bg',definitions('image','avg'))
        self.assertNotIn('$reset_bg',definitions('image','avg'))
        self.assertIn('$reset_bg',definitions('image','avg2'))
        self.assertEqual(include_files('avg')['allset'].parent.name,'include')
        self.assertEqual(include_files('avg2')['allset'].parent.name,'include2')

    def test_full_name_uses_original_yellow_current_font_and_paragraph_indent(self):
        from actor_contract import name_style
        self.assertEqual(name_style('avg')['rgb'],0xffd87b)
        lines=convert('【史丹利】\n「你好」\n^message,$full01\n\n')
        name=next(l for l in lines if '【史丹利】' in l)
        self.assertIn('[font color=0xffd87b]　【史丹利】[font color=0xffffff][r]',name)
        self.assertNotIn('size=20',name)

    def test_stanley_commands_keep_original_color_scale_and_bottom_reference(self):
        text='^chara01,$base\n\n^chara01,file0:スタンレー/,file1:STA_,file2:S_,file3:0_,file4:0_,file5:07,x:640,y:884,scalex:120,scaley:120,mulcolor:$444444\n\n^chara01,file5:07,x:$center,y:$bottom,scalex:93,scaley:93\n\n^chara01,file5:01,time:1000,mulcolor:$AAAAAA\n\n'
        lines=convert(text)
        lines=[l for l in lines if 'QActors.update' in l]
        self.assertTrue(all('QActors.update' in l for l in lines))
        self.assertIn('"y" => "740"',lines[2])
        self.assertIn('"mulcolor" => "$444444"',lines[1])
        self.assertIn('"scalex" => "120"',lines[1])
        self.assertIn('"time" => "1000"',lines[3])
        self.assertIn('"mulcolor" => "$AAAAAA"',lines[3])
        self.assertIn('sta_s_0_0_01.png',lines[3])

    def test_short_movement_starts_after_audio_resource_loading(self):
        c=Converter({}, {},res={'music':{'bgm34':'data1/BGM34.ogg'}});lines=[]
        c.convert_lines('我保持着刺出刀刃。\n^bg01,scalex:140,scaley:140,time:300\n^chara01,scalex:100,scaley:100,time:300\n^music01,file:BGM34,time:2000\n\n',lines,'timing')
        music=next(i for i,l in enumerate(lines) if '[playbgm ' in l)
        begin=next(i for i,l in enumerate(lines) if 'QFx.prepareUnit' in l)
        self.assertLess(music,begin)
        self.assertLess(begin,next(i for i,l in enumerate(lines) if 'QActors.update' in l))

    def test_automatic_fade_durations_and_priorities_are_original(self):
        from scene_contract import fade_events,full_frame
        events=fade_events('avg')
        self.assertEqual(events['chara01_file']['params'],'fade:overlap:300')
        self.assertEqual(events['chara01_motion']['params'],'fade:cut')
        self.assertGreater(events['chara01_motion']['priority'],events['chara01_file']['priority'])
        self.assertEqual(events['bg01_file']['params'],'fade:overlap:500')
        frame,_=full_frame()
        self.assertEqual((frame['track_alpha'],frame['window_alpha'],frame['effective_tint_alpha']),(223,178,155))

    def test_missing_actor_variant_is_never_replaced_with_another_face(self):
        from actor_contract import exact_storage
        self.assertIsNone(exact_storage('スタンレー/sta_s_0_0_XX_DOES_NOT_EXIST'))

    def test_motion_name_does_not_invent_amplitude_or_duration(self):
        lines=convert('^effect,motion:横衝撃\n\n^effect,motion:フラッシュ\n\n')
        self.assertFalse(any('[quake ' in l or 'time=70' in l or 'storage="flash.png"' in l for l in lines))
        self.assertEqual(sum('QFx.deferEffect' in l for l in lines),2)


if __name__ == "__main__":
    unittest.main()
