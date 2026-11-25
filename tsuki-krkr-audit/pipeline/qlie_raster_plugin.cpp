#include "tp_stub.h"
#include "../android/native/qlie_quad.h"
class QlieQuadMethod:public tTJSDispatch {
 public:tjs_error TJS_INTF_METHOD FuncCall(tjs_uint32,const tjs_char* name,tjs_uint32*,tTJSVariant*,tjs_int n,tTJSVariant** p,iTJSDispatch2*)override {
    if(name)return TJS_E_MEMBERNOTFOUND;if(n<20)return TJS_E_BADPARAMCOUNT;
    double xy[8];for(int i=0;i<8;i++)xy[i]=static_cast<tjs_real>(*p[12+i]);
    TsukiQlieQuad(reinterpret_cast<uint8_t*>(static_cast<intptr_t>(static_cast<tjs_int64>(*p[0]))),*p[1],*p[2],*p[3],
        reinterpret_cast<const uint8_t*>(static_cast<intptr_t>(static_cast<tjs_int64>(*p[4]))),*p[5],*p[6],*p[7],
        static_cast<tjs_real>(*p[8]),static_cast<tjs_real>(*p[9]),static_cast<tjs_real>(*p[10]),static_cast<tjs_real>(*p[11]),xy);
    return TJS_S_OK;
 }
};
extern "C" __declspec(dllexport) HRESULT __stdcall V2Link(iTVPFunctionExporter* exporter) {
    TVPInitImportStub(exporter);auto g=TVPGetScriptDispatch();tTJSVariant layer;
    g->PropGet(0,TJS_W("Layer"),nullptr,&layer,g);auto cls=layer.AsObjectNoAddRef();
    auto method=new QlieQuadMethod();tTJSVariant v(method);method->Release();
    cls->PropSet(TJS_MEMBERENSURE,TJS_W("qlieQuad"),nullptr,&v,cls);g->Release();return S_OK;
}
extern "C" __declspec(dllexport) HRESULT __stdcall V2Unlink(){return E_FAIL;}
