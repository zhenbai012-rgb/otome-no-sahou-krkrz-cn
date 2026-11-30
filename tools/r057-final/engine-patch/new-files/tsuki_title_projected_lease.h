// R044 projected-destination lease decision, free of TJS/engine types.
//
// The TJS-bound adapter (tsuki_title_projected_destination.h) captures the
// destination bitmap identity once, then every reuse re-checks: live
// generation, same leaf destination, same layout and same storage.  Keeping
// those predicates here lets the host check exercise exactly the production
// decisions instead of a copy of them.  Object liveness (TJS IsValid and
// NativeInstanceSupport) cannot be expressed without the VM and stays in the
// adapter.
#pragma once
#include <cstdint>

namespace TsukiTitleGpu
{
class ProjectedLeaseCore
{
public:
    const void *Identity = nullptr;  // destination bitmap captured at registration
    const void *Pixels = nullptr;    // first writable scan line of that bitmap
    int Width = 0, Height = 0, Pitch = 0;

    // A released or invalidated destination has no identity: nothing may be
    // written through it any more.
    bool HasIdentity() const { return Identity != nullptr; }

    // Wrong generation / wrong destination: the requested generation must be
    // live and identical to the leaf's, and the leaf must still name this
    // exact destination bitmap.
    bool OfferMatches(const void *leaf_dest, uint64_t leaf_generation,
                      uint64_t requested_generation) const
    {
        return HasIdentity() && requested_generation != 0 &&
            leaf_generation == requested_generation && leaf_dest == Identity;
    }

    // Resized node: the layout bound at registration must still hold.
    bool LayoutMatches(int dest_w, int dest_h) const
    {
        return HasIdentity() && dest_w == Width && dest_h == Height;
    }

    // Rebound storage: identical pixels, pitch and extents are required, so an
    // old write can never land in a new buffer that merely reuses the object.
    bool StorageMatches(const void *pixels, int width, int height, int pitch) const
    {
        return HasIdentity() && pixels != nullptr && pixels == Pixels &&
            width == Width && height == Height && pitch == Pitch;
    }

    // Full accept decision used by the adapter before any pixel write.
    bool Accept(const void *leaf_dest, uint64_t leaf_generation,
                uint64_t requested_generation,
                const void *pixels, int width, int height, int pitch) const
    {
        return OfferMatches(leaf_dest, leaf_generation, requested_generation) &&
            StorageMatches(pixels, width, height, pitch);
    }
};
} // namespace TsukiTitleGpu
