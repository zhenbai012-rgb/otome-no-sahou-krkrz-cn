#include "tsuki_title_root_capture.h"
#include <cstdio>
#include <cstring>

using namespace TsukiTitleGpu;

static RootPrimitive MakeCopy(const void *target, int lx, int ly, int w, int h)
{
    RootPrimitive p;
    p.kind = RootCopy;
    p.target_buffer = target;
    p.dest_x = 0; p.dest_y = 0; p.dest_w = w; p.dest_h = h;
    p.logical_x = lx; p.logical_y = ly; p.logical_w = w; p.logical_h = h;
    p.src_w = w; p.src_h = h;
    p.target_type = 1;
    return p;
}

int main()
{
    RootTargetSegmentTracker t;
    t.Begin(7);
    bool p1 = t.Push((const void *)0x1000, 1280, 720, 0, 0, 1280, 8,
                     0, 0, 1280, 8, 1);
    const RootTargetSegment *s1 = t.Current();
    uint64_t seq1 = s1 ? s1->sequence : 0;
    RootPrimitive a = MakeCopy((const void *)0x1000, 0, 0, 1280, 8);
    bool link1 = AttachTargetSegment(a, s1, a.target_buffer);
    t.Pop();

    bool p2 = t.Push((const void *)0x1000, 1280, 720, 0, 0, 1280, 8,
                     0, 8, 1280, 8, 1);
    const RootTargetSegment *s2 = t.Current();
    uint64_t seq2 = s2 ? s2->sequence : 0;
    RootTargetSegment s2copy = s2 ? *s2 : RootTargetSegment{};
    RootPrimitive b = MakeCopy((const void *)0x1000, 0, 8, 1280, 8);
    bool link2 = AttachTargetSegment(b, s2, b.target_buffer);
    t.Pop();

    bool p3 = t.Push((const void *)0x1000, 1280, 720, 10, 5, 100, 8,
                     100, 20, 100, 8, 1);
    const RootTargetSegment *s3 = t.Current();
    uint64_t seq3 = s3 ? s3->sequence : 0;
    RootPrimitive c = MakeCopy((const void *)0x1000, 100, 20, 100, 8);
    c.dest_x = 10; c.dest_y = 5;
    bool link3 = AttachTargetSegment(c, s3, c.target_buffer);
    bool shift2 = s2copy.logical_y == 8 && s2copy.clip_y == 0;
    bool shift3 = s3 && s3->logical_x == 100 && s3->logical_y == 20 &&
                  s3->clip_x == 10 && s3->clip_y == 5;
    t.Pop();

    bool wrong_target = !t.Push((const void *)0x2000, 0, 0, 0, 0, 4, 4, 0, 0, 4, 4, 1);
    RootPrimitive stale = MakeCopy((const void *)0x1000, 0, 0, 1280, 8);
    bool stale_rejected = !AttachTargetSegment(stale, &s2copy, stale.target_buffer);
    bool size_mismatch = !t.Push((const void *)0x1000, 10, 10, 0, 0, 8, 8, 0, 0, 4, 8, 1);
    bool out_of_bounds = !t.Push((const void *)0x1000, 10, 10, 0, 3, 8, 8, 0, 0, 8, 8, 1);
    bool wrong_type = !t.Push((const void *)0x1000, 1280, 720, 0, 0, 4, 4, 0, 0, 4, 4, 2);
    t.Begin(0);
    bool no_gen = !t.Push((const void *)0x1000, 1280, 720, 0, 0, 4, 4, 0, 0, 4, 4, 1);
    t.Begin(8);
    bool new_gen = t.Push((const void *)0x1000, 1280, 720, 0, 0, 4, 4, 0, 0, 4, 4, 1);
    uint64_t seq_new = t.Current() ? t.Current()->sequence : 0;

    bool ok = p1 && p2 && p3 && link1 && link2 && link3 && shift2 && shift3 &&
              seq1 == 1 && seq2 == 2 && seq3 == 3 && a.has_target_segment &&
              b.has_target_segment && c.has_target_segment &&
              a.target_segment == 1 && b.target_segment == 2 &&
              b.target_clip_y == 0 && b.logical_y == 8 &&
              a.logical_y == 0 && stale_rejected && wrong_target && size_mismatch &&
              out_of_bounds && wrong_type && no_gen && new_gen && seq_new == 1;
    std::printf("segments=%d/%d/%d link=%d/%d/%d shift2=%d shift3=%d stale=%d "
                "reject(target=%d,size=%d,bounds=%d,type=%d,gen0=%d) new=%d seq_new=%llu\n",
                (int)seq1, (int)seq2, (int)seq3, (int)link1, (int)link2, (int)link3,
                (int)shift2, (int)shift3, (int)stale_rejected, (int)wrong_target,
                (int)size_mismatch, (int)out_of_bounds, (int)wrong_type, (int)no_gen,
                (int)new_gen, (unsigned long long)seq_new);
    return ok ? 0 : 3;
}