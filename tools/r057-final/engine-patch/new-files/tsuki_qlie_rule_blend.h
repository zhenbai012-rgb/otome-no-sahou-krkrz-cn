// Source-driven QLIE rule mask: offset=p*(power+1), scale=-power.
// p is 0..255; the mask's red channel is 0..255. No rounded vague parameter.
#pragma once
#include <cstdint>
#include <algorithm>
static inline unsigned TsukiQlieRuleAlpha(uint64_t elapsed, uint64_t duration,
                                        unsigned rule, unsigned power) {
    if (!duration || elapsed >= duration) return 255;
    const int64_t numerator = static_cast<int64_t>(elapsed * 255 * (power + 1))
                           - static_cast<int64_t>(rule * power * duration);
    return static_cast<unsigned>(std::max<int64_t>(0, std::min<int64_t>(255, numerator / static_cast<int64_t>(duration))));
}
static inline uint32_t TsukiQlieRulePixel(uint32_t before, uint32_t after, unsigned alpha) {
    if (!alpha) return before | 0xff000000u;
    if (alpha >= 255) return after | 0xff000000u;
    uint32_t result = 0xff000000u;
    for (unsigned shift : {0u, 8u, 16u}) {
        const unsigned a=(before>>shift)&255u, b=(after>>shift)&255u;
        result |= ((a*(255-alpha)+b*alpha)/255u) << shift;
    }
    return result;
}
