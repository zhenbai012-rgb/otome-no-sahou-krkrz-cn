// The variant owns the dispatch closure, never the native Layer pointer.
#pragma once
#include "tsuki_title_gpu.h"
#include "tsuki_qlie_quad.h"
#include "LayerIntf.h"
#include "LayerBitmapIntf.h"

namespace TsukiTitleGpu {
class OwnedProjectedDestination final : public ProjectedDestination {
    tTJSVariant Owner;
    const tTVPBaseBitmap *Identity;
    const void *Pixels;
    int Width, Height, Pitch;
    bool Resolve(const ProjectedLeaf &leaf, uint64_t generation,
                 tTJSNI_BaseLayer *&layer, tTVPBaseBitmap *&bitmap) const {
        if (!generation || leaf.generation != generation || leaf.dest != Identity) return false;
        auto closure = Owner.AsObjectClosureNoAddRef();
        if (!closure.Object || closure.Object->IsValid(0, nullptr, nullptr, closure.ObjThis) != TJS_S_TRUE) return false;
        if (closure.ObjThis && closure.ObjThis != closure.Object &&
            closure.ObjThis->IsValid(0, nullptr, nullptr, closure.ObjThis) != TJS_S_TRUE) return false;
        layer = nullptr;
        if (TJS_FAILED(closure.Object->NativeInstanceSupport(TJS_NIS_GETINSTANCE,
            tTJSNC_Layer::ClassID, reinterpret_cast<iTJSNativeInstance **>(&layer))) || !layer) return false;
        bitmap = layer->GetMainImage();
        return bitmap && bitmap == Identity && Width == leaf.right-leaf.left && Height == leaf.bottom-leaf.top &&
            static_cast<int>(bitmap->GetWidth()) == Width && static_cast<int>(bitmap->GetHeight()) == Height &&
            bitmap->GetPitchBytes() == Pitch && bitmap->GetScanLine(0) == Pixels;
    }
public:
    OwnedProjectedDestination(const tTJSVariant &owner, tTVPBaseBitmap *bitmap)
        : Owner(owner), Identity(bitmap), Pixels(bitmap->GetScanLineForWrite(0)),
          Width(bitmap->GetWidth()), Height(bitmap->GetHeight()), Pitch(bitmap->GetPitchBytes()) {}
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
        TsukiQlieQuad(static_cast<uint8_t *>(bitmap->GetScanLineForWrite(0)), Pitch, Width, Height,
            static_cast<const uint8_t *>(source->GetScanLine(0)), source->GetPitchBytes(),
            source->GetWidth(), source->GetHeight(), leaf.sx, leaf.sy, leaf.sw, leaf.sh, leaf.local_quad);
        layer->Update();
        return true;
    }
};
}
