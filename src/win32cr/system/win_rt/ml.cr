require "./../com.cr"
require "./../../foundation.cr"
require "./../../ai/machine_learning/win_ml.cr"

module Win32cr::System::WinRT::ML
  extend self


  @[Extern]
  struct ILearningModelOperatorProviderNativeVtable
    getter query_interface : Proc(ILearningModelOperatorProviderNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ILearningModelOperatorProviderNative*, UInt32)
    getter release : Proc(ILearningModelOperatorProviderNative*, UInt32)
    getter get_registry : Proc(ILearningModelOperatorProviderNative*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_registry)
    end
  end

  @[Extern]
  struct ILearningModelOperatorProviderNative
    GUID = LibC::GUID.new(0x1adaa23a_u32, 0xeb67_u16, 0x41f3_u16, StaticArray[0xaa_u8, 0xd8_u8, 0x5d_u8, 0x98_u8, 0x4e_u8, 0x9b_u8, 0xac_u8, 0xd4_u8])
    getter lpVtbl : ILearningModelOperatorProviderNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ILearningModelOperatorProviderNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ILearningModelOperatorProviderNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ILearningModelOperatorProviderNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_registry(this : ILearningModelOperatorProviderNative*, ppOperatorRegistry : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_registry.call(this, ppOperatorRegistry)
    end

  end

  @[Extern]
  struct ITensorNativeVtable
    getter query_interface : Proc(ITensorNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITensorNative*, UInt32)
    getter release : Proc(ITensorNative*, UInt32)
    getter get_buffer : Proc(ITensorNative*, UInt8**, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_d3_d12_resource : Proc(ITensorNative*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_buffer, @get_d3_d12_resource)
    end
  end

  @[Extern]
  struct ITensorNative
    GUID = LibC::GUID.new(0x52f547ef_u32, 0x5b03_u16, 0x49b5_u16, StaticArray[0x82_u8, 0xd6_u8, 0x56_u8, 0x5f_u8, 0x1e_u8, 0xe0_u8, 0xdd_u8, 0x49_u8])
    getter lpVtbl : ITensorNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITensorNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITensorNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITensorNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_buffer(this : ITensorNative*, value : UInt8**, capacity : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer.call(this, value, capacity)
    end
    def get_d3_d12_resource(this : ITensorNative*, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_d3_d12_resource.call(this, result)
    end

  end

  @[Extern]
  struct ITensorStaticsNativeVtable
    getter query_interface : Proc(ITensorStaticsNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITensorStaticsNative*, UInt32)
    getter release : Proc(ITensorStaticsNative*, UInt32)
    getter create_from_d3_d12_resource : Proc(ITensorStaticsNative*, Void*, Int64*, Int32, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_from_d3_d12_resource)
    end
  end

  @[Extern]
  struct ITensorStaticsNative
    GUID = LibC::GUID.new(0x39d055a4_u32, 0x66f6_u16, 0x4ebc_u16, StaticArray[0x95_u8, 0xd9_u8, 0x7a_u8, 0x29_u8, 0xeb_u8, 0xe7_u8, 0x69_u8, 0xa_u8])
    getter lpVtbl : ITensorStaticsNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITensorStaticsNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITensorStaticsNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITensorStaticsNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_from_d3_d12_resource(this : ITensorStaticsNative*, value : Void*, shape : Int64*, shapeCount : Int32, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_from_d3_d12_resource.call(this, value, shape, shapeCount, result)
    end

  end

  @[Extern]
  struct ILearningModelDeviceFactoryNativeVtable
    getter query_interface : Proc(ILearningModelDeviceFactoryNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ILearningModelDeviceFactoryNative*, UInt32)
    getter release : Proc(ILearningModelDeviceFactoryNative*, UInt32)
    getter create_from_d3_d12_command_queue : Proc(ILearningModelDeviceFactoryNative*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_from_d3_d12_command_queue)
    end
  end

  @[Extern]
  struct ILearningModelDeviceFactoryNative
    GUID = LibC::GUID.new(0x1e9b31a1_u32, 0x662e_u16, 0x4ae0_u16, StaticArray[0xaf_u8, 0x67_u8, 0xf6_u8, 0x3b_u8, 0xb3_u8, 0x37_u8, 0xe6_u8, 0x34_u8])
    getter lpVtbl : ILearningModelDeviceFactoryNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ILearningModelDeviceFactoryNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ILearningModelDeviceFactoryNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ILearningModelDeviceFactoryNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_from_d3_d12_command_queue(this : ILearningModelDeviceFactoryNative*, value : Void*, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_from_d3_d12_command_queue.call(this, value, result)
    end

  end

  @[Extern]
  struct ILearningModelSessionOptionsNativeVtable
    getter query_interface : Proc(ILearningModelSessionOptionsNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ILearningModelSessionOptionsNative*, UInt32)
    getter release : Proc(ILearningModelSessionOptionsNative*, UInt32)
    getter set_intra_op_num_threads_override : Proc(ILearningModelSessionOptionsNative*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_intra_op_num_threads_override)
    end
  end

  @[Extern]
  struct ILearningModelSessionOptionsNative
    GUID = LibC::GUID.new(0xc71e953f_u32, 0x37b4_u16, 0x4564_u16, StaticArray[0x86_u8, 0x58_u8, 0xd8_u8, 0x39_u8, 0x68_u8, 0x66_u8, 0xdb_u8, 0xd_u8])
    getter lpVtbl : ILearningModelSessionOptionsNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ILearningModelSessionOptionsNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ILearningModelSessionOptionsNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ILearningModelSessionOptionsNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_intra_op_num_threads_override(this : ILearningModelSessionOptionsNative*, intraOpNumThreads : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_intra_op_num_threads_override.call(this, intraOpNumThreads)
    end

  end

  @[Extern]
  struct ILearningModelSessionOptionsNative1Vtable
    getter query_interface : Proc(ILearningModelSessionOptionsNative1*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ILearningModelSessionOptionsNative1*, UInt32)
    getter release : Proc(ILearningModelSessionOptionsNative1*, UInt32)
    getter set_intra_op_thread_spinning : Proc(ILearningModelSessionOptionsNative1*, UInt8, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_intra_op_thread_spinning)
    end
  end

  @[Extern]
  struct ILearningModelSessionOptionsNative1
    GUID = LibC::GUID.new(0x5da37a26_u32, 0x526_u16, 0x414b_u16, StaticArray[0x91_u8, 0xe4_u8, 0x2a_u8, 0xf_u8, 0xa3_u8, 0xdd_u8, 0xba_u8, 0x40_u8])
    getter lpVtbl : ILearningModelSessionOptionsNative1Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ILearningModelSessionOptionsNative1*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ILearningModelSessionOptionsNative1*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ILearningModelSessionOptionsNative1*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_intra_op_thread_spinning(this : ILearningModelSessionOptionsNative1*, allowSpinning : UInt8) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_intra_op_thread_spinning.call(this, allowSpinning)
    end

  end

end