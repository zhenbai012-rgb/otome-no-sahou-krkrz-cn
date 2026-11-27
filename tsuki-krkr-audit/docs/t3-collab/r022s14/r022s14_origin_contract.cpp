// R022-S14 shared root-self observation-coordinate contract.
// It executes the production scope/classifier only; no DrawCompleted or bitmap
// core is run.
#include "tsuki_title_root_self.h"

#include <cstdio>

using namespace TsukiTitleGpu;

int main()
{
    int failures = 0;
    int owner = 0, other_owner = 0, target = 0, other_target = 0;
    int dx = -1, dy = -1;

    bool no_scope = !CurrentRootSelfOffset(&owner, &target, dx, dy);

    RootSelfInput fill;
    fill.display_type = 2; fill.dest_w = 80; fill.dest_h = 60;
    fill.dest_x = 2; fill.dest_y = 3;
    fill.logical_x = 2; fill.logical_y = 3; fill.logical_w = 9; fill.logical_h = 7;
    fill.transparent_color = 0x12345678u;
    fill.neutral_color = 0xAABBCCDDu;
    fill.logical_delta_x = 10; fill.logical_delta_y = 20;
    RootSelfRecord fill_rec = ClassifyRootSelf(fill);
    bool fill_map = fill_rec.kind == RootSelfKind::Fill &&
                    fill_rec.logical_x == 12 && fill_rec.logical_y == 23 &&
                    fill_rec.dest_x == 2 && fill_rec.dest_y == 3 &&
                    fill_rec.fill_color == 0x12345678u;

    RootSelfInput copy;
    copy.has_main = true; copy.image_left = 3; copy.image_top = 5;
    copy.dest_x = 2; copy.dest_y = 3; copy.dest_w = 80; copy.dest_h = 60;
    copy.logical_x = 20; copy.logical_y = 15; copy.logical_w = 17; copy.logical_h = 13;
    copy.source_w = 60; copy.source_h = 40;
    copy.logical_delta_x = 10; copy.logical_delta_y = 20;
    RootSelfRecord copy_rec = ClassifyRootSelf(copy);
    bool copy_map = copy_rec.kind == RootSelfKind::Copy &&
                    copy_rec.src_x == 17 && copy_rec.src_y == 10 &&
                    copy_rec.logical_x == 30 && copy_rec.logical_y == 35 &&
                    copy_rec.dest_x == 2 && copy_rec.dest_y == 3;

    bool scope_map = false, mismatch = false, nested_inner = false, nested_restore = false;
    bool disabled_clean = false, exception_clean = false;
    {
        RootSelfObservationScope outer(true, &owner, &target, 10, 20);
        scope_map = CurrentRootSelfOffset(&owner, &target, dx, dy) && dx == 10 && dy == 20;
        mismatch = !CurrentRootSelfOffset(&other_owner, &target, dx, dy) &&
                   !CurrentRootSelfOffset(&owner, &other_target, dx, dy);
        {
            RootSelfObservationScope inner(true, &owner, &target, 5, 7);
            nested_inner = CurrentRootSelfOffset(&owner, &target, dx, dy) && dx == 5 && dy == 7;
        }
        nested_restore = CurrentRootSelfOffset(&owner, &target, dx, dy) && dx == 10 && dy == 20;
    }
    bool scope_cleared = !CurrentRootSelfOffset(&owner, &target, dx, dy);
    {
        RootSelfObservationScope disabled(false, &owner, &target, 99, 99);
        disabled_clean = !CurrentRootSelfOffset(&owner, &target, dx, dy);
    }
    try
    {
        RootSelfObservationScope throwing(true, &owner, &target, 7, 9);
        throw 1;
    }
    catch (...)
    {
        exception_clean = !CurrentRootSelfOffset(&owner, &target, dx, dy);
    }
    bool capture_off_no_action = disabled_clean;

    RootSelfInput split_a = fill;
    split_a.logical_x = 2; split_a.logical_y = 3; split_a.logical_w = 4; split_a.logical_h = 7;
    split_a.logical_delta_x = 10; split_a.logical_delta_y = 20;
    RootSelfRecord a = ClassifyRootSelf(split_a);
    RootSelfInput split_b = split_a;
    split_b.logical_x = 8; split_b.logical_w = 3;
    RootSelfRecord b = ClassifyRootSelf(split_b);
    bool split_map = a.logical_x == 12 && b.logical_x == 18 &&
                     a.logical_y == 23 && b.logical_y == 23;

    std::printf("origin no_scope=%d scope=%d mismatch=%d nested=%d/%d clear=%d disabled=%d exception=%d "
                "fill=%d logical=%d,%d buffer=%d,%d copy=%d src=%d,%d logical=%d,%d split=%d/%d,%d failure=%d\n",
                (int)no_scope, (int)scope_map, (int)mismatch, (int)nested_inner,
                (int)nested_restore, (int)scope_cleared, (int)disabled_clean,
                (int)exception_clean, (int)fill_map, fill_rec.logical_x, fill_rec.logical_y,
                fill_rec.dest_x, fill_rec.dest_y, (int)copy_map, copy_rec.src_x, copy_rec.src_y,
                copy_rec.logical_x, copy_rec.logical_y, (int)split_map, a.logical_x, b.logical_x,
                failures);
    if (!no_scope || !scope_map || !mismatch || !nested_inner || !nested_restore ||
        !scope_cleared || !disabled_clean || !exception_clean || !fill_map || !copy_map ||
        !split_map || !capture_off_no_action)
        failures++;
    std::printf("origin final failures=%d\n", failures);
    return failures ? 1 : 0;
}