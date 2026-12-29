require "./../com.cr"
require "./../../foundation.cr"
require "./../../graphics/dxgi.cr"
require "./../win_rt.cr"
require "./../../libc_bridge.cr"

module Win32cr::System::WinRT::Direct3D11
  extend self


  @[Extern]
  struct IDirect3DDxgiInterfaceAccessVtable
    getter query_interface : Proc(IDirect3DDxgiInterfaceAccess*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDirect3DDxgiInterfaceAccess*, UInt32)
    getter release : Proc(IDirect3DDxgiInterfaceAccess*, UInt32)
    getter get_interface : Proc(IDirect3DDxgiInterfaceAccess*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_interface)
    end
  end

  @[Extern]
  struct IDirect3DDxgiInterfaceAccess
    GUID = LibC::GUID.new(0xa9b3d012_u32, 0x3df2_u16, 0x4ee3_u16, StaticArray[0xb8_u8, 0xd1_u8, 0x86_u8, 0x95_u8, 0xf4_u8, 0x57_u8, 0xd3_u8, 0xc1_u8])
    getter lpVtbl : IDirect3DDxgiInterfaceAccessVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDirect3DDxgiInterfaceAccess*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDirect3DDxgiInterfaceAccess*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDirect3DDxgiInterfaceAccess*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_interface(this : IDirect3DDxgiInterfaceAccess*, iid : LibC::GUID*, p : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_interface.call(this, iid, p)
    end

  end

  def createDirect3D11DeviceFromDXGIDevice(dxgiDevice : Void*, graphicsDevice : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateDirect3D11DeviceFromDXGIDevice(dxgiDevice, graphicsDevice), "d3d11.dll"
    {% end %}
  end

  def createDirect3D11SurfaceFromDXGISurface(dgxiSurface : Void*, graphicsSurface : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateDirect3D11SurfaceFromDXGISurface(dgxiSurface, graphicsSurface), "d3d11.dll"
    {% end %}
  end

  @[Link("d3d11")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun CreateDirect3D11DeviceFromDXGIDevice(dxgiDevice : Void*, graphicsDevice : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateDirect3D11SurfaceFromDXGISurface(dgxiSurface : Void*, graphicsSurface : Void**) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end