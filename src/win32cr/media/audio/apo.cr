require "./../../foundation.cr"
require "./../../system/com.cr"
require "./../audio.cr"
require "./../../ui/shell/properties_system.cr"

module Win32cr::Media::Audio::Apo
  extend self
  alias FNAPONOTIFICATIONCALLBACK = Proc(Win32cr::Media::Audio::Apo::APO_REG_PROPERTIES*, Void*, Win32cr::Foundation::HRESULT)

  APOERR_ALREADY_INITIALIZED = -2005073919_i32
  APOERR_NOT_INITIALIZED = -2005073918_i32
  APOERR_FORMAT_NOT_SUPPORTED = -2005073917_i32
  APOERR_INVALID_APO_CLSID = -2005073916_i32
  APOERR_BUFFERS_OVERLAP = -2005073915_i32
  APOERR_ALREADY_UNLOCKED = -2005073914_i32
  APOERR_NUM_CONNECTIONS_INVALID = -2005073913_i32
  APOERR_INVALID_OUTPUT_MAXFRAMECOUNT = -2005073912_i32
  APOERR_INVALID_CONNECTION_FORMAT = -2005073911_i32
  APOERR_APO_LOCKED = -2005073910_i32
  APOERR_INVALID_COEFFCOUNT = -2005073909_i32
  APOERR_INVALID_COEFFICIENT = -2005073908_i32
  APOERR_INVALID_CURVE_PARAM = -2005073907_i32
  APOERR_INVALID_INPUTID = -2005073906_i32
  AUDIO_MIN_FRAMERATE = 10.0
  AUDIO_MAX_FRAMERATE = 384000.0
  AUDIO_MIN_CHANNELS = 1_u32
  AUDIO_MAX_CHANNELS = 4096_u32
  PKEY_FX_Association = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 0_u32)
  PKEY_FX_PreMixEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 1_u32)
  PKEY_FX_PostMixEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 2_u32)
  PKEY_FX_UserInterfaceClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 3_u32)
  PKEY_FX_FriendlyName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 4_u32)
  PKEY_FX_StreamEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 5_u32)
  PKEY_FX_ModeEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 6_u32)
  PKEY_FX_EndpointEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 7_u32)
  PKEY_FX_KeywordDetector_StreamEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 8_u32)
  PKEY_FX_KeywordDetector_ModeEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 9_u32)
  PKEY_FX_KeywordDetector_EndpointEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 10_u32)
  PKEY_FX_Offload_StreamEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 11_u32)
  PKEY_FX_Offload_ModeEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 12_u32)
  PKEY_CompositeFX_StreamEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 13_u32)
  PKEY_CompositeFX_ModeEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 14_u32)
  PKEY_CompositeFX_EndpointEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 15_u32)
  PKEY_CompositeFX_KeywordDetector_StreamEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 16_u32)
  PKEY_CompositeFX_KeywordDetector_ModeEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 17_u32)
  PKEY_CompositeFX_KeywordDetector_EndpointEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 18_u32)
  PKEY_CompositeFX_Offload_StreamEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 19_u32)
  PKEY_CompositeFX_Offload_ModeEffectClsid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 20_u32)
  PKEY_FX_SupportAppLauncher = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 21_u32)
  PKEY_FX_SupportedFormats = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 22_u32)
  PKEY_FX_Enumerator = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 23_u32)
  PKEY_FX_VersionMajor = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 24_u32)
  PKEY_FX_VersionMinor = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 25_u32)
  PKEY_FX_Author = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 26_u32)
  PKEY_FX_ObjectId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 27_u32)
  PKEY_FX_State = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 28_u32)
  PKEY_FX_EffectPackSchema_Version = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 29_u32)
  PKEY_FX_ApplyToBluetooth = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 30_u32)
  PKEY_FX_ApplyToUsb = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 31_u32)
  PKEY_FX_ApplyToRender = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 32_u32)
  PKEY_FX_ApplyToCapture = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 33_u32)
  PKEY_FX_RequestSetAsDefault = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 34_u32)
  PKEY_FX_RequestSetAsDefaultPriority = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 35_u32)
  PKEY_FX_OEM_Preferred_EffectPack_Id = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd04e05a6_u32, 0x594b_u16, 0x4fb6_u16, StaticArray[0xa8_u8, 0xd_u8, 0x1_u8, 0xaf_u8, 0x5e_u8, 0xed_u8, 0x7d_u8, 0x1d_u8]), 36_u32)
  PKEY_SFX_ProcessingModes_Supported_For_Streaming = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 5_u32)
  PKEY_MFX_ProcessingModes_Supported_For_Streaming = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 6_u32)
  PKEY_EFX_ProcessingModes_Supported_For_Streaming = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 7_u32)
  PKEY_SFX_KeywordDetector_ProcessingModes_Supported_For_Streaming = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 8_u32)
  PKEY_MFX_KeywordDetector_ProcessingModes_Supported_For_Streaming = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 9_u32)
  PKEY_EFX_KeywordDetector_ProcessingModes_Supported_For_Streaming = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 10_u32)
  PKEY_SFX_Offload_ProcessingModes_Supported_For_Streaming = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 11_u32)
  PKEY_MFX_Offload_ProcessingModes_Supported_For_Streaming = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 12_u32)
  PKEY_APO_SWFallback_ProcessingModes = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xd3993a3f_u32, 0x99c2_u16, 0x4402_u16, StaticArray[0xb5_u8, 0xec_u8, 0xa9_u8, 0x2a_u8, 0x3_u8, 0x67_u8, 0x66_u8, 0x4b_u8]), 13_u32)
  PKEY_FX_EffectPack_Schema_V1 = LibC::GUID.new(0x7abf23d9_u32, 0x727e_u16, 0x4d0b_u16, StaticArray[0x86_u8, 0xa3_u8, 0xdd_u8, 0x50_u8, 0x1d_u8, 0x26_u8, 0x0_u8, 0x1_u8])
  SID_AudioProcessingObjectRTQueue = LibC::GUID.new(0x458c1a1f_u32, 0x6899_u16, 0x4c12_u16, StaticArray[0x99_u8, 0xac_u8, 0xe2_u8, 0xe6_u8, 0xac_u8, 0x25_u8, 0x31_u8, 0x4_u8])
  SID_AudioProcessingObjectLoggingService = LibC::GUID.new(0x8b8008af_u32, 0x9f9_u16, 0x456e_u16, StaticArray[0xa1_u8, 0x73_u8, 0xbd_u8, 0xb5_u8, 0x84_u8, 0x99_u8, 0xbc_u8, 0xe7_u8])
  PKEY_AudioEnvironment_SpatialAudioActive = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4afb7b88_u32, 0xa653_u16, 0x44a5_u16, StaticArray[0x99_u8, 0xdb_u8, 0x68_u8, 0x7f_u8, 0xd7_u8, 0x4a_u8, 0xf0_u8, 0xbb_u8]), 2_u32)
  AUDIOMEDIATYPE_EQUAL_FORMAT_TYPES = 2_u32
  AUDIOMEDIATYPE_EQUAL_FORMAT_DATA = 4_u32
  AUDIOMEDIATYPE_EQUAL_FORMAT_USER_DATA = 8_u32

  enum APO_BUFFER_FLAGS
    BUFFER_INVALID = 0_i32
    BUFFER_VALID = 1_i32
    BUFFER_SILENT = 2_i32
  end
  enum APO_CONNECTION_BUFFER_TYPE
    APO_CONNECTION_BUFFER_TYPE_ALLOCATED = 0_i32
    APO_CONNECTION_BUFFER_TYPE_EXTERNAL = 1_i32
    APO_CONNECTION_BUFFER_TYPE_DEPENDANT = 2_i32
  end
  enum APO_FLAG
    APO_FLAG_NONE = 0_i32
    APO_FLAG_INPLACE = 1_i32
    APO_FLAG_SAMPLESPERFRAME_MUST_MATCH = 2_i32
    APO_FLAG_FRAMESPERSECOND_MUST_MATCH = 4_i32
    APO_FLAG_BITSPERSAMPLE_MUST_MATCH = 8_i32
    APO_FLAG_MIXER = 16_i32
    APO_FLAG_DEFAULT = 14_i32
  end
  enum AUDIO_FLOW_TYPE
    AUDIO_FLOW_PULL = 0_i32
    AUDIO_FLOW_PUSH = 1_i32
  end
  enum EAudioConstriction
    Eaudioconstrictionoff = 0_i32
    Eaudioconstriction48_16 = 1_i32
    Eaudioconstriction44_16 = 2_i32
    Eaudioconstriction14_14 = 3_i32
    Eaudioconstrictionmute = 4_i32
  end
  @[Flags]
  enum APO_REFERENCE_STREAM_PROPERTIES
    APO_REFERENCE_STREAM_PROPERTIES_NONE = 0_i32
    APO_REFERENCE_STREAM_PROPERTIES_POST_VOLUME_LOOPBACK = 1_i32
  end
  enum AUDIO_SYSTEMEFFECT_STATE
    AUDIO_SYSTEMEFFECT_STATE_OFF = 0_i32
    AUDIO_SYSTEMEFFECT_STATE_ON = 1_i32
  end
  enum APO_LOG_LEVEL
    APO_LOG_LEVEL_ALWAYS = 0_i32
    APO_LOG_LEVEL_CRITICAL = 1_i32
    APO_LOG_LEVEL_ERROR = 2_i32
    APO_LOG_LEVEL_WARNING = 3_i32
    APO_LOG_LEVEL_INFO = 4_i32
    APO_LOG_LEVEL_VERBOSE = 5_i32
  end
  enum APO_NOTIFICATION_TYPE
    APO_NOTIFICATION_TYPE_NONE = 0_i32
    APO_NOTIFICATION_TYPE_ENDPOINT_VOLUME = 1_i32
    APO_NOTIFICATION_TYPE_ENDPOINT_PROPERTY_CHANGE = 2_i32
    APO_NOTIFICATION_TYPE_SYSTEM_EFFECTS_PROPERTY_CHANGE = 3_i32
    APO_NOTIFICATION_TYPE_ENDPOINT_VOLUME2 = 4_i32
    APO_NOTIFICATION_TYPE_DEVICE_ORIENTATION = 5_i32
    APO_NOTIFICATION_TYPE_MICROPHONE_BOOST = 6_i32
    APO_NOTIFICATION_TYPE_AUDIO_ENVIRONMENT_STATE_CHANGE = 7_i32
  end
  enum DEVICE_ORIENTATION_TYPE
    DEVICE_NOT_ROTATED = 0_i32
    DEVICE_ROTATED_90_DEGREES_CLOCKWISE = 1_i32
    DEVICE_ROTATED_180_DEGREES_CLOCKWISE = 2_i32
    DEVICE_ROTATED_270_DEGREES_CLOCKWISE = 3_i32
  end

  @[Extern]
  struct UNCOMPRESSEDAUDIOFORMAT
    property guidFormatType : LibC::GUID
    property dwSamplesPerFrame : UInt32
    property dwBytesPerSampleContainer : UInt32
    property dwValidBitsPerSample : UInt32
    property fFramesPerSecond : Float32
    property dwChannelMask : UInt32
    def initialize(@guidFormatType : LibC::GUID, @dwSamplesPerFrame : UInt32, @dwBytesPerSampleContainer : UInt32, @dwValidBitsPerSample : UInt32, @fFramesPerSecond : Float32, @dwChannelMask : UInt32)
    end
  end

  @[Extern]
  struct APO_CONNECTION_PROPERTY
    property pBuffer : LibC::UIntPtrT
    property u32ValidFrameCount : UInt32
    property u32BufferFlags : Win32cr::Media::Audio::Apo::APO_BUFFER_FLAGS
    property u32Signature : UInt32
    def initialize(@pBuffer : LibC::UIntPtrT, @u32ValidFrameCount : UInt32, @u32BufferFlags : Win32cr::Media::Audio::Apo::APO_BUFFER_FLAGS, @u32Signature : UInt32)
    end
  end

  @[Extern]
  struct APO_CONNECTION_PROPERTY_V2
    property property : Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY
    property u64QPCTime : UInt64
    def initialize(@property : Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY, @u64QPCTime : UInt64)
    end
  end

  @[Extern]
  struct APO_CONNECTION_DESCRIPTOR
    property type__ : Win32cr::Media::Audio::Apo::APO_CONNECTION_BUFFER_TYPE
    property pBuffer : LibC::UIntPtrT
    property u32MaxFrameCount : UInt32
    property pFormat : Void*
    property u32Signature : UInt32
    def initialize(@type__ : Win32cr::Media::Audio::Apo::APO_CONNECTION_BUFFER_TYPE, @pBuffer : LibC::UIntPtrT, @u32MaxFrameCount : UInt32, @pFormat : Void*, @u32Signature : UInt32)
    end
  end

  @[Extern]
  struct APO_REG_PROPERTIES
    property clsid : LibC::GUID
    property flags : Win32cr::Media::Audio::Apo::APO_FLAG
    property szFriendlyName : UInt16[256]
    property szCopyrightInfo : UInt16[256]
    property u32MajorVersion : UInt32
    property u32MinorVersion : UInt32
    property u32MinInputConnections : UInt32
    property u32MaxInputConnections : UInt32
    property u32MinOutputConnections : UInt32
    property u32MaxOutputConnections : UInt32
    property u32MaxInstances : UInt32
    property u32NumAPOInterfaces : UInt32
    property iidAPOInterfaceList : LibC::GUID[1]
    def initialize(@clsid : LibC::GUID, @flags : Win32cr::Media::Audio::Apo::APO_FLAG, @szFriendlyName : UInt16[256], @szCopyrightInfo : UInt16[256], @u32MajorVersion : UInt32, @u32MinorVersion : UInt32, @u32MinInputConnections : UInt32, @u32MaxInputConnections : UInt32, @u32MinOutputConnections : UInt32, @u32MaxOutputConnections : UInt32, @u32MaxInstances : UInt32, @u32NumAPOInterfaces : UInt32, @iidAPOInterfaceList : LibC::GUID[1])
    end
  end

  @[Extern]
  struct APOInitBaseStruct
    property cbSize : UInt32
    property clsid : LibC::GUID
    def initialize(@cbSize : UInt32, @clsid : LibC::GUID)
    end
  end

  @[Extern]
  struct APOInitSystemEffects
    property apo_init : Win32cr::Media::Audio::Apo::APOInitBaseStruct
    property pAPOEndpointProperties : Void*
    property pAPOSystemEffectsProperties : Void*
    property pReserved : Void*
    property pDeviceCollection : Void*
    def initialize(@apo_init : Win32cr::Media::Audio::Apo::APOInitBaseStruct, @pAPOEndpointProperties : Void*, @pAPOSystemEffectsProperties : Void*, @pReserved : Void*, @pDeviceCollection : Void*)
    end
  end

  @[Extern]
  struct APOInitSystemEffects2
    property apo_init : Win32cr::Media::Audio::Apo::APOInitBaseStruct
    property pAPOEndpointProperties : Void*
    property pAPOSystemEffectsProperties : Void*
    property pReserved : Void*
    property pDeviceCollection : Void*
    property nSoftwareIoDeviceInCollection : UInt32
    property nSoftwareIoConnectorIndex : UInt32
    property audio_processing_mode : LibC::GUID
    property initialize_for_discovery_only : Win32cr::Foundation::BOOL
    def initialize(@apo_init : Win32cr::Media::Audio::Apo::APOInitBaseStruct, @pAPOEndpointProperties : Void*, @pAPOSystemEffectsProperties : Void*, @pReserved : Void*, @pDeviceCollection : Void*, @nSoftwareIoDeviceInCollection : UInt32, @nSoftwareIoConnectorIndex : UInt32, @audio_processing_mode : LibC::GUID, @initialize_for_discovery_only : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  struct AudioFXExtensionParams
    property add_page_param : Win32cr::Foundation::LPARAM
    property pwstrEndpointID : Win32cr::Foundation::PWSTR
    property pFxProperties : Void*
    def initialize(@add_page_param : Win32cr::Foundation::LPARAM, @pwstrEndpointID : Win32cr::Foundation::PWSTR, @pFxProperties : Void*)
    end
  end

  @[Extern]
  struct AUDIO_SYSTEMEFFECT
    property id : LibC::GUID
    property canSetState : Win32cr::Foundation::BOOL
    property state : Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECT_STATE
    def initialize(@id : LibC::GUID, @canSetState : Win32cr::Foundation::BOOL, @state : Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECT_STATE)
    end
  end

  @[Extern]
  struct APOInitSystemEffects3
    property apo_init : Win32cr::Media::Audio::Apo::APOInitBaseStruct
    property pAPOEndpointProperties : Void*
    property pServiceProvider : Void*
    property pDeviceCollection : Void*
    property nSoftwareIoDeviceInCollection : UInt32
    property nSoftwareIoConnectorIndex : UInt32
    property audio_processing_mode : LibC::GUID
    property initialize_for_discovery_only : Win32cr::Foundation::BOOL
    def initialize(@apo_init : Win32cr::Media::Audio::Apo::APOInitBaseStruct, @pAPOEndpointProperties : Void*, @pServiceProvider : Void*, @pDeviceCollection : Void*, @nSoftwareIoDeviceInCollection : UInt32, @nSoftwareIoConnectorIndex : UInt32, @audio_processing_mode : LibC::GUID, @initialize_for_discovery_only : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  struct AcousticEchoCanceller_Reference_Input
    property apoInitSystemEffects : Win32cr::Media::Audio::Apo::APOInitSystemEffects3
    property streamProperties : Win32cr::Media::Audio::Apo::APO_REFERENCE_STREAM_PROPERTIES
    def initialize(@apoInitSystemEffects : Win32cr::Media::Audio::Apo::APOInitSystemEffects3, @streamProperties : Win32cr::Media::Audio::Apo::APO_REFERENCE_STREAM_PROPERTIES)
    end
  end

  @[Extern]
  struct AUDIO_ENDPOINT_VOLUME_CHANGE_NOTIFICATION
    property endpoint : Void*
    property volume : Win32cr::Media::Audio::AUDIO_VOLUME_NOTIFICATION_DATA*
    def initialize(@endpoint : Void*, @volume : Win32cr::Media::Audio::AUDIO_VOLUME_NOTIFICATION_DATA*)
    end
  end

  @[Extern]
  struct AUDIO_ENDPOINT_PROPERTY_CHANGE_NOTIFICATION
    property endpoint : Void*
    property propertyStore : Void*
    property propertyKey : Win32cr::Foundation::PROPERTYKEY
    def initialize(@endpoint : Void*, @propertyStore : Void*, @propertyKey : Win32cr::Foundation::PROPERTYKEY)
    end
  end

  @[Extern]
  struct AUDIO_SYSTEMEFFECTS_PROPERTY_CHANGE_NOTIFICATION
    property endpoint : Void*
    property propertyStoreContext : LibC::GUID
    property propertyStoreType : Win32cr::Media::Audio::AUDIO_SYSTEMEFFECTS_PROPERTYSTORE_TYPE
    property propertyStore : Void*
    property propertyKey : Win32cr::Foundation::PROPERTYKEY
    def initialize(@endpoint : Void*, @propertyStoreContext : LibC::GUID, @propertyStoreType : Win32cr::Media::Audio::AUDIO_SYSTEMEFFECTS_PROPERTYSTORE_TYPE, @propertyStore : Void*, @propertyKey : Win32cr::Foundation::PROPERTYKEY)
    end
  end

  @[Extern]
  struct AUDIO_VOLUME_NOTIFICATION_DATA2
    property notificationData : Win32cr::Media::Audio::AUDIO_VOLUME_NOTIFICATION_DATA*
    property masterVolumeInDb : Float32
    property volumeMinInDb : Float32
    property volumeMaxInDb : Float32
    property volumeIncrementInDb : Float32
    property step : UInt32
    property stepCount : UInt32
    property channelVolumesInDb : Float32[1]
    def initialize(@notificationData : Win32cr::Media::Audio::AUDIO_VOLUME_NOTIFICATION_DATA*, @masterVolumeInDb : Float32, @volumeMinInDb : Float32, @volumeMaxInDb : Float32, @volumeIncrementInDb : Float32, @step : UInt32, @stepCount : UInt32, @channelVolumesInDb : Float32[1])
    end
  end

  @[Extern]
  struct AUDIO_ENDPOINT_VOLUME_CHANGE_NOTIFICATION2
    property endpoint : Void*
    property volume : Win32cr::Media::Audio::Apo::AUDIO_VOLUME_NOTIFICATION_DATA2*
    def initialize(@endpoint : Void*, @volume : Win32cr::Media::Audio::Apo::AUDIO_VOLUME_NOTIFICATION_DATA2*)
    end
  end

  @[Extern]
  struct AUDIO_MICROPHONE_BOOST_NOTIFICATION
    property endpoint : Void*
    property eventContext : LibC::GUID
    property microphoneBoostEnabled : Win32cr::Foundation::BOOL
    property levelInDb : Float32
    property levelMinInDb : Float32
    property levelMaxInDb : Float32
    property levelStepInDb : Float32
    property muteSupported : Win32cr::Foundation::BOOL
    property mute : Win32cr::Foundation::BOOL
    def initialize(@endpoint : Void*, @eventContext : LibC::GUID, @microphoneBoostEnabled : Win32cr::Foundation::BOOL, @levelInDb : Float32, @levelMinInDb : Float32, @levelMaxInDb : Float32, @levelStepInDb : Float32, @muteSupported : Win32cr::Foundation::BOOL, @mute : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  struct AUDIO_ENVIRONMENT_STATE_CHANGE_NOTIFICATION
    property propertyStore : Void*
    property propertyKey : Win32cr::Foundation::PROPERTYKEY
    def initialize(@propertyStore : Void*, @propertyKey : Win32cr::Foundation::PROPERTYKEY)
    end
  end

  @[Extern]
  struct APO_NOTIFICATION
    property type__ : Win32cr::Media::Audio::Apo::APO_NOTIFICATION_TYPE
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property audioEndpointVolumeChange : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_VOLUME_CHANGE_NOTIFICATION
    property audioEndpointPropertyChange : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_PROPERTY_CHANGE_NOTIFICATION
    property audioSystemEffectsPropertyChange : Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECTS_PROPERTY_CHANGE_NOTIFICATION
    property audioEndpointVolumeChange2 : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_VOLUME_CHANGE_NOTIFICATION2
    property deviceOrientation : Win32cr::Media::Audio::Apo::DEVICE_ORIENTATION_TYPE
    property audioMicrophoneBoostChange : Win32cr::Media::Audio::Apo::AUDIO_MICROPHONE_BOOST_NOTIFICATION
    property audioEnvironmentChange : Win32cr::Media::Audio::Apo::AUDIO_ENVIRONMENT_STATE_CHANGE_NOTIFICATION
    def initialize(@audioEndpointVolumeChange : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_VOLUME_CHANGE_NOTIFICATION, @audioEndpointPropertyChange : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_PROPERTY_CHANGE_NOTIFICATION, @audioSystemEffectsPropertyChange : Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECTS_PROPERTY_CHANGE_NOTIFICATION, @audioEndpointVolumeChange2 : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_VOLUME_CHANGE_NOTIFICATION2, @deviceOrientation : Win32cr::Media::Audio::Apo::DEVICE_ORIENTATION_TYPE, @audioMicrophoneBoostChange : Win32cr::Media::Audio::Apo::AUDIO_MICROPHONE_BOOST_NOTIFICATION, @audioEnvironmentChange : Win32cr::Media::Audio::Apo::AUDIO_ENVIRONMENT_STATE_CHANGE_NOTIFICATION)
    end
    end

    def initialize(@type__ : Win32cr::Media::Audio::Apo::APO_NOTIFICATION_TYPE, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct AUDIO_ENDPOINT_VOLUME_APO_NOTIFICATION_DESCRIPTOR
    property device : Void*
    def initialize(@device : Void*)
    end
  end

  @[Extern]
  struct AUDIO_ENDPOINT_PROPERTY_CHANGE_APO_NOTIFICATION_DESCRIPTOR
    property device : Void*
    def initialize(@device : Void*)
    end
  end

  @[Extern]
  struct AUDIO_SYSTEMEFFECTS_PROPERTY_CHANGE_APO_NOTIFICATION_DESCRIPTOR
    property device : Void*
    property propertyStoreContext : LibC::GUID
    def initialize(@device : Void*, @propertyStoreContext : LibC::GUID)
    end
  end

  @[Extern]
  struct AUDIO_MICROPHONE_BOOST_APO_NOTIFICATION_DESCRIPTOR
    property device : Void*
    def initialize(@device : Void*)
    end
  end

  @[Extern]
  struct APO_NOTIFICATION_DESCRIPTOR
    property type__ : Win32cr::Media::Audio::Apo::APO_NOTIFICATION_TYPE
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property audioEndpointVolume : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_VOLUME_APO_NOTIFICATION_DESCRIPTOR
    property audioEndpointPropertyChange : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_PROPERTY_CHANGE_APO_NOTIFICATION_DESCRIPTOR
    property audioSystemEffectsPropertyChange : Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECTS_PROPERTY_CHANGE_APO_NOTIFICATION_DESCRIPTOR
    property audioMicrophoneBoost : Win32cr::Media::Audio::Apo::AUDIO_MICROPHONE_BOOST_APO_NOTIFICATION_DESCRIPTOR
    def initialize(@audioEndpointVolume : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_VOLUME_APO_NOTIFICATION_DESCRIPTOR, @audioEndpointPropertyChange : Win32cr::Media::Audio::Apo::AUDIO_ENDPOINT_PROPERTY_CHANGE_APO_NOTIFICATION_DESCRIPTOR, @audioSystemEffectsPropertyChange : Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECTS_PROPERTY_CHANGE_APO_NOTIFICATION_DESCRIPTOR, @audioMicrophoneBoost : Win32cr::Media::Audio::Apo::AUDIO_MICROPHONE_BOOST_APO_NOTIFICATION_DESCRIPTOR)
    end
    end

    def initialize(@type__ : Win32cr::Media::Audio::Apo::APO_NOTIFICATION_TYPE, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct IAudioMediaTypeVtable
    getter query_interface : Proc(IAudioMediaType*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioMediaType*, UInt32)
    getter release : Proc(IAudioMediaType*, UInt32)
    getter is_compressed_format : Proc(IAudioMediaType*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter is_equal : Proc(IAudioMediaType*, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_audio_format : Proc(IAudioMediaType*, Win32cr::Media::Audio::WAVEFORMATEX*)
    getter get_uncompressed_audio_format : Proc(IAudioMediaType*, Win32cr::Media::Audio::Apo::UNCOMPRESSEDAUDIOFORMAT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @is_compressed_format, @is_equal, @get_audio_format, @get_uncompressed_audio_format)
    end
  end

  @[Extern]
  struct IAudioMediaType
    GUID = LibC::GUID.new(0x4e997f73_u32, 0xb71f_u16, 0x4798_u16, StaticArray[0x87_u8, 0x3b_u8, 0xed_u8, 0x7d_u8, 0xfc_u8, 0xf1_u8, 0x5b_u8, 0x4d_u8])
    getter lpVtbl : IAudioMediaTypeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioMediaType*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioMediaType*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioMediaType*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def is_compressed_format(this : IAudioMediaType*, pfCompressed : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_compressed_format.call(this, pfCompressed)
    end
    def is_equal(this : IAudioMediaType*, pIAudioType : Void*, pdwFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_equal.call(this, pIAudioType, pdwFlags)
    end
    def get_audio_format(this : IAudioMediaType*) : Win32cr::Media::Audio::WAVEFORMATEX*
      @lpVtbl.try &.value.get_audio_format.call(this)
    end
    def get_uncompressed_audio_format(this : IAudioMediaType*, pUncompressedAudioFormat : Win32cr::Media::Audio::Apo::UNCOMPRESSEDAUDIOFORMAT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_uncompressed_audio_format.call(this, pUncompressedAudioFormat)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectRTVtable
    getter query_interface : Proc(IAudioProcessingObjectRT*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObjectRT*, UInt32)
    getter release : Proc(IAudioProcessingObjectRT*, UInt32)
    getter apo_process : Proc(IAudioProcessingObjectRT*, UInt32, Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY**, UInt32, Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY**, Void)
    getter calc_input_frames : Proc(IAudioProcessingObjectRT*, UInt32, UInt32)
    getter calc_output_frames : Proc(IAudioProcessingObjectRT*, UInt32, UInt32)
    def initialize(@query_interface, @add_ref, @release, @apo_process, @calc_input_frames, @calc_output_frames)
    end
  end

  @[Extern]
  struct IAudioProcessingObjectRT
    GUID = LibC::GUID.new(0x9e1d6a6d_u32, 0xddbc_u16, 0x4e95_u16, StaticArray[0xa4_u8, 0xc7_u8, 0xad_u8, 0x64_u8, 0xba_u8, 0x37_u8, 0x84_u8, 0x6c_u8])
    getter lpVtbl : IAudioProcessingObjectRTVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObjectRT*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObjectRT*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObjectRT*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def apo_process(this : IAudioProcessingObjectRT*, u32NumInputConnections : UInt32, ppInputConnections : Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY**, u32NumOutputConnections : UInt32, ppOutputConnections : Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY**) : Void
      @lpVtbl.try &.value.apo_process.call(this, u32NumInputConnections, ppInputConnections, u32NumOutputConnections, ppOutputConnections)
    end
    def calc_input_frames(this : IAudioProcessingObjectRT*, u32OutputFrameCount : UInt32) : UInt32
      @lpVtbl.try &.value.calc_input_frames.call(this, u32OutputFrameCount)
    end
    def calc_output_frames(this : IAudioProcessingObjectRT*, u32InputFrameCount : UInt32) : UInt32
      @lpVtbl.try &.value.calc_output_frames.call(this, u32InputFrameCount)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectVBRVtable
    getter query_interface : Proc(IAudioProcessingObjectVBR*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObjectVBR*, UInt32)
    getter release : Proc(IAudioProcessingObjectVBR*, UInt32)
    getter calc_max_input_frames : Proc(IAudioProcessingObjectVBR*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter calc_max_output_frames : Proc(IAudioProcessingObjectVBR*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @calc_max_input_frames, @calc_max_output_frames)
    end
  end

  @[Extern]
  struct IAudioProcessingObjectVBR
    GUID = LibC::GUID.new(0x7ba1db8f_u32, 0x78ad_u16, 0x49cd_u16, StaticArray[0x95_u8, 0x91_u8, 0xf7_u8, 0x9d_u8, 0x80_u8, 0xa1_u8, 0x7c_u8, 0x81_u8])
    getter lpVtbl : IAudioProcessingObjectVBRVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObjectVBR*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObjectVBR*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObjectVBR*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def calc_max_input_frames(this : IAudioProcessingObjectVBR*, u32MaxOutputFrameCount : UInt32, pu32InputFrameCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.calc_max_input_frames.call(this, u32MaxOutputFrameCount, pu32InputFrameCount)
    end
    def calc_max_output_frames(this : IAudioProcessingObjectVBR*, u32MaxInputFrameCount : UInt32, pu32OutputFrameCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.calc_max_output_frames.call(this, u32MaxInputFrameCount, pu32OutputFrameCount)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectConfigurationVtable
    getter query_interface : Proc(IAudioProcessingObjectConfiguration*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObjectConfiguration*, UInt32)
    getter release : Proc(IAudioProcessingObjectConfiguration*, UInt32)
    getter lock_for_process : Proc(IAudioProcessingObjectConfiguration*, UInt32, Win32cr::Media::Audio::Apo::APO_CONNECTION_DESCRIPTOR**, UInt32, Win32cr::Media::Audio::Apo::APO_CONNECTION_DESCRIPTOR**, Win32cr::Foundation::HRESULT)
    getter unlock_for_process : Proc(IAudioProcessingObjectConfiguration*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @lock_for_process, @unlock_for_process)
    end
  end

  @[Extern]
  struct IAudioProcessingObjectConfiguration
    GUID = LibC::GUID.new(0xe5ed805_u32, 0xaba6_u16, 0x49c3_u16, StaticArray[0x8f_u8, 0x9a_u8, 0x2b_u8, 0x8c_u8, 0x88_u8, 0x9c_u8, 0x4f_u8, 0xa8_u8])
    getter lpVtbl : IAudioProcessingObjectConfigurationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObjectConfiguration*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObjectConfiguration*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObjectConfiguration*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def lock_for_process(this : IAudioProcessingObjectConfiguration*, u32NumInputConnections : UInt32, ppInputConnections : Win32cr::Media::Audio::Apo::APO_CONNECTION_DESCRIPTOR**, u32NumOutputConnections : UInt32, ppOutputConnections : Win32cr::Media::Audio::Apo::APO_CONNECTION_DESCRIPTOR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_for_process.call(this, u32NumInputConnections, ppInputConnections, u32NumOutputConnections, ppOutputConnections)
    end
    def unlock_for_process(this : IAudioProcessingObjectConfiguration*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_for_process.call(this)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectVtable
    getter query_interface : Proc(IAudioProcessingObject*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObject*, UInt32)
    getter release : Proc(IAudioProcessingObject*, UInt32)
    getter reset : Proc(IAudioProcessingObject*, Win32cr::Foundation::HRESULT)
    getter get_latency : Proc(IAudioProcessingObject*, Int64*, Win32cr::Foundation::HRESULT)
    getter get_registration_properties : Proc(IAudioProcessingObject*, Win32cr::Media::Audio::Apo::APO_REG_PROPERTIES**, Win32cr::Foundation::HRESULT)
    getter initialize__ : Proc(IAudioProcessingObject*, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter is_input_format_supported : Proc(IAudioProcessingObject*, Void*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter is_output_format_supported : Proc(IAudioProcessingObject*, Void*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter get_input_channel_count : Proc(IAudioProcessingObject*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @reset, @get_latency, @get_registration_properties, @initialize__, @is_input_format_supported, @is_output_format_supported, @get_input_channel_count)
    end
  end

  @[Extern]
  struct IAudioProcessingObject
    GUID = LibC::GUID.new(0xfd7f2b29_u32, 0x24d0_u16, 0x4b5c_u16, StaticArray[0xb1_u8, 0x77_u8, 0x59_u8, 0x2c_u8, 0x39_u8, 0xf9_u8, 0xca_u8, 0x10_u8])
    getter lpVtbl : IAudioProcessingObjectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObject*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObject*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObject*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def reset(this : IAudioProcessingObject*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def get_latency(this : IAudioProcessingObject*, pTime : Int64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_latency.call(this, pTime)
    end
    def get_registration_properties(this : IAudioProcessingObject*, ppRegProps : Win32cr::Media::Audio::Apo::APO_REG_PROPERTIES**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_registration_properties.call(this, ppRegProps)
    end
    def initialize__(this : IAudioProcessingObject*, cbDataSize : UInt32, pbyData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, cbDataSize, pbyData)
    end
    def is_input_format_supported(this : IAudioProcessingObject*, pOppositeFormat : Void*, pRequestedInputFormat : Void*, ppSupportedInputFormat : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_input_format_supported.call(this, pOppositeFormat, pRequestedInputFormat, ppSupportedInputFormat)
    end
    def is_output_format_supported(this : IAudioProcessingObject*, pOppositeFormat : Void*, pRequestedOutputFormat : Void*, ppSupportedOutputFormat : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_output_format_supported.call(this, pOppositeFormat, pRequestedOutputFormat, ppSupportedOutputFormat)
    end
    def get_input_channel_count(this : IAudioProcessingObject*, pu32ChannelCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_channel_count.call(this, pu32ChannelCount)
    end

  end

  @[Extern]
  struct IAudioDeviceModulesClientVtable
    getter query_interface : Proc(IAudioDeviceModulesClient*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioDeviceModulesClient*, UInt32)
    getter release : Proc(IAudioDeviceModulesClient*, UInt32)
    getter set_audio_device_modules_manager : Proc(IAudioDeviceModulesClient*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_audio_device_modules_manager)
    end
  end

  @[Extern]
  struct IAudioDeviceModulesClient
    GUID = LibC::GUID.new(0x98f37dac_u32, 0xd0b6_u16, 0x49f5_u16, StaticArray[0x89_u8, 0x6a_u8, 0xaa_u8, 0x4d_u8, 0x16_u8, 0x9a_u8, 0x4c_u8, 0x48_u8])
    getter lpVtbl : IAudioDeviceModulesClientVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioDeviceModulesClient*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioDeviceModulesClient*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioDeviceModulesClient*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_audio_device_modules_manager(this : IAudioDeviceModulesClient*, pAudioDeviceModulesManager : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_audio_device_modules_manager.call(this, pAudioDeviceModulesManager)
    end

  end

  @[Extern]
  struct IAudioSystemEffectsVtable
    getter query_interface : Proc(IAudioSystemEffects*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioSystemEffects*, UInt32)
    getter release : Proc(IAudioSystemEffects*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IAudioSystemEffects
    GUID = LibC::GUID.new(0x5fa00f27_u32, 0xadd6_u16, 0x499a_u16, StaticArray[0x8a_u8, 0x9d_u8, 0x6b_u8, 0x98_u8, 0x52_u8, 0x1f_u8, 0xa7_u8, 0x5b_u8])
    getter lpVtbl : IAudioSystemEffectsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioSystemEffects*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioSystemEffects*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioSystemEffects*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IAudioSystemEffects2Vtable
    getter query_interface : Proc(IAudioSystemEffects2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioSystemEffects2*, UInt32)
    getter release : Proc(IAudioSystemEffects2*, UInt32)
    getter get_effects_list : Proc(IAudioSystemEffects2*, LibC::GUID**, UInt32*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_effects_list)
    end
  end

  @[Extern]
  struct IAudioSystemEffects2
    GUID = LibC::GUID.new(0xbafe99d2_u32, 0x7436_u16, 0x44ce_u16, StaticArray[0x9e_u8, 0xe_u8, 0x4d_u8, 0x89_u8, 0xaf_u8, 0xbf_u8, 0xff_u8, 0x56_u8])
    getter lpVtbl : IAudioSystemEffects2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioSystemEffects2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioSystemEffects2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioSystemEffects2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_effects_list(this : IAudioSystemEffects2*, ppEffectsIds : LibC::GUID**, pcEffects : UInt32*, event : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_effects_list.call(this, ppEffectsIds, pcEffects, event)
    end

  end

  @[Extern]
  struct IAudioSystemEffectsCustomFormatsVtable
    getter query_interface : Proc(IAudioSystemEffectsCustomFormats*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioSystemEffectsCustomFormats*, UInt32)
    getter release : Proc(IAudioSystemEffectsCustomFormats*, UInt32)
    getter get_format_count : Proc(IAudioSystemEffectsCustomFormats*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_format : Proc(IAudioSystemEffectsCustomFormats*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_format_representation : Proc(IAudioSystemEffectsCustomFormats*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_format_count, @get_format, @get_format_representation)
    end
  end

  @[Extern]
  struct IAudioSystemEffectsCustomFormats
    GUID = LibC::GUID.new(0xb1176e34_u32, 0xbb7f_u16, 0x4f05_u16, StaticArray[0xbe_u8, 0xbd_u8, 0x1b_u8, 0x18_u8, 0xa5_u8, 0x34_u8, 0xe0_u8, 0x97_u8])
    getter lpVtbl : IAudioSystemEffectsCustomFormatsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioSystemEffectsCustomFormats*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioSystemEffectsCustomFormats*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioSystemEffectsCustomFormats*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_format_count(this : IAudioSystemEffectsCustomFormats*, pcFormats : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format_count.call(this, pcFormats)
    end
    def get_format(this : IAudioSystemEffectsCustomFormats*, nFormat : UInt32, ppFormat : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format.call(this, nFormat, ppFormat)
    end
    def get_format_representation(this : IAudioSystemEffectsCustomFormats*, nFormat : UInt32, ppwstrFormatRep : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format_representation.call(this, nFormat, ppwstrFormatRep)
    end

  end

  @[Extern]
  struct IApoAuxiliaryInputConfigurationVtable
    getter query_interface : Proc(IApoAuxiliaryInputConfiguration*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IApoAuxiliaryInputConfiguration*, UInt32)
    getter release : Proc(IApoAuxiliaryInputConfiguration*, UInt32)
    getter add_auxiliary_input : Proc(IApoAuxiliaryInputConfiguration*, UInt32, UInt32, UInt8*, Win32cr::Media::Audio::Apo::APO_CONNECTION_DESCRIPTOR*, Win32cr::Foundation::HRESULT)
    getter remove_auxiliary_input : Proc(IApoAuxiliaryInputConfiguration*, UInt32, Win32cr::Foundation::HRESULT)
    getter is_input_format_supported : Proc(IApoAuxiliaryInputConfiguration*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_auxiliary_input, @remove_auxiliary_input, @is_input_format_supported)
    end
  end

  @[Extern]
  struct IApoAuxiliaryInputConfiguration
    GUID = LibC::GUID.new(0x4ceb0aab_u32, 0xfa19_u16, 0x48ed_u16, StaticArray[0xa8_u8, 0x57_u8, 0x87_u8, 0x77_u8, 0x1a_u8, 0xe1_u8, 0xb7_u8, 0x68_u8])
    getter lpVtbl : IApoAuxiliaryInputConfigurationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IApoAuxiliaryInputConfiguration*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IApoAuxiliaryInputConfiguration*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IApoAuxiliaryInputConfiguration*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_auxiliary_input(this : IApoAuxiliaryInputConfiguration*, dwInputId : UInt32, cbDataSize : UInt32, pbyData : UInt8*, pInputConnection : Win32cr::Media::Audio::Apo::APO_CONNECTION_DESCRIPTOR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_auxiliary_input.call(this, dwInputId, cbDataSize, pbyData, pInputConnection)
    end
    def remove_auxiliary_input(this : IApoAuxiliaryInputConfiguration*, dwInputId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_auxiliary_input.call(this, dwInputId)
    end
    def is_input_format_supported(this : IApoAuxiliaryInputConfiguration*, pRequestedInputFormat : Void*, ppSupportedInputFormat : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_input_format_supported.call(this, pRequestedInputFormat, ppSupportedInputFormat)
    end

  end

  @[Extern]
  struct IApoAuxiliaryInputRTVtable
    getter query_interface : Proc(IApoAuxiliaryInputRT*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IApoAuxiliaryInputRT*, UInt32)
    getter release : Proc(IApoAuxiliaryInputRT*, UInt32)
    getter accept_input : Proc(IApoAuxiliaryInputRT*, UInt32, Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY*, Void)
    def initialize(@query_interface, @add_ref, @release, @accept_input)
    end
  end

  @[Extern]
  struct IApoAuxiliaryInputRT
    GUID = LibC::GUID.new(0xf851809c_u32, 0xc177_u16, 0x49a0_u16, StaticArray[0xb1_u8, 0xb2_u8, 0xb6_u8, 0x6f_u8, 0x1_u8, 0x79_u8, 0x43_u8, 0xab_u8])
    getter lpVtbl : IApoAuxiliaryInputRTVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IApoAuxiliaryInputRT*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IApoAuxiliaryInputRT*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IApoAuxiliaryInputRT*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def accept_input(this : IApoAuxiliaryInputRT*, dwInputId : UInt32, pInputConnection : Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY*) : Void
      @lpVtbl.try &.value.accept_input.call(this, dwInputId, pInputConnection)
    end

  end

  @[Extern]
  struct IApoAcousticEchoCancellationVtable
    getter query_interface : Proc(IApoAcousticEchoCancellation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IApoAcousticEchoCancellation*, UInt32)
    getter release : Proc(IApoAcousticEchoCancellation*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IApoAcousticEchoCancellation
    GUID = LibC::GUID.new(0x25385759_u32, 0x3236_u16, 0x4101_u16, StaticArray[0xa9_u8, 0x43_u8, 0x25_u8, 0x69_u8, 0x3d_u8, 0xfb_u8, 0x5d_u8, 0x2d_u8])
    getter lpVtbl : IApoAcousticEchoCancellationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IApoAcousticEchoCancellation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IApoAcousticEchoCancellation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IApoAcousticEchoCancellation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IApoAcousticEchoCancellation2Vtable
    getter query_interface : Proc(IApoAcousticEchoCancellation2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IApoAcousticEchoCancellation2*, UInt32)
    getter release : Proc(IApoAcousticEchoCancellation2*, UInt32)
    getter get_desired_reference_stream_properties : Proc(IApoAcousticEchoCancellation2*, Win32cr::Media::Audio::Apo::APO_REFERENCE_STREAM_PROPERTIES*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_desired_reference_stream_properties)
    end
  end

  @[Extern]
  struct IApoAcousticEchoCancellation2
    GUID = LibC::GUID.new(0xf235855f_u32, 0xf06d_u16, 0x45b3_u16, StaticArray[0xa6_u8, 0x3f_u8, 0xee_u8, 0x4b_u8, 0x71_u8, 0x50_u8, 0x9d_u8, 0xc2_u8])
    getter lpVtbl : IApoAcousticEchoCancellation2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IApoAcousticEchoCancellation2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IApoAcousticEchoCancellation2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IApoAcousticEchoCancellation2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_desired_reference_stream_properties(this : IApoAcousticEchoCancellation2*, pProperties : Win32cr::Media::Audio::Apo::APO_REFERENCE_STREAM_PROPERTIES*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_desired_reference_stream_properties.call(this, pProperties)
    end

  end

  @[Extern]
  struct IAudioSystemEffects3Vtable
    getter query_interface : Proc(IAudioSystemEffects3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioSystemEffects3*, UInt32)
    getter release : Proc(IAudioSystemEffects3*, UInt32)
    getter get_effects_list : Proc(IAudioSystemEffects3*, LibC::GUID**, UInt32*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HRESULT)
    getter get_controllable_system_effects_list : Proc(IAudioSystemEffects3*, Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECT**, UInt32*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HRESULT)
    getter set_audio_system_effect_state : Proc(IAudioSystemEffects3*, LibC::GUID, Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECT_STATE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_effects_list, @get_controllable_system_effects_list, @set_audio_system_effect_state)
    end
  end

  @[Extern]
  struct IAudioSystemEffects3
    GUID = LibC::GUID.new(0xc58b31cd_u32, 0xfc6a_u16, 0x4255_u16, StaticArray[0xbc_u8, 0x1f_u8, 0xad_u8, 0x29_u8, 0xbb_u8, 0xa_u8, 0x4a_u8, 0x17_u8])
    getter lpVtbl : IAudioSystemEffects3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioSystemEffects3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioSystemEffects3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioSystemEffects3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_effects_list(this : IAudioSystemEffects3*, ppEffectsIds : LibC::GUID**, pcEffects : UInt32*, event : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_effects_list.call(this, ppEffectsIds, pcEffects, event)
    end
    def get_controllable_system_effects_list(this : IAudioSystemEffects3*, effects : Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECT**, numEffects : UInt32*, event : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_controllable_system_effects_list.call(this, effects, numEffects, event)
    end
    def set_audio_system_effect_state(this : IAudioSystemEffects3*, effectId : LibC::GUID, state : Win32cr::Media::Audio::Apo::AUDIO_SYSTEMEFFECT_STATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_audio_system_effect_state.call(this, effectId, state)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectRTQueueServiceVtable
    getter query_interface : Proc(IAudioProcessingObjectRTQueueService*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObjectRTQueueService*, UInt32)
    getter release : Proc(IAudioProcessingObjectRTQueueService*, UInt32)
    getter get_real_time_work_queue : Proc(IAudioProcessingObjectRTQueueService*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_real_time_work_queue)
    end
  end

  @[Extern]
  struct IAudioProcessingObjectRTQueueService
    GUID = LibC::GUID.new(0xacd65e2f_u32, 0x955b_u16, 0x4b57_u16, StaticArray[0xb9_u8, 0xbf_u8, 0xac_u8, 0x29_u8, 0x7b_u8, 0xb7_u8, 0x52_u8, 0xc9_u8])
    getter lpVtbl : IAudioProcessingObjectRTQueueServiceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObjectRTQueueService*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObjectRTQueueService*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObjectRTQueueService*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_real_time_work_queue(this : IAudioProcessingObjectRTQueueService*, workQueueId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_real_time_work_queue.call(this, workQueueId)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectLoggingServiceVtable
    getter query_interface : Proc(IAudioProcessingObjectLoggingService*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObjectLoggingService*, UInt32)
    getter release : Proc(IAudioProcessingObjectLoggingService*, UInt32)
    getter apo_log : Proc(IAudioProcessingObjectLoggingService*, Win32cr::Media::Audio::Apo::APO_LOG_LEVEL, Win32cr::Foundation::PWSTR, Void)
    def initialize(@query_interface, @add_ref, @release, @apo_log)
    end
  end

  @[Extern]
  struct IAudioProcessingObjectLoggingService
    GUID = LibC::GUID.new(0x698f0107_u32, 0x1745_u16, 0x4708_u16, StaticArray[0x95_u8, 0xa5_u8, 0xd8_u8, 0x44_u8, 0x78_u8, 0xa6_u8, 0x2a_u8, 0x65_u8])
    getter lpVtbl : IAudioProcessingObjectLoggingServiceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObjectLoggingService*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObjectLoggingService*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObjectLoggingService*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def apo_log(this : IAudioProcessingObjectLoggingService*, level : Win32cr::Media::Audio::Apo::APO_LOG_LEVEL, format : Win32cr::Foundation::PWSTR) : Void
      @lpVtbl.try &.value.apo_log.call(this, level, format)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectPreferredFormatSupportVtable
    getter query_interface : Proc(IAudioProcessingObjectPreferredFormatSupport*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObjectPreferredFormatSupport*, UInt32)
    getter release : Proc(IAudioProcessingObjectPreferredFormatSupport*, UInt32)
    getter get_preferred_input_format : Proc(IAudioProcessingObjectPreferredFormatSupport*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter get_preferred_output_format : Proc(IAudioProcessingObjectPreferredFormatSupport*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_preferred_input_format, @get_preferred_output_format)
    end
  end

  @[Extern]
  struct IAudioProcessingObjectPreferredFormatSupport
    GUID = LibC::GUID.new(0x51cbd3c4_u32, 0xf1f3_u16, 0x4d2f_u16, StaticArray[0xa0_u8, 0xe1_u8, 0x7e_u8, 0x9c_u8, 0x4d_u8, 0xd0_u8, 0xfe_u8, 0xb3_u8])
    getter lpVtbl : IAudioProcessingObjectPreferredFormatSupportVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObjectPreferredFormatSupport*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObjectPreferredFormatSupport*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObjectPreferredFormatSupport*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_preferred_input_format(this : IAudioProcessingObjectPreferredFormatSupport*, outputFormat : Void*, preferredFormat : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_preferred_input_format.call(this, outputFormat, preferredFormat)
    end
    def get_preferred_output_format(this : IAudioProcessingObjectPreferredFormatSupport*, inputFormat : Void*, preferredFormat : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_preferred_output_format.call(this, inputFormat, preferredFormat)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectNotificationsVtable
    getter query_interface : Proc(IAudioProcessingObjectNotifications*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObjectNotifications*, UInt32)
    getter release : Proc(IAudioProcessingObjectNotifications*, UInt32)
    getter get_apo_notification_registration_info : Proc(IAudioProcessingObjectNotifications*, Win32cr::Media::Audio::Apo::APO_NOTIFICATION_DESCRIPTOR**, UInt32*, Win32cr::Foundation::HRESULT)
    getter handle_notification : Proc(IAudioProcessingObjectNotifications*, Win32cr::Media::Audio::Apo::APO_NOTIFICATION*, Void)
    def initialize(@query_interface, @add_ref, @release, @get_apo_notification_registration_info, @handle_notification)
    end
  end

  @[Extern]
  struct IAudioProcessingObjectNotifications
    GUID = LibC::GUID.new(0x56b0c76f_u32, 0x2fd_u16, 0x4b21_u16, StaticArray[0xa5_u8, 0x2e_u8, 0x9f_u8, 0x82_u8, 0x19_u8, 0xfc_u8, 0x86_u8, 0xe4_u8])
    getter lpVtbl : IAudioProcessingObjectNotificationsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObjectNotifications*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObjectNotifications*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObjectNotifications*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_apo_notification_registration_info(this : IAudioProcessingObjectNotifications*, apoNotifications : Win32cr::Media::Audio::Apo::APO_NOTIFICATION_DESCRIPTOR**, count : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_apo_notification_registration_info.call(this, apoNotifications, count)
    end
    def handle_notification(this : IAudioProcessingObjectNotifications*, apoNotification : Win32cr::Media::Audio::Apo::APO_NOTIFICATION*) : Void
      @lpVtbl.try &.value.handle_notification.call(this, apoNotification)
    end

  end

  @[Extern]
  struct IAudioProcessingObjectNotifications2Vtable
    getter query_interface : Proc(IAudioProcessingObjectNotifications2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioProcessingObjectNotifications2*, UInt32)
    getter release : Proc(IAudioProcessingObjectNotifications2*, UInt32)
    getter get_apo_notification_registration_info : Proc(IAudioProcessingObjectNotifications2*, Win32cr::Media::Audio::Apo::APO_NOTIFICATION_DESCRIPTOR**, UInt32*, Win32cr::Foundation::HRESULT)
    getter handle_notification : Proc(IAudioProcessingObjectNotifications2*, Win32cr::Media::Audio::Apo::APO_NOTIFICATION*, Void)
    getter get_apo_notification_registration_info2 : Proc(IAudioProcessingObjectNotifications2*, Win32cr::Media::Audio::Apo::APO_NOTIFICATION_TYPE, Win32cr::Media::Audio::Apo::APO_NOTIFICATION_DESCRIPTOR**, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_apo_notification_registration_info, @handle_notification, @get_apo_notification_registration_info2)
    end
  end

  @[Extern]
  struct IAudioProcessingObjectNotifications2
    GUID = LibC::GUID.new(0xca2cfbde_u32, 0xa9d6_u16, 0x4eb0_u16, StaticArray[0xbc_u8, 0x95_u8, 0xc4_u8, 0xd0_u8, 0x26_u8, 0xb3_u8, 0x80_u8, 0xf0_u8])
    getter lpVtbl : IAudioProcessingObjectNotifications2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioProcessingObjectNotifications2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioProcessingObjectNotifications2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioProcessingObjectNotifications2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_apo_notification_registration_info(this : IAudioProcessingObjectNotifications2*, apoNotifications : Win32cr::Media::Audio::Apo::APO_NOTIFICATION_DESCRIPTOR**, count : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_apo_notification_registration_info.call(this, apoNotifications, count)
    end
    def handle_notification(this : IAudioProcessingObjectNotifications2*, apoNotification : Win32cr::Media::Audio::Apo::APO_NOTIFICATION*) : Void
      @lpVtbl.try &.value.handle_notification.call(this, apoNotification)
    end
    def get_apo_notification_registration_info2(this : IAudioProcessingObjectNotifications2*, maxApoNotificationTypeSupported : Win32cr::Media::Audio::Apo::APO_NOTIFICATION_TYPE, apoNotifications : Win32cr::Media::Audio::Apo::APO_NOTIFICATION_DESCRIPTOR**, count : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_apo_notification_registration_info2.call(this, maxApoNotificationTypeSupported, apoNotifications, count)
    end

  end

end