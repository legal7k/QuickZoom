#include <windows.h>
#include <bit>
#include <cstddef>
#include "vise.h"
static vise_handle_t handle{};
static void send(int state){
    auto mod=GetModuleHandleW(L"x3GPS.dll");
    if (!mod) return;
    auto pulse=GetProcAddress(mod,"QuickZoomPulse");
    if (pulse) std::bit_cast<void(*)(int)>(pulse)(state);
}
static void VISE_CALL onZoom(void*,vise_str_view_t,vise_str_view_t msg){
    if(msg.data && msg.len && (msg.data[0]=='0'||msg.data[0]=='1'))send(msg.data[0]=='1');
}
VISE_PLUGIN_ENTRY(const vise_host_api_v1* host,vise_plugin_info_v1* info){
    if(!host||!info||host->abi_major!=1||host->abi_minor<3||
       host->size<offsetof(vise_host_api_v1,unsubscribe_event)+sizeof(host->unsubscribe_event)||
       !host->subscribe_event)return VISE_ERR_ABI_MISMATCH;
    *info={sizeof(*info),1,3,{"QuickZoom",9},{"0.2.0",5},{"QuickZoom",9}};
    constexpr char name[]="x3gps.quickzoom";
    return host->subscribe_event(host->ctx,{name,sizeof(name)-1},onZoom,nullptr,&handle);
}
VISE_PLUGIN_SHUTDOWN(const vise_host_api_v1* host){
    if(vise_handle_valid(handle)&&host->unsubscribe_event)host->unsubscribe_event(host->ctx,handle);
    send(0);
}
