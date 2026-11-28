#include "tsuki_title_root_capture.h"
#include <cstdio>

using namespace TsukiTitleGpu;

static RootPrimitive FillAt(const void *target, int dx, int dy, int lx, int ly, int w, int h)
{
    RootPrimitive p;
    p.kind = RootClear;
    p.target_buffer = target;
    p.dest_x = dx; p.dest_y = dy; p.dest_w = w; p.dest_h = h;
    p.logical_x = lx; p.logical_y = ly; p.logical_w = w; p.logical_h = h;
    p.target_type = 1;
    p.fill_color = 0x11223344u;
    return p;
}

int main()
{
    const void *target = (const void *)0x2300;
    RootTargetSegmentTracker tracker;
    RootSegmentRegistry registry;
    tracker.Begin(7);
    registry.Begin(7);

    auto add_seg = [&](int clipx, int clipy, int lx, int ly, int w, RootCaptureLedger &ledger,
                       uint64_t &seq) {
        bool push = tracker.Push(target, 120, 80, clipx, clipy, w, 8, lx, ly, w, 8, 1);
        RootTargetSegment s = *tracker.Current();
        bool reg = registry.Register(s);
        RootPrimitive p = FillAt(target, clipx, clipy, lx, ly, w, 8);
        bool att = AttachTargetSegment(p, &s, target, 7);
        bool add = ledger.Add(p);
        tracker.Pop();
        bool close = registry.Close(s.sequence);
        seq = s.sequence;
        return push && reg && att && add && close;
    };

    RootCaptureLedger ledger; ledger.Begin(7);
    uint64_t q1 = 0, q2 = 0, q3 = 0;
    bool ok1 = add_seg(0, 0, 0, 0, 120, ledger, q1);
    bool ok2 = add_seg(0, 0, 0, 8, 120, ledger, q2);
    bool ok3 = add_seg(10, 2, 10, 30, 100, ledger, q3);

    RootSegmentPlan plan;
    std::string err;
    bool plan_ok = plan.Build(registry, ledger, 7, 120, 80, &err);
    bool spans = plan_ok && plan.Count() == 3 &&
                 plan.At(0)->begin == 0 && plan.At(1)->begin == 1 && plan.At(2)->begin == 2 &&
                 plan.At(0)->count == 1 && plan.At(1)->count == 1 && plan.At(2)->count == 1 &&
                 plan.At(0)->segment.logical_y == 0 && plan.At(1)->segment.logical_y == 8 &&
                 plan.At(2)->segment.clip_x == 10 && plan.At(2)->segment.logical_y == 30;

    auto rejects = [&](const RootSegmentRegistry &r, const RootCaptureLedger &l,
                       uint64_t gen, int w, int h) {
        RootSegmentPlan p;
        std::string e;
        bool ok = p.Build(r, l, gen, w, h, &e);
        return !ok && p.Count() == 0;
    };
    bool wrong_gen = rejects(registry, ledger, 6, 120, 80);
    RootCaptureLedger old; old.Begin(6);
    bool old_ledger = rejects(registry, old, 7, 120, 80);
    RootCaptureLedger incomplete; incomplete.Begin(7); incomplete.MarkIncomplete("test");
    bool incomplete_rej = rejects(registry, incomplete, 7, 120, 80);

    RootCaptureLedger bad_desc; bad_desc.Begin(7);
    {
        RootPrimitive p = FillAt(target, 0, 0, 0, 0, 120, 8);
        RootTargetSegment s = *registry.At(0);
        AttachTargetSegment(p, &s, target, 7);
        p.target_logical_x = 1;
        bad_desc.Add(p);
    }
    bool bad_descriptor = rejects(registry, bad_desc, 7, 120, 80);

    RootCaptureLedger unknown_seq; unknown_seq.Begin(7);
    {
        RootPrimitive p = FillAt(target, 0, 0, 0, 0, 120, 8);
        RootTargetSegment s = *registry.At(0);
        AttachTargetSegment(p, &s, target, 7);
        p.target_segment = 99;
        unknown_seq.Add(p);
    }
    bool unknown = rejects(registry, unknown_seq, 7, 120, 80);

    RootCaptureLedger reentry; reentry.Begin(7);
    {
        RootTargetSegment s1 = *registry.At(0), s2 = *registry.At(1);
        RootPrimitive a = FillAt(target, 0, 0, 0, 0, 120, 8);
        RootPrimitive b = FillAt(target, 0, 0, 0, 8, 120, 8);
        RootPrimitive c = FillAt(target, 0, 0, 0, 0, 120, 8);
        AttachTargetSegment(a, &s1, target, 7); reentry.Add(a);
        AttachTargetSegment(b, &s2, target, 7); reentry.Add(b);
        AttachTargetSegment(c, &s1, target, 7); reentry.Add(c);
    }
    bool reentry_rej = rejects(registry, reentry, 7, 120, 80);

    RootCaptureLedger out_order; out_order.Begin(7);
    {
        RootTargetSegment s2 = *registry.At(1), s1 = *registry.At(0);
        RootPrimitive b = FillAt(target, 0, 0, 0, 8, 120, 8);
        RootPrimitive a = FillAt(target, 0, 0, 0, 0, 120, 8);
        AttachTargetSegment(b, &s2, target, 7); out_order.Add(b);
        AttachTargetSegment(a, &s1, target, 7); out_order.Add(a);
    }
    bool order_rej = rejects(registry, out_order, 7, 120, 80);

    RootSegmentRegistry unclosed; unclosed.Begin(7);
    unclosed.Register(*registry.At(0));
    RootCaptureLedger one; one.Begin(7);
    RootPrimitive one_p = FillAt(target, 0, 0, 0, 0, 120, 8);
    AttachTargetSegment(one_p, registry.At(0), target, 7); one.Add(one_p);
    bool unclosed_rej = rejects(unclosed, one, 7, 120, 80);

    RootCaptureLedger missing; missing.Begin(7);
    {
        RootTargetSegment s1 = *registry.At(0), s2 = *registry.At(1);
        RootPrimitive a = FillAt(target, 0, 0, 0, 0, 120, 8);
        RootPrimitive b = FillAt(target, 0, 0, 0, 8, 120, 8);
        AttachTargetSegment(a, &s1, target, 7); missing.Add(a);
        AttachTargetSegment(b, &s2, target, 7); missing.Add(b);
    }
    bool missing_rej = rejects(registry, missing, 7, 120, 80);

    RootSegmentRegistry capacity; capacity.Begin(9);
    int accepted = 0;
    for (int i = 0; i < 20; ++i)
    {
        RootTargetSegment s;
        s.target = target; s.generation = 9; s.sequence = i + 1;
        s.target_w = 120; s.target_h = 80;
        s.clip_x = 0; s.clip_y = 0; s.clip_w = 4; s.clip_h = 4;
        s.logical_x = 0; s.logical_y = 0; s.logical_w = 4; s.logical_h = 4;
        s.target_type = 1;
        if (capacity.Register(s)) ++accepted;
    }
    bool cap = accepted == RootSegmentRegistry::kMaxSegments && capacity.CountSegments() == accepted;
    capacity.Clear();
    bool cleared = capacity.CountSegments() == 0 && capacity.GenerationNumber() == 0;
    bool close_unknown = !registry.Close(999);
    bool begin_zero = !([] { RootSegmentRegistry r; r.Begin(0); RootTargetSegment s; s.target = (void *)1; s.generation = 0; s.sequence = 1; s.target_w = 4; s.target_h = 4; s.clip_w = 4; s.clip_h = 4; s.logical_w = 4; s.logical_h = 4; s.target_type = 1; return r.Register(s); })();

    bool ok = ok1 && ok2 && ok3 && plan_ok && spans && wrong_gen && old_ledger &&
              incomplete_rej && bad_descriptor && unknown && reentry_rej && order_rej &&
              unclosed_rej && missing_rej && cap && cleared && close_unknown && begin_zero;
    std::printf("register=%d/%d/%d seq=%llu/%llu/%llu plan=%d spans=%d count=%d "
                "reject(gen=%d,old=%d,incomplete=%d,desc=%d,seq=%d,reentry=%d,order=%d,unclosed=%d,missing=%d) "
                "cap=%d cleared=%d close_unknown=%d begin0=%d err=%s\n",
                (int)ok1, (int)ok2, (int)ok3,
                (unsigned long long)q1, (unsigned long long)q2, (unsigned long long)q3,
                (int)plan_ok, (int)spans, plan.Count(), (int)wrong_gen, (int)old_ledger,
                (int)incomplete_rej, (int)bad_descriptor, (int)unknown, (int)reentry_rej,
                (int)order_rej, (int)unclosed_rej, (int)missing_rej, (int)cap,
                (int)cleared, (int)close_unknown, (int)begin_zero, err.c_str());
    return ok ? 0 : 3;
}