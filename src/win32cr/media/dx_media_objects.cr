require "./../foundation.cr"
require "./../system/com.cr"
require "./../libc_bridge.cr"

module Win32cr::Media::DxMediaObjects
  extend self
  DMO_E_INVALIDSTREAMINDEX = -2147220991_i32
  DMO_E_INVALIDTYPE = -2147220990_i32
  DMO_E_TYPE_NOT_SET = -2147220989_i32
  DMO_E_NOTACCEPTING = -2147220988_i32
  DMO_E_TYPE_NOT_ACCEPTED = -2147220987_i32
  DMO_E_NO_MORE_ITEMS = -2147220986_i32
  DMOCATEGORY_AUDIO_DECODER = LibC::GUID.new(0x57f2db8b_u32, 0xe6bb_u16, 0x4513_u16, StaticArray[0x9d_u8, 0x43_u8, 0xdc_u8, 0xd2_u8, 0xa6_u8, 0x59_u8, 0x31_u8, 0x25_u8])
  DMOCATEGORY_AUDIO_ENCODER = LibC::GUID.new(0x33d9a761_u32, 0x90c8_u16, 0x11d0_u16, StaticArray[0xbd_u8, 0x43_u8, 0x0_u8, 0xa0_u8, 0xc9_u8, 0x11_u8, 0xce_u8, 0x86_u8])
  DMOCATEGORY_VIDEO_DECODER = LibC::GUID.new(0x4a69b442_u32, 0x28be_u16, 0x4991_u16, StaticArray[0x96_u8, 0x9c_u8, 0xb5_u8, 0x0_u8, 0xad_u8, 0xf5_u8, 0xd8_u8, 0xa8_u8])
  DMOCATEGORY_VIDEO_ENCODER = LibC::GUID.new(0x33d9a760_u32, 0x90c8_u16, 0x11d0_u16, StaticArray[0xbd_u8, 0x43_u8, 0x0_u8, 0xa0_u8, 0xc9_u8, 0x11_u8, 0xce_u8, 0x86_u8])
  DMOCATEGORY_AUDIO_EFFECT = LibC::GUID.new(0xf3602b3f_u32, 0x592_u16, 0x48df_u16, StaticArray[0xa4_u8, 0xcd_u8, 0x67_u8, 0x47_u8, 0x21_u8, 0xe7_u8, 0xeb_u8, 0xeb_u8])
  DMOCATEGORY_VIDEO_EFFECT = LibC::GUID.new(0xd990ee14_u32, 0x776c_u16, 0x4723_u16, StaticArray[0xbe_u8, 0x46_u8, 0x3d_u8, 0xa2_u8, 0xf5_u8, 0x6f_u8, 0x10_u8, 0xb9_u8])
  DMOCATEGORY_AUDIO_CAPTURE_EFFECT = LibC::GUID.new(0xf665aaba_u32, 0x3e09_u16, 0x4920_u16, StaticArray[0xaa_u8, 0x5f_u8, 0x21_u8, 0x98_u8, 0x11_u8, 0x14_u8, 0x8f_u8, 0x9_u8])
  DMOCATEGORY_ACOUSTIC_ECHO_CANCEL = LibC::GUID.new(0xbf963d80_u32, 0xc559_u16, 0x11d0_u16, StaticArray[0x8a_u8, 0x2b_u8, 0x0_u8, 0xa0_u8, 0xc9_u8, 0x25_u8, 0x5a_u8, 0xc1_u8])
  DMOCATEGORY_AUDIO_NOISE_SUPPRESS = LibC::GUID.new(0xe07f903f_u32, 0x62fd_u16, 0x4e60_u16, StaticArray[0x8c_u8, 0xdd_u8, 0xde_u8, 0xa7_u8, 0x23_u8, 0x66_u8, 0x65_u8, 0xb5_u8])
  DMOCATEGORY_AGC = LibC::GUID.new(0xe88c9ba0_u32, 0xc557_u16, 0x11d0_u16, StaticArray[0x8a_u8, 0x2b_u8, 0x0_u8, 0xa0_u8, 0xc9_u8, 0x25_u8, 0x5a_u8, 0xc1_u8])

  enum DMO_INPUT_DATA_BUFFER_FLAGS_
    DMO_INPUT_DATA_BUFFERF_SYNCPOINT = 1_i32
    DMO_INPUT_DATA_BUFFERF_TIME = 2_i32
    DMO_INPUT_DATA_BUFFERF_TIMELENGTH = 4_i32
    DMO_INPUT_DATA_BUFFERF_DISCONTINUITY = 8_i32
  end
  enum DMO_OUTPUT_DATA_BUFFER_FLAGS_
    DMO_OUTPUT_DATA_BUFFERF_SYNCPOINT = 1_i32
    DMO_OUTPUT_DATA_BUFFERF_TIME = 2_i32
    DMO_OUTPUT_DATA_BUFFERF_TIMELENGTH = 4_i32
    DMO_OUTPUT_DATA_BUFFERF_DISCONTINUITY = 8_i32
    DMO_OUTPUT_DATA_BUFFERF_INCOMPLETE = 16777216_i32
  end
  enum DMO_INPUT_STATUS_FLAGS_
    DMO_INPUT_STATUSF_ACCEPT_DATA = 1_i32
  end
  enum DMO_INPUT_STREAM_INFO_FLAGS_
    DMO_INPUT_STREAMF_WHOLE_SAMPLES = 1_i32
    DMO_INPUT_STREAMF_SINGLE_SAMPLE_PER_BUFFER = 2_i32
    DMO_INPUT_STREAMF_FIXED_SAMPLE_SIZE = 4_i32
    DMO_INPUT_STREAMF_HOLDS_BUFFERS = 8_i32
  end
  enum DMO_OUTPUT_STREAM_INFO_FLAGS_
    DMO_OUTPUT_STREAMF_WHOLE_SAMPLES = 1_i32
    DMO_OUTPUT_STREAMF_SINGLE_SAMPLE_PER_BUFFER = 2_i32
    DMO_OUTPUT_STREAMF_FIXED_SAMPLE_SIZE = 4_i32
    DMO_OUTPUT_STREAMF_DISCARDABLE = 8_i32
    DMO_OUTPUT_STREAMF_OPTIONAL = 16_i32
  end
  enum DMO_SET_TYPE_FLAGS_
    DMO_SET_TYPEF_TEST_ONLY = 1_i32
    DMO_SET_TYPEF_CLEAR = 2_i32
  end
  enum DMO_PROCESS_OUTPUT_FLAGS_
    DMO_PROCESS_OUTPUT_DISCARD_WHEN_NO_BUFFER = 1_i32
  end
  enum DMO_INPLACE_PROCESS_FLAGS_
    DMO_INPLACE_NORMAL = 0_i32
    DMO_INPLACE_ZERO = 1_i32
  end
  enum DMO_QUALITY_STATUS_FLAGS_
    DMO_QUALITY_STATUS_ENABLED = 1_i32
  end
  enum DMO_VIDEO_OUTPUT_STREAM_FLAGS_
    DMO_VOSF_NEEDS_PREVIOUS_SAMPLE = 1_i32
  end
  enum DMO_REGISTER_FLAGS
    DMO_REGISTERF_IS_KEYED = 1_i32
  end
  enum DMO_ENUM_FLAGS
    DMO_ENUMF_INCLUDE_KEYED = 1_i32
  end

  @[Extern]
  struct DMO_MEDIA_TYPE
    property majortype : LibC::GUID
    property subtype : LibC::GUID
    property bFixedSizeSamples : Win32cr::Foundation::BOOL
    property bTemporalCompression : Win32cr::Foundation::BOOL
    property lSampleSize : UInt32
    property formattype : LibC::GUID
    property pUnk : Void*
    property cbFormat : UInt32
    property pbFormat : UInt8*
    def initialize(@majortype : LibC::GUID, @subtype : LibC::GUID, @bFixedSizeSamples : Win32cr::Foundation::BOOL, @bTemporalCompression : Win32cr::Foundation::BOOL, @lSampleSize : UInt32, @formattype : LibC::GUID, @pUnk : Void*, @cbFormat : UInt32, @pbFormat : UInt8*)
    end
  end

  @[Extern]
  struct DMO_OUTPUT_DATA_BUFFER
    property pBuffer : Void*
    property dwStatus : UInt32
    property rtTimestamp : Int64
    property rtTimelength : Int64
    def initialize(@pBuffer : Void*, @dwStatus : UInt32, @rtTimestamp : Int64, @rtTimelength : Int64)
    end
  end

  @[Extern]
  struct DMO_PARTIAL_MEDIATYPE
    property type__ : LibC::GUID
    property subtype : LibC::GUID
    def initialize(@type__ : LibC::GUID, @subtype : LibC::GUID)
    end
  end

  @[Extern]
  struct IMediaBufferVtable
    getter query_interface : Proc(IMediaBuffer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMediaBuffer*, UInt32)
    getter release : Proc(IMediaBuffer*, UInt32)
    getter set_length : Proc(IMediaBuffer*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_max_length : Proc(IMediaBuffer*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_buffer_and_length : Proc(IMediaBuffer*, UInt8**, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_length, @get_max_length, @get_buffer_and_length)
    end
  end

  @[Extern]
  struct IMediaBuffer
    GUID = LibC::GUID.new(0x59eff8b9_u32, 0x938c_u16, 0x4a26_u16, StaticArray[0x82_u8, 0xf2_u8, 0x95_u8, 0xcb_u8, 0x84_u8, 0xcd_u8, 0xc8_u8, 0x37_u8])
    getter lpVtbl : IMediaBufferVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMediaBuffer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMediaBuffer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMediaBuffer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_length(this : IMediaBuffer*, cbLength : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_length.call(this, cbLength)
    end
    def get_max_length(this : IMediaBuffer*, pcbMaxLength : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_max_length.call(this, pcbMaxLength)
    end
    def get_buffer_and_length(this : IMediaBuffer*, ppBuffer : UInt8**, pcbLength : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer_and_length.call(this, ppBuffer, pcbLength)
    end

  end

  @[Extern]
  struct IMediaObjectVtable
    getter query_interface : Proc(IMediaObject*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMediaObject*, UInt32)
    getter release : Proc(IMediaObject*, UInt32)
    getter get_stream_count : Proc(IMediaObject*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_input_stream_info : Proc(IMediaObject*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_output_stream_info : Proc(IMediaObject*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_input_type : Proc(IMediaObject*, UInt32, UInt32, Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, Win32cr::Foundation::HRESULT)
    getter get_output_type : Proc(IMediaObject*, UInt32, UInt32, Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, Win32cr::Foundation::HRESULT)
    getter set_input_type : Proc(IMediaObject*, UInt32, Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_output_type : Proc(IMediaObject*, UInt32, Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_input_current_type : Proc(IMediaObject*, UInt32, Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, Win32cr::Foundation::HRESULT)
    getter get_output_current_type : Proc(IMediaObject*, UInt32, Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, Win32cr::Foundation::HRESULT)
    getter get_input_size_info : Proc(IMediaObject*, UInt32, UInt32*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_output_size_info : Proc(IMediaObject*, UInt32, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_input_max_latency : Proc(IMediaObject*, UInt32, Int64*, Win32cr::Foundation::HRESULT)
    getter set_input_max_latency : Proc(IMediaObject*, UInt32, Int64, Win32cr::Foundation::HRESULT)
    getter flush : Proc(IMediaObject*, Win32cr::Foundation::HRESULT)
    getter discontinuity : Proc(IMediaObject*, UInt32, Win32cr::Foundation::HRESULT)
    getter allocate_streaming_resources : Proc(IMediaObject*, Win32cr::Foundation::HRESULT)
    getter free_streaming_resources : Proc(IMediaObject*, Win32cr::Foundation::HRESULT)
    getter get_input_status : Proc(IMediaObject*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter process_input : Proc(IMediaObject*, UInt32, Void*, UInt32, Int64, Int64, Win32cr::Foundation::HRESULT)
    getter process_output : Proc(IMediaObject*, UInt32, UInt32, Win32cr::Media::DxMediaObjects::DMO_OUTPUT_DATA_BUFFER*, UInt32*, Win32cr::Foundation::HRESULT)
    getter lock : Proc(IMediaObject*, Int32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_stream_count, @get_input_stream_info, @get_output_stream_info, @get_input_type, @get_output_type, @set_input_type, @set_output_type, @get_input_current_type, @get_output_current_type, @get_input_size_info, @get_output_size_info, @get_input_max_latency, @set_input_max_latency, @flush, @discontinuity, @allocate_streaming_resources, @free_streaming_resources, @get_input_status, @process_input, @process_output, @lock)
    end
  end

  @[Extern]
  struct IMediaObject
    GUID = LibC::GUID.new(0xd8ad0f58_u32, 0x5494_u16, 0x4102_u16, StaticArray[0x97_u8, 0xc5_u8, 0xec_u8, 0x79_u8, 0x8e_u8, 0x59_u8, 0xbc_u8, 0xf4_u8])
    getter lpVtbl : IMediaObjectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMediaObject*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMediaObject*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMediaObject*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_stream_count(this : IMediaObject*, pcInputStreams : UInt32*, pcOutputStreams : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream_count.call(this, pcInputStreams, pcOutputStreams)
    end
    def get_input_stream_info(this : IMediaObject*, dwInputStreamIndex : UInt32, pdwFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_stream_info.call(this, dwInputStreamIndex, pdwFlags)
    end
    def get_output_stream_info(this : IMediaObject*, dwOutputStreamIndex : UInt32, pdwFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_stream_info.call(this, dwOutputStreamIndex, pdwFlags)
    end
    def get_input_type(this : IMediaObject*, dwInputStreamIndex : UInt32, dwTypeIndex : UInt32, pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_type.call(this, dwInputStreamIndex, dwTypeIndex, pmt)
    end
    def get_output_type(this : IMediaObject*, dwOutputStreamIndex : UInt32, dwTypeIndex : UInt32, pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_type.call(this, dwOutputStreamIndex, dwTypeIndex, pmt)
    end
    def set_input_type(this : IMediaObject*, dwInputStreamIndex : UInt32, pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input_type.call(this, dwInputStreamIndex, pmt, dwFlags)
    end
    def set_output_type(this : IMediaObject*, dwOutputStreamIndex : UInt32, pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_output_type.call(this, dwOutputStreamIndex, pmt, dwFlags)
    end
    def get_input_current_type(this : IMediaObject*, dwInputStreamIndex : UInt32, pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_current_type.call(this, dwInputStreamIndex, pmt)
    end
    def get_output_current_type(this : IMediaObject*, dwOutputStreamIndex : UInt32, pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_current_type.call(this, dwOutputStreamIndex, pmt)
    end
    def get_input_size_info(this : IMediaObject*, dwInputStreamIndex : UInt32, pcbSize : UInt32*, pcbMaxLookahead : UInt32*, pcbAlignment : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_size_info.call(this, dwInputStreamIndex, pcbSize, pcbMaxLookahead, pcbAlignment)
    end
    def get_output_size_info(this : IMediaObject*, dwOutputStreamIndex : UInt32, pcbSize : UInt32*, pcbAlignment : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_size_info.call(this, dwOutputStreamIndex, pcbSize, pcbAlignment)
    end
    def get_input_max_latency(this : IMediaObject*, dwInputStreamIndex : UInt32, prtMaxLatency : Int64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_max_latency.call(this, dwInputStreamIndex, prtMaxLatency)
    end
    def set_input_max_latency(this : IMediaObject*, dwInputStreamIndex : UInt32, rtMaxLatency : Int64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input_max_latency.call(this, dwInputStreamIndex, rtMaxLatency)
    end
    def flush(this : IMediaObject*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.flush.call(this)
    end
    def discontinuity(this : IMediaObject*, dwInputStreamIndex : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discontinuity.call(this, dwInputStreamIndex)
    end
    def allocate_streaming_resources(this : IMediaObject*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.allocate_streaming_resources.call(this)
    end
    def free_streaming_resources(this : IMediaObject*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_streaming_resources.call(this)
    end
    def get_input_status(this : IMediaObject*, dwInputStreamIndex : UInt32, dwFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_status.call(this, dwInputStreamIndex, dwFlags)
    end
    def process_input(this : IMediaObject*, dwInputStreamIndex : UInt32, pBuffer : Void*, dwFlags : UInt32, rtTimestamp : Int64, rtTimelength : Int64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.process_input.call(this, dwInputStreamIndex, pBuffer, dwFlags, rtTimestamp, rtTimelength)
    end
    def process_output(this : IMediaObject*, dwFlags : UInt32, cOutputBufferCount : UInt32, pOutputBuffers : Win32cr::Media::DxMediaObjects::DMO_OUTPUT_DATA_BUFFER*, pdwStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.process_output.call(this, dwFlags, cOutputBufferCount, pOutputBuffers, pdwStatus)
    end
    def lock(this : IMediaObject*, bLock : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock.call(this, bLock)
    end

  end

  @[Extern]
  struct IEnumDMOVtable
    getter query_interface : Proc(IEnumDMO*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumDMO*, UInt32)
    getter release : Proc(IEnumDMO*, UInt32)
    getter next__ : Proc(IEnumDMO*, UInt32, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumDMO*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumDMO*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumDMO*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumDMO
    GUID = LibC::GUID.new(0x2c3cd98a_u32, 0x2bfa_u16, 0x4a53_u16, StaticArray[0x9c_u8, 0x27_u8, 0x52_u8, 0x49_u8, 0xba_u8, 0x64_u8, 0xba_u8, 0xf_u8])
    getter lpVtbl : IEnumDMOVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumDMO*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumDMO*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumDMO*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumDMO*, cItemsToFetch : UInt32, pCLSID : LibC::GUID*, names : Win32cr::Foundation::PWSTR*, pcItemsFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, cItemsToFetch, pCLSID, names, pcItemsFetched)
    end
    def skip(this : IEnumDMO*, cItemsToSkip : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, cItemsToSkip)
    end
    def reset(this : IEnumDMO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumDMO*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnum)
    end

  end

  @[Extern]
  struct IMediaObjectInPlaceVtable
    getter query_interface : Proc(IMediaObjectInPlace*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMediaObjectInPlace*, UInt32)
    getter release : Proc(IMediaObjectInPlace*, UInt32)
    getter process : Proc(IMediaObjectInPlace*, UInt32, UInt8*, Int64, UInt32, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IMediaObjectInPlace*, Void**, Win32cr::Foundation::HRESULT)
    getter get_latency : Proc(IMediaObjectInPlace*, Int64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @process, @clone, @get_latency)
    end
  end

  @[Extern]
  struct IMediaObjectInPlace
    GUID = LibC::GUID.new(0x651b9ad0_u32, 0xfc7_u16, 0x4aa9_u16, StaticArray[0x95_u8, 0x38_u8, 0xd8_u8, 0x99_u8, 0x31_u8, 0x1_u8, 0x7_u8, 0x41_u8])
    getter lpVtbl : IMediaObjectInPlaceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMediaObjectInPlace*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMediaObjectInPlace*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMediaObjectInPlace*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def process(this : IMediaObjectInPlace*, ulSize : UInt32, pData : UInt8*, refTimeStart : Int64, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.process.call(this, ulSize, pData, refTimeStart, dwFlags)
    end
    def clone(this : IMediaObjectInPlace*, ppMediaObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppMediaObject)
    end
    def get_latency(this : IMediaObjectInPlace*, pLatencyTime : Int64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_latency.call(this, pLatencyTime)
    end

  end

  @[Extern]
  struct IDMOQualityControlVtable
    getter query_interface : Proc(IDMOQualityControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDMOQualityControl*, UInt32)
    getter release : Proc(IDMOQualityControl*, UInt32)
    getter set_now : Proc(IDMOQualityControl*, Int64, Win32cr::Foundation::HRESULT)
    getter set_status : Proc(IDMOQualityControl*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_status : Proc(IDMOQualityControl*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_now, @set_status, @get_status)
    end
  end

  @[Extern]
  struct IDMOQualityControl
    GUID = LibC::GUID.new(0x65abea96_u32, 0xcf36_u16, 0x453f_u16, StaticArray[0xaf_u8, 0x8a_u8, 0x70_u8, 0x5e_u8, 0x98_u8, 0xf1_u8, 0x62_u8, 0x60_u8])
    getter lpVtbl : IDMOQualityControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDMOQualityControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDMOQualityControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDMOQualityControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_now(this : IDMOQualityControl*, rtNow : Int64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_now.call(this, rtNow)
    end
    def set_status(this : IDMOQualityControl*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_status.call(this, dwFlags)
    end
    def get_status(this : IDMOQualityControl*, pdwFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status.call(this, pdwFlags)
    end

  end

  @[Extern]
  struct IDMOVideoOutputOptimizationsVtable
    getter query_interface : Proc(IDMOVideoOutputOptimizations*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDMOVideoOutputOptimizations*, UInt32)
    getter release : Proc(IDMOVideoOutputOptimizations*, UInt32)
    getter query_operation_mode_preferences : Proc(IDMOVideoOutputOptimizations*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_operation_mode : Proc(IDMOVideoOutputOptimizations*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter get_current_operation_mode : Proc(IDMOVideoOutputOptimizations*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_current_sample_requirements : Proc(IDMOVideoOutputOptimizations*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_operation_mode_preferences, @set_operation_mode, @get_current_operation_mode, @get_current_sample_requirements)
    end
  end

  @[Extern]
  struct IDMOVideoOutputOptimizations
    GUID = LibC::GUID.new(0xbe8f4f4e_u32, 0x5b16_u16, 0x4d29_u16, StaticArray[0xb3_u8, 0x50_u8, 0x7f_u8, 0x6b_u8, 0x5d_u8, 0x92_u8, 0x98_u8, 0xac_u8])
    getter lpVtbl : IDMOVideoOutputOptimizationsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDMOVideoOutputOptimizations*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDMOVideoOutputOptimizations*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDMOVideoOutputOptimizations*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_operation_mode_preferences(this : IDMOVideoOutputOptimizations*, ulOutputStreamIndex : UInt32, pdwRequestedCapabilities : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_operation_mode_preferences.call(this, ulOutputStreamIndex, pdwRequestedCapabilities)
    end
    def set_operation_mode(this : IDMOVideoOutputOptimizations*, ulOutputStreamIndex : UInt32, dwEnabledFeatures : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_operation_mode.call(this, ulOutputStreamIndex, dwEnabledFeatures)
    end
    def get_current_operation_mode(this : IDMOVideoOutputOptimizations*, ulOutputStreamIndex : UInt32, pdwEnabledFeatures : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current_operation_mode.call(this, ulOutputStreamIndex, pdwEnabledFeatures)
    end
    def get_current_sample_requirements(this : IDMOVideoOutputOptimizations*, ulOutputStreamIndex : UInt32, pdwRequestedFeatures : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current_sample_requirements.call(this, ulOutputStreamIndex, pdwRequestedFeatures)
    end

  end

  def dMORegister(szName : Win32cr::Foundation::PWSTR, clsidDMO : LibC::GUID*, guidCategory : LibC::GUID*, dwFlags : UInt32, cInTypes : UInt32, pInTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*, cOutTypes : UInt32, pOutTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DMORegister(szName, clsidDMO, guidCategory, dwFlags, cInTypes, pInTypes, cOutTypes, pOutTypes), "msdmo.dll"
    {% end %}
  end

  def dMOUnregister(clsidDMO : LibC::GUID*, guidCategory : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DMOUnregister(clsidDMO, guidCategory), "msdmo.dll"
    {% end %}
  end

  def dMOEnum(guidCategory : LibC::GUID*, dwFlags : UInt32, cInTypes : UInt32, pInTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*, cOutTypes : UInt32, pOutTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DMOEnum(guidCategory, dwFlags, cInTypes, pInTypes, cOutTypes, pOutTypes, ppEnum), "msdmo.dll"
    {% end %}
  end

  def dMOGetTypes(clsidDMO : LibC::GUID*, ulInputTypesRequested : UInt32, pulInputTypesSupplied : UInt32*, pInputTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*, ulOutputTypesRequested : UInt32, pulOutputTypesSupplied : UInt32*, pOutputTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DMOGetTypes(clsidDMO, ulInputTypesRequested, pulInputTypesSupplied, pInputTypes, ulOutputTypesRequested, pulOutputTypesSupplied, pOutputTypes), "msdmo.dll"
    {% end %}
  end

  def dMOGetName(clsidDMO : LibC::GUID*, szName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DMOGetName(clsidDMO, szName), "msdmo.dll"
    {% end %}
  end

  def moInitMediaType(pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, cbFormat : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MoInitMediaType(pmt, cbFormat), "msdmo.dll"
    {% end %}
  end

  def moFreeMediaType(pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MoFreeMediaType(pmt), "msdmo.dll"
    {% end %}
  end

  def moCopyMediaType(pmtDest : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, pmtSrc : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MoCopyMediaType(pmtDest, pmtSrc), "msdmo.dll"
    {% end %}
  end

  def moCreateMediaType(ppmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE**, cbFormat : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MoCreateMediaType(ppmt, cbFormat), "msdmo.dll"
    {% end %}
  end

  def moDeleteMediaType(pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MoDeleteMediaType(pmt), "msdmo.dll"
    {% end %}
  end

  def moDuplicateMediaType(ppmtDest : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE**, pmtSrc : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MoDuplicateMediaType(ppmtDest, pmtSrc), "msdmo.dll"
    {% end %}
  end

  @[Link("msdmo")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun DMORegister(szName : Win32cr::Foundation::PWSTR, clsidDMO : LibC::GUID*, guidCategory : LibC::GUID*, dwFlags : UInt32, cInTypes : UInt32, pInTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*, cOutTypes : UInt32, pOutTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DMOUnregister(clsidDMO : LibC::GUID*, guidCategory : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DMOEnum(guidCategory : LibC::GUID*, dwFlags : UInt32, cInTypes : UInt32, pInTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*, cOutTypes : UInt32, pOutTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*, ppEnum : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DMOGetTypes(clsidDMO : LibC::GUID*, ulInputTypesRequested : UInt32, pulInputTypesSupplied : UInt32*, pInputTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*, ulOutputTypesRequested : UInt32, pulOutputTypesSupplied : UInt32*, pOutputTypes : Win32cr::Media::DxMediaObjects::DMO_PARTIAL_MEDIATYPE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DMOGetName(clsidDMO : LibC::GUID*, szName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MoInitMediaType(pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, cbFormat : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MoFreeMediaType(pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MoCopyMediaType(pmtDest : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*, pmtSrc : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MoCreateMediaType(ppmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE**, cbFormat : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MoDeleteMediaType(pmt : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MoDuplicateMediaType(ppmtDest : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE**, pmtSrc : Win32cr::Media::DxMediaObjects::DMO_MEDIA_TYPE*) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end