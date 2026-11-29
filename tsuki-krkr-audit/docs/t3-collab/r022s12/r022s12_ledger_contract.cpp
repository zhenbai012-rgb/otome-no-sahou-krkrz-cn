// R022-S12 shared root primitive ledger contract test.  It runs the common
// production descriptor/ledger only; it does not execute DrawCompleted.
#include "tsuki_title_root_capture.h"

#include <cstdio>
#include <memory>
#include <vector>

using namespace TsukiTitleGpu;

static RootPrimitive MakeCopy(const void *identity, std::shared_ptr<void> snap)
{
    RootPrimitive p;
    p.kind = RootCopy;
    p.source_identity = identity;
    p.source_snapshot = std::move(snap);
    p.target_buffer = reinterpret_cast<const void *>(0x1000);
    p.dest_x = 10; p.dest_y = 5; p.dest_w = 17; p.dest_h = 13;
    p.logical_x = 20; p.logical_y = 15; p.logical_w = 17; p.logical_h = 13;
    p.src_x = 3; p.src_y = 5; p.src_w = 17; p.src_h = 13;
    p.type = 2; p.opacity = 255; p.target_type = 2;
    return p;
}

int main()
{
    int failures = 0;
    RootCaptureLedger ledger;
    ledger.Begin(7);
    auto snap = std::make_shared<int>(42);
    std::shared_ptr<void> hold = snap;
    const void *source_identity = reinterpret_cast<const void *>(0x2000);

    RootPrimitive copy = MakeCopy(source_identity, hold);
    bool add_copy = ledger.Add(copy);
    RootPrimitive clear;
    clear.kind = RootClear;
    clear.target_buffer = reinterpret_cast<const void *>(0x1000);
    clear.dest_x = 28; clear.dest_y = 18; clear.dest_w = 9; clear.dest_h = 7;
    clear.logical_x = 38; clear.logical_y = 28; clear.logical_w = 9; clear.logical_h = 7;
    clear.fill_color = 0x12345678u;
    bool add_clear = ledger.Add(clear);
    RootPrimitive blt = MakeCopy(source_identity, hold);
    blt.kind = RootBlt;
    blt.dest_x = 40; blt.dest_y = 30; blt.dest_w = 11; blt.dest_h = 9;
    blt.logical_x = 50; blt.logical_y = 40; blt.logical_w = 11; blt.logical_h = 9;
    blt.src_x = 10; blt.src_y = 10; blt.src_w = 11; blt.src_h = 9;
    blt.type = 2; blt.opacity = 128;
    bool add_blt = ledger.Add(blt);

    const auto &items = ledger.Primitives();
    bool order = items.size() == 3 && items[0].kind == RootCopy &&
                 items[1].kind == RootClear && items[2].kind == RootBlt;
    bool coords = items.size() == 3 && items[0].dest_x == 10 && items[0].logical_x == 20 &&
                  items[0].src_x == 3 && items[1].dest_x == 28 && items[1].logical_x == 38;
    bool generation = items.size() == 3 && items[0].generation == 7 && items[2].generation == 7;
    long refs_before = snap.use_count();
    hold.reset();
    long refs_after = snap.use_count();
    bool snapshot_held = refs_before >= 3 && refs_after >= 2;

    RootPrimitive bad = MakeCopy(nullptr, nullptr);
    bool reject_bad = !ledger.Add(bad);
    bool incomplete = ledger.IsIncomplete();
    std::printf("ledger add=%d/%d/%d order=%d coords=%d gen=%d refs=%ld/%ld held=%d bad=%d incomplete=%d reason=%s count=%zu\n",
                (int)add_copy, (int)add_clear, (int)add_blt, (int)order, (int)coords,
                (int)generation, refs_before, refs_after, (int)snapshot_held,
                (int)reject_bad, (int)incomplete, ledger.IncompleteReason().c_str(), ledger.Count());

    ledger.Clear();
    bool cleared = ledger.Count() == 0 && !ledger.IsIncomplete();
    ledger.Begin(8);
    bool new_gen = ledger.GenerationNumber() == 8 && ledger.Count() == 0;
    RootCaptureLedger bounded;
    bounded.Begin(9);
    for (size_t i = 0; i < RootCaptureLedger::kMaxPrimitives; ++i)
    {
        RootPrimitive c;
        c.kind = RootClear;
        c.target_buffer = reinterpret_cast<const void *>(0x3000);
        c.dest_x = 0; c.dest_y = 0; c.dest_w = 1; c.dest_h = 1;
        c.logical_x = 0; c.logical_y = 0; c.logical_w = 1; c.logical_h = 1;
        if (!bounded.Add(c)) { cleared = false; break; }
    }
    RootPrimitive overflow;
    overflow.kind = RootClear;
    overflow.target_buffer = reinterpret_cast<const void *>(0x3000);
    overflow.dest_w = 1; overflow.dest_h = 1; overflow.logical_w = 1; overflow.logical_h = 1;
    bool limit = !bounded.Add(overflow) && bounded.IsIncomplete();
    std::printf("ledger clear=%d new_gen=%d bounded=%zu limit=%d refs_final=%ld\n",
                (int)cleared, (int)new_gen, bounded.Count(), (int)limit, snap.use_count());
    if (!limit) failures++;

    if (!add_copy || !add_clear || !add_blt || !order || !coords || !generation ||
        !snapshot_held || !reject_bad || !incomplete || !cleared || !new_gen)
        failures++;
    snap.reset();
    std::printf("ledger final_refs=%ld failures=%d\n", snap.use_count(), failures);
    return failures ? 1 : 0;
}