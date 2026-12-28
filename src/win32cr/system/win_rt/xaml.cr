require "./../com.cr"
require "./../../foundation.cr"
require "./../../graphics/dxgi.cr"
require "./../../ui/windows_and_messaging.cr"

module Win32cr::System::WinRT::Xaml
  extend self
  alias TrackerHandle = Void*
  E_SURFACE_CONTENTS_LOST = 2150301728_u32

  enum XAML_REFERENCETRACKER_DISCONNECT
    XAML_REFERENCETRACKER_DISCONNECT_DEFAULT = 0_i32
    XAML_REFERENCETRACKER_DISCONNECT_SUSPEND = 1_i32
  end

  @[Extern]
  struct ISurfaceImageSourceNativeVtable
    getter query_interface : Proc(ISurfaceImageSourceNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISurfaceImageSourceNative*, UInt32)
    getter release : Proc(ISurfaceImageSourceNative*, UInt32)
    getter set_device : Proc(ISurfaceImageSourceNative*, Void*, Win32cr::Foundation::HRESULT)
    getter begin_draw : Proc(ISurfaceImageSourceNative*, Win32cr::Foundation::RECT, Void**, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter end_draw : Proc(ISurfaceImageSourceNative*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_device, @begin_draw, @end_draw)
    end
  end

  @[Extern]
  struct ISurfaceImageSourceNative
    GUID = LibC::GUID.new(0xf2e9edc1_u32, 0xd307_u16, 0x4525_u16, StaticArray[0x98_u8, 0x86_u8, 0xf_u8, 0xaf_u8, 0xaa_u8, 0x44_u8, 0x16_u8, 0x3c_u8])
    getter lpVtbl : ISurfaceImageSourceNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISurfaceImageSourceNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISurfaceImageSourceNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISurfaceImageSourceNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_device(this : ISurfaceImageSourceNative*, device : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_device.call(this, device)
    end
    def begin_draw(this : ISurfaceImageSourceNative*, updateRect : Win32cr::Foundation::RECT, surface : Void**, offset : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_draw.call(this, updateRect, surface, offset)
    end
    def end_draw(this : ISurfaceImageSourceNative*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end_draw.call(this)
    end

  end

  @[Extern]
  struct IVirtualSurfaceUpdatesCallbackNativeVtable
    getter query_interface : Proc(IVirtualSurfaceUpdatesCallbackNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IVirtualSurfaceUpdatesCallbackNative*, UInt32)
    getter release : Proc(IVirtualSurfaceUpdatesCallbackNative*, UInt32)
    getter updates_needed : Proc(IVirtualSurfaceUpdatesCallbackNative*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @updates_needed)
    end
  end

  @[Extern]
  struct IVirtualSurfaceUpdatesCallbackNative
    GUID = LibC::GUID.new(0xdbf2e947_u32, 0x8e6c_u16, 0x4254_u16, StaticArray[0x9e_u8, 0xee_u8, 0x77_u8, 0x38_u8, 0xf7_u8, 0x13_u8, 0x86_u8, 0xc9_u8])
    getter lpVtbl : IVirtualSurfaceUpdatesCallbackNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IVirtualSurfaceUpdatesCallbackNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IVirtualSurfaceUpdatesCallbackNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IVirtualSurfaceUpdatesCallbackNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def updates_needed(this : IVirtualSurfaceUpdatesCallbackNative*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.updates_needed.call(this)
    end

  end

  @[Extern]
  struct IVirtualSurfaceImageSourceNativeVtable
    getter query_interface : Proc(IVirtualSurfaceImageSourceNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IVirtualSurfaceImageSourceNative*, UInt32)
    getter release : Proc(IVirtualSurfaceImageSourceNative*, UInt32)
    getter set_device : Proc(IVirtualSurfaceImageSourceNative*, Void*, Win32cr::Foundation::HRESULT)
    getter begin_draw : Proc(IVirtualSurfaceImageSourceNative*, Win32cr::Foundation::RECT, Void**, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter end_draw : Proc(IVirtualSurfaceImageSourceNative*, Win32cr::Foundation::HRESULT)
    getter invalidate : Proc(IVirtualSurfaceImageSourceNative*, Win32cr::Foundation::RECT, Win32cr::Foundation::HRESULT)
    getter get_update_rect_count : Proc(IVirtualSurfaceImageSourceNative*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_update_rects : Proc(IVirtualSurfaceImageSourceNative*, Win32cr::Foundation::RECT*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_visible_bounds : Proc(IVirtualSurfaceImageSourceNative*, Win32cr::Foundation::RECT*, Win32cr::Foundation::HRESULT)
    getter register_for_updates_needed : Proc(IVirtualSurfaceImageSourceNative*, Void*, Win32cr::Foundation::HRESULT)
    getter resize : Proc(IVirtualSurfaceImageSourceNative*, Int32, Int32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_device, @begin_draw, @end_draw, @invalidate, @get_update_rect_count, @get_update_rects, @get_visible_bounds, @register_for_updates_needed, @resize)
    end
  end

  @[Extern]
  struct IVirtualSurfaceImageSourceNative
    GUID = LibC::GUID.new(0xe9550983_u32, 0x360b_u16, 0x4f53_u16, StaticArray[0xb3_u8, 0x91_u8, 0xaf_u8, 0xd6_u8, 0x95_u8, 0x7_u8, 0x86_u8, 0x91_u8])
    getter lpVtbl : IVirtualSurfaceImageSourceNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IVirtualSurfaceImageSourceNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IVirtualSurfaceImageSourceNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IVirtualSurfaceImageSourceNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_device(this : IVirtualSurfaceImageSourceNative*, device : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_device.call(this, device)
    end
    def begin_draw(this : IVirtualSurfaceImageSourceNative*, updateRect : Win32cr::Foundation::RECT, surface : Void**, offset : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_draw.call(this, updateRect, surface, offset)
    end
    def end_draw(this : IVirtualSurfaceImageSourceNative*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end_draw.call(this)
    end
    def invalidate(this : IVirtualSurfaceImageSourceNative*, updateRect : Win32cr::Foundation::RECT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invalidate.call(this, updateRect)
    end
    def get_update_rect_count(this : IVirtualSurfaceImageSourceNative*, count : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_update_rect_count.call(this, count)
    end
    def get_update_rects(this : IVirtualSurfaceImageSourceNative*, updates : Win32cr::Foundation::RECT*, count : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_update_rects.call(this, updates, count)
    end
    def get_visible_bounds(this : IVirtualSurfaceImageSourceNative*, bounds : Win32cr::Foundation::RECT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_visible_bounds.call(this, bounds)
    end
    def register_for_updates_needed(this : IVirtualSurfaceImageSourceNative*, callback : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_for_updates_needed.call(this, callback)
    end
    def resize(this : IVirtualSurfaceImageSourceNative*, newWidth : Int32, newHeight : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resize.call(this, newWidth, newHeight)
    end

  end

  @[Extern]
  struct ISwapChainBackgroundPanelNativeVtable
    getter query_interface : Proc(ISwapChainBackgroundPanelNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISwapChainBackgroundPanelNative*, UInt32)
    getter release : Proc(ISwapChainBackgroundPanelNative*, UInt32)
    getter set_swap_chain : Proc(ISwapChainBackgroundPanelNative*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_swap_chain)
    end
  end

  @[Extern]
  struct ISwapChainBackgroundPanelNative
    GUID = LibC::GUID.new(0x43bebd4e_u32, 0xadd5_u16, 0x4035_u16, StaticArray[0x8f_u8, 0x85_u8, 0x56_u8, 0x8_u8, 0xd0_u8, 0x8e_u8, 0x9d_u8, 0xc9_u8])
    getter lpVtbl : ISwapChainBackgroundPanelNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISwapChainBackgroundPanelNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISwapChainBackgroundPanelNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISwapChainBackgroundPanelNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_swap_chain(this : ISwapChainBackgroundPanelNative*, swapChain : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_swap_chain.call(this, swapChain)
    end

  end

  @[Extern]
  struct ISurfaceImageSourceManagerNativeVtable
    getter query_interface : Proc(ISurfaceImageSourceManagerNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISurfaceImageSourceManagerNative*, UInt32)
    getter release : Proc(ISurfaceImageSourceManagerNative*, UInt32)
    getter flush_all_surfaces_with_device : Proc(ISurfaceImageSourceManagerNative*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @flush_all_surfaces_with_device)
    end
  end

  @[Extern]
  struct ISurfaceImageSourceManagerNative
    GUID = LibC::GUID.new(0x4c8798b7_u32, 0x1d88_u16, 0x4a0f_u16, StaticArray[0xb5_u8, 0x9b_u8, 0xb9_u8, 0x3f_u8, 0x60_u8, 0xd_u8, 0xe8_u8, 0xc8_u8])
    getter lpVtbl : ISurfaceImageSourceManagerNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISurfaceImageSourceManagerNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISurfaceImageSourceManagerNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISurfaceImageSourceManagerNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def flush_all_surfaces_with_device(this : ISurfaceImageSourceManagerNative*, device : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.flush_all_surfaces_with_device.call(this, device)
    end

  end

  @[Extern]
  struct ISurfaceImageSourceNativeWithD2DVtable
    getter query_interface : Proc(ISurfaceImageSourceNativeWithD2D*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISurfaceImageSourceNativeWithD2D*, UInt32)
    getter release : Proc(ISurfaceImageSourceNativeWithD2D*, UInt32)
    getter set_device : Proc(ISurfaceImageSourceNativeWithD2D*, Void*, Win32cr::Foundation::HRESULT)
    getter begin_draw : Proc(ISurfaceImageSourceNativeWithD2D*, Win32cr::Foundation::RECT*, LibC::GUID*, Void**, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter end_draw : Proc(ISurfaceImageSourceNativeWithD2D*, Win32cr::Foundation::HRESULT)
    getter suspend_draw : Proc(ISurfaceImageSourceNativeWithD2D*, Win32cr::Foundation::HRESULT)
    getter resume_draw : Proc(ISurfaceImageSourceNativeWithD2D*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_device, @begin_draw, @end_draw, @suspend_draw, @resume_draw)
    end
  end

  @[Extern]
  struct ISurfaceImageSourceNativeWithD2D
    GUID = LibC::GUID.new(0x54298223_u32, 0x41e1_u16, 0x4a41_u16, StaticArray[0x9c_u8, 0x8_u8, 0x2_u8, 0xe8_u8, 0x25_u8, 0x68_u8, 0x64_u8, 0xa1_u8])
    getter lpVtbl : ISurfaceImageSourceNativeWithD2DVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISurfaceImageSourceNativeWithD2D*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISurfaceImageSourceNativeWithD2D*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISurfaceImageSourceNativeWithD2D*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_device(this : ISurfaceImageSourceNativeWithD2D*, device : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_device.call(this, device)
    end
    def begin_draw(this : ISurfaceImageSourceNativeWithD2D*, updateRect : Win32cr::Foundation::RECT*, iid : LibC::GUID*, updateObject : Void**, offset : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_draw.call(this, updateRect, iid, updateObject, offset)
    end
    def end_draw(this : ISurfaceImageSourceNativeWithD2D*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end_draw.call(this)
    end
    def suspend_draw(this : ISurfaceImageSourceNativeWithD2D*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.suspend_draw.call(this)
    end
    def resume_draw(this : ISurfaceImageSourceNativeWithD2D*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume_draw.call(this)
    end

  end

  @[Extern]
  struct ISwapChainPanelNativeVtable
    getter query_interface : Proc(ISwapChainPanelNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISwapChainPanelNative*, UInt32)
    getter release : Proc(ISwapChainPanelNative*, UInt32)
    getter set_swap_chain : Proc(ISwapChainPanelNative*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_swap_chain)
    end
  end

  @[Extern]
  struct ISwapChainPanelNative
    GUID = LibC::GUID.new(0xf92f19d2_u32, 0x3ade_u16, 0x45a6_u16, StaticArray[0xa2_u8, 0xc_u8, 0xf6_u8, 0xf1_u8, 0xea_u8, 0x90_u8, 0x55_u8, 0x4b_u8])
    getter lpVtbl : ISwapChainPanelNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISwapChainPanelNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISwapChainPanelNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISwapChainPanelNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_swap_chain(this : ISwapChainPanelNative*, swapChain : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_swap_chain.call(this, swapChain)
    end

  end

  @[Extern]
  struct ISwapChainPanelNative2Vtable
    getter query_interface : Proc(ISwapChainPanelNative2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISwapChainPanelNative2*, UInt32)
    getter release : Proc(ISwapChainPanelNative2*, UInt32)
    getter set_swap_chain : Proc(ISwapChainPanelNative2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_swap_chain_handle : Proc(ISwapChainPanelNative2*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_swap_chain, @set_swap_chain_handle)
    end
  end

  @[Extern]
  struct ISwapChainPanelNative2
    GUID = LibC::GUID.new(0xd5a2f60c_u32, 0x37b2_u16, 0x44a2_u16, StaticArray[0x93_u8, 0x7b_u8, 0x8d_u8, 0x8e_u8, 0xb9_u8, 0x72_u8, 0x68_u8, 0x21_u8])
    getter lpVtbl : ISwapChainPanelNative2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISwapChainPanelNative2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISwapChainPanelNative2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISwapChainPanelNative2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_swap_chain(this : ISwapChainPanelNative2*, swapChain : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_swap_chain.call(this, swapChain)
    end
    def set_swap_chain_handle(this : ISwapChainPanelNative2*, swapChainHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_swap_chain_handle.call(this, swapChainHandle)
    end

  end

  @[Extern]
  struct IDesktopWindowXamlSourceNativeVtable
    getter query_interface : Proc(IDesktopWindowXamlSourceNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDesktopWindowXamlSourceNative*, UInt32)
    getter release : Proc(IDesktopWindowXamlSourceNative*, UInt32)
    getter attach_to_window : Proc(IDesktopWindowXamlSourceNative*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter get_WindowHandle : Proc(IDesktopWindowXamlSourceNative*, Win32cr::Foundation::HWND*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @attach_to_window, @get_WindowHandle)
    end
  end

  @[Extern]
  struct IDesktopWindowXamlSourceNative
    GUID = LibC::GUID.new(0x3cbcf1bf_u32, 0x2f76_u16, 0x4e9c_u16, StaticArray[0x96_u8, 0xab_u8, 0xe8_u8, 0x4b_u8, 0x37_u8, 0x97_u8, 0x25_u8, 0x54_u8])
    getter lpVtbl : IDesktopWindowXamlSourceNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDesktopWindowXamlSourceNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDesktopWindowXamlSourceNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDesktopWindowXamlSourceNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def attach_to_window(this : IDesktopWindowXamlSourceNative*, parentWnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.attach_to_window.call(this, parentWnd)
    end
    def get_WindowHandle(this : IDesktopWindowXamlSourceNative*, hWnd : Win32cr::Foundation::HWND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_WindowHandle.call(this, hWnd)
    end

  end

  @[Extern]
  struct IDesktopWindowXamlSourceNative2Vtable
    getter query_interface : Proc(IDesktopWindowXamlSourceNative2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDesktopWindowXamlSourceNative2*, UInt32)
    getter release : Proc(IDesktopWindowXamlSourceNative2*, UInt32)
    getter attach_to_window : Proc(IDesktopWindowXamlSourceNative2*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter get_WindowHandle : Proc(IDesktopWindowXamlSourceNative2*, Win32cr::Foundation::HWND*, Win32cr::Foundation::HRESULT)
    getter pre_translate_message : Proc(IDesktopWindowXamlSourceNative2*, Win32cr::UI::WindowsAndMessaging::MSG*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @attach_to_window, @get_WindowHandle, @pre_translate_message)
    end
  end

  @[Extern]
  struct IDesktopWindowXamlSourceNative2
    GUID = LibC::GUID.new(0xe3dcd8c7_u32, 0x3057_u16, 0x4692_u16, StaticArray[0x99_u8, 0xc3_u8, 0x7b_u8, 0x77_u8, 0x20_u8, 0xaf_u8, 0xda_u8, 0x31_u8])
    getter lpVtbl : IDesktopWindowXamlSourceNative2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDesktopWindowXamlSourceNative2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDesktopWindowXamlSourceNative2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDesktopWindowXamlSourceNative2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def attach_to_window(this : IDesktopWindowXamlSourceNative2*, parentWnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.attach_to_window.call(this, parentWnd)
    end
    def get_WindowHandle(this : IDesktopWindowXamlSourceNative2*, hWnd : Win32cr::Foundation::HWND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_WindowHandle.call(this, hWnd)
    end
    def pre_translate_message(this : IDesktopWindowXamlSourceNative2*, message : Win32cr::UI::WindowsAndMessaging::MSG*, result : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pre_translate_message.call(this, message, result)
    end

  end

  @[Extern]
  struct IReferenceTrackerTargetVtable
    getter query_interface : Proc(IReferenceTrackerTarget*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IReferenceTrackerTarget*, UInt32)
    getter release : Proc(IReferenceTrackerTarget*, UInt32)
    getter add_ref_from_reference_tracker : Proc(IReferenceTrackerTarget*, UInt32)
    getter release_from_reference_tracker : Proc(IReferenceTrackerTarget*, UInt32)
    getter peg : Proc(IReferenceTrackerTarget*, Win32cr::Foundation::HRESULT)
    getter unpeg : Proc(IReferenceTrackerTarget*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_ref_from_reference_tracker, @release_from_reference_tracker, @peg, @unpeg)
    end
  end

  @[Extern]
  struct IReferenceTrackerTarget
    GUID = LibC::GUID.new(0x64bd43f8_u32, 0xbfee_u16, 0x4ec4_u16, StaticArray[0xb7_u8, 0xeb_u8, 0x29_u8, 0x35_u8, 0x15_u8, 0x8d_u8, 0xae_u8, 0x21_u8])
    getter lpVtbl : IReferenceTrackerTargetVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IReferenceTrackerTarget*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IReferenceTrackerTarget*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IReferenceTrackerTarget*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_ref_from_reference_tracker(this : IReferenceTrackerTarget*) : UInt32
      @lpVtbl.try &.value.add_ref_from_reference_tracker.call(this)
    end
    def release_from_reference_tracker(this : IReferenceTrackerTarget*) : UInt32
      @lpVtbl.try &.value.release_from_reference_tracker.call(this)
    end
    def peg(this : IReferenceTrackerTarget*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.peg.call(this)
    end
    def unpeg(this : IReferenceTrackerTarget*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unpeg.call(this)
    end

  end

  @[Extern]
  struct IReferenceTrackerVtable
    getter query_interface : Proc(IReferenceTracker*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IReferenceTracker*, UInt32)
    getter release : Proc(IReferenceTracker*, UInt32)
    getter connect_from_tracker_source : Proc(IReferenceTracker*, Win32cr::Foundation::HRESULT)
    getter disconnect_from_tracker_source : Proc(IReferenceTracker*, Win32cr::Foundation::HRESULT)
    getter find_tracker_targets : Proc(IReferenceTracker*, Void*, Win32cr::Foundation::HRESULT)
    getter get_reference_tracker_manager : Proc(IReferenceTracker*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref_from_tracker_source : Proc(IReferenceTracker*, Win32cr::Foundation::HRESULT)
    getter release_from_tracker_source : Proc(IReferenceTracker*, Win32cr::Foundation::HRESULT)
    getter peg_from_tracker_source : Proc(IReferenceTracker*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @connect_from_tracker_source, @disconnect_from_tracker_source, @find_tracker_targets, @get_reference_tracker_manager, @add_ref_from_tracker_source, @release_from_tracker_source, @peg_from_tracker_source)
    end
  end

  @[Extern]
  struct IReferenceTracker
    GUID = LibC::GUID.new(0x11d3b13a_u32, 0x180e_u16, 0x4789_u16, StaticArray[0xa8_u8, 0xbe_u8, 0x77_u8, 0x12_u8, 0x88_u8, 0x28_u8, 0x93_u8, 0xe6_u8])
    getter lpVtbl : IReferenceTrackerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IReferenceTracker*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IReferenceTracker*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IReferenceTracker*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def connect_from_tracker_source(this : IReferenceTracker*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connect_from_tracker_source.call(this)
    end
    def disconnect_from_tracker_source(this : IReferenceTracker*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_from_tracker_source.call(this)
    end
    def find_tracker_targets(this : IReferenceTracker*, callback : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.find_tracker_targets.call(this, callback)
    end
    def get_reference_tracker_manager(this : IReferenceTracker*, value : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_reference_tracker_manager.call(this, value)
    end
    def add_ref_from_tracker_source(this : IReferenceTracker*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_ref_from_tracker_source.call(this)
    end
    def release_from_tracker_source(this : IReferenceTracker*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_from_tracker_source.call(this)
    end
    def peg_from_tracker_source(this : IReferenceTracker*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.peg_from_tracker_source.call(this)
    end

  end

  @[Extern]
  struct IReferenceTrackerManagerVtable
    getter query_interface : Proc(IReferenceTrackerManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IReferenceTrackerManager*, UInt32)
    getter release : Proc(IReferenceTrackerManager*, UInt32)
    getter reference_tracking_started : Proc(IReferenceTrackerManager*, Win32cr::Foundation::HRESULT)
    getter find_tracker_targets_completed : Proc(IReferenceTrackerManager*, UInt8, Win32cr::Foundation::HRESULT)
    getter reference_tracking_completed : Proc(IReferenceTrackerManager*, Win32cr::Foundation::HRESULT)
    getter set_reference_tracker_host : Proc(IReferenceTrackerManager*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @reference_tracking_started, @find_tracker_targets_completed, @reference_tracking_completed, @set_reference_tracker_host)
    end
  end

  @[Extern]
  struct IReferenceTrackerManager
    GUID = LibC::GUID.new(0x3cf184b4_u32, 0x7ccb_u16, 0x4dda_u16, StaticArray[0x84_u8, 0x55_u8, 0x7e_u8, 0x6c_u8, 0xe9_u8, 0x9a_u8, 0x32_u8, 0x98_u8])
    getter lpVtbl : IReferenceTrackerManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IReferenceTrackerManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IReferenceTrackerManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IReferenceTrackerManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def reference_tracking_started(this : IReferenceTrackerManager*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reference_tracking_started.call(this)
    end
    def find_tracker_targets_completed(this : IReferenceTrackerManager*, findFailed : UInt8) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.find_tracker_targets_completed.call(this, findFailed)
    end
    def reference_tracking_completed(this : IReferenceTrackerManager*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reference_tracking_completed.call(this)
    end
    def set_reference_tracker_host(this : IReferenceTrackerManager*, value : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_reference_tracker_host.call(this, value)
    end

  end

  @[Extern]
  struct IFindReferenceTargetsCallbackVtable
    getter query_interface : Proc(IFindReferenceTargetsCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFindReferenceTargetsCallback*, UInt32)
    getter release : Proc(IFindReferenceTargetsCallback*, UInt32)
    getter found_tracker_target : Proc(IFindReferenceTargetsCallback*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @found_tracker_target)
    end
  end

  @[Extern]
  struct IFindReferenceTargetsCallback
    GUID = LibC::GUID.new(0x4b3486c_u32, 0x4687_u16, 0x4229_u16, StaticArray[0x8d_u8, 0x14_u8, 0x50_u8, 0x5a_u8, 0xb5_u8, 0x84_u8, 0xdd_u8, 0x88_u8])
    getter lpVtbl : IFindReferenceTargetsCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFindReferenceTargetsCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFindReferenceTargetsCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFindReferenceTargetsCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def found_tracker_target(this : IFindReferenceTargetsCallback*, target : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.found_tracker_target.call(this, target)
    end

  end

  @[Extern]
  struct IReferenceTrackerHostVtable
    getter query_interface : Proc(IReferenceTrackerHost*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IReferenceTrackerHost*, UInt32)
    getter release : Proc(IReferenceTrackerHost*, UInt32)
    getter disconnect_unused_reference_sources : Proc(IReferenceTrackerHost*, Win32cr::System::WinRT::Xaml::XAML_REFERENCETRACKER_DISCONNECT, Win32cr::Foundation::HRESULT)
    getter release_disconnected_reference_sources : Proc(IReferenceTrackerHost*, Win32cr::Foundation::HRESULT)
    getter notify_end_of_reference_tracking_on_thread : Proc(IReferenceTrackerHost*, Win32cr::Foundation::HRESULT)
    getter get_tracker_target : Proc(IReferenceTrackerHost*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter add_memory_pressure : Proc(IReferenceTrackerHost*, UInt64, Win32cr::Foundation::HRESULT)
    getter remove_memory_pressure : Proc(IReferenceTrackerHost*, UInt64, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @disconnect_unused_reference_sources, @release_disconnected_reference_sources, @notify_end_of_reference_tracking_on_thread, @get_tracker_target, @add_memory_pressure, @remove_memory_pressure)
    end
  end

  @[Extern]
  struct IReferenceTrackerHost
    GUID = LibC::GUID.new(0x29a71c6a_u32, 0x3c42_u16, 0x4416_u16, StaticArray[0xa3_u8, 0x9d_u8, 0xe2_u8, 0x82_u8, 0x5a_u8, 0x7_u8, 0xa7_u8, 0x73_u8])
    getter lpVtbl : IReferenceTrackerHostVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IReferenceTrackerHost*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IReferenceTrackerHost*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IReferenceTrackerHost*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def disconnect_unused_reference_sources(this : IReferenceTrackerHost*, options : Win32cr::System::WinRT::Xaml::XAML_REFERENCETRACKER_DISCONNECT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_unused_reference_sources.call(this, options)
    end
    def release_disconnected_reference_sources(this : IReferenceTrackerHost*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_disconnected_reference_sources.call(this)
    end
    def notify_end_of_reference_tracking_on_thread(this : IReferenceTrackerHost*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_end_of_reference_tracking_on_thread.call(this)
    end
    def get_tracker_target(this : IReferenceTrackerHost*, unknown : Void*, newReference : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_tracker_target.call(this, unknown, newReference)
    end
    def add_memory_pressure(this : IReferenceTrackerHost*, bytesAllocated : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_memory_pressure.call(this, bytesAllocated)
    end
    def remove_memory_pressure(this : IReferenceTrackerHost*, bytesAllocated : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_memory_pressure.call(this, bytesAllocated)
    end

  end

  @[Extern]
  struct IReferenceTrackerExtensionVtable
    getter query_interface : Proc(IReferenceTrackerExtension*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IReferenceTrackerExtension*, UInt32)
    getter release : Proc(IReferenceTrackerExtension*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IReferenceTrackerExtension
    GUID = LibC::GUID.new(0x4e897caa_u32, 0x59d5_u16, 0x4613_u16, StaticArray[0x8f_u8, 0x8c_u8, 0xf7_u8, 0xeb_u8, 0xd1_u8, 0xf3_u8, 0x99_u8, 0xb0_u8])
    getter lpVtbl : IReferenceTrackerExtensionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IReferenceTrackerExtension*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IReferenceTrackerExtension*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IReferenceTrackerExtension*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct ITrackerOwnerVtable
    getter query_interface : Proc(ITrackerOwner*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITrackerOwner*, UInt32)
    getter release : Proc(ITrackerOwner*, UInt32)
    getter create_tracker_handle : Proc(ITrackerOwner*, Win32cr::System::WinRT::Xaml::TrackerHandle*, Win32cr::Foundation::HRESULT)
    getter delete_tracker_handle : Proc(ITrackerOwner*, Win32cr::System::WinRT::Xaml::TrackerHandle, Win32cr::Foundation::HRESULT)
    getter set_tracker_value : Proc(ITrackerOwner*, Win32cr::System::WinRT::Xaml::TrackerHandle, Void*, Win32cr::Foundation::HRESULT)
    getter try_get_safe_tracker_value : Proc(ITrackerOwner*, Win32cr::System::WinRT::Xaml::TrackerHandle, Void**, UInt8)
    def initialize(@query_interface, @add_ref, @release, @create_tracker_handle, @delete_tracker_handle, @set_tracker_value, @try_get_safe_tracker_value)
    end
  end

  @[Extern]
  struct ITrackerOwner
    GUID = LibC::GUID.new(0xeb24c20b_u32, 0x9816_u16, 0x4ac7_u16, StaticArray[0x8c_u8, 0xff_u8, 0x36_u8, 0xf6_u8, 0x7a_u8, 0x11_u8, 0x8f_u8, 0x4e_u8])
    getter lpVtbl : ITrackerOwnerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITrackerOwner*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITrackerOwner*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITrackerOwner*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_tracker_handle(this : ITrackerOwner*, returnValue : Win32cr::System::WinRT::Xaml::TrackerHandle*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_tracker_handle.call(this, returnValue)
    end
    def delete_tracker_handle(this : ITrackerOwner*, handle : Win32cr::System::WinRT::Xaml::TrackerHandle) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_tracker_handle.call(this, handle)
    end
    def set_tracker_value(this : ITrackerOwner*, handle : Win32cr::System::WinRT::Xaml::TrackerHandle, value : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_tracker_value.call(this, handle, value)
    end
    def try_get_safe_tracker_value(this : ITrackerOwner*, handle : Win32cr::System::WinRT::Xaml::TrackerHandle, returnValue : Void**) : UInt8
      @lpVtbl.try &.value.try_get_safe_tracker_value.call(this, handle, returnValue)
    end

  end

end