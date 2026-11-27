// R022-S13 shared root Copy/Fill ledger contract test.  It runs the common
// production descriptor/ledger only; it does not execute CopySelfForRect.
#include "tsuki_title_root_capture.h"
#include "tsuki_title_root_self.h"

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
    bool fill_color = items.size() == 3 && items[1].fill_color == 0x12345678u;
    long refs_before = snap.use_count();
    hold.reset();
    long refs_after = snap.use_count();
    bool snapshot_held = refs_before >= 3 && refs_after >= 2;

    RootPrimitive bad = MakeCopy(nullptr, nullptr);
    bool reject_bad = !ledger.Add(bad);
    bool incomplete = ledger.IsIncomplete();
    std::printf("ledger add=%d/%d/%d order=%d coords=%d gen=%d color=%d refs=%ld/%ld held=%d bad=%d incomplete=%d reason=%s count=%zu\n",
                (int)add_copy, (int)add_clear, (int)add_blt, (int)order, (int)coords,
                (int)generation, (int)fill_color, refs_before, refs_after, (int)snapshot_held,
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

    RootSelfInput ci;
    ci.has_main = true; ci.image_left = 3; ci.image_top = 5;
    ci.dest_x = 10; ci.dest_y = 5; ci.dest_w = 120; ci.dest_h = 80;
    ci.logical_x = 20; ci.logical_y = 15; ci.logical_w = 17; ci.logical_h = 13;
    ci.source_w = 60; ci.source_h = 40;
    RootSelfRecord cr = ClassifyRootSelf(ci);
    bool copy_choice = cr.kind == RootSelfKind::Copy && cr.src_x == 17 && cr.src_y == 10 &&
        cr.dest_x == 10 && cr.dest_y == 5 && cr.src_w == 17 && cr.src_h == 13;

    RootSelfInput fi;
    fi.display_type = 2; fi.dest_w = 120; fi.dest_h = 80;
    fi.dest_x = 40; fi.dest_y = 30; fi.logical_x = 50; fi.logical_y = 40;
    fi.logical_w = 9; fi.logical_h = 7;
    fi.transparent_color = 0x12345678u; fi.neutral_color = 0xAABBCCDDu;
    RootSelfRecord fr = ClassifyRootSelf(fi);
    bool fill_choice = fr.kind == RootSelfKind::Fill && fr.fill_color == 0x12345678u;
    fi.display_type = 1;
    RootSelfRecord fo = ClassifyRootSelf(fi);
    bool opaque_choice = fo.kind == RootSelfKind::Fill && fo.fill_color == 0xAABBCCDDu;

    RootSelfInput ti;
    ti.in_transition = true; ti.has_transition_handler = true; ti.has_main = true;
    ti.dest_w = 120; ti.dest_h = 80; ti.logical_w = 9; ti.logical_h = 7;
    RootSelfRecord tr = ClassifyRootSelf(ti);
    bool transition_choice = tr.kind == RootSelfKind::Transition;

    RootSelfInput ui = ci;
    ui.source_w = 10;
    RootSelfRecord ur = ClassifyRootSelf(ui);
    bool unsupported_choice = ur.kind == RootSelfKind::Unsupported;
    std::printf("classify copy=%d src=%d,%d fill=%d/%08x opaque=%d/%08x transition=%d unsupported=%d\n",
                (int)copy_choice, cr.src_x, cr.src_y, (int)fill_choice, fr.fill_color,
                (int)opaque_choice, fo.fill_color, (int)transition_choice, (int)unsupported_choice);
    if (!copy_choice || !fill_choice || !opaque_choice || !transition_choice || !unsupported_choice)
        failures++;

    if (!add_copy || !add_clear || !add_blt || !order || !coords || !generation || !fill_color ||
        !snapshot_held || !reject_bad || !incomplete || !cleared || !new_gen)
        failures++;
    snap.reset();
    std::printf("ledger final_refs=%ld failures=%d\n", snap.use_count(), failures);
    return failures ? 1 : 0;
}