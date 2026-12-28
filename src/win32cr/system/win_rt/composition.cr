require "./../com.cr"
require "./../../foundation.cr"
require "./../../ui/input/pointer.cr"
require "./../win_rt.cr"

module Win32cr::System::WinRT::Composition
  extend self


  @[Extern]
  struct ICompositionDrawingSurfaceInteropVtable
    getter query_interface : Proc(ICompositionDrawingSurfaceInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICompositionDrawingSurfaceInterop*, UInt32)
    getter release : Proc(ICompositionDrawingSurfaceInterop*, UInt32)
    getter begin_draw : Proc(ICompositionDrawingSurfaceInterop*, Win32cr::Foundation::RECT*, LibC::GUID*, Void**, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter end_draw : Proc(ICompositionDrawingSurfaceInterop*, Win32cr::Foundation::HRESULT)
    getter resize : Proc(ICompositionDrawingSurfaceInterop*, Win32cr::Foundation::SIZE, Win32cr::Foundation::HRESULT)
    getter scroll : Proc(ICompositionDrawingSurfaceInterop*, Win32cr::Foundation::RECT*, Win32cr::Foundation::RECT*, Int32, Int32, Win32cr::Foundation::HRESULT)
    getter resume_draw : Proc(ICompositionDrawingSurfaceInterop*, Win32cr::Foundation::HRESULT)
    getter suspend_draw : Proc(ICompositionDrawingSurfaceInterop*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @begin_draw, @end_draw, @resize, @scroll, @resume_draw, @suspend_draw)
    end
  end

  @[Extern]
  struct ICompositionDrawingSurfaceInterop
    GUID = LibC::GUID.new(0xfd04e6e3_u32, 0xfe0c_u16, 0x4c3c_u16, StaticArray[0xab_u8, 0x19_u8, 0xa0_u8, 0x76_u8, 0x1_u8, 0xa5_u8, 0x76_u8, 0xee_u8])
    getter lpVtbl : ICompositionDrawingSurfaceInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICompositionDrawingSurfaceInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICompositionDrawingSurfaceInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICompositionDrawingSurfaceInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_draw(this : ICompositionDrawingSurfaceInterop*, updateRect : Win32cr::Foundation::RECT*, iid : LibC::GUID*, updateObject : Void**, updateOffset : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_draw.call(this, updateRect, iid, updateObject, updateOffset)
    end
    def end_draw(this : ICompositionDrawingSurfaceInterop*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end_draw.call(this)
    end
    def resize(this : ICompositionDrawingSurfaceInterop*, sizePixels : Win32cr::Foundation::SIZE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resize.call(this, sizePixels)
    end
    def scroll(this : ICompositionDrawingSurfaceInterop*, scrollRect : Win32cr::Foundation::RECT*, clipRect : Win32cr::Foundation::RECT*, offsetX : Int32, offsetY : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scroll.call(this, scrollRect, clipRect, offsetX, offsetY)
    end
    def resume_draw(this : ICompositionDrawingSurfaceInterop*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume_draw.call(this)
    end
    def suspend_draw(this : ICompositionDrawingSurfaceInterop*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.suspend_draw.call(this)
    end

  end

  @[Extern]
  struct ICompositionDrawingSurfaceInterop2Vtable
    getter query_interface : Proc(ICompositionDrawingSurfaceInterop2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICompositionDrawingSurfaceInterop2*, UInt32)
    getter release : Proc(ICompositionDrawingSurfaceInterop2*, UInt32)
    getter begin_draw : Proc(ICompositionDrawingSurfaceInterop2*, Win32cr::Foundation::RECT*, LibC::GUID*, Void**, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter end_draw : Proc(ICompositionDrawingSurfaceInterop2*, Win32cr::Foundation::HRESULT)
    getter resize : Proc(ICompositionDrawingSurfaceInterop2*, Win32cr::Foundation::SIZE, Win32cr::Foundation::HRESULT)
    getter scroll : Proc(ICompositionDrawingSurfaceInterop2*, Win32cr::Foundation::RECT*, Win32cr::Foundation::RECT*, Int32, Int32, Win32cr::Foundation::HRESULT)
    getter resume_draw : Proc(ICompositionDrawingSurfaceInterop2*, Win32cr::Foundation::HRESULT)
    getter suspend_draw : Proc(ICompositionDrawingSurfaceInterop2*, Win32cr::Foundation::HRESULT)
    getter copy_surface : Proc(ICompositionDrawingSurfaceInterop2*, Void*, Int32, Int32, Win32cr::Foundation::RECT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @begin_draw, @end_draw, @resize, @scroll, @resume_draw, @suspend_draw, @copy_surface)
    end
  end

  @[Extern]
  struct ICompositionDrawingSurfaceInterop2
    GUID = LibC::GUID.new(0x41e64aae_u32, 0x98c0_u16, 0x4239_u16, StaticArray[0x8e_u8, 0x95_u8, 0xa3_u8, 0x30_u8, 0xdd_u8, 0x6a_u8, 0xa1_u8, 0x8b_u8])
    getter lpVtbl : ICompositionDrawingSurfaceInterop2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICompositionDrawingSurfaceInterop2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICompositionDrawingSurfaceInterop2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICompositionDrawingSurfaceInterop2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_draw(this : ICompositionDrawingSurfaceInterop2*, updateRect : Win32cr::Foundation::RECT*, iid : LibC::GUID*, updateObject : Void**, updateOffset : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_draw.call(this, updateRect, iid, updateObject, updateOffset)
    end
    def end_draw(this : ICompositionDrawingSurfaceInterop2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end_draw.call(this)
    end
    def resize(this : ICompositionDrawingSurfaceInterop2*, sizePixels : Win32cr::Foundation::SIZE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resize.call(this, sizePixels)
    end
    def scroll(this : ICompositionDrawingSurfaceInterop2*, scrollRect : Win32cr::Foundation::RECT*, clipRect : Win32cr::Foundation::RECT*, offsetX : Int32, offsetY : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scroll.call(this, scrollRect, clipRect, offsetX, offsetY)
    end
    def resume_draw(this : ICompositionDrawingSurfaceInterop2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume_draw.call(this)
    end
    def suspend_draw(this : ICompositionDrawingSurfaceInterop2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.suspend_draw.call(this)
    end
    def copy_surface(this : ICompositionDrawingSurfaceInterop2*, destinationResource : Void*, destinationOffsetX : Int32, destinationOffsetY : Int32, sourceRectangle : Win32cr::Foundation::RECT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_surface.call(this, destinationResource, destinationOffsetX, destinationOffsetY, sourceRectangle)
    end

  end

  @[Extern]
  struct ICompositionGraphicsDeviceInteropVtable
    getter query_interface : Proc(ICompositionGraphicsDeviceInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICompositionGraphicsDeviceInterop*, UInt32)
    getter release : Proc(ICompositionGraphicsDeviceInterop*, UInt32)
    getter get_rendering_device : Proc(ICompositionGraphicsDeviceInterop*, Void**, Win32cr::Foundation::HRESULT)
    getter set_rendering_device : Proc(ICompositionGraphicsDeviceInterop*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_rendering_device, @set_rendering_device)
    end
  end

  @[Extern]
  struct ICompositionGraphicsDeviceInterop
    GUID = LibC::GUID.new(0xa116ff71_u32, 0xf8bf_u16, 0x4c8a_u16, StaticArray[0x9c_u8, 0x98_u8, 0x70_u8, 0x77_u8, 0x9a_u8, 0x32_u8, 0xa9_u8, 0xc8_u8])
    getter lpVtbl : ICompositionGraphicsDeviceInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICompositionGraphicsDeviceInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICompositionGraphicsDeviceInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICompositionGraphicsDeviceInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_rendering_device(this : ICompositionGraphicsDeviceInterop*, value : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rendering_device.call(this, value)
    end
    def set_rendering_device(this : ICompositionGraphicsDeviceInterop*, value : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rendering_device.call(this, value)
    end

  end

  @[Extern]
  struct ICompositorInteropVtable
    getter query_interface : Proc(ICompositorInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICompositorInterop*, UInt32)
    getter release : Proc(ICompositorInterop*, UInt32)
    getter create_composition_surface_for_handle : Proc(ICompositorInterop*, Win32cr::Foundation::HANDLE, Void**, Win32cr::Foundation::HRESULT)
    getter create_composition_surface_for_swap_chain : Proc(ICompositorInterop*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_graphics_device : Proc(ICompositorInterop*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_composition_surface_for_handle, @create_composition_surface_for_swap_chain, @create_graphics_device)
    end
  end

  @[Extern]
  struct ICompositorInterop
    GUID = LibC::GUID.new(0x25297d5c_u32, 0x3ad4_u16, 0x4c9c_u16, StaticArray[0xb5_u8, 0xcf_u8, 0xe3_u8, 0x6a_u8, 0x38_u8, 0x51_u8, 0x23_u8, 0x30_u8])
    getter lpVtbl : ICompositorInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICompositorInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICompositorInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICompositorInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_composition_surface_for_handle(this : ICompositorInterop*, swapChain : Win32cr::Foundation::HANDLE, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_composition_surface_for_handle.call(this, swapChain, result)
    end
    def create_composition_surface_for_swap_chain(this : ICompositorInterop*, swapChain : Void*, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_composition_surface_for_swap_chain.call(this, swapChain, result)
    end
    def create_graphics_device(this : ICompositorInterop*, renderingDevice : Void*, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_graphics_device.call(this, renderingDevice, result)
    end

  end

  @[Extern]
  struct ICompositorInterop2Vtable
    getter query_interface : Proc(ICompositorInterop2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICompositorInterop2*, UInt32)
    getter release : Proc(ICompositorInterop2*, UInt32)
    getter check_composition_texture_support : Proc(ICompositorInterop2*, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter create_composition_texture : Proc(ICompositorInterop2*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @check_composition_texture_support, @create_composition_texture)
    end
  end

  @[Extern]
  struct ICompositorInterop2
    GUID = LibC::GUID.new(0xd3eef34c_u32, 0x667_u16, 0x4afc_u16, StaticArray[0x8d_u8, 0x13_u8, 0x86_u8, 0x76_u8, 0x7_u8, 0xb0_u8, 0xfe_u8, 0x91_u8])
    getter lpVtbl : ICompositorInterop2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICompositorInterop2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICompositorInterop2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICompositorInterop2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def check_composition_texture_support(this : ICompositorInterop2*, renderingDevice : Void*, supportsCompositionTextures : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.check_composition_texture_support.call(this, renderingDevice, supportsCompositionTextures)
    end
    def create_composition_texture(this : ICompositorInterop2*, d3dTexture : Void*, compositionTexture : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_composition_texture.call(this, d3dTexture, compositionTexture)
    end

  end

  @[Extern]
  struct ICompositionTextureInteropVtable
    getter query_interface : Proc(ICompositionTextureInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICompositionTextureInterop*, UInt32)
    getter release : Proc(ICompositionTextureInterop*, UInt32)
    getter get_available_fence : Proc(ICompositionTextureInterop*, UInt64*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_available_fence)
    end
  end

  @[Extern]
  struct ICompositionTextureInterop
    GUID = LibC::GUID.new(0xd528a265_u32, 0xf0a5_u16, 0x422f_u16, StaticArray[0xa3_u8, 0x9d_u8, 0xef_u8, 0x62_u8, 0xd7_u8, 0xcd_u8, 0x1c_u8, 0xc4_u8])
    getter lpVtbl : ICompositionTextureInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICompositionTextureInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICompositionTextureInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICompositionTextureInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_available_fence(this : ICompositionTextureInterop*, fenceValue : UInt64*, iid : LibC::GUID*, availableFence : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_available_fence.call(this, fenceValue, iid, availableFence)
    end

  end

  @[Extern]
  struct IVisualInteractionSourceInteropVtable
    getter query_interface : Proc(IVisualInteractionSourceInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IVisualInteractionSourceInterop*, UInt32)
    getter release : Proc(IVisualInteractionSourceInterop*, UInt32)
    getter try_redirect_for_manipulation : Proc(IVisualInteractionSourceInterop*, Win32cr::UI::Input::Pointer::POINTER_INFO*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @try_redirect_for_manipulation)
    end
  end

  @[Extern]
  struct IVisualInteractionSourceInterop
    GUID = LibC::GUID.new(0x11f62cd1_u32, 0x2f9d_u16, 0x42d3_u16, StaticArray[0xb0_u8, 0x5f_u8, 0xd6_u8, 0x79_u8, 0xd_u8, 0x9e_u8, 0x9f_u8, 0x8e_u8])
    getter lpVtbl : IVisualInteractionSourceInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IVisualInteractionSourceInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IVisualInteractionSourceInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IVisualInteractionSourceInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def try_redirect_for_manipulation(this : IVisualInteractionSourceInterop*, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.try_redirect_for_manipulation.call(this, pointerInfo)
    end

  end

  @[Extern]
  struct ICompositionCapabilitiesInteropFactoryVtable
    getter query_interface : Proc(ICompositionCapabilitiesInteropFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICompositionCapabilitiesInteropFactory*, UInt32)
    getter release : Proc(ICompositionCapabilitiesInteropFactory*, UInt32)
    getter get_iids : Proc(ICompositionCapabilitiesInteropFactory*, UInt32*, LibC::GUID**, Win32cr::Foundation::HRESULT)
    getter get_runtime_class_name : Proc(ICompositionCapabilitiesInteropFactory*, Win32cr::System::WinRT::HSTRING*, Win32cr::Foundation::HRESULT)
    getter get_trust_level : Proc(ICompositionCapabilitiesInteropFactory*, Win32cr::System::WinRT::TrustLevel*, Win32cr::Foundation::HRESULT)
    getter get_for_window : Proc(ICompositionCapabilitiesInteropFactory*, Win32cr::Foundation::HWND, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_iids, @get_runtime_class_name, @get_trust_level, @get_for_window)
    end
  end

  @[Extern]
  struct ICompositionCapabilitiesInteropFactory
    GUID = LibC::GUID.new(0x2c9db356_u32, 0xe70d_u16, 0x4642_u16, StaticArray[0x82_u8, 0x98_u8, 0xbc_u8, 0x4a_u8, 0xa5_u8, 0xb4_u8, 0x86_u8, 0x5c_u8])
    getter lpVtbl : ICompositionCapabilitiesInteropFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICompositionCapabilitiesInteropFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICompositionCapabilitiesInteropFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICompositionCapabilitiesInteropFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_iids(this : ICompositionCapabilitiesInteropFactory*, iidCount : UInt32*, iids : LibC::GUID**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_iids.call(this, iidCount, iids)
    end
    def get_runtime_class_name(this : ICompositionCapabilitiesInteropFactory*, className : Win32cr::System::WinRT::HSTRING*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_runtime_class_name.call(this, className)
    end
    def get_trust_level(this : ICompositionCapabilitiesInteropFactory*, trustLevel : Win32cr::System::WinRT::TrustLevel*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_trust_level.call(this, trustLevel)
    end
    def get_for_window(this : ICompositionCapabilitiesInteropFactory*, hwnd : Win32cr::Foundation::HWND, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_for_window.call(this, hwnd, result)
    end

  end

  @[Extern]
  struct ICompositorDesktopInteropVtable
    getter query_interface : Proc(ICompositorDesktopInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICompositorDesktopInterop*, UInt32)
    getter release : Proc(ICompositorDesktopInterop*, UInt32)
    getter create_desktop_window_target : Proc(ICompositorDesktopInterop*, Win32cr::Foundation::HWND, Win32cr::Foundation::BOOL, Void**, Win32cr::Foundation::HRESULT)
    getter ensure_on_thread : Proc(ICompositorDesktopInterop*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_desktop_window_target, @ensure_on_thread)
    end
  end

  @[Extern]
  struct ICompositorDesktopInterop
    GUID = LibC::GUID.new(0x29e691fa_u32, 0x4567_u16, 0x4dca_u16, StaticArray[0xb3_u8, 0x19_u8, 0xd0_u8, 0xf2_u8, 0x7_u8, 0xeb_u8, 0x68_u8, 0x7_u8])
    getter lpVtbl : ICompositorDesktopInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICompositorDesktopInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICompositorDesktopInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICompositorDesktopInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_desktop_window_target(this : ICompositorDesktopInterop*, hwndTarget : Win32cr::Foundation::HWND, isTopmost : Win32cr::Foundation::BOOL, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_desktop_window_target.call(this, hwndTarget, isTopmost, result)
    end
    def ensure_on_thread(this : ICompositorDesktopInterop*, threadId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.ensure_on_thread.call(this, threadId)
    end

  end

  @[Extern]
  struct IDesktopWindowTargetInteropVtable
    getter query_interface : Proc(IDesktopWindowTargetInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDesktopWindowTargetInterop*, UInt32)
    getter release : Proc(IDesktopWindowTargetInterop*, UInt32)
    getter get_Hwnd : Proc(IDesktopWindowTargetInterop*, Win32cr::Foundation::HWND*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_Hwnd)
    end
  end

  @[Extern]
  struct IDesktopWindowTargetInterop
    GUID = LibC::GUID.new(0x35dbf59e_u32, 0xe3f9_u16, 0x45b0_u16, StaticArray[0x81_u8, 0xe7_u8, 0xfe_u8, 0x75_u8, 0xf4_u8, 0x14_u8, 0x5d_u8, 0xc9_u8])
    getter lpVtbl : IDesktopWindowTargetInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDesktopWindowTargetInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDesktopWindowTargetInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDesktopWindowTargetInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_Hwnd(this : IDesktopWindowTargetInterop*, value : Win32cr::Foundation::HWND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Hwnd.call(this, value)
    end

  end

end