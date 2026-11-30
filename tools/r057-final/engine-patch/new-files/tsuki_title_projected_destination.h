// The variant owns the dispatch closure, never the native Layer pointer.
#pragma once
#include "tsuki_title_gpu.h"
#include "tsuki_title_projected_lease.h"
#include "tsuki_qlie_quad.h"
#include "LayerIntf.h"
#include "LayerBitmapIntf.h"

namespace TsukiTitleGpu {
class OwnedProjectedDestination final : public ProjectedDestination {
    tTJSVariant Owner;
    ProjectedLeaseCore Lease;
    bool Resolve(const ProjectedLeaf &leaf, uint64_t generation,
                 tTJSNI_BaseLayer *&layer, tTVPBaseBitmap *&bitmap) const {
        if (!Lease.OfferMatches(leaf.dest, leaf.generation, generation)) return false;
        auto closure = Owner.AsObjectClosureNoAddRef();
        if (!closure.Object || closure.Object->IsValid(0, nullptr, nullptr, closure.ObjThis) != TJS_S_TRUE) return false;
        if (closure.ObjThis && closure.ObjThis != closure.Object &&
            closure.ObjThis->IsValid(0, nullptr, nullptr, closure.ObjThis) != TJS_S_TRUE) return false;
        layer = nullptr;
        if (TJS_FAILED(closure.Object->NativeInstanceSupport(TJS_NIS_GETINSTANCE,
            tTJSNC_Layer::ClassID, reinterpret_cast<iTJSNativeInstance **>(&layer))) || !layer) return false;
        bitmap = layer->GetMainImage();
        return bitmap != nullptr && bitmap == Lease.Identity &&
            Lease.LayoutMatches(leaf.right - leaf.left, leaf.bottom - leaf.top) &&
            Lease.StorageMatches(bitmap->GetScanLine(0),
                static_cast<int>(bitmap->GetWidth()),
                static_cast<int>(bitmap->GetHeight()),
                static_cast<int>(bitmap->GetPitchBytes()));
    }
public:
    OwnedProjectedDestination(const tTJSVariant &owner, tTVPBaseBitmap *bitmap)
        : Owner(owner) {
        Lease.Identity = bitmap;
        Lease.Pixels = bitmap->GetScanLineForWrite(0);
        Lease.Width = static_cast<int>(bitmap->GetWidth());
        Lease.Height = static_cast<int>(bitmap->GetHeight());
        Lease.Pitch = static_cast<int>(bitmap->GetPitchBytes());
    }
    bool Valid(const ProjectedLeaf &leaf, uint64_t generation) const override {
        tTJSNI_BaseLayer *layer = nullptr; tTVPBaseBitmap *bitmap = nullptr;
        return Resolve(leaf, generation, layer, bitmap);
    }
    bool Materialize(const ProjectedLeaf &leaf, const tTVPBaseBitmap *source, uint64_t generation) override {
        tTJSNI_BaseLayer *layer = nullptr; tTVPBaseBitmap *bitmap = nullptr;
        if (!source || !Resolve(leaf, generation, layer, bitmap)) return false;
        if (leaf.sx < 0 || leaf.sy < 0 || leaf.sw <= 0 || leaf.sh <= 0 ||
            leaf.sx+leaf.sw > static_cast<int>(source->GetWidth()) ||
            leaf.sy+leaf.sh > static_cast<int>(source->GetHeight())) return false;
        TsukiQlieQuad(static_cast<uint8_t *>(bitmap->GetScanLineForWrite(0)), Lease.Pitch,
            Lease.Width, Lease.Height,
            static_cast<const uint8_t *>(source->GetScanLine(0)), source->GetPitchBytes(),
            static_cast<int>(source->GetWidth()), static_cast<int>(source->GetHeight()),
            leaf.sx, leaf.sy, leaf.sw, leaf.sh, leaf.local_quad);
        // Deliberately no layer->Update(): materialization runs either inside
        // the completion that is already forcing a redraw or inside the very
        // composite that read this node, so the pixels are consumed there.
        // Forcing an update from here could re-enter the draw/completion path
        // in the middle of a frame.
        return true;
    }
};
}
