require "./../../foundation.cr"
require "./../com.cr"
require "./../variant.cr"
require "./../../libc_bridge.cr"

module Win32cr::System::Com::CallObj
  extend self

  enum CALLFRAME_COPY
    CALLFRAME_COPY_NESTED = 1_i32
    CALLFRAME_COPY_INDEPENDENT = 2_i32
  end
  enum CALLFRAME_FREE
    CALLFRAME_FREE_NONE = 0_i32
    CALLFRAME_FREE_IN = 1_i32
    CALLFRAME_FREE_INOUT = 2_i32
    CALLFRAME_FREE_OUT = 4_i32
    CALLFRAME_FREE_TOP_INOUT = 8_i32
    CALLFRAME_FREE_TOP_OUT = 16_i32
    CALLFRAME_FREE_ALL = 31_i32
  end
  enum CALLFRAME_NULL
    CALLFRAME_NULL_NONE = 0_i32
    CALLFRAME_NULL_INOUT = 2_i32
    CALLFRAME_NULL_OUT = 4_i32
    CALLFRAME_NULL_ALL = 6_i32
  end
  enum CALLFRAME_WALK
    CALLFRAME_WALK_IN = 1_i32
    CALLFRAME_WALK_INOUT = 2_i32
    CALLFRAME_WALK_OUT = 4_i32
  end

  @[Extern]
  struct CALLFRAMEINFO
    property iMethod : UInt32
    property fHasInValues : Win32cr::Foundation::BOOL
    property fHasInOutValues : Win32cr::Foundation::BOOL
    property fHasOutValues : Win32cr::Foundation::BOOL
    property fDerivesFromIDispatch : Win32cr::Foundation::BOOL
    property cInInterfacesMax : Int32
    property cInOutInterfacesMax : Int32
    property cOutInterfacesMax : Int32
    property cTopLevelInInterfaces : Int32
    property iid : LibC::GUID
    property cMethod : UInt32
    property cParams : UInt32
    def initialize(@iMethod : UInt32, @fHasInValues : Win32cr::Foundation::BOOL, @fHasInOutValues : Win32cr::Foundation::BOOL, @fHasOutValues : Win32cr::Foundation::BOOL, @fDerivesFromIDispatch : Win32cr::Foundation::BOOL, @cInInterfacesMax : Int32, @cInOutInterfacesMax : Int32, @cOutInterfacesMax : Int32, @cTopLevelInInterfaces : Int32, @iid : LibC::GUID, @cMethod : UInt32, @cParams : UInt32)
    end
  end

  @[Extern]
  struct CALLFRAMEPARAMINFO
    property fIn : Win32cr::Foundation::BOOLEAN
    property fOut : Win32cr::Foundation::BOOLEAN
    property stackOffset : UInt32
    property cbParam : UInt32
    def initialize(@fIn : Win32cr::Foundation::BOOLEAN, @fOut : Win32cr::Foundation::BOOLEAN, @stackOffset : UInt32, @cbParam : UInt32)
    end
  end

  @[Extern]
  struct CALLFRAME_MARSHALCONTEXT
    property fIn : Win32cr::Foundation::BOOLEAN
    property dwDestContext : UInt32
    property pvDestContext : Void*
    property punkReserved : Void*
    property guidTransferSyntax : LibC::GUID
    def initialize(@fIn : Win32cr::Foundation::BOOLEAN, @dwDestContext : UInt32, @pvDestContext : Void*, @punkReserved : Void*, @guidTransferSyntax : LibC::GUID)
    end
  end

  @[Extern]
  struct ICallFrameVtable
    getter query_interface : Proc(ICallFrame*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICallFrame*, UInt32)
    getter release : Proc(ICallFrame*, UInt32)
    getter get_info : Proc(ICallFrame*, Win32cr::System::Com::CallObj::CALLFRAMEINFO*, Win32cr::Foundation::HRESULT)
    getter get_iid_and_method : Proc(ICallFrame*, LibC::GUID*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_names : Proc(ICallFrame*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_stack_location : Proc(ICallFrame*, Void*)
    getter set_stack_location : Proc(ICallFrame*, Void*, Void)
    getter set_return_value : Proc(ICallFrame*, Win32cr::Foundation::HRESULT, Void)
    getter get_return_value : Proc(ICallFrame*, Win32cr::Foundation::HRESULT)
    getter get_param_info : Proc(ICallFrame*, UInt32, Win32cr::System::Com::CallObj::CALLFRAMEPARAMINFO*, Win32cr::Foundation::HRESULT)
    getter set_param : Proc(ICallFrame*, UInt32, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_param : Proc(ICallFrame*, UInt32, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter copy : Proc(ICallFrame*, Win32cr::System::Com::CallObj::CALLFRAME_COPY, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter free : Proc(ICallFrame*, Void*, Void*, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter free_param : Proc(ICallFrame*, UInt32, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter walk_frame : Proc(ICallFrame*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter get_marshal_size_max : Proc(ICallFrame*, Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, Win32cr::System::Com::MSHLFLAGS, UInt32*, Win32cr::Foundation::HRESULT)
    getter marshal : Proc(ICallFrame*, Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, Win32cr::System::Com::MSHLFLAGS, Void*, UInt32, UInt32*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter unmarshal : Proc(ICallFrame*, Void*, UInt32, UInt32, Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter release_marshal_data : Proc(ICallFrame*, Void*, UInt32, UInt32, UInt32, Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ICallFrame*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_info, @get_iid_and_method, @get_names, @get_stack_location, @set_stack_location, @set_return_value, @get_return_value, @get_param_info, @set_param, @get_param, @copy, @free, @free_param, @walk_frame, @get_marshal_size_max, @marshal, @unmarshal, @release_marshal_data, @invoke)
    end
  end

  @[Extern]
  struct ICallFrame
    GUID = LibC::GUID.new(0xd573b4b0_u32, 0x894e_u16, 0x11d2_u16, StaticArray[0xb8_u8, 0xb6_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x61_u8, 0x8a_u8])
    getter lpVtbl : ICallFrameVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICallFrame*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICallFrame*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICallFrame*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_info(this : ICallFrame*, pInfo : Win32cr::System::Com::CallObj::CALLFRAMEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_info.call(this, pInfo)
    end
    def get_iid_and_method(this : ICallFrame*, pIID : LibC::GUID*, piMethod : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_iid_and_method.call(this, pIID, piMethod)
    end
    def get_names(this : ICallFrame*, pwszInterface : Win32cr::Foundation::PWSTR*, pwszMethod : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names.call(this, pwszInterface, pwszMethod)
    end
    def get_stack_location(this : ICallFrame*) : Void*
      @lpVtbl.try &.value.get_stack_location.call(this)
    end
    def set_stack_location(this : ICallFrame*, pvStack : Void*) : Void
      @lpVtbl.try &.value.set_stack_location.call(this, pvStack)
    end
    def set_return_value(this : ICallFrame*, hr : Win32cr::Foundation::HRESULT) : Void
      @lpVtbl.try &.value.set_return_value.call(this, hr)
    end
    def get_return_value(this : ICallFrame*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_return_value.call(this)
    end
    def get_param_info(this : ICallFrame*, iparam : UInt32, pInfo : Win32cr::System::Com::CallObj::CALLFRAMEPARAMINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_param_info.call(this, iparam, pInfo)
    end
    def set_param(this : ICallFrame*, iparam : UInt32, pvar : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_param.call(this, iparam, pvar)
    end
    def get_param(this : ICallFrame*, iparam : UInt32, pvar : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_param.call(this, iparam, pvar)
    end
    def copy(this : ICallFrame*, copyControl : Win32cr::System::Com::CallObj::CALLFRAME_COPY, pWalker : Void*, ppFrame : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy.call(this, copyControl, pWalker, ppFrame)
    end
    def free(this : ICallFrame*, pframeArgsDest : Void*, pWalkerDestFree : Void*, pWalkerCopy : Void*, freeFlags : UInt32, pWalkerFree : Void*, nullFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free.call(this, pframeArgsDest, pWalkerDestFree, pWalkerCopy, freeFlags, pWalkerFree, nullFlags)
    end
    def free_param(this : ICallFrame*, iparam : UInt32, freeFlags : UInt32, pWalkerFree : Void*, nullFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_param.call(this, iparam, freeFlags, pWalkerFree, nullFlags)
    end
    def walk_frame(this : ICallFrame*, walkWhat : UInt32, pWalker : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.walk_frame.call(this, walkWhat, pWalker)
    end
    def get_marshal_size_max(this : ICallFrame*, pmshlContext : Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, mshlflags : Win32cr::System::Com::MSHLFLAGS, pcbBufferNeeded : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_marshal_size_max.call(this, pmshlContext, mshlflags, pcbBufferNeeded)
    end
    def marshal(this : ICallFrame*, pmshlContext : Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, mshlflags : Win32cr::System::Com::MSHLFLAGS, pBuffer : Void*, cbBuffer : UInt32, pcbBufferUsed : UInt32*, pdataRep : UInt32*, prpcFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.marshal.call(this, pmshlContext, mshlflags, pBuffer, cbBuffer, pcbBufferUsed, pdataRep, prpcFlags)
    end
    def unmarshal(this : ICallFrame*, pBuffer : Void*, cbBuffer : UInt32, dataRep : UInt32, pcontext : Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, pcbUnmarshalled : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unmarshal.call(this, pBuffer, cbBuffer, dataRep, pcontext, pcbUnmarshalled)
    end
    def release_marshal_data(this : ICallFrame*, pBuffer : Void*, cbBuffer : UInt32, ibFirstRelease : UInt32, dataRep : UInt32, pcontext : Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_marshal_data.call(this, pBuffer, cbBuffer, ibFirstRelease, dataRep, pcontext)
    end
    def invoke(this : ICallFrame*, pvReceiver : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, pvReceiver)
    end

  end

  @[Extern]
  struct ICallIndirectVtable
    getter query_interface : Proc(ICallIndirect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICallIndirect*, UInt32)
    getter release : Proc(ICallIndirect*, UInt32)
    getter call_indirect : Proc(ICallIndirect*, Win32cr::Foundation::HRESULT*, UInt32, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_method_info : Proc(ICallIndirect*, UInt32, Win32cr::System::Com::CallObj::CALLFRAMEINFO*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_stack_size : Proc(ICallIndirect*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_iid : Proc(ICallIndirect*, LibC::GUID*, Win32cr::Foundation::BOOL*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @call_indirect, @get_method_info, @get_stack_size, @get_iid)
    end
  end

  @[Extern]
  struct ICallIndirect
    GUID = LibC::GUID.new(0xd573b4b1_u32, 0x894e_u16, 0x11d2_u16, StaticArray[0xb8_u8, 0xb6_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x61_u8, 0x8a_u8])
    getter lpVtbl : ICallIndirectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICallIndirect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICallIndirect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICallIndirect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def call_indirect(this : ICallIndirect*, phrReturn : Win32cr::Foundation::HRESULT*, iMethod : UInt32, pvArgs : Void*, cbArgs : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.call_indirect.call(this, phrReturn, iMethod, pvArgs, cbArgs)
    end
    def get_method_info(this : ICallIndirect*, iMethod : UInt32, pInfo : Win32cr::System::Com::CallObj::CALLFRAMEINFO*, pwszMethod : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_method_info.call(this, iMethod, pInfo, pwszMethod)
    end
    def get_stack_size(this : ICallIndirect*, iMethod : UInt32, cbArgs : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stack_size.call(this, iMethod, cbArgs)
    end
    def get_iid(this : ICallIndirect*, piid : LibC::GUID*, pfDerivesFromIDispatch : Win32cr::Foundation::BOOL*, pcMethod : UInt32*, pwszInterface : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_iid.call(this, piid, pfDerivesFromIDispatch, pcMethod, pwszInterface)
    end

  end

  @[Extern]
  struct ICallInterceptorVtable
    getter query_interface : Proc(ICallInterceptor*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICallInterceptor*, UInt32)
    getter release : Proc(ICallInterceptor*, UInt32)
    getter call_indirect : Proc(ICallInterceptor*, Win32cr::Foundation::HRESULT*, UInt32, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_method_info : Proc(ICallInterceptor*, UInt32, Win32cr::System::Com::CallObj::CALLFRAMEINFO*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_stack_size : Proc(ICallInterceptor*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_iid : Proc(ICallInterceptor*, LibC::GUID*, Win32cr::Foundation::BOOL*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter register_sink : Proc(ICallInterceptor*, Void*, Win32cr::Foundation::HRESULT)
    getter get_registered_sink : Proc(ICallInterceptor*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @call_indirect, @get_method_info, @get_stack_size, @get_iid, @register_sink, @get_registered_sink)
    end
  end

  @[Extern]
  struct ICallInterceptor
    GUID = LibC::GUID.new(0x60c7ca75_u32, 0x896d_u16, 0x11d2_u16, StaticArray[0xb8_u8, 0xb6_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x61_u8, 0x8a_u8])
    getter lpVtbl : ICallInterceptorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICallInterceptor*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICallInterceptor*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICallInterceptor*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def call_indirect(this : ICallInterceptor*, phrReturn : Win32cr::Foundation::HRESULT*, iMethod : UInt32, pvArgs : Void*, cbArgs : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.call_indirect.call(this, phrReturn, iMethod, pvArgs, cbArgs)
    end
    def get_method_info(this : ICallInterceptor*, iMethod : UInt32, pInfo : Win32cr::System::Com::CallObj::CALLFRAMEINFO*, pwszMethod : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_method_info.call(this, iMethod, pInfo, pwszMethod)
    end
    def get_stack_size(this : ICallInterceptor*, iMethod : UInt32, cbArgs : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stack_size.call(this, iMethod, cbArgs)
    end
    def get_iid(this : ICallInterceptor*, piid : LibC::GUID*, pfDerivesFromIDispatch : Win32cr::Foundation::BOOL*, pcMethod : UInt32*, pwszInterface : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_iid.call(this, piid, pfDerivesFromIDispatch, pcMethod, pwszInterface)
    end
    def register_sink(this : ICallInterceptor*, psink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_sink.call(this, psink)
    end
    def get_registered_sink(this : ICallInterceptor*, ppsink : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_registered_sink.call(this, ppsink)
    end

  end

  @[Extern]
  struct ICallFrameEventsVtable
    getter query_interface : Proc(ICallFrameEvents*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICallFrameEvents*, UInt32)
    getter release : Proc(ICallFrameEvents*, UInt32)
    getter on_call : Proc(ICallFrameEvents*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_call)
    end
  end

  @[Extern]
  struct ICallFrameEvents
    GUID = LibC::GUID.new(0xfd5e0843_u32, 0xfc91_u16, 0x11d0_u16, StaticArray[0x97_u8, 0xd7_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x61_u8, 0x8a_u8])
    getter lpVtbl : ICallFrameEventsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICallFrameEvents*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICallFrameEvents*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICallFrameEvents*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_call(this : ICallFrameEvents*, pFrame : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_call.call(this, pFrame)
    end

  end

  @[Extern]
  struct ICallUnmarshalVtable
    getter query_interface : Proc(ICallUnmarshal*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICallUnmarshal*, UInt32)
    getter release : Proc(ICallUnmarshal*, UInt32)
    getter unmarshal : Proc(ICallUnmarshal*, UInt32, Void*, UInt32, Win32cr::Foundation::BOOL, UInt32, Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter release_marshal_data : Proc(ICallUnmarshal*, UInt32, Void*, UInt32, UInt32, UInt32, Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @unmarshal, @release_marshal_data)
    end
  end

  @[Extern]
  struct ICallUnmarshal
    GUID = LibC::GUID.new(0x5333b003_u32, 0x2e42_u16, 0x11d2_u16, StaticArray[0xb8_u8, 0x9d_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x61_u8, 0x8a_u8])
    getter lpVtbl : ICallUnmarshalVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICallUnmarshal*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICallUnmarshal*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICallUnmarshal*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def unmarshal(this : ICallUnmarshal*, iMethod : UInt32, pBuffer : Void*, cbBuffer : UInt32, fForceBufferCopy : Win32cr::Foundation::BOOL, dataRep : UInt32, pcontext : Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*, pcbUnmarshalled : UInt32*, ppFrame : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unmarshal.call(this, iMethod, pBuffer, cbBuffer, fForceBufferCopy, dataRep, pcontext, pcbUnmarshalled, ppFrame)
    end
    def release_marshal_data(this : ICallUnmarshal*, iMethod : UInt32, pBuffer : Void*, cbBuffer : UInt32, ibFirstRelease : UInt32, dataRep : UInt32, pcontext : Win32cr::System::Com::CallObj::CALLFRAME_MARSHALCONTEXT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_marshal_data.call(this, iMethod, pBuffer, cbBuffer, ibFirstRelease, dataRep, pcontext)
    end

  end

  @[Extern]
  struct ICallFrameWalkerVtable
    getter query_interface : Proc(ICallFrameWalker*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICallFrameWalker*, UInt32)
    getter release : Proc(ICallFrameWalker*, UInt32)
    getter on_walk_interface : Proc(ICallFrameWalker*, LibC::GUID*, Void**, Win32cr::Foundation::BOOL, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_walk_interface)
    end
  end

  @[Extern]
  struct ICallFrameWalker
    GUID = LibC::GUID.new(0x8b23919_u32, 0x392d_u16, 0x11d2_u16, StaticArray[0xb8_u8, 0xa4_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x61_u8, 0x8a_u8])
    getter lpVtbl : ICallFrameWalkerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICallFrameWalker*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICallFrameWalker*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICallFrameWalker*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_walk_interface(this : ICallFrameWalker*, iid : LibC::GUID*, ppvInterface : Void**, fIn : Win32cr::Foundation::BOOL, fOut : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_walk_interface.call(this, iid, ppvInterface, fIn, fOut)
    end

  end

  @[Extern]
  struct IInterfaceRelatedVtable
    getter query_interface : Proc(IInterfaceRelated*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IInterfaceRelated*, UInt32)
    getter release : Proc(IInterfaceRelated*, UInt32)
    getter set_iid : Proc(IInterfaceRelated*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter get_iid : Proc(IInterfaceRelated*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_iid, @get_iid)
    end
  end

  @[Extern]
  struct IInterfaceRelated
    GUID = LibC::GUID.new(0xd1fb5a79_u32, 0x7706_u16, 0x11d1_u16, StaticArray[0xad_u8, 0xba_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0xad_u8, 0xc0_u8])
    getter lpVtbl : IInterfaceRelatedVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IInterfaceRelated*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IInterfaceRelated*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IInterfaceRelated*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_iid(this : IInterfaceRelated*, iid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_iid.call(this, iid)
    end
    def get_iid(this : IInterfaceRelated*, piid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_iid.call(this, piid)
    end

  end

  def coGetInterceptor(iidIntercepted : LibC::GUID*, punkOuter : Void*, iid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetInterceptor(iidIntercepted, punkOuter, iid, ppv), "ole32.dll"
    {% end %}
  end

  def coGetInterceptorFromTypeInfo(iidIntercepted : LibC::GUID*, punkOuter : Void*, typeInfo : Void*, iid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetInterceptorFromTypeInfo(iidIntercepted, punkOuter, typeInfo, iid, ppv), "ole32.dll"
    {% end %}
  end

  @[Link("ole32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun CoGetInterceptor(iidIntercepted : LibC::GUID*, punkOuter : Void*, iid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetInterceptorFromTypeInfo(iidIntercepted : LibC::GUID*, punkOuter : Void*, typeInfo : Void*, iid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end