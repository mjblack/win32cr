require "./../com.cr"
require "./../../foundation.cr"
require "./../../graphics/gdi.cr"
require "./../../ui/windows_and_messaging.cr"
require "./../../libc_bridge.cr"

module Win32cr::System::Com::Marshal
  extend self

  enum STDMSHLFLAGS
    SMEXF_SERVER = 1_i32
    SMEXF_HANDLER = 2_i32
  end

  @[Extern]
  struct IMarshalVtable
    getter query_interface : Proc(IMarshal*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMarshal*, UInt32)
    getter release : Proc(IMarshal*, UInt32)
    getter get_unmarshal_class : Proc(IMarshal*, LibC::GUID*, Void*, UInt32, Void*, UInt32, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter get_marshal_size_max : Proc(IMarshal*, LibC::GUID*, Void*, UInt32, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter marshal_interface : Proc(IMarshal*, Void*, LibC::GUID*, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter unmarshal_interface : Proc(IMarshal*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter release_marshal_data : Proc(IMarshal*, Void*, Win32cr::Foundation::HRESULT)
    getter disconnect_object : Proc(IMarshal*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_unmarshal_class, @get_marshal_size_max, @marshal_interface, @unmarshal_interface, @release_marshal_data, @disconnect_object)
    end
  end

  @[Extern]
  struct IMarshal
    GUID = LibC::GUID.new(0x3_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IMarshalVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMarshal*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMarshal*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMarshal*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_unmarshal_class(this : IMarshal*, riid : LibC::GUID*, pv : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32, pCid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_unmarshal_class.call(this, riid, pv, dwDestContext, pvDestContext, mshlflags, pCid)
    end
    def get_marshal_size_max(this : IMarshal*, riid : LibC::GUID*, pv : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32, pSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_marshal_size_max.call(this, riid, pv, dwDestContext, pvDestContext, mshlflags, pSize)
    end
    def marshal_interface(this : IMarshal*, pStm : Void*, riid : LibC::GUID*, pv : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.marshal_interface.call(this, pStm, riid, pv, dwDestContext, pvDestContext, mshlflags)
    end
    def unmarshal_interface(this : IMarshal*, pStm : Void*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unmarshal_interface.call(this, pStm, riid, ppv)
    end
    def release_marshal_data(this : IMarshal*, pStm : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_marshal_data.call(this, pStm)
    end
    def disconnect_object(this : IMarshal*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_object.call(this, dwReserved)
    end

  end

  @[Extern]
  struct IMarshal2Vtable
    getter query_interface : Proc(IMarshal2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMarshal2*, UInt32)
    getter release : Proc(IMarshal2*, UInt32)
    getter get_unmarshal_class : Proc(IMarshal2*, LibC::GUID*, Void*, UInt32, Void*, UInt32, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter get_marshal_size_max : Proc(IMarshal2*, LibC::GUID*, Void*, UInt32, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter marshal_interface : Proc(IMarshal2*, Void*, LibC::GUID*, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter unmarshal_interface : Proc(IMarshal2*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter release_marshal_data : Proc(IMarshal2*, Void*, Win32cr::Foundation::HRESULT)
    getter disconnect_object : Proc(IMarshal2*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_unmarshal_class, @get_marshal_size_max, @marshal_interface, @unmarshal_interface, @release_marshal_data, @disconnect_object)
    end
  end

  @[Extern]
  struct IMarshal2
    GUID = LibC::GUID.new(0x1cf_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IMarshal2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMarshal2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMarshal2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMarshal2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_unmarshal_class(this : IMarshal2*, riid : LibC::GUID*, pv : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32, pCid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_unmarshal_class.call(this, riid, pv, dwDestContext, pvDestContext, mshlflags, pCid)
    end
    def get_marshal_size_max(this : IMarshal2*, riid : LibC::GUID*, pv : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32, pSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_marshal_size_max.call(this, riid, pv, dwDestContext, pvDestContext, mshlflags, pSize)
    end
    def marshal_interface(this : IMarshal2*, pStm : Void*, riid : LibC::GUID*, pv : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.marshal_interface.call(this, pStm, riid, pv, dwDestContext, pvDestContext, mshlflags)
    end
    def unmarshal_interface(this : IMarshal2*, pStm : Void*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unmarshal_interface.call(this, pStm, riid, ppv)
    end
    def release_marshal_data(this : IMarshal2*, pStm : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_marshal_data.call(this, pStm)
    end
    def disconnect_object(this : IMarshal2*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_object.call(this, dwReserved)
    end

  end

  @[Extern]
  struct IMarshalingStreamVtable
    getter query_interface : Proc(IMarshalingStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMarshalingStream*, UInt32)
    getter release : Proc(IMarshalingStream*, UInt32)
    getter read : Proc(IMarshalingStream*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(IMarshalingStream*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(IMarshalingStream*, Int64, Win32cr::System::Com::STREAM_SEEK, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_size : Proc(IMarshalingStream*, UInt64, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IMarshalingStream*, Void*, UInt64, UInt64*, UInt64*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(IMarshalingStream*, Win32cr::System::Com::STGC, Win32cr::Foundation::HRESULT)
    getter revert : Proc(IMarshalingStream*, Win32cr::Foundation::HRESULT)
    getter lock_region : Proc(IMarshalingStream*, UInt64, UInt64, Win32cr::System::Com::LOCKTYPE, Win32cr::Foundation::HRESULT)
    getter unlock_region : Proc(IMarshalingStream*, UInt64, UInt64, UInt32, Win32cr::Foundation::HRESULT)
    getter stat : Proc(IMarshalingStream*, Win32cr::System::Com::STATSTG*, Win32cr::System::Com::STATFLAG, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IMarshalingStream*, Void**, Win32cr::Foundation::HRESULT)
    getter get_marshaling_context_attribute : Proc(IMarshalingStream*, Win32cr::System::Com::CO_MARSHALING_CONTEXT_ATTRIBUTES, LibC::UIntPtrT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write, @seek, @set_size, @copy_to, @commit, @revert, @lock_region, @unlock_region, @stat, @clone, @get_marshaling_context_attribute)
    end
  end

  @[Extern]
  struct IMarshalingStream
    GUID = LibC::GUID.new(0xd8f2f5e6_u32, 0x6102_u16, 0x4863_u16, StaticArray[0x9f_u8, 0x26_u8, 0x38_u8, 0x9a_u8, 0x46_u8, 0x76_u8, 0xef_u8, 0xde_u8])
    getter lpVtbl : IMarshalingStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMarshalingStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMarshalingStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMarshalingStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : IMarshalingStream*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def write(this : IMarshalingStream*, pv : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pv, cb, pcbWritten)
    end
    def seek(this : IMarshalingStream*, dlibMove : Int64, dwOrigin : Win32cr::System::Com::STREAM_SEEK, plibNewPosition : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, dlibMove, dwOrigin, plibNewPosition)
    end
    def set_size(this : IMarshalingStream*, libNewSize : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_size.call(this, libNewSize)
    end
    def copy_to(this : IMarshalingStream*, pstm : Void*, cb : UInt64, pcbRead : UInt64*, pcbWritten : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, pstm, cb, pcbRead, pcbWritten)
    end
    def commit(this : IMarshalingStream*, grfCommitFlags : Win32cr::System::Com::STGC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, grfCommitFlags)
    end
    def revert(this : IMarshalingStream*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revert.call(this)
    end
    def lock_region(this : IMarshalingStream*, libOffset : UInt64, cb : UInt64, dwLockType : Win32cr::System::Com::LOCKTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_region.call(this, libOffset, cb, dwLockType)
    end
    def unlock_region(this : IMarshalingStream*, libOffset : UInt64, cb : UInt64, dwLockType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_region.call(this, libOffset, cb, dwLockType)
    end
    def stat(this : IMarshalingStream*, pstatstg : Win32cr::System::Com::STATSTG*, grfStatFlag : Win32cr::System::Com::STATFLAG) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stat.call(this, pstatstg, grfStatFlag)
    end
    def clone(this : IMarshalingStream*, ppstm : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppstm)
    end
    def get_marshaling_context_attribute(this : IMarshalingStream*, attribute : Win32cr::System::Com::CO_MARSHALING_CONTEXT_ATTRIBUTES, pAttributeValue : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_marshaling_context_attribute.call(this, attribute, pAttributeValue)
    end

  end

  def bSTRUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::BSTR*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BSTR_UserSize(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def bSTRUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::BSTR*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BSTR_UserMarshal(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def bSTRUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::BSTR*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BSTR_UserUnmarshal(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def bSTRUserFree(param0 : UInt32*, param1 : Win32cr::Foundation::BSTR*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BSTR_UserFree(param0, param1), "oleaut32.dll"
    {% end %}
  end

  def hWNDUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::HWND*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HWND_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hWNDUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HWND*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HWND_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hWNDUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HWND*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HWND_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hWNDUserFree(param0 : UInt32*, param1 : Win32cr::Foundation::HWND*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HWND_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def bSTRUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::BSTR*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BSTR_UserSize64(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def bSTRUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::BSTR*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BSTR_UserMarshal64(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def bSTRUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::BSTR*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BSTR_UserUnmarshal64(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def bSTRUserFree64(param0 : UInt32*, param1 : Win32cr::Foundation::BSTR*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BSTR_UserFree64(param0, param1), "oleaut32.dll"
    {% end %}
  end

  def hWNDUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::HWND*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HWND_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hWNDUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HWND*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HWND_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hWNDUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HWND*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HWND_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hWNDUserFree64(param0 : UInt32*, param1 : Win32cr::Foundation::HWND*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HWND_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def cLIPFORMATUserSize(param0 : UInt32*, param1 : UInt32, param2 : UInt16*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLIPFORMAT_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def cLIPFORMATUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : UInt16*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLIPFORMAT_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def cLIPFORMATUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : UInt16*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLIPFORMAT_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def cLIPFORMATUserFree(param0 : UInt32*, param1 : UInt16*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLIPFORMAT_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def hBITMAPUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HBITMAP_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hBITMAPUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HBITMAP_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hBITMAPUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HBITMAP_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hBITMAPUserFree(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HBITMAP*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HBITMAP_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def hDCUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HDC_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hDCUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HDC_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hDCUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HDC_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hDCUserFree(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HDC*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HDC_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def hICONUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HICON_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hICONUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HICON_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hICONUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HICON_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hICONUserFree(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HICON*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HICON_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def sNBUserSize(param0 : UInt32*, param1 : UInt32, param2 : UInt16***) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SNB_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sNBUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : UInt16***) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SNB_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sNBUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : UInt16***) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SNB_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sNBUserFree(param0 : UInt32*, param1 : UInt16***) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SNB_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def sTGMEDIUMUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.STGMEDIUM_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sTGMEDIUMUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.STGMEDIUM_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sTGMEDIUMUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.STGMEDIUM_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sTGMEDIUMUserFree(param0 : UInt32*, param1 : Win32cr::System::Com::STGMEDIUM*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.STGMEDIUM_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def cLIPFORMATUserSize64(param0 : UInt32*, param1 : UInt32, param2 : UInt16*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLIPFORMAT_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def cLIPFORMATUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : UInt16*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLIPFORMAT_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def cLIPFORMATUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : UInt16*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLIPFORMAT_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def cLIPFORMATUserFree64(param0 : UInt32*, param1 : UInt16*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLIPFORMAT_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def hBITMAPUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HBITMAP_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hBITMAPUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HBITMAP_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hBITMAPUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HBITMAP_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hBITMAPUserFree64(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HBITMAP*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HBITMAP_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def hDCUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HDC_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hDCUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HDC_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hDCUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HDC_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hDCUserFree64(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HDC*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HDC_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def hICONUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HICON_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hICONUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HICON_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hICONUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HICON_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hICONUserFree64(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HICON*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HICON_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def sNBUserSize64(param0 : UInt32*, param1 : UInt32, param2 : UInt16***) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SNB_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sNBUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : UInt16***) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SNB_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sNBUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : UInt16***) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SNB_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sNBUserFree64(param0 : UInt32*, param1 : UInt16***) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SNB_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def sTGMEDIUMUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.STGMEDIUM_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sTGMEDIUMUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.STGMEDIUM_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sTGMEDIUMUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.STGMEDIUM_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def sTGMEDIUMUserFree64(param0 : UInt32*, param1 : Win32cr::System::Com::STGMEDIUM*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.STGMEDIUM_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def coGetMarshalSizeMax(pulSize : UInt32*, riid : LibC::GUID*, pUnk : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetMarshalSizeMax(pulSize, riid, pUnk, dwDestContext, pvDestContext, mshlflags), "ole32.dll"
    {% end %}
  end

  def coMarshalInterface(pStm : Void*, riid : LibC::GUID*, pUnk : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoMarshalInterface(pStm, riid, pUnk, dwDestContext, pvDestContext, mshlflags), "ole32.dll"
    {% end %}
  end

  def coUnmarshalInterface(pStm : Void*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoUnmarshalInterface(pStm, riid, ppv), "ole32.dll"
    {% end %}
  end

  def coMarshalHresult(pstm : Void*, hresult : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoMarshalHresult(pstm, hresult), "ole32.dll"
    {% end %}
  end

  def coUnmarshalHresult(pstm : Void*, phresult : Win32cr::Foundation::HRESULT*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoUnmarshalHresult(pstm, phresult), "ole32.dll"
    {% end %}
  end

  def coReleaseMarshalData(pStm : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoReleaseMarshalData(pStm), "ole32.dll"
    {% end %}
  end

  def coGetStandardMarshal(riid : LibC::GUID*, pUnk : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32, ppMarshal : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetStandardMarshal(riid, pUnk, dwDestContext, pvDestContext, mshlflags, ppMarshal), "ole32.dll"
    {% end %}
  end

  def coGetStdMarshalEx(pUnkOuter : Void*, smexflags : UInt32, ppUnkInner : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetStdMarshalEx(pUnkOuter, smexflags, ppUnkInner), "ole32.dll"
    {% end %}
  end

  def coMarshalInterThreadInterfaceInStream(riid : LibC::GUID*, pUnk : Void*, ppStm : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoMarshalInterThreadInterfaceInStream(riid, pUnk, ppStm), "ole32.dll"
    {% end %}
  end

  def lPSAFEARRAYUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPSAFEARRAY_UserSize(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def lPSAFEARRAYUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPSAFEARRAY_UserMarshal(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def lPSAFEARRAYUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPSAFEARRAY_UserUnmarshal(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def lPSAFEARRAYUserFree(param0 : UInt32*, param1 : Win32cr::System::Com::SAFEARRAY**) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPSAFEARRAY_UserFree(param0, param1), "oleaut32.dll"
    {% end %}
  end

  def lPSAFEARRAYUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPSAFEARRAY_UserSize64(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def lPSAFEARRAYUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPSAFEARRAY_UserMarshal64(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def lPSAFEARRAYUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPSAFEARRAY_UserUnmarshal64(param0, param1, param2), "oleaut32.dll"
    {% end %}
  end

  def lPSAFEARRAYUserFree64(param0 : UInt32*, param1 : Win32cr::System::Com::SAFEARRAY**) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPSAFEARRAY_UserFree64(param0, param1), "oleaut32.dll"
    {% end %}
  end

  def hACCELUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HACCEL_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hACCELUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HACCEL_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hACCELUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HACCEL_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hACCELUserFree(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HACCEL_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def hGLOBALUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::HGLOBAL*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HGLOBAL_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hGLOBALUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HGLOBAL*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HGLOBAL_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hGLOBALUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HGLOBAL*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HGLOBAL_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hGLOBALUserFree(param0 : UInt32*, param1 : Win32cr::Foundation::HGLOBAL*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HGLOBAL_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def hMENUUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HMENU_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hMENUUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HMENU_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hMENUUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HMENU_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hMENUUserFree(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HMENU*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HMENU_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def hACCELUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HACCEL_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hACCELUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HACCEL_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hACCELUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HACCEL_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hACCELUserFree64(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HACCEL_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def hGLOBALUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::HGLOBAL*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HGLOBAL_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hGLOBALUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HGLOBAL*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HGLOBAL_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hGLOBALUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HGLOBAL*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HGLOBAL_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hGLOBALUserFree64(param0 : UInt32*, param1 : Win32cr::Foundation::HGLOBAL*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HGLOBAL_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def hMENUUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HMENU_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hMENUUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HMENU_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hMENUUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HMENU_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hMENUUserFree64(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HMENU*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HMENU_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  def hPALETTEUserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HPALETTE_UserSize(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hPALETTEUserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HPALETTE_UserMarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hPALETTEUserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HPALETTE_UserUnmarshal(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hPALETTEUserFree(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HPALETTE*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HPALETTE_UserFree(param0, param1), "ole32.dll"
    {% end %}
  end

  def hPALETTEUserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HPALETTE_UserSize64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hPALETTEUserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HPALETTE_UserMarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hPALETTEUserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HPALETTE_UserUnmarshal64(param0, param1, param2), "ole32.dll"
    {% end %}
  end

  def hPALETTEUserFree64(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HPALETTE*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HPALETTE_UserFree64(param0, param1), "ole32.dll"
    {% end %}
  end

  @[Link("oleaut32")]
  @[Link("ole32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun BSTR_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::BSTR*) : UInt32

    # :nodoc:
    fun BSTR_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::BSTR*) : UInt8*

    # :nodoc:
    fun BSTR_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::BSTR*) : UInt8*

    # :nodoc:
    fun BSTR_UserFree(param0 : UInt32*, param1 : Win32cr::Foundation::BSTR*) : Void

    # :nodoc:
    fun HWND_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::HWND*) : UInt32

    # :nodoc:
    fun HWND_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HWND*) : UInt8*

    # :nodoc:
    fun HWND_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HWND*) : UInt8*

    # :nodoc:
    fun HWND_UserFree(param0 : UInt32*, param1 : Win32cr::Foundation::HWND*) : Void

    # :nodoc:
    fun BSTR_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::BSTR*) : UInt32

    # :nodoc:
    fun BSTR_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::BSTR*) : UInt8*

    # :nodoc:
    fun BSTR_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::BSTR*) : UInt8*

    # :nodoc:
    fun BSTR_UserFree64(param0 : UInt32*, param1 : Win32cr::Foundation::BSTR*) : Void

    # :nodoc:
    fun HWND_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::HWND*) : UInt32

    # :nodoc:
    fun HWND_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HWND*) : UInt8*

    # :nodoc:
    fun HWND_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HWND*) : UInt8*

    # :nodoc:
    fun HWND_UserFree64(param0 : UInt32*, param1 : Win32cr::Foundation::HWND*) : Void

    # :nodoc:
    fun CLIPFORMAT_UserSize(param0 : UInt32*, param1 : UInt32, param2 : UInt16*) : UInt32

    # :nodoc:
    fun CLIPFORMAT_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : UInt16*) : UInt8*

    # :nodoc:
    fun CLIPFORMAT_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : UInt16*) : UInt8*

    # :nodoc:
    fun CLIPFORMAT_UserFree(param0 : UInt32*, param1 : UInt16*) : Void

    # :nodoc:
    fun HBITMAP_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt32

    # :nodoc:
    fun HBITMAP_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt8*

    # :nodoc:
    fun HBITMAP_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt8*

    # :nodoc:
    fun HBITMAP_UserFree(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HBITMAP*) : Void

    # :nodoc:
    fun HDC_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt32

    # :nodoc:
    fun HDC_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt8*

    # :nodoc:
    fun HDC_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt8*

    # :nodoc:
    fun HDC_UserFree(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HDC*) : Void

    # :nodoc:
    fun HICON_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt32

    # :nodoc:
    fun HICON_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt8*

    # :nodoc:
    fun HICON_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt8*

    # :nodoc:
    fun HICON_UserFree(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HICON*) : Void

    # :nodoc:
    fun SNB_UserSize(param0 : UInt32*, param1 : UInt32, param2 : UInt16***) : UInt32

    # :nodoc:
    fun SNB_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : UInt16***) : UInt8*

    # :nodoc:
    fun SNB_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : UInt16***) : UInt8*

    # :nodoc:
    fun SNB_UserFree(param0 : UInt32*, param1 : UInt16***) : Void

    # :nodoc:
    fun STGMEDIUM_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt32

    # :nodoc:
    fun STGMEDIUM_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt8*

    # :nodoc:
    fun STGMEDIUM_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt8*

    # :nodoc:
    fun STGMEDIUM_UserFree(param0 : UInt32*, param1 : Win32cr::System::Com::STGMEDIUM*) : Void

    # :nodoc:
    fun CLIPFORMAT_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : UInt16*) : UInt32

    # :nodoc:
    fun CLIPFORMAT_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : UInt16*) : UInt8*

    # :nodoc:
    fun CLIPFORMAT_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : UInt16*) : UInt8*

    # :nodoc:
    fun CLIPFORMAT_UserFree64(param0 : UInt32*, param1 : UInt16*) : Void

    # :nodoc:
    fun HBITMAP_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt32

    # :nodoc:
    fun HBITMAP_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt8*

    # :nodoc:
    fun HBITMAP_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HBITMAP*) : UInt8*

    # :nodoc:
    fun HBITMAP_UserFree64(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HBITMAP*) : Void

    # :nodoc:
    fun HDC_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt32

    # :nodoc:
    fun HDC_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt8*

    # :nodoc:
    fun HDC_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HDC*) : UInt8*

    # :nodoc:
    fun HDC_UserFree64(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HDC*) : Void

    # :nodoc:
    fun HICON_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt32

    # :nodoc:
    fun HICON_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt8*

    # :nodoc:
    fun HICON_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HICON*) : UInt8*

    # :nodoc:
    fun HICON_UserFree64(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HICON*) : Void

    # :nodoc:
    fun SNB_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : UInt16***) : UInt32

    # :nodoc:
    fun SNB_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : UInt16***) : UInt8*

    # :nodoc:
    fun SNB_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : UInt16***) : UInt8*

    # :nodoc:
    fun SNB_UserFree64(param0 : UInt32*, param1 : UInt16***) : Void

    # :nodoc:
    fun STGMEDIUM_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt32

    # :nodoc:
    fun STGMEDIUM_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt8*

    # :nodoc:
    fun STGMEDIUM_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::STGMEDIUM*) : UInt8*

    # :nodoc:
    fun STGMEDIUM_UserFree64(param0 : UInt32*, param1 : Win32cr::System::Com::STGMEDIUM*) : Void

    # :nodoc:
    fun CoGetMarshalSizeMax(pulSize : UInt32*, riid : LibC::GUID*, pUnk : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoMarshalInterface(pStm : Void*, riid : LibC::GUID*, pUnk : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoUnmarshalInterface(pStm : Void*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoMarshalHresult(pstm : Void*, hresult : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoUnmarshalHresult(pstm : Void*, phresult : Win32cr::Foundation::HRESULT*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoReleaseMarshalData(pStm : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetStandardMarshal(riid : LibC::GUID*, pUnk : Void*, dwDestContext : UInt32, pvDestContext : Void*, mshlflags : UInt32, ppMarshal : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetStdMarshalEx(pUnkOuter : Void*, smexflags : UInt32, ppUnkInner : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoMarshalInterThreadInterfaceInStream(riid : LibC::GUID*, pUnk : Void*, ppStm : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun LPSAFEARRAY_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt32

    # :nodoc:
    fun LPSAFEARRAY_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt8*

    # :nodoc:
    fun LPSAFEARRAY_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt8*

    # :nodoc:
    fun LPSAFEARRAY_UserFree(param0 : UInt32*, param1 : Win32cr::System::Com::SAFEARRAY**) : Void

    # :nodoc:
    fun LPSAFEARRAY_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt32

    # :nodoc:
    fun LPSAFEARRAY_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt8*

    # :nodoc:
    fun LPSAFEARRAY_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::System::Com::SAFEARRAY**) : UInt8*

    # :nodoc:
    fun LPSAFEARRAY_UserFree64(param0 : UInt32*, param1 : Win32cr::System::Com::SAFEARRAY**) : Void

    # :nodoc:
    fun HACCEL_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt32

    # :nodoc:
    fun HACCEL_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt8*

    # :nodoc:
    fun HACCEL_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt8*

    # :nodoc:
    fun HACCEL_UserFree(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : Void

    # :nodoc:
    fun HGLOBAL_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::HGLOBAL*) : UInt32

    # :nodoc:
    fun HGLOBAL_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HGLOBAL*) : UInt8*

    # :nodoc:
    fun HGLOBAL_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HGLOBAL*) : UInt8*

    # :nodoc:
    fun HGLOBAL_UserFree(param0 : UInt32*, param1 : Win32cr::Foundation::HGLOBAL*) : Void

    # :nodoc:
    fun HMENU_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt32

    # :nodoc:
    fun HMENU_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt8*

    # :nodoc:
    fun HMENU_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt8*

    # :nodoc:
    fun HMENU_UserFree(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HMENU*) : Void

    # :nodoc:
    fun HACCEL_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt32

    # :nodoc:
    fun HACCEL_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt8*

    # :nodoc:
    fun HACCEL_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : UInt8*

    # :nodoc:
    fun HACCEL_UserFree64(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HACCEL*) : Void

    # :nodoc:
    fun HGLOBAL_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Foundation::HGLOBAL*) : UInt32

    # :nodoc:
    fun HGLOBAL_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HGLOBAL*) : UInt8*

    # :nodoc:
    fun HGLOBAL_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Foundation::HGLOBAL*) : UInt8*

    # :nodoc:
    fun HGLOBAL_UserFree64(param0 : UInt32*, param1 : Win32cr::Foundation::HGLOBAL*) : Void

    # :nodoc:
    fun HMENU_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt32

    # :nodoc:
    fun HMENU_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt8*

    # :nodoc:
    fun HMENU_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::UI::WindowsAndMessaging::HMENU*) : UInt8*

    # :nodoc:
    fun HMENU_UserFree64(param0 : UInt32*, param1 : Win32cr::UI::WindowsAndMessaging::HMENU*) : Void

    # :nodoc:
    fun HPALETTE_UserSize(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt32

    # :nodoc:
    fun HPALETTE_UserMarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt8*

    # :nodoc:
    fun HPALETTE_UserUnmarshal(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt8*

    # :nodoc:
    fun HPALETTE_UserFree(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HPALETTE*) : Void

    # :nodoc:
    fun HPALETTE_UserSize64(param0 : UInt32*, param1 : UInt32, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt32

    # :nodoc:
    fun HPALETTE_UserMarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt8*

    # :nodoc:
    fun HPALETTE_UserUnmarshal64(param0 : UInt32*, param1 : UInt8*, param2 : Win32cr::Graphics::Gdi::HPALETTE*) : UInt8*

    # :nodoc:
    fun HPALETTE_UserFree64(param0 : UInt32*, param1 : Win32cr::Graphics::Gdi::HPALETTE*) : Void

  end
  {% end %}
end