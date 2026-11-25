// Test-only hidden Windows helper. APK uses native Storages APIs.
#include <windows.h>
#include <shellapi.h>
#include <string>
#include <cwctype>
#include <cstdio>
static bool allowed(const std::wstring &p){auto s=p;for(auto &c:s)c=std::towlower(c);return s.find(L"d:\\dev\\tsukiandroid\\save-operation-contract\\")==0 && s.find(L"..") == std::wstring::npos;}
int WINAPI wWinMain(HINSTANCE,HINSTANCE,LPWSTR,int){
 int count=0;auto args=CommandLineToArgvW(GetCommandLineW(),&count);if(!args || count!=5)return 2;
 std::wstring operation=args[1],from=args[2],to=args[3],result=args[4];LocalFree(args);
 if(!allowed(from) || (!to.empty() && !allowed(to)) || !allowed(result))return 3;
 bool ok=operation==L"copy"?!!CopyFileW(from.c_str(),to.c_str(),FALSE):operation==L"delete"?!!DeleteFileW(from.c_str()):false;
 // Publish only a closed, complete result; existence is the TJS reader's signal.
 auto pending=result+L".pending";FILE *output=_wfopen(pending.c_str(),L"wb");if(!output)return 4;fputc(ok?'1':'0',output);fclose(output);
 // The old Windows script loader must not evaluate this one-byte IPC file.
 // Publish a typed outcome marker only after the native operation finishes.
 auto marker=result+(ok?L".ok":L".failed");
 if(!MoveFileExW(pending.c_str(),marker.c_str(),MOVEFILE_REPLACE_EXISTING|MOVEFILE_WRITE_THROUGH))return 5;
 return ok?0:1;
}
