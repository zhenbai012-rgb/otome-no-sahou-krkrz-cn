#include "tsuki_title_root_capture.h"
#include <cstdio>

using namespace TsukiTitleGpu;

static RootPrimitive Fill(const void *t, int y, int w, int h)
{
    RootPrimitive p; p.kind = RootClear; p.target_buffer = t;
    p.dest_x = 0; p.dest_y = y; p.dest_w = w; p.dest_h = h;
    p.logical_x = 0; p.logical_y = y; p.logical_w = w; p.logical_h = h;
    p.target_type = 1; p.fill_color = 0x11223344u; return p;
}

int main()
{
    const void *t = (const void *)0x2700;
    const int W = 120, H = 80;
    RootTargetSegmentTracker tr; RootSegmentRegistry rg; RootCaptureLedger l;
    tr.Begin(7); rg.Begin(7); l.Begin(7);
    bool ok = true;
    for (int y = 0; y < H; y += 8)
    {
        if (!tr.Push(t, W, H, 0, y, W, 8, 0, y, W, 8, 1)) { ok = false; break; }
        RootTargetSegment s = *tr.Current();
        if (!rg.Register(s)) { ok = false; break; }
        RootPrimitive p = Fill(t, y, W, 8);
        if (!AttachTargetSegment(p, &s, t, 7)) { ok = false; break; }
        if (!l.Add(p)) { ok = false; break; }
        if (!rg.Close(s.sequence)) { ok = false; break; }
        tr.Pop();
    }
    RootFrameClosure c; std::string e;
    bool full = c.Build(rg, l, 7, W, H, &e);

    bool gap = false;
    {
        RootSegmentRegistry g; g.Begin(7);
        for (int i = 0; i < rg.CountSegments(); ++i) if (i != 5) g.Register(*rg.At(i));
        for (int i = 0; i < g.CountSegments(); ++i) g.Close(g.At(i)->sequence);
        RootFrameClosure x; std::string z; gap = x.Build(g, l, 7, W, H, &z);
    }
    bool noinit = false;
    {
        RootSegmentRegistry g; g.Begin(7); RootCaptureLedger q; q.Begin(7);
        g.Register(*rg.At(0)); g.Close(1);
        RootPrimitive b = Fill(t, 0, W, 8); b.kind = RootBlt;
        b.source_identity = (void *)0x1;
        b.source_snapshot = std::shared_ptr<void>((void *)0x1, [](void *) {});
        b.src_w = W; b.src_h = 8; b.src_x = 0; b.src_y = 0;
        auto s = *rg.At(0); AttachTargetSegment(b, &s, t, 7); q.Add(b);
        RootFrameClosure x; std::string z; noinit = x.Build(g, q, 7, W, H, &z);
    }
    bool partial = false;
    {
        RootSegmentRegistry g; g.Begin(7);
        for (int i = 0; i < rg.CountSegments() - 1; ++i) g.Register(*rg.At(i));
        for (int i = 0; i < g.CountSegments(); ++i) g.Close(g.At(i)->sequence);
        RootFrameClosure x; std::string z; partial = x.Build(g, l, 7, W, H, &z);
    }
    bool all = ok && full && !gap && !noinit && !partial;
    std::printf("closure=%d gap=%d noinit=%d partial=%d err=%s\n",
                (int)full, (int)gap, (int)noinit, (int)partial, e.c_str());
    return all ? 0 : 3;
}