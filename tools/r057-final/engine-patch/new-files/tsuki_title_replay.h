// R022-S07: minimal ordered submit ledger shared by the SDL device replay and
// the small WGL sequence test.  It carries only actual submission fields; no
// blend table is duplicated here.
#pragma once

#include <cstdint>
#include <vector>

namespace TsukiTitleGpu
{
struct OrderedSubmit
{
    int index = 0;
    int dest_x = 0, dest_y = 0, dest_w = 0, dest_h = 0;
    int clip_x = 0, clip_y = 0, clip_w = 0, clip_h = 0;
    int type = 0, opacity = 255, target_type = 0;
    bool gpu_supported = false;
};

template <class Fn>
inline bool DispatchOrdered(const std::vector<OrderedSubmit> &items, Fn fn)
{
    for (size_t i = 0; i < items.size(); ++i)
    {
        const OrderedSubmit &s = items[i];
        if (s.dest_w <= 0 || s.dest_h <= 0 || s.clip_w <= 0 || s.clip_h <= 0)
            return false;
        if (!fn(s)) return false;
    }
    return true;
}
} // namespace TsukiTitleGpu
