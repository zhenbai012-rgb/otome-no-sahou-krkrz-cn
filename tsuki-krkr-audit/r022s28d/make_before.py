from pathlib import Path
import hashlib

A = Path('D:/Projects/tsuki-otome/.local/r022s28d-after')
B = Path('D:/Projects/tsuki-otome/.local/r022s28d-before')

# LayerIntf
s = (A / 'LayerIntf.cpp').read_text(encoding='utf-8').replace('for(int i = 0; i < 21; ++i)', 'for(int i = 0; i < 12; ++i)')
(B / 'LayerIntf.cpp').write_text(s, encoding='utf-8', newline='')

# root_capture
s = (A / 'tsuki_title_root_capture.h').read_text(encoding='utf-8')
s = s.replace('''// S28D: explicitly registered affine CPU leaf is allowed as an ordinary
    // snapshot input; it is never counted as GPU raster.
    bool cpu_affine_fallback = false;
    uint64_t cpu_affine_generation = 0;
    bool projected_copy = false;''', 'bool projected_copy = false;')
(B / 'tsuki_title_root_capture.h').write_text(s, encoding='utf-8', newline='')

# SDL
s = (A / 'SDLOGLDrawDevice.cpp').read_text(encoding='utf-8')
s = s.replace('''        // S28D: an armed title GPU frame deliberately requests a full-window
        // CPU redraw so every consecutive frame satisfies the full closure.
        // This is extra CPU work, not a speedup; the next task removes it.
        if (Armed && Context) NeedFullRedraw = true;
''', '')
s = s.replace('''        Active = false;
        Stats.last_fallback_reason = 0;''', '        Active = false;')
s = s.replace('''if (ActivePetals.count(src))
            {
                p.cpu_affine_fallback = true;
                p.cpu_affine_generation = RootGeneration;
            }
''', '')
s = s.replace('''if (!frame_gpu_ok)
                    {
                        Render.ResetSession();
                        Stats.last_fallback_reason = 3;
                        RootLedger.MarkIncomplete("root GPU batch rejected");
                    }''', '''if (!frame_gpu_ok)
                    {
                        Render.ResetSession();
                        RootLedger.MarkIncomplete("root GPU batch rejected");
                    }''')
s = s.replace('''else
            {
                Render.ResetSession();
                Stats.last_fallback_reason = 2;
                RootLedger.MarkIncomplete("root frame closure/draw path rejected");
            }''', '''else
            {
                Render.ResetSession();
                RootLedger.MarkIncomplete("root frame closure/draw path rejected");
            }''')
s = s.replace('''if (RootLedger.IsIncomplete()) Stats.capture_incomplete++;
            if (frame_gpu_ok) Stats.finish_gpu_ok++;
            else
            {
                Stats.finish_cpu_fallback++;
                if (Stats.last_fallback_reason == 0) Stats.last_fallback_reason = 4;
            }
            GpuReady = frame_gpu_ok;''', '''if (RootLedger.IsIncomplete()) Stats.capture_incomplete++;
            GpuReady = frame_gpu_ok;''')
s = s.replace('''int finish_gpu_ok = 0, finish_cpu_fallback = 0;
        int projected_gpu_ops = 0, cpu_affine_ops = 0, last_fallback_reason = 0;
''', '')
s = s.replace('(index >= 0 && index < 21) ? v[index] : 0', '(index >= 0 && index < 16) ? v[index] : 0')
s = s.replace('''// S28D: only an explicitly marked, current-generation, registered affine
            // CPU leaf may use its CPU snapshot as an ordinary ordered input.
            if (p.cpu_affine_fallback)
            {
                if (p.cpu_affine_generation != Owner->RootGeneration ||
                    Owner->ActivePetals.count(identity) == 0)
                    return nullptr;
                std::shared_ptr<tTVPBaseBitmap> snap =
                    std::static_pointer_cast<tTVPBaseBitmap>(p.source_snapshot);
                if (!snap) return nullptr;
                Owner->Stats.cpu_affine_ops++;
                Views.push_back(std::make_unique<FrameBitmapView>(snap.get()));
                return Views.back().get();
            }
            // Other CPU hotspot rasters are not GPU particle sources.''', '''// A CPU hotspot raster is not a GPU particle source.  Do not upload
            // a projected/petal CPU result through this adapter.''')
s = s.replace('''Owner->Stats.projected_gpu_ops++;
                Views.push_back''', '''Views.push_back''')
(B / 'SDLOGLDrawDevice.cpp').write_text(s, encoding='utf-8', newline='')

for name in ['LayerIntf.cpp', 'SDLOGLDrawDevice.cpp', 'tsuki_title_root_capture.h']:
    p = B / name
    print(name, p.stat().st_size, hashlib.sha256(p.read_bytes()).hexdigest())