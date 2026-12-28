require "./../foundation.cr"
require "./../system/com.cr"
require "./../system/registry.cr"
require "./audio.cr"
require "./../system/variant.cr"
require "./../system/com/urlmon.cr"
require "./../libc_bridge.cr"

module Win32cr::Media::Speech
  extend self
  alias SPSTATEHANDLE = Void*
  alias SPWORDHANDLE = Void*
  alias SPRULEHANDLE = Void*
  alias SPGRAMMARHANDLE = Void*
  alias SPRECOCONTEXTHANDLE = Void*
  alias SPPHRASERULEHANDLE = Void*
  alias SPPHRASEPROPERTYHANDLE = Void*
  alias SPTRANSITIONID = Void*
  alias SPNOTIFYCALLBACK = Proc(Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Nil)

  SPDUI_EngineProperties = "EngineProperties"
  SPDUI_AddRemoveWord = "AddRemoveWord"
  SPDUI_UserTraining = "UserTraining"
  SPDUI_MicTraining = "MicTraining"
  SPDUI_RecoProfileProperties = "RecoProfileProperties"
  SPDUI_AudioProperties = "AudioProperties"
  SPDUI_AudioVolume = "AudioVolume"
  SPDUI_UserEnrollment = "UserEnrollment"
  SPDUI_ShareData = "ShareData"
  SPDUI_Tutorial = "Tutorial"
  SPREG_USER_ROOT = "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Speech"
  SPREG_LOCAL_MACHINE_ROOT = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech"
  SPCAT_AUDIOOUT = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\AudioOutput"
  SPCAT_AUDIOIN = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\AudioInput"
  SPCAT_VOICES = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\Voices"
  SPCAT_RECOGNIZERS = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\Recognizers"
  SPCAT_APPLEXICONS = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\AppLexicons"
  SPCAT_PHONECONVERTERS = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\PhoneConverters"
  SPCAT_TEXTNORMALIZERS = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\TextNormalizers"
  SPCAT_RECOPROFILES = "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Speech\\RecoProfiles"
  SPMMSYS_AUDIO_IN_TOKEN_ID = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\AudioInput\\TokenEnums\\MMAudioIn\\"
  SPMMSYS_AUDIO_OUT_TOKEN_ID = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\AudioOutput\\TokenEnums\\MMAudioOut\\"
  SPCURRENT_USER_LEXICON_TOKEN_ID = "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Speech\\CurrentUserLexicon"
  SPCURRENT_USER_SHORTCUT_TOKEN_ID = "HKEY_CURRENT_USER\\SOFTWARE\\Microsoft\\Speech\\CurrentUserShortcut"
  SPTOKENVALUE_CLSID = "CLSID"
  SPTOKENKEY_FILES = "Files"
  SPTOKENKEY_UI = "UI"
  SPTOKENKEY_ATTRIBUTES = "Attributes"
  SPTOKENKEY_RETAINEDAUDIO = "SecondsPerRetainedAudioEvent"
  SPTOKENKEY_AUDIO_LATENCY_WARNING = "LatencyWarningThreshold"
  SPTOKENKEY_AUDIO_LATENCY_TRUNCATE = "LatencyTruncateThreshold"
  SPTOKENKEY_AUDIO_LATENCY_UPDATE_INTERVAL = "LatencyUpdateInterval"
  SPVOICECATEGORY_TTSRATE = "DefaultTTSRate"
  SPPROP_RESOURCE_USAGE = "ResourceUsage"
  SPPROP_HIGH_CONFIDENCE_THRESHOLD = "HighConfidenceThreshold"
  SPPROP_NORMAL_CONFIDENCE_THRESHOLD = "NormalConfidenceThreshold"
  SPPROP_LOW_CONFIDENCE_THRESHOLD = "LowConfidenceThreshold"
  SPPROP_RESPONSE_SPEED = "ResponseSpeed"
  SPPROP_COMPLEX_RESPONSE_SPEED = "ComplexResponseSpeed"
  SPPROP_ADAPTATION_ON = "AdaptationOn"
  SPPROP_PERSISTED_BACKGROUND_ADAPTATION = "PersistedBackgroundAdaptation"
  SPPROP_PERSISTED_LANGUAGE_MODEL_ADAPTATION = "PersistedLanguageModelAdaptation"
  SPPROP_UX_IS_LISTENING = "UXIsListening"
  SPTOPIC_SPELLING = "Spelling"
  SPWILDCARD = "..."
  SPDICTATION = "*"
  SPINFDICTATION = "*+"
  SPREG_SAFE_USER_TOKENS = "HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Speech\\UserTokens"
  SP_LOW_CONFIDENCE = -1_i32
  SP_NORMAL_CONFIDENCE = 0_u32
  DEFAULT_WEIGHT = 1_u32
  SP_MAX_WORD_LENGTH = 128_u32
  SP_MAX_PRON_LENGTH = 384_u32
  SP_EMULATE_RESULT = 1073741824_u32
  SP_STREAMPOS_ASAP = 0_u32
  SP_STREAMPOS_REALTIME = -1_i32
  SPRP_NORMAL = 0_u32
  SP_MAX_LANGIDS = 20_u32
  SPRECOEXTENSION = "RecoExtension"
  SPALTERNATESCLSID = "AlternatesCLSID"
  SR_LOCALIZED_DESCRIPTION = "Description"
  SAPI_ERROR_BASE = 20480_u32
  Speech_Default_Weight = 1.0
  Speech_Max_Word_Length = 128_i32
  Speech_Max_Pron_Length = 384_i32
  Speech_StreamPos_Asap = 0_i32
  Speech_StreamPos_RealTime = -1_i32
  SpeechAllElements = -1_i32

  CLSID_SpNotifyTranslator = LibC::GUID.new(0xe2ae5372_u32, 0x5d40_u16, 0x11d2_u16, StaticArray[0x96_u8, 0xe_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])

  CLSID_SpObjectTokenCategory = LibC::GUID.new(0xa910187f_u32, 0xc7a_u16, 0x45ac_u16, StaticArray[0x92_u8, 0xcc_u8, 0x59_u8, 0xed_u8, 0xaf_u8, 0xb7_u8, 0x7b_u8, 0x53_u8])

  CLSID_SpObjectToken = LibC::GUID.new(0xef411752_u32, 0x3736_u16, 0x4cb4_u16, StaticArray[0x9c_u8, 0x8c_u8, 0x8e_u8, 0xf4_u8, 0xcc_u8, 0xb5_u8, 0x8e_u8, 0xfe_u8])

  CLSID_SpResourceManager = LibC::GUID.new(0x96749373_u32, 0x3391_u16, 0x11d2_u16, StaticArray[0x9e_u8, 0xe3_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x79_u8, 0x73_u8, 0x96_u8])

  CLSID_SpStreamFormatConverter = LibC::GUID.new(0x7013943a_u32, 0xe2ec_u16, 0x11d2_u16, StaticArray[0xa0_u8, 0x86_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xf9_u8, 0xb5_u8])

  CLSID_SpMMAudioEnum = LibC::GUID.new(0xab1890a0_u32, 0xe91f_u16, 0x11d2_u16, StaticArray[0xbb_u8, 0x91_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0xc0_u8])

  CLSID_SpMMAudioIn = LibC::GUID.new(0xcf3d2e50_u32, 0x53f2_u16, 0x11d2_u16, StaticArray[0x96_u8, 0xc_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])

  CLSID_SpMMAudioOut = LibC::GUID.new(0xa8c680eb_u32, 0x3d32_u16, 0x11d2_u16, StaticArray[0x9e_u8, 0xe7_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x79_u8, 0x73_u8, 0x96_u8])

  CLSID_SpStream = LibC::GUID.new(0x715d9c59_u32, 0x4442_u16, 0x11d2_u16, StaticArray[0x96_u8, 0x5_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])

  CLSID_SpVoice = LibC::GUID.new(0x96749377_u32, 0x3391_u16, 0x11d2_u16, StaticArray[0x9e_u8, 0xe3_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x79_u8, 0x73_u8, 0x96_u8])

  CLSID_SpSharedRecoContext = LibC::GUID.new(0x47206204_u32, 0x5eca_u16, 0x11d2_u16, StaticArray[0x96_u8, 0xf_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])

  CLSID_SpInprocRecognizer = LibC::GUID.new(0x41b89b6b_u32, 0x9399_u16, 0x11d2_u16, StaticArray[0x96_u8, 0x23_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])

  CLSID_SpSharedRecognizer = LibC::GUID.new(0x3bee4890_u32, 0x4fe9_u16, 0x4a37_u16, StaticArray[0x8c_u8, 0x1e_u8, 0x5e_u8, 0x7e_u8, 0x12_u8, 0x79_u8, 0x1c_u8, 0x1f_u8])

  CLSID_SpLexicon = LibC::GUID.new(0x655e396_u32, 0x25d0_u16, 0x11d3_u16, StaticArray[0x9c_u8, 0x26_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xf8_u8, 0x7c_u8])

  CLSID_SpUnCompressedLexicon = LibC::GUID.new(0xc9e37c15_u32, 0xdf92_u16, 0x4727_u16, StaticArray[0x85_u8, 0xd6_u8, 0x72_u8, 0xe5_u8, 0xee_u8, 0xb6_u8, 0x99_u8, 0x5a_u8])

  CLSID_SpCompressedLexicon = LibC::GUID.new(0x90903716_u32, 0x2f42_u16, 0x11d3_u16, StaticArray[0x9c_u8, 0x26_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xf8_u8, 0x7c_u8])

  CLSID_SpShortcut = LibC::GUID.new(0xd722f1a_u32, 0x9fcf_u16, 0x4e62_u16, StaticArray[0x96_u8, 0xd8_u8, 0x6d_u8, 0xf8_u8, 0xf0_u8, 0x1a_u8, 0x26_u8, 0xaa_u8])

  CLSID_SpPhoneConverter = LibC::GUID.new(0x9185f743_u32, 0x1143_u16, 0x4c28_u16, StaticArray[0x86_u8, 0xb5_u8, 0xbf_u8, 0xf1_u8, 0x4f_u8, 0x20_u8, 0xe5_u8, 0xc8_u8])

  CLSID_SpPhoneticAlphabetConverter = LibC::GUID.new(0x4f414126_u32, 0xdfe3_u16, 0x4629_u16, StaticArray[0x99_u8, 0xee_u8, 0x79_u8, 0x79_u8, 0x78_u8, 0x31_u8, 0x7e_u8, 0xad_u8])

  CLSID_SpNullPhoneConverter = LibC::GUID.new(0x455f24e9_u32, 0x7396_u16, 0x4a16_u16, StaticArray[0x97_u8, 0x15_u8, 0x7c_u8, 0xf_u8, 0xdb_u8, 0xe3_u8, 0xef_u8, 0xe3_u8])

  CLSID_SpTextSelectionInformation = LibC::GUID.new(0xf92030a_u32, 0xcbfd_u16, 0x4ab8_u16, StaticArray[0xa1_u8, 0x64_u8, 0xff_u8, 0x59_u8, 0x85_u8, 0x54_u8, 0x7f_u8, 0xf6_u8])

  CLSID_SpPhraseInfoBuilder = LibC::GUID.new(0xc23fc28d_u32, 0xc55f_u16, 0x4720_u16, StaticArray[0x8b_u8, 0x32_u8, 0x91_u8, 0xf7_u8, 0x3c_u8, 0x2b_u8, 0xd5_u8, 0xd1_u8])

  CLSID_SpAudioFormat = LibC::GUID.new(0x9ef96870_u32, 0xe160_u16, 0x4792_u16, StaticArray[0x82_u8, 0xd_u8, 0x48_u8, 0xcf_u8, 0x6_u8, 0x49_u8, 0xe4_u8, 0xec_u8])

  CLSID_SpWaveFormatEx = LibC::GUID.new(0xc79a574c_u32, 0x63be_u16, 0x44b9_u16, StaticArray[0x80_u8, 0x1f_u8, 0x28_u8, 0x3f_u8, 0x87_u8, 0xf8_u8, 0x98_u8, 0xbe_u8])

  CLSID_SpInProcRecoContext = LibC::GUID.new(0x73ad6842_u32, 0xace0_u16, 0x45e8_u16, StaticArray[0xa4_u8, 0xdd_u8, 0x87_u8, 0x95_u8, 0x88_u8, 0x1a_u8, 0x2c_u8, 0x2a_u8])

  CLSID_SpCustomStream = LibC::GUID.new(0x8dbef13f_u32, 0x1948_u16, 0x4aa8_u16, StaticArray[0x8c_u8, 0xf0_u8, 0x4_u8, 0x8e_u8, 0xeb_u8, 0xed_u8, 0x95_u8, 0xd8_u8])

  CLSID_SpFileStream = LibC::GUID.new(0x947812b3_u32, 0x2ae1_u16, 0x4644_u16, StaticArray[0xba_u8, 0x86_u8, 0x9e_u8, 0x90_u8, 0xde_u8, 0xd7_u8, 0xec_u8, 0x91_u8])

  CLSID_SpMemoryStream = LibC::GUID.new(0x5fb7ef7d_u32, 0xdff4_u16, 0x468a_u16, StaticArray[0xb6_u8, 0xb7_u8, 0x2f_u8, 0xcb_u8, 0xd1_u8, 0x88_u8, 0xf9_u8, 0x94_u8])

  CLSID_SpDataKey = LibC::GUID.new(0xd9f6ee60_u32, 0x58c9_u16, 0x458b_u16, StaticArray[0x88_u8, 0xe1_u8, 0x2f_u8, 0x90_u8, 0x8f_u8, 0xd7_u8, 0xf8_u8, 0x7c_u8])

  CLSID_SpObjectTokenEnum = LibC::GUID.new(0x3918d75f_u32, 0xacb_u16, 0x41f2_u16, StaticArray[0xb7_u8, 0x33_u8, 0x92_u8, 0xaa_u8, 0x15_u8, 0xbc_u8, 0xec_u8, 0xf6_u8])

  CLSID_SpPhraseBuilder = LibC::GUID.new(0x777b6bbd_u32, 0x2ff2_u16, 0x11d3_u16, StaticArray[0x88_u8, 0xfe_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xf9_u8, 0xb5_u8])

  CLSID_SpITNProcessor = LibC::GUID.new(0x12d73610_u32, 0xa1c9_u16, 0x11d3_u16, StaticArray[0xbc_u8, 0x90_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x72_u8, 0xdf_u8, 0x9f_u8])

  CLSID_SpGrammarCompiler = LibC::GUID.new(0xb1e29d59_u32, 0xa675_u16, 0x11d2_u16, StaticArray[0x83_u8, 0x2_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0xc0_u8])

  CLSID_SpW3CGrammarCompiler = LibC::GUID.new(0xd2c13906_u32, 0x51ef_u16, 0x454e_u16, StaticArray[0xbc_u8, 0x67_u8, 0xa5_u8, 0x24_u8, 0x75_u8, 0xff_u8, 0x7_u8, 0x4c_u8])

  CLSID_SpGramCompBackend = LibC::GUID.new(0xda93e903_u32, 0xc843_u16, 0x11d2_u16, StaticArray[0xa0_u8, 0x84_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xf9_u8, 0xb5_u8])

  enum SPDATAKEYLOCATION
    SPDKL_DefaultLocation = 0_i32
    SPDKL_CurrentUser = 1_i32
    SPDKL_LocalMachine = 2_i32
    SPDKL_CurrentConfig = 5_i32
  end
  enum SPSTREAMFORMAT
    SPSF_Default = -1_i32
    SPSF_NoAssignedFormat = 0_i32
    SPSF_Text = 1_i32
    SPSF_NonStandardFormat = 2_i32
    SPSF_ExtendedAudioFormat = 3_i32
    SPSF_8kHz8BitMono = 4_i32
    SPSF_8kHz8BitStereo = 5_i32
    SPSF_8kHz16BitMono = 6_i32
    SPSF_8kHz16BitStereo = 7_i32
    SPSF_11kHz8BitMono = 8_i32
    SPSF_11kHz8BitStereo = 9_i32
    SPSF_11kHz16BitMono = 10_i32
    SPSF_11kHz16BitStereo = 11_i32
    SPSF_12kHz8BitMono = 12_i32
    SPSF_12kHz8BitStereo = 13_i32
    SPSF_12kHz16BitMono = 14_i32
    SPSF_12kHz16BitStereo = 15_i32
    SPSF_16kHz8BitMono = 16_i32
    SPSF_16kHz8BitStereo = 17_i32
    SPSF_16kHz16BitMono = 18_i32
    SPSF_16kHz16BitStereo = 19_i32
    SPSF_22kHz8BitMono = 20_i32
    SPSF_22kHz8BitStereo = 21_i32
    SPSF_22kHz16BitMono = 22_i32
    SPSF_22kHz16BitStereo = 23_i32
    SPSF_24kHz8BitMono = 24_i32
    SPSF_24kHz8BitStereo = 25_i32
    SPSF_24kHz16BitMono = 26_i32
    SPSF_24kHz16BitStereo = 27_i32
    SPSF_32kHz8BitMono = 28_i32
    SPSF_32kHz8BitStereo = 29_i32
    SPSF_32kHz16BitMono = 30_i32
    SPSF_32kHz16BitStereo = 31_i32
    SPSF_44kHz8BitMono = 32_i32
    SPSF_44kHz8BitStereo = 33_i32
    SPSF_44kHz16BitMono = 34_i32
    SPSF_44kHz16BitStereo = 35_i32
    SPSF_48kHz8BitMono = 36_i32
    SPSF_48kHz8BitStereo = 37_i32
    SPSF_48kHz16BitMono = 38_i32
    SPSF_48kHz16BitStereo = 39_i32
    SPSF_TrueSpeech_8kHz1BitMono = 40_i32
    SPSF_CCITT_ALaw_8kHzMono = 41_i32
    SPSF_CCITT_ALaw_8kHzStereo = 42_i32
    SPSF_CCITT_ALaw_11kHzMono = 43_i32
    SPSF_CCITT_ALaw_11kHzStereo = 44_i32
    SPSF_CCITT_ALaw_22kHzMono = 45_i32
    SPSF_CCITT_ALaw_22kHzStereo = 46_i32
    SPSF_CCITT_ALaw_44kHzMono = 47_i32
    SPSF_CCITT_ALaw_44kHzStereo = 48_i32
    SPSF_CCITT_uLaw_8kHzMono = 49_i32
    SPSF_CCITT_uLaw_8kHzStereo = 50_i32
    SPSF_CCITT_uLaw_11kHzMono = 51_i32
    SPSF_CCITT_uLaw_11kHzStereo = 52_i32
    SPSF_CCITT_uLaw_22kHzMono = 53_i32
    SPSF_CCITT_uLaw_22kHzStereo = 54_i32
    SPSF_CCITT_uLaw_44kHzMono = 55_i32
    SPSF_CCITT_uLaw_44kHzStereo = 56_i32
    SPSF_ADPCM_8kHzMono = 57_i32
    SPSF_ADPCM_8kHzStereo = 58_i32
    SPSF_ADPCM_11kHzMono = 59_i32
    SPSF_ADPCM_11kHzStereo = 60_i32
    SPSF_ADPCM_22kHzMono = 61_i32
    SPSF_ADPCM_22kHzStereo = 62_i32
    SPSF_ADPCM_44kHzMono = 63_i32
    SPSF_ADPCM_44kHzStereo = 64_i32
    SPSF_GSM610_8kHzMono = 65_i32
    SPSF_GSM610_11kHzMono = 66_i32
    SPSF_GSM610_22kHzMono = 67_i32
    SPSF_GSM610_44kHzMono = 68_i32
    SPSF_NUM_FORMATS = 69_i32
  end
  enum SPEVENTLPARAMTYPE
    SPET_LPARAM_IS_UNDEFINED = 0_i32
    SPET_LPARAM_IS_TOKEN = 1_i32
    SPET_LPARAM_IS_OBJECT = 2_i32
    SPET_LPARAM_IS_POINTER = 3_i32
    SPET_LPARAM_IS_STRING = 4_i32
  end
  enum SPEVENTENUM
    SPEI_UNDEFINED = 0_i32
    SPEI_START_INPUT_STREAM = 1_i32
    SPEI_END_INPUT_STREAM = 2_i32
    SPEI_VOICE_CHANGE = 3_i32
    SPEI_TTS_BOOKMARK = 4_i32
    SPEI_WORD_BOUNDARY = 5_i32
    SPEI_PHONEME = 6_i32
    SPEI_SENTENCE_BOUNDARY = 7_i32
    SPEI_VISEME = 8_i32
    SPEI_TTS_AUDIO_LEVEL = 9_i32
    SPEI_TTS_PRIVATE = 15_i32
    SPEI_MIN_TTS = 1_i32
    SPEI_MAX_TTS = 15_i32
    SPEI_END_SR_STREAM = 34_i32
    SPEI_SOUND_START = 35_i32
    SPEI_SOUND_END = 36_i32
    SPEI_PHRASE_START = 37_i32
    SPEI_RECOGNITION = 38_i32
    SPEI_HYPOTHESIS = 39_i32
    SPEI_SR_BOOKMARK = 40_i32
    SPEI_PROPERTY_NUM_CHANGE = 41_i32
    SPEI_PROPERTY_STRING_CHANGE = 42_i32
    SPEI_FALSE_RECOGNITION = 43_i32
    SPEI_INTERFERENCE = 44_i32
    SPEI_REQUEST_UI = 45_i32
    SPEI_RECO_STATE_CHANGE = 46_i32
    SPEI_ADAPTATION = 47_i32
    SPEI_START_SR_STREAM = 48_i32
    SPEI_RECO_OTHER_CONTEXT = 49_i32
    SPEI_SR_AUDIO_LEVEL = 50_i32
    SPEI_SR_RETAINEDAUDIO = 51_i32
    SPEI_SR_PRIVATE = 52_i32
    SPEI_RESERVED4 = 53_i32
    SPEI_RESERVED5 = 54_i32
    SPEI_RESERVED6 = 55_i32
    SPEI_MIN_SR = 34_i32
    SPEI_MAX_SR = 55_i32
    SPEI_RESERVED1 = 30_i32
    SPEI_RESERVED2 = 33_i32
    SPEI_RESERVED3 = 63_i32
  end
  enum SPINTERFERENCE
    SPINTERFERENCE_NONE = 0_i32
    SPINTERFERENCE_NOISE = 1_i32
    SPINTERFERENCE_NOSIGNAL = 2_i32
    SPINTERFERENCE_TOOLOUD = 3_i32
    SPINTERFERENCE_TOOQUIET = 4_i32
    SPINTERFERENCE_TOOFAST = 5_i32
    SPINTERFERENCE_TOOSLOW = 6_i32
    SPINTERFERENCE_LATENCY_WARNING = 7_i32
    SPINTERFERENCE_LATENCY_TRUNCATE_BEGIN = 8_i32
    SPINTERFERENCE_LATENCY_TRUNCATE_END = 9_i32
  end
  enum SPENDSRSTREAMFLAGS
    SPESF_NONE = 0_i32
    SPESF_STREAM_RELEASED = 1_i32
    SPESF_EMULATED = 2_i32
  end
  enum SPVFEATURE
    SPVFEATURE_STRESSED = 1_i32
    SPVFEATURE_EMPHASIS = 2_i32
  end
  enum SPVISEMES
    SP_VISEME_0 = 0_i32
    SP_VISEME_1 = 1_i32
    SP_VISEME_2 = 2_i32
    SP_VISEME_3 = 3_i32
    SP_VISEME_4 = 4_i32
    SP_VISEME_5 = 5_i32
    SP_VISEME_6 = 6_i32
    SP_VISEME_7 = 7_i32
    SP_VISEME_8 = 8_i32
    SP_VISEME_9 = 9_i32
    SP_VISEME_10 = 10_i32
    SP_VISEME_11 = 11_i32
    SP_VISEME_12 = 12_i32
    SP_VISEME_13 = 13_i32
    SP_VISEME_14 = 14_i32
    SP_VISEME_15 = 15_i32
    SP_VISEME_16 = 16_i32
    SP_VISEME_17 = 17_i32
    SP_VISEME_18 = 18_i32
    SP_VISEME_19 = 19_i32
    SP_VISEME_20 = 20_i32
    SP_VISEME_21 = 21_i32
  end
  enum SPFILEMODE
    SPFM_OPEN_READONLY = 0_i32
    SPFM_OPEN_READWRITE = 1_i32
    SPFM_CREATE = 2_i32
    SPFM_CREATE_ALWAYS = 3_i32
    SPFM_NUM_MODES = 4_i32
  end
  enum SPAUDIOSTATE
    SPAS_CLOSED = 0_i32
    SPAS_STOP = 1_i32
    SPAS_PAUSE = 2_i32
    SPAS_RUN = 3_i32
  end
  enum SPDISPLAYATTRIBUTES
    SPAF_ONE_TRAILING_SPACE = 2_i32
    SPAF_TWO_TRAILING_SPACES = 4_i32
    SPAF_CONSUME_LEADING_SPACES = 8_i32
    SPAF_BUFFER_POSITION = 16_i32
    SPAF_ALL = 31_i32
    SPAF_USER_SPECIFIED = 128_i32
  end
  enum SPPHRASEPROPERTYUNIONTYPE
    SPPPUT_UNUSED = 0_i32
    SPPPUT_ARRAY_INDEX = 1_i32
  end
  enum SPSEMANTICFORMAT
    SPSMF_SAPI_PROPERTIES = 0_i32
    SPSMF_SRGS_SEMANTICINTERPRETATION_MS = 1_i32
    SPSMF_SRGS_SAPIPROPERTIES = 2_i32
    SPSMF_UPS = 4_i32
    SPSMF_SRGS_SEMANTICINTERPRETATION_W3C = 8_i32
  end
  enum SPVALUETYPE
    SPDF_PROPERTY = 1_i32
    SPDF_REPLACEMENT = 2_i32
    SPDF_RULE = 4_i32
    SPDF_DISPLAYTEXT = 8_i32
    SPDF_LEXICALFORM = 16_i32
    SPDF_PRONUNCIATION = 32_i32
    SPDF_AUDIO = 64_i32
    SPDF_ALTERNATES = 128_i32
    SPDF_ALL = 255_i32
  end
  enum SPPHRASERNG
    SPPR_ALL_ELEMENTS = -1_i32
  end
  enum SPRECOEVENTFLAGS
    SPREF_AutoPause = 1_i32
    SPREF_Emulated = 2_i32
    SPREF_SMLTimeout = 4_i32
    SPREF_ExtendableParse = 8_i32
    SPREF_ReSent = 16_i32
    SPREF_Hypothesis = 32_i32
    SPREF_FalseRecognition = 64_i32
  end
  enum SPPARTOFSPEECH
    SPPS_NotOverriden = -1_i32
    SPPS_Unknown = 0_i32
    SPPS_Noun = 4096_i32
    SPPS_Verb = 8192_i32
    SPPS_Modifier = 12288_i32
    SPPS_Function = 16384_i32
    SPPS_Interjection = 20480_i32
    SPPS_Noncontent = 24576_i32
    SPPS_LMA = 28672_i32
    SPPS_SuppressWord = 61440_i32
  end
  enum SPLEXICONTYPE
    Elextype_user = 1_i32
    Elextype_app = 2_i32
    Elextype_vendorlexicon = 4_i32
    Elextype_lettertosound = 8_i32
    Elextype_morphology = 16_i32
    Elextype_reserved4 = 32_i32
    Elextype_user_shortcut = 64_i32
    Elextype_reserved6 = 128_i32
    Elextype_reserved7 = 256_i32
    Elextype_reserved8 = 512_i32
    Elextype_reserved9 = 1024_i32
    Elextype_reserved10 = 2048_i32
    Elextype_private1 = 4096_i32
    Elextype_private2 = 8192_i32
    Elextype_private3 = 16384_i32
    Elextype_private4 = 32768_i32
    Elextype_private5 = 65536_i32
    Elextype_private6 = 131072_i32
    Elextype_private7 = 262144_i32
    Elextype_private8 = 524288_i32
    Elextype_private9 = 1048576_i32
    Elextype_private10 = 2097152_i32
    Elextype_private11 = 4194304_i32
    Elextype_private12 = 8388608_i32
    Elextype_private13 = 16777216_i32
    Elextype_private14 = 33554432_i32
    Elextype_private15 = 67108864_i32
    Elextype_private16 = 134217728_i32
    Elextype_private17 = 268435456_i32
    Elextype_private18 = 536870912_i32
    Elextype_private19 = 1073741824_i32
    Elextype_private20 = -2147483648_i32
  end
  enum SPWORDTYPE
    Ewordtype_added = 1_i32
    Ewordtype_deleted = 2_i32
  end
  enum SPPRONUNCIATIONFLAGS
    Epronflag_used = 1_i32
  end
  enum SPSHORTCUTTYPE
    SPSHT_NotOverriden = -1_i32
    SPSHT_Unknown = 0_i32
    SPSHT_EMAIL = 4096_i32
    SPSHT_OTHER = 8192_i32
    SPPS_RESERVED1 = 12288_i32
    SPPS_RESERVED2 = 16384_i32
    SPPS_RESERVED3 = 20480_i32
    SPPS_RESERVED4 = 61440_i32
  end
  enum SPVACTIONS
    SPVA_Speak = 0_i32
    SPVA_Silence = 1_i32
    SPVA_Pronounce = 2_i32
    SPVA_Bookmark = 3_i32
    SPVA_SpellOut = 4_i32
    SPVA_Section = 5_i32
    SPVA_ParseUnknownTag = 6_i32
  end
  enum SPRUNSTATE
    SPRS_DONE = 1_i32
    SPRS_IS_SPEAKING = 2_i32
  end
  enum SPVLIMITS
    SPMIN_VOLUME = 0_i32
    SPMAX_VOLUME = 100_i32
    SPMIN_RATE = -10_i32
    SPMAX_RATE = 10_i32
  end
  enum SPVPRIORITY
    SPVPRI_NORMAL = 0_i32
    SPVPRI_ALERT = 1_i32
    SPVPRI_OVER = 2_i32
  end
  enum SPEAKFLAGS
    SPF_DEFAULT = 0_i32
    SPF_ASYNC = 1_i32
    SPF_PURGEBEFORESPEAK = 2_i32
    SPF_IS_FILENAME = 4_i32
    SPF_IS_XML = 8_i32
    SPF_IS_NOT_XML = 16_i32
    SPF_PERSIST_XML = 32_i32
    SPF_NLP_SPEAK_PUNC = 64_i32
    SPF_PARSE_SAPI = 128_i32
    SPF_PARSE_SSML = 256_i32
    SPF_PARSE_AUTODETECT = 0_i32
    SPF_NLP_MASK = 64_i32
    SPF_PARSE_MASK = 384_i32
    SPF_VOICE_MASK = 511_i32
    SPF_UNUSED_FLAGS = -512_i32
  end
  enum SPXMLRESULTOPTIONS
    SPXRO_SML = 0_i32
    SPXRO_Alternates_SML = 1_i32
  end
  enum SPCOMMITFLAGS
    SPCF_NONE = 0_i32
    SPCF_ADD_TO_USER_LEXICON = 1_i32
    SPCF_DEFINITE_CORRECTION = 2_i32
  end
  enum SPWORDPRONOUNCEABLE
    SPWP_UNKNOWN_WORD_UNPRONOUNCEABLE = 0_i32
    SPWP_UNKNOWN_WORD_PRONOUNCEABLE = 1_i32
    SPWP_KNOWN_WORD_PRONOUNCEABLE = 2_i32
  end
  enum SPGRAMMARSTATE
    SPGS_DISABLED = 0_i32
    SPGS_ENABLED = 1_i32
    SPGS_EXCLUSIVE = 3_i32
  end
  enum SPCONTEXTSTATE
    SPCS_DISABLED = 0_i32
    SPCS_ENABLED = 1_i32
  end
  enum SPRULESTATE
    SPRS_INACTIVE = 0_i32
    SPRS_ACTIVE = 1_i32
    SPRS_ACTIVE_WITH_AUTO_PAUSE = 3_i32
    SPRS_ACTIVE_USER_DELIMITED = 4_i32
  end
  enum SPGRAMMARWORDTYPE
    SPWT_DISPLAY = 0_i32
    SPWT_LEXICAL = 1_i32
    SPWT_PRONUNCIATION = 2_i32
    SPWT_LEXICAL_NO_SPECIAL_CHARS = 3_i32
  end
  enum SPCFGRULEATTRIBUTES
    SPRAF_TopLevel = 1_i32
    SPRAF_Active = 2_i32
    SPRAF_Export = 4_i32
    SPRAF_Import = 8_i32
    SPRAF_Interpreter = 16_i32
    SPRAF_Dynamic = 32_i32
    SPRAF_Root = 64_i32
    SPRAF_AutoPause = 65536_i32
    SPRAF_UserDelimited = 131072_i32
  end
  enum SPLOADOPTIONS
    SPLO_STATIC = 0_i32
    SPLO_DYNAMIC = 1_i32
  end
  enum SPMATCHINGMODE
    AllWords = 0_i32
    Subsequence = 1_i32
    OrderedSubset = 3_i32
    SubsequenceContentRequired = 5_i32
    OrderedSubsetContentRequired = 7_i32
  end
  enum PHONETICALPHABET
    PA_Ipa = 0_i32
    PA_Ups = 1_i32
    PA_Sapi = 2_i32
  end
  enum SPBOOKMARKOPTIONS
    SPBO_NONE = 0_i32
    SPBO_PAUSE = 1_i32
    SPBO_AHEAD = 2_i32
    SPBO_TIME_UNITS = 4_i32
  end
  enum SPAUDIOOPTIONS
    SPAO_NONE = 0_i32
    SPAO_RETAIN_AUDIO = 1_i32
  end
  enum SPGRAMMAROPTIONS
    SPGO_SAPI = 1_i32
    SPGO_SRGS = 2_i32
    SPGO_UPS = 4_i32
    SPGO_SRGS_MS_SCRIPT = 8_i32
    SPGO_SRGS_W3C_SCRIPT = 256_i32
    SPGO_SRGS_STG_SCRIPT = 512_i32
    SPGO_SRGS_SCRIPT = 778_i32
    SPGO_FILE = 16_i32
    SPGO_HTTP = 32_i32
    SPGO_RES = 64_i32
    SPGO_OBJECT = 128_i32
    SPGO_DEFAULT = 1019_i32
    SPGO_ALL = 1023_i32
  end
  enum SPADAPTATIONSETTINGS
    SPADS_Default = 0_i32
    SPADS_CurrentRecognizer = 1_i32
    SPADS_RecoProfile = 2_i32
    SPADS_Immediate = 4_i32
    SPADS_Reset = 8_i32
    SPADS_HighVolumeDataSource = 16_i32
  end
  enum SPADAPTATIONRELEVANCE
    SPAR_Unknown = 0_i32
    SPAR_Low = 1_i32
    SPAR_Medium = 2_i32
    SPAR_High = 3_i32
  end
  enum SPSTREAMFORMATTYPE
    SPWF_INPUT = 0_i32
    SPWF_SRENGINE = 1_i32
  end
  enum SPRECOSTATE
    SPRST_INACTIVE = 0_i32
    SPRST_ACTIVE = 1_i32
    SPRST_ACTIVE_ALWAYS = 2_i32
    SPRST_INACTIVE_WITH_PURGE = 3_i32
    SPRST_NUM_STATES = 4_i32
  end
  enum DISPID_SpeechDataKey
    DISPID_SDKSetBinaryValue = 1_i32
    DISPID_SDKGetBinaryValue = 2_i32
    DISPID_SDKSetStringValue = 3_i32
    DISPID_SDKGetStringValue = 4_i32
    DISPID_SDKSetLongValue = 5_i32
    DISPID_SDKGetlongValue = 6_i32
    DISPID_SDKOpenKey = 7_i32
    DISPID_SDKCreateKey = 8_i32
    DISPID_SDKDeleteKey = 9_i32
    DISPID_SDKDeleteValue = 10_i32
    DISPID_SDKEnumKeys = 11_i32
    DISPID_SDKEnumValues = 12_i32
  end
  enum DISPID_SpeechObjectToken
    DISPID_SOTId = 1_i32
    DISPID_SOTDataKey = 2_i32
    DISPID_SOTCategory = 3_i32
    DISPID_SOTGetDescription = 4_i32
    DISPID_SOTSetId = 5_i32
    DISPID_SOTGetAttribute = 6_i32
    DISPID_SOTCreateInstance = 7_i32
    DISPID_SOTRemove = 8_i32
    DISPID_SOTGetStorageFileName = 9_i32
    DISPID_SOTRemoveStorageFileName = 10_i32
    DISPID_SOTIsUISupported = 11_i32
    DISPID_SOTDisplayUI = 12_i32
    DISPID_SOTMatchesAttributes = 13_i32
  end
  enum SpeechDataKeyLocation
    SDKLDefaultLocation = 0_i32
    SDKLCurrentUser = 1_i32
    SDKLLocalMachine = 2_i32
    SDKLCurrentConfig = 5_i32
  end
  enum SpeechTokenContext : UInt32
    STCInprocServer = 1_u32
    STCInprocHandler = 2_u32
    STCLocalServer = 4_u32
    STCRemoteServer = 16_u32
    STCAll = 23_u32
  end
  enum SpeechTokenShellFolder
    STSF_AppData = 26_i32
    STSF_LocalAppData = 28_i32
    STSF_CommonAppData = 35_i32
    STSF_FlagCreate = 32768_i32
  end
  enum DISPID_SpeechObjectTokens
    DISPID_SOTsCount = 1_i32
    DISPID_SOTsItem = 0_i32
    DISPID_SOTs_NewEnum = -4_i32
  end
  enum DISPID_SpeechObjectTokenCategory
    DISPID_SOTCId = 1_i32
    DISPID_SOTCDefault = 2_i32
    DISPID_SOTCSetId = 3_i32
    DISPID_SOTCGetDataKey = 4_i32
    DISPID_SOTCEnumerateTokens = 5_i32
  end
  enum SpeechAudioFormatType
    SAFTDefault = -1_i32
    SAFTNoAssignedFormat = 0_i32
    SAFTText = 1_i32
    SAFTNonStandardFormat = 2_i32
    SAFTExtendedAudioFormat = 3_i32
    SAFT8kHz8BitMono = 4_i32
    SAFT8kHz8BitStereo = 5_i32
    SAFT8kHz16BitMono = 6_i32
    SAFT8kHz16BitStereo = 7_i32
    SAFT11kHz8BitMono = 8_i32
    SAFT11kHz8BitStereo = 9_i32
    SAFT11kHz16BitMono = 10_i32
    SAFT11kHz16BitStereo = 11_i32
    SAFT12kHz8BitMono = 12_i32
    SAFT12kHz8BitStereo = 13_i32
    SAFT12kHz16BitMono = 14_i32
    SAFT12kHz16BitStereo = 15_i32
    SAFT16kHz8BitMono = 16_i32
    SAFT16kHz8BitStereo = 17_i32
    SAFT16kHz16BitMono = 18_i32
    SAFT16kHz16BitStereo = 19_i32
    SAFT22kHz8BitMono = 20_i32
    SAFT22kHz8BitStereo = 21_i32
    SAFT22kHz16BitMono = 22_i32
    SAFT22kHz16BitStereo = 23_i32
    SAFT24kHz8BitMono = 24_i32
    SAFT24kHz8BitStereo = 25_i32
    SAFT24kHz16BitMono = 26_i32
    SAFT24kHz16BitStereo = 27_i32
    SAFT32kHz8BitMono = 28_i32
    SAFT32kHz8BitStereo = 29_i32
    SAFT32kHz16BitMono = 30_i32
    SAFT32kHz16BitStereo = 31_i32
    SAFT44kHz8BitMono = 32_i32
    SAFT44kHz8BitStereo = 33_i32
    SAFT44kHz16BitMono = 34_i32
    SAFT44kHz16BitStereo = 35_i32
    SAFT48kHz8BitMono = 36_i32
    SAFT48kHz8BitStereo = 37_i32
    SAFT48kHz16BitMono = 38_i32
    SAFT48kHz16BitStereo = 39_i32
    SAFTTrueSpeech_8kHz1BitMono = 40_i32
    SAFTCCITT_ALaw_8kHzMono = 41_i32
    SAFTCCITT_ALaw_8kHzStereo = 42_i32
    SAFTCCITT_ALaw_11kHzMono = 43_i32
    SAFTCCITT_ALaw_11kHzStereo = 44_i32
    SAFTCCITT_ALaw_22kHzMono = 45_i32
    SAFTCCITT_ALaw_22kHzStereo = 46_i32
    SAFTCCITT_ALaw_44kHzMono = 47_i32
    SAFTCCITT_ALaw_44kHzStereo = 48_i32
    SAFTCCITT_uLaw_8kHzMono = 49_i32
    SAFTCCITT_uLaw_8kHzStereo = 50_i32
    SAFTCCITT_uLaw_11kHzMono = 51_i32
    SAFTCCITT_uLaw_11kHzStereo = 52_i32
    SAFTCCITT_uLaw_22kHzMono = 53_i32
    SAFTCCITT_uLaw_22kHzStereo = 54_i32
    SAFTCCITT_uLaw_44kHzMono = 55_i32
    SAFTCCITT_uLaw_44kHzStereo = 56_i32
    SAFTADPCM_8kHzMono = 57_i32
    SAFTADPCM_8kHzStereo = 58_i32
    SAFTADPCM_11kHzMono = 59_i32
    SAFTADPCM_11kHzStereo = 60_i32
    SAFTADPCM_22kHzMono = 61_i32
    SAFTADPCM_22kHzStereo = 62_i32
    SAFTADPCM_44kHzMono = 63_i32
    SAFTADPCM_44kHzStereo = 64_i32
    SAFTGSM610_8kHzMono = 65_i32
    SAFTGSM610_11kHzMono = 66_i32
    SAFTGSM610_22kHzMono = 67_i32
    SAFTGSM610_44kHzMono = 68_i32
  end
  enum DISPID_SpeechAudioFormat
    DISPID_SAFType = 1_i32
    DISPID_SAFGuid = 2_i32
    DISPID_SAFGetWaveFormatEx = 3_i32
    DISPID_SAFSetWaveFormatEx = 4_i32
  end
  enum DISPID_SpeechBaseStream
    DISPID_SBSFormat = 1_i32
    DISPID_SBSRead = 2_i32
    DISPID_SBSWrite = 3_i32
    DISPID_SBSSeek = 4_i32
  end
  enum SpeechStreamSeekPositionType : UInt32
    SSSPTRelativeToStart = 0_u32
    SSSPTRelativeToCurrentPosition = 1_u32
    SSSPTRelativeToEnd = 2_u32
  end
  enum DISPID_SpeechAudio
    DISPID_SAStatus = 200_i32
    DISPID_SABufferInfo = 201_i32
    DISPID_SADefaultFormat = 202_i32
    DISPID_SAVolume = 203_i32
    DISPID_SABufferNotifySize = 204_i32
    DISPID_SAEventHandle = 205_i32
    DISPID_SASetState = 206_i32
  end
  enum SpeechAudioState
    SASClosed = 0_i32
    SASStop = 1_i32
    SASPause = 2_i32
    SASRun = 3_i32
  end
  enum DISPID_SpeechMMSysAudio
    DISPID_SMSADeviceId = 300_i32
    DISPID_SMSALineId = 301_i32
    DISPID_SMSAMMHandle = 302_i32
  end
  enum DISPID_SpeechFileStream
    DISPID_SFSOpen = 100_i32
    DISPID_SFSClose = 101_i32
  end
  enum SpeechStreamFileMode
    SSFMOpenForRead = 0_i32
    SSFMOpenReadWrite = 1_i32
    SSFMCreate = 2_i32
    SSFMCreateForWrite = 3_i32
  end
  enum DISPID_SpeechCustomStream
    DISPID_SCSBaseStream = 100_i32
  end
  enum DISPID_SpeechMemoryStream
    DISPID_SMSSetData = 100_i32
    DISPID_SMSGetData = 101_i32
  end
  enum DISPID_SpeechAudioStatus
    DISPID_SASFreeBufferSpace = 1_i32
    DISPID_SASNonBlockingIO = 2_i32
    DISPID_SASState = 3_i32
    DISPID_SASCurrentSeekPosition = 4_i32
    DISPID_SASCurrentDevicePosition = 5_i32
  end
  enum DISPID_SpeechAudioBufferInfo
    DISPID_SABIMinNotification = 1_i32
    DISPID_SABIBufferSize = 2_i32
    DISPID_SABIEventBias = 3_i32
  end
  enum DISPID_SpeechWaveFormatEx
    DISPID_SWFEFormatTag = 1_i32
    DISPID_SWFEChannels = 2_i32
    DISPID_SWFESamplesPerSec = 3_i32
    DISPID_SWFEAvgBytesPerSec = 4_i32
    DISPID_SWFEBlockAlign = 5_i32
    DISPID_SWFEBitsPerSample = 6_i32
    DISPID_SWFEExtraData = 7_i32
  end
  enum DISPID_SpeechVoice
    DISPID_SVStatus = 1_i32
    DISPID_SVVoice = 2_i32
    DISPID_SVAudioOutput = 3_i32
    DISPID_SVAudioOutputStream = 4_i32
    DISPID_SVRate = 5_i32
    DISPID_SVVolume = 6_i32
    DISPID_SVAllowAudioOuputFormatChangesOnNextSet = 7_i32
    DISPID_SVEventInterests = 8_i32
    DISPID_SVPriority = 9_i32
    DISPID_SVAlertBoundary = 10_i32
    DISPID_SVSyncronousSpeakTimeout = 11_i32
    DISPID_SVSpeak = 12_i32
    DISPID_SVSpeakStream = 13_i32
    DISPID_SVPause = 14_i32
    DISPID_SVResume = 15_i32
    DISPID_SVSkip = 16_i32
    DISPID_SVGetVoices = 17_i32
    DISPID_SVGetAudioOutputs = 18_i32
    DISPID_SVWaitUntilDone = 19_i32
    DISPID_SVSpeakCompleteEvent = 20_i32
    DISPID_SVIsUISupported = 21_i32
    DISPID_SVDisplayUI = 22_i32
  end
  enum SpeechVoicePriority
    SVPNormal = 0_i32
    SVPAlert = 1_i32
    SVPOver = 2_i32
  end
  enum SpeechVoiceSpeakFlags
    SVSFDefault = 0_i32
    SVSFlagsAsync = 1_i32
    SVSFPurgeBeforeSpeak = 2_i32
    SVSFIsFilename = 4_i32
    SVSFIsXML = 8_i32
    SVSFIsNotXML = 16_i32
    SVSFPersistXML = 32_i32
    SVSFNLPSpeakPunc = 64_i32
    SVSFParseSapi = 128_i32
    SVSFParseSsml = 256_i32
    SVSFParseAutodetect = 0_i32
    SVSFNLPMask = 64_i32
    SVSFParseMask = 384_i32
    SVSFVoiceMask = 511_i32
    SVSFUnusedFlags = -512_i32
  end
  enum SpeechVoiceEvents
    SVEStartInputStream = 2_i32
    SVEEndInputStream = 4_i32
    SVEVoiceChange = 8_i32
    SVEBookmark = 16_i32
    SVEWordBoundary = 32_i32
    SVEPhoneme = 64_i32
    SVESentenceBoundary = 128_i32
    SVEViseme = 256_i32
    SVEAudioLevel = 512_i32
    SVEPrivate = 32768_i32
    SVEAllEvents = 33790_i32
  end
  enum DISPID_SpeechVoiceStatus
    DISPID_SVSCurrentStreamNumber = 1_i32
    DISPID_SVSLastStreamNumberQueued = 2_i32
    DISPID_SVSLastResult = 3_i32
    DISPID_SVSRunningState = 4_i32
    DISPID_SVSInputWordPosition = 5_i32
    DISPID_SVSInputWordLength = 6_i32
    DISPID_SVSInputSentencePosition = 7_i32
    DISPID_SVSInputSentenceLength = 8_i32
    DISPID_SVSLastBookmark = 9_i32
    DISPID_SVSLastBookmarkId = 10_i32
    DISPID_SVSPhonemeId = 11_i32
    DISPID_SVSVisemeId = 12_i32
  end
  enum SpeechRunState
    SRSEDone = 1_i32
    SRSEIsSpeaking = 2_i32
  end
  enum SpeechVisemeType
    SVP_0 = 0_i32
    SVP_1 = 1_i32
    SVP_2 = 2_i32
    SVP_3 = 3_i32
    SVP_4 = 4_i32
    SVP_5 = 5_i32
    SVP_6 = 6_i32
    SVP_7 = 7_i32
    SVP_8 = 8_i32
    SVP_9 = 9_i32
    SVP_10 = 10_i32
    SVP_11 = 11_i32
    SVP_12 = 12_i32
    SVP_13 = 13_i32
    SVP_14 = 14_i32
    SVP_15 = 15_i32
    SVP_16 = 16_i32
    SVP_17 = 17_i32
    SVP_18 = 18_i32
    SVP_19 = 19_i32
    SVP_20 = 20_i32
    SVP_21 = 21_i32
  end
  enum SpeechVisemeFeature
    SVF_None = 0_i32
    SVF_Stressed = 1_i32
    SVF_Emphasis = 2_i32
  end
  enum DISPID_SpeechVoiceEvent
    DISPID_SVEStreamStart = 1_i32
    DISPID_SVEStreamEnd = 2_i32
    DISPID_SVEVoiceChange = 3_i32
    DISPID_SVEBookmark = 4_i32
    DISPID_SVEWord = 5_i32
    DISPID_SVEPhoneme = 6_i32
    DISPID_SVESentenceBoundary = 7_i32
    DISPID_SVEViseme = 8_i32
    DISPID_SVEAudioLevel = 9_i32
    DISPID_SVEEnginePrivate = 10_i32
  end
  enum DISPID_SpeechRecognizer
    DISPID_SRRecognizer = 1_i32
    DISPID_SRAllowAudioInputFormatChangesOnNextSet = 2_i32
    DISPID_SRAudioInput = 3_i32
    DISPID_SRAudioInputStream = 4_i32
    DISPID_SRIsShared = 5_i32
    DISPID_SRState = 6_i32
    DISPID_SRStatus = 7_i32
    DISPID_SRProfile = 8_i32
    DISPID_SREmulateRecognition = 9_i32
    DISPID_SRCreateRecoContext = 10_i32
    DISPID_SRGetFormat = 11_i32
    DISPID_SRSetPropertyNumber = 12_i32
    DISPID_SRGetPropertyNumber = 13_i32
    DISPID_SRSetPropertyString = 14_i32
    DISPID_SRGetPropertyString = 15_i32
    DISPID_SRIsUISupported = 16_i32
    DISPID_SRDisplayUI = 17_i32
    DISPID_SRGetRecognizers = 18_i32
    DISPID_SVGetAudioInputs = 19_i32
    DISPID_SVGetProfiles = 20_i32
  end
  enum SpeechRecognizerState
    SRSInactive = 0_i32
    SRSActive = 1_i32
    SRSActiveAlways = 2_i32
    SRSInactiveWithPurge = 3_i32
  end
  enum SpeechDisplayAttributes
    SDA_No_Trailing_Space = 0_i32
    SDA_One_Trailing_Space = 2_i32
    SDA_Two_Trailing_Spaces = 4_i32
    SDA_Consume_Leading_Spaces = 8_i32
  end
  enum SpeechFormatType
    SFTInput = 0_i32
    SFTSREngine = 1_i32
  end
  enum SpeechEmulationCompareFlags
    SECFIgnoreCase = 1_i32
    SECFIgnoreKanaType = 65536_i32
    SECFIgnoreWidth = 131072_i32
    SECFNoSpecialChars = 536870912_i32
    SECFEmulateResult = 1073741824_i32
    SECFDefault = 196609_i32
  end
  enum DISPID_SpeechRecognizerStatus
    DISPID_SRSAudioStatus = 1_i32
    DISPID_SRSCurrentStreamPosition = 2_i32
    DISPID_SRSCurrentStreamNumber = 3_i32
    DISPID_SRSNumberOfActiveRules = 4_i32
    DISPID_SRSClsidEngine = 5_i32
    DISPID_SRSSupportedLanguages = 6_i32
  end
  enum DISPID_SpeechRecoContext
    DISPID_SRCRecognizer = 1_i32
    DISPID_SRCAudioInInterferenceStatus = 2_i32
    DISPID_SRCRequestedUIType = 3_i32
    DISPID_SRCVoice = 4_i32
    DISPID_SRAllowVoiceFormatMatchingOnNextSet = 5_i32
    DISPID_SRCVoicePurgeEvent = 6_i32
    DISPID_SRCEventInterests = 7_i32
    DISPID_SRCCmdMaxAlternates = 8_i32
    DISPID_SRCState = 9_i32
    DISPID_SRCRetainedAudio = 10_i32
    DISPID_SRCRetainedAudioFormat = 11_i32
    DISPID_SRCPause = 12_i32
    DISPID_SRCResume = 13_i32
    DISPID_SRCCreateGrammar = 14_i32
    DISPID_SRCCreateResultFromMemory = 15_i32
    DISPID_SRCBookmark = 16_i32
    DISPID_SRCSetAdaptationData = 17_i32
  end
  enum SpeechRetainedAudioOptions
    SRAONone = 0_i32
    SRAORetainAudio = 1_i32
  end
  enum SpeechBookmarkOptions
    SBONone = 0_i32
    SBOPause = 1_i32
  end
  enum SpeechInterference
    SINone = 0_i32
    SINoise = 1_i32
    SINoSignal = 2_i32
    SITooLoud = 3_i32
    SITooQuiet = 4_i32
    SITooFast = 5_i32
    SITooSlow = 6_i32
  end
  enum SpeechRecoEvents
    SREStreamEnd = 1_i32
    SRESoundStart = 2_i32
    SRESoundEnd = 4_i32
    SREPhraseStart = 8_i32
    SRERecognition = 16_i32
    SREHypothesis = 32_i32
    SREBookmark = 64_i32
    SREPropertyNumChange = 128_i32
    SREPropertyStringChange = 256_i32
    SREFalseRecognition = 512_i32
    SREInterference = 1024_i32
    SRERequestUI = 2048_i32
    SREStateChange = 4096_i32
    SREAdaptation = 8192_i32
    SREStreamStart = 16384_i32
    SRERecoOtherContext = 32768_i32
    SREAudioLevel = 65536_i32
    SREPrivate = 262144_i32
    SREAllEvents = 393215_i32
  end
  enum SpeechRecoContextState
    SRCS_Disabled = 0_i32
    SRCS_Enabled = 1_i32
  end
  enum DISPIDSPRG
    DISPID_SRGId = 1_i32
    DISPID_SRGRecoContext = 2_i32
    DISPID_SRGState = 3_i32
    DISPID_SRGRules = 4_i32
    DISPID_SRGReset = 5_i32
    DISPID_SRGCommit = 6_i32
    DISPID_SRGCmdLoadFromFile = 7_i32
    DISPID_SRGCmdLoadFromObject = 8_i32
    DISPID_SRGCmdLoadFromResource = 9_i32
    DISPID_SRGCmdLoadFromMemory = 10_i32
    DISPID_SRGCmdLoadFromProprietaryGrammar = 11_i32
    DISPID_SRGCmdSetRuleState = 12_i32
    DISPID_SRGCmdSetRuleIdState = 13_i32
    DISPID_SRGDictationLoad = 14_i32
    DISPID_SRGDictationUnload = 15_i32
    DISPID_SRGDictationSetState = 16_i32
    DISPID_SRGSetWordSequenceData = 17_i32
    DISPID_SRGSetTextSelection = 18_i32
    DISPID_SRGIsPronounceable = 19_i32
  end
  enum SpeechLoadOption
    SLOStatic = 0_i32
    SLODynamic = 1_i32
  end
  enum SpeechWordPronounceable
    SWPUnknownWordUnpronounceable = 0_i32
    SWPUnknownWordPronounceable = 1_i32
    SWPKnownWordPronounceable = 2_i32
  end
  enum SpeechGrammarState
    SGSEnabled = 1_i32
    SGSDisabled = 0_i32
    SGSExclusive = 3_i32
  end
  enum SpeechRuleState
    SGDSInactive = 0_i32
    SGDSActive = 1_i32
    SGDSActiveWithAutoPause = 3_i32
    SGDSActiveUserDelimited = 4_i32
  end
  enum SpeechRuleAttributes
    SRATopLevel = 1_i32
    SRADefaultToActive = 2_i32
    SRAExport = 4_i32
    SRAImport = 8_i32
    SRAInterpreter = 16_i32
    SRADynamic = 32_i32
    SRARoot = 64_i32
  end
  enum SpeechGrammarWordType
    SGDisplay = 0_i32
    SGLexical = 1_i32
    SGPronounciation = 2_i32
    SGLexicalNoSpecialChars = 3_i32
  end
  enum DISPID_SpeechRecoContextEvents
    DISPID_SRCEStartStream = 1_i32
    DISPID_SRCEEndStream = 2_i32
    DISPID_SRCEBookmark = 3_i32
    DISPID_SRCESoundStart = 4_i32
    DISPID_SRCESoundEnd = 5_i32
    DISPID_SRCEPhraseStart = 6_i32
    DISPID_SRCERecognition = 7_i32
    DISPID_SRCEHypothesis = 8_i32
    DISPID_SRCEPropertyNumberChange = 9_i32
    DISPID_SRCEPropertyStringChange = 10_i32
    DISPID_SRCEFalseRecognition = 11_i32
    DISPID_SRCEInterference = 12_i32
    DISPID_SRCERequestUI = 13_i32
    DISPID_SRCERecognizerStateChange = 14_i32
    DISPID_SRCEAdaptation = 15_i32
    DISPID_SRCERecognitionForOtherContext = 16_i32
    DISPID_SRCEAudioLevel = 17_i32
    DISPID_SRCEEnginePrivate = 18_i32
  end
  enum SpeechRecognitionType
    SRTStandard = 0_i32
    SRTAutopause = 1_i32
    SRTEmulated = 2_i32
    SRTSMLTimeout = 4_i32
    SRTExtendableParse = 8_i32
    SRTReSent = 16_i32
  end
  enum DISPID_SpeechGrammarRule
    DISPID_SGRAttributes = 1_i32
    DISPID_SGRInitialState = 2_i32
    DISPID_SGRName = 3_i32
    DISPID_SGRId = 4_i32
    DISPID_SGRClear = 5_i32
    DISPID_SGRAddResource = 6_i32
    DISPID_SGRAddState = 7_i32
  end
  enum DISPID_SpeechGrammarRules
    DISPID_SGRsCount = 1_i32
    DISPID_SGRsDynamic = 2_i32
    DISPID_SGRsAdd = 3_i32
    DISPID_SGRsCommit = 4_i32
    DISPID_SGRsCommitAndSave = 5_i32
    DISPID_SGRsFindRule = 6_i32
    DISPID_SGRsItem = 0_i32
    DISPID_SGRs_NewEnum = -4_i32
  end
  enum DISPID_SpeechGrammarRuleState
    DISPID_SGRSRule = 1_i32
    DISPID_SGRSTransitions = 2_i32
    DISPID_SGRSAddWordTransition = 3_i32
    DISPID_SGRSAddRuleTransition = 4_i32
    DISPID_SGRSAddSpecialTransition = 5_i32
  end
  enum SpeechSpecialTransitionType
    SSTTWildcard = 1_i32
    SSTTDictation = 2_i32
    SSTTTextBuffer = 3_i32
  end
  enum DISPID_SpeechGrammarRuleStateTransitions
    DISPID_SGRSTsCount = 1_i32
    DISPID_SGRSTsItem = 0_i32
    DISPID_SGRSTs_NewEnum = -4_i32
  end
  enum DISPID_SpeechGrammarRuleStateTransition
    DISPID_SGRSTType = 1_i32
    DISPID_SGRSTText = 2_i32
    DISPID_SGRSTRule = 3_i32
    DISPID_SGRSTWeight = 4_i32
    DISPID_SGRSTPropertyName = 5_i32
    DISPID_SGRSTPropertyId = 6_i32
    DISPID_SGRSTPropertyValue = 7_i32
    DISPID_SGRSTNextState = 8_i32
  end
  enum SpeechGrammarRuleStateTransitionType
    SGRSTTEpsilon = 0_i32
    SGRSTTWord = 1_i32
    SGRSTTRule = 2_i32
    SGRSTTDictation = 3_i32
    SGRSTTWildcard = 4_i32
    SGRSTTTextBuffer = 5_i32
  end
  enum DISPIDSPTSI
    DISPIDSPTSI_ActiveOffset = 1_i32
    DISPIDSPTSI_ActiveLength = 2_i32
    DISPIDSPTSI_SelectionOffset = 3_i32
    DISPIDSPTSI_SelectionLength = 4_i32
  end
  enum DISPID_SpeechRecoResult
    DISPID_SRRRecoContext = 1_i32
    DISPID_SRRTimes = 2_i32
    DISPID_SRRAudioFormat = 3_i32
    DISPID_SRRPhraseInfo = 4_i32
    DISPID_SRRAlternates = 5_i32
    DISPID_SRRAudio = 6_i32
    DISPID_SRRSpeakAudio = 7_i32
    DISPID_SRRSaveToMemory = 8_i32
    DISPID_SRRDiscardResultInfo = 9_i32
  end
  enum SpeechDiscardType
    SDTProperty = 1_i32
    SDTReplacement = 2_i32
    SDTRule = 4_i32
    SDTDisplayText = 8_i32
    SDTLexicalForm = 16_i32
    SDTPronunciation = 32_i32
    SDTAudio = 64_i32
    SDTAlternates = 128_i32
    SDTAll = 255_i32
  end
  enum DISPID_SpeechXMLRecoResult
    DISPID_SRRGetXMLResult = 10_i32
    DISPID_SRRGetXMLErrorInfo = 11_i32
  end
  enum DISPID_SpeechRecoResult2
    DISPID_SRRSetTextFeedback = 12_i32
  end
  enum DISPID_SpeechPhraseBuilder
    DISPID_SPPBRestorePhraseFromMemory = 1_i32
  end
  enum DISPID_SpeechRecoResultTimes
    DISPID_SRRTStreamTime = 1_i32
    DISPID_SRRTLength = 2_i32
    DISPID_SRRTTickCount = 3_i32
    DISPID_SRRTOffsetFromStart = 4_i32
  end
  enum DISPID_SpeechPhraseAlternate
    DISPID_SPARecoResult = 1_i32
    DISPID_SPAStartElementInResult = 2_i32
    DISPID_SPANumberOfElementsInResult = 3_i32
    DISPID_SPAPhraseInfo = 4_i32
    DISPID_SPACommit = 5_i32
  end
  enum DISPID_SpeechPhraseAlternates
    DISPID_SPAsCount = 1_i32
    DISPID_SPAsItem = 0_i32
    DISPID_SPAs_NewEnum = -4_i32
  end
  enum DISPID_SpeechPhraseInfo
    DISPID_SPILanguageId = 1_i32
    DISPID_SPIGrammarId = 2_i32
    DISPID_SPIStartTime = 3_i32
    DISPID_SPIAudioStreamPosition = 4_i32
    DISPID_SPIAudioSizeBytes = 5_i32
    DISPID_SPIRetainedSizeBytes = 6_i32
    DISPID_SPIAudioSizeTime = 7_i32
    DISPID_SPIRule = 8_i32
    DISPID_SPIProperties = 9_i32
    DISPID_SPIElements = 10_i32
    DISPID_SPIReplacements = 11_i32
    DISPID_SPIEngineId = 12_i32
    DISPID_SPIEnginePrivateData = 13_i32
    DISPID_SPISaveToMemory = 14_i32
    DISPID_SPIGetText = 15_i32
    DISPID_SPIGetDisplayAttributes = 16_i32
  end
  enum DISPID_SpeechPhraseElement
    DISPID_SPEAudioTimeOffset = 1_i32
    DISPID_SPEAudioSizeTime = 2_i32
    DISPID_SPEAudioStreamOffset = 3_i32
    DISPID_SPEAudioSizeBytes = 4_i32
    DISPID_SPERetainedStreamOffset = 5_i32
    DISPID_SPERetainedSizeBytes = 6_i32
    DISPID_SPEDisplayText = 7_i32
    DISPID_SPELexicalForm = 8_i32
    DISPID_SPEPronunciation = 9_i32
    DISPID_SPEDisplayAttributes = 10_i32
    DISPID_SPERequiredConfidence = 11_i32
    DISPID_SPEActualConfidence = 12_i32
    DISPID_SPEEngineConfidence = 13_i32
  end
  enum SpeechEngineConfidence
    SECLowConfidence = -1_i32
    SECNormalConfidence = 0_i32
    SECHighConfidence = 1_i32
  end
  enum DISPID_SpeechPhraseElements
    DISPID_SPEsCount = 1_i32
    DISPID_SPEsItem = 0_i32
    DISPID_SPEs_NewEnum = -4_i32
  end
  enum DISPID_SpeechPhraseReplacement
    DISPID_SPRDisplayAttributes = 1_i32
    DISPID_SPRText = 2_i32
    DISPID_SPRFirstElement = 3_i32
    DISPID_SPRNumberOfElements = 4_i32
  end
  enum DISPID_SpeechPhraseReplacements
    DISPID_SPRsCount = 1_i32
    DISPID_SPRsItem = 0_i32
    DISPID_SPRs_NewEnum = -4_i32
  end
  enum DISPID_SpeechPhraseProperty
    DISPID_SPPName = 1_i32
    DISPID_SPPId = 2_i32
    DISPID_SPPValue = 3_i32
    DISPID_SPPFirstElement = 4_i32
    DISPID_SPPNumberOfElements = 5_i32
    DISPID_SPPEngineConfidence = 6_i32
    DISPID_SPPConfidence = 7_i32
    DISPID_SPPParent = 8_i32
    DISPID_SPPChildren = 9_i32
  end
  enum DISPID_SpeechPhraseProperties
    DISPID_SPPsCount = 1_i32
    DISPID_SPPsItem = 0_i32
    DISPID_SPPs_NewEnum = -4_i32
  end
  enum DISPID_SpeechPhraseRule
    DISPID_SPRuleName = 1_i32
    DISPID_SPRuleId = 2_i32
    DISPID_SPRuleFirstElement = 3_i32
    DISPID_SPRuleNumberOfElements = 4_i32
    DISPID_SPRuleParent = 5_i32
    DISPID_SPRuleChildren = 6_i32
    DISPID_SPRuleConfidence = 7_i32
    DISPID_SPRuleEngineConfidence = 8_i32
  end
  enum DISPID_SpeechPhraseRules
    DISPID_SPRulesCount = 1_i32
    DISPID_SPRulesItem = 0_i32
    DISPID_SPRules_NewEnum = -4_i32
  end
  enum DISPID_SpeechLexicon
    DISPID_SLGenerationId = 1_i32
    DISPID_SLGetWords = 2_i32
    DISPID_SLAddPronunciation = 3_i32
    DISPID_SLAddPronunciationByPhoneIds = 4_i32
    DISPID_SLRemovePronunciation = 5_i32
    DISPID_SLRemovePronunciationByPhoneIds = 6_i32
    DISPID_SLGetPronunciations = 7_i32
    DISPID_SLGetGenerationChange = 8_i32
  end
  enum SpeechLexiconType
    SLTUser = 1_i32
    SLTApp = 2_i32
  end
  enum SpeechPartOfSpeech
    SPSNotOverriden = -1_i32
    SPSUnknown = 0_i32
    SPSNoun = 4096_i32
    SPSVerb = 8192_i32
    SPSModifier = 12288_i32
    SPSFunction = 16384_i32
    SPSInterjection = 20480_i32
    SPSLMA = 28672_i32
    SPSSuppressWord = 61440_i32
  end
  enum DISPID_SpeechLexiconWords
    DISPID_SLWsCount = 1_i32
    DISPID_SLWsItem = 0_i32
    DISPID_SLWs_NewEnum = -4_i32
  end
  enum SpeechWordType
    SWTAdded = 1_i32
    SWTDeleted = 2_i32
  end
  enum DISPID_SpeechLexiconWord
    DISPID_SLWLangId = 1_i32
    DISPID_SLWType = 2_i32
    DISPID_SLWWord = 3_i32
    DISPID_SLWPronunciations = 4_i32
  end
  enum DISPID_SpeechLexiconProns
    DISPID_SLPsCount = 1_i32
    DISPID_SLPsItem = 0_i32
    DISPID_SLPs_NewEnum = -4_i32
  end
  enum DISPID_SpeechLexiconPronunciation
    DISPID_SLPType = 1_i32
    DISPID_SLPLangId = 2_i32
    DISPID_SLPPartOfSpeech = 3_i32
    DISPID_SLPPhoneIds = 4_i32
    DISPID_SLPSymbolic = 5_i32
  end
  enum DISPID_SpeechPhoneConverter
    DISPID_SPCLangId = 1_i32
    DISPID_SPCPhoneToId = 2_i32
    DISPID_SPCIdToPhone = 3_i32
  end
  enum SPVSKIPTYPE
    SPVST_SENTENCE = 1_i32
  end
  enum SPVESACTIONS
    SPVES_CONTINUE = 0_i32
    SPVES_ABORT = 1_i32
    SPVES_SKIP = 2_i32
    SPVES_RATE = 4_i32
    SPVES_VOLUME = 8_i32
  end
  enum SPTRANSITIONTYPE
    SPTRANSEPSILON = 0_i32
    SPTRANSWORD = 1_i32
    SPTRANSRULE = 2_i32
    SPTRANSTEXTBUF = 3_i32
    SPTRANSWILDCARD = 4_i32
    SPTRANSDICTATION = 5_i32
  end
  enum SPCFGNOTIFY
    SPCFGN_ADD = 0_i32
    SPCFGN_REMOVE = 1_i32
    SPCFGN_INVALIDATE = 2_i32
    SPCFGN_ACTIVATE = 3_i32
    SPCFGN_DEACTIVATE = 4_i32
  end
  enum SPRESULTTYPE
    SPRT_CFG = 0_i32
    SPRT_SLM = 1_i32
    SPRT_PROPRIETARY = 2_i32
    SPRT_FALSE_RECOGNITION = 4_i32
    SPRT_TYPE_MASK = 3_i32
    SPRT_EMULATED = 8_i32
    SPRT_EXTENDABLE_PARSE = 16_i32
  end
  enum SPWORDINFOOPT
    SPWIO_NONE = 0_i32
    SPWIO_WANT_TEXT = 1_i32
  end
  enum SPRULEINFOOPT
    SPRIO_NONE = 0_i32
  end
  enum SPPROPSRC
    SPPROPSRC_RECO_INST = 0_i32
    SPPROPSRC_RECO_CTX = 1_i32
    SPPROPSRC_RECO_GRAMMAR = 2_i32
  end

  @[Extern]
  struct SPEVENT
    property _bitfield : Int32
    property ulStreamNum : UInt32
    property ullAudioStreamOffset : UInt64
    property wParam : Win32cr::Foundation::WPARAM
    property lParam : Win32cr::Foundation::LPARAM
    def initialize(@_bitfield : Int32, @ulStreamNum : UInt32, @ullAudioStreamOffset : UInt64, @wParam : Win32cr::Foundation::WPARAM, @lParam : Win32cr::Foundation::LPARAM)
    end
  end

  @[Extern]
  struct SPSERIALIZEDEVENT
    property _bitfield : Int32
    property ulStreamNum : UInt32
    property ullAudioStreamOffset : UInt64
    property serializedw_param : UInt32
    property serializedl_param : Int32
    def initialize(@_bitfield : Int32, @ulStreamNum : UInt32, @ullAudioStreamOffset : UInt64, @serializedw_param : UInt32, @serializedl_param : Int32)
    end
  end

  @[Extern]
  struct SPSERIALIZEDEVENT64
    property _bitfield : Int32
    property ulStreamNum : UInt32
    property ullAudioStreamOffset : UInt64
    property serializedw_param : UInt64
    property serializedl_param : Int64
    def initialize(@_bitfield : Int32, @ulStreamNum : UInt32, @ullAudioStreamOffset : UInt64, @serializedw_param : UInt64, @serializedl_param : Int64)
    end
  end

  @[Extern]
  struct SPEVENTEX
    property _bitfield : Int32
    property ulStreamNum : UInt32
    property ullAudioStreamOffset : UInt64
    property wParam : Win32cr::Foundation::WPARAM
    property lParam : Win32cr::Foundation::LPARAM
    property ullAudioTimeOffset : UInt64
    def initialize(@_bitfield : Int32, @ulStreamNum : UInt32, @ullAudioStreamOffset : UInt64, @wParam : Win32cr::Foundation::WPARAM, @lParam : Win32cr::Foundation::LPARAM, @ullAudioTimeOffset : UInt64)
    end
  end

  @[Extern]
  struct SPEVENTSOURCEINFO
    property ullEventInterest : UInt64
    property ullQueuedInterest : UInt64
    property ulCount : UInt32
    def initialize(@ullEventInterest : UInt64, @ullQueuedInterest : UInt64, @ulCount : UInt32)
    end
  end

  @[Extern]
  struct SPAUDIOSTATUS
    property cbFreeBuffSpace : Int32
    property cbNonBlockingIO : UInt32
    property state : Win32cr::Media::Speech::SPAUDIOSTATE
    property cur_seek_pos : UInt64
    property cur_device_pos : UInt64
    property dwAudioLevel : UInt32
    property dwReserved2 : UInt32
    def initialize(@cbFreeBuffSpace : Int32, @cbNonBlockingIO : UInt32, @state : Win32cr::Media::Speech::SPAUDIOSTATE, @cur_seek_pos : UInt64, @cur_device_pos : UInt64, @dwAudioLevel : UInt32, @dwReserved2 : UInt32)
    end
  end

  @[Extern]
  struct SPAUDIOBUFFERINFO
    property ulMsMinNotification : UInt32
    property ulMsBufferSize : UInt32
    property ulMsEventBias : UInt32
    def initialize(@ulMsMinNotification : UInt32, @ulMsBufferSize : UInt32, @ulMsEventBias : UInt32)
    end
  end

  @[Extern]
  struct SPPHRASEELEMENT
    property ulAudioTimeOffset : UInt32
    property ulAudioSizeTime : UInt32
    property ulAudioStreamOffset : UInt32
    property ulAudioSizeBytes : UInt32
    property ulRetainedStreamOffset : UInt32
    property ulRetainedSizeBytes : UInt32
    property pszDisplayText : Win32cr::Foundation::PWSTR
    property pszLexicalForm : Win32cr::Foundation::PWSTR
    property pszPronunciation : UInt16*
    property bDisplayAttributes : UInt8
    property required_confidence : Int8
    property actual_confidence : Int8
    property reserved : UInt8
    property sr_engine_confidence : Float32
    def initialize(@ulAudioTimeOffset : UInt32, @ulAudioSizeTime : UInt32, @ulAudioStreamOffset : UInt32, @ulAudioSizeBytes : UInt32, @ulRetainedStreamOffset : UInt32, @ulRetainedSizeBytes : UInt32, @pszDisplayText : Win32cr::Foundation::PWSTR, @pszLexicalForm : Win32cr::Foundation::PWSTR, @pszPronunciation : UInt16*, @bDisplayAttributes : UInt8, @required_confidence : Int8, @actual_confidence : Int8, @reserved : UInt8, @sr_engine_confidence : Float32)
    end
  end

  @[Extern]
  struct SPPHRASERULE
    property pszName : Win32cr::Foundation::PWSTR
    property ulId : UInt32
    property ulFirstElement : UInt32
    property ulCountOfElements : UInt32
    property pNextSibling : Win32cr::Media::Speech::SPPHRASERULE*
    property pFirstChild : Win32cr::Media::Speech::SPPHRASERULE*
    property sr_engine_confidence : Float32
    property confidence : Int8
    def initialize(@pszName : Win32cr::Foundation::PWSTR, @ulId : UInt32, @ulFirstElement : UInt32, @ulCountOfElements : UInt32, @pNextSibling : Win32cr::Media::Speech::SPPHRASERULE*, @pFirstChild : Win32cr::Media::Speech::SPPHRASERULE*, @sr_engine_confidence : Float32, @confidence : Int8)
    end
  end

  @[Extern]
  struct SPPHRASEPROPERTY
    property pszName : Win32cr::Foundation::PWSTR
    property anonymous : Anonymous_e__Union_
    property pszValue : Win32cr::Foundation::PWSTR
    property vValue : Win32cr::System::Variant::VARIANT
    property ulFirstElement : UInt32
    property ulCountOfElements : UInt32
    property pNextSibling : Win32cr::Media::Speech::SPPHRASEPROPERTY*
    property pFirstChild : Win32cr::Media::Speech::SPPHRASEPROPERTY*
    property sr_engine_confidence : Float32
    property confidence : Int8

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property ulId : UInt32
    property anonymous : Anonymous_e__Struct_

      # Nested Type Anonymous_e__Struct_
      @[Extern]
      struct Anonymous_e__Struct_
    property bType : UInt8
    property bReserved : UInt8
    property usArrayIndex : UInt16
    def initialize(@bType : UInt8, @bReserved : UInt8, @usArrayIndex : UInt16)
    end
      end

    def initialize(@ulId : UInt32, @anonymous : Anonymous_e__Struct_)
    end
    end

    def initialize(@pszName : Win32cr::Foundation::PWSTR, @anonymous : Anonymous_e__Union_, @pszValue : Win32cr::Foundation::PWSTR, @vValue : Win32cr::System::Variant::VARIANT, @ulFirstElement : UInt32, @ulCountOfElements : UInt32, @pNextSibling : Win32cr::Media::Speech::SPPHRASEPROPERTY*, @pFirstChild : Win32cr::Media::Speech::SPPHRASEPROPERTY*, @sr_engine_confidence : Float32, @confidence : Int8)
    end
  end

  @[Extern]
  struct SPPHRASEREPLACEMENT
    property bDisplayAttributes : UInt8
    property pszReplacementText : Win32cr::Foundation::PWSTR
    property ulFirstElement : UInt32
    property ulCountOfElements : UInt32
    def initialize(@bDisplayAttributes : UInt8, @pszReplacementText : Win32cr::Foundation::PWSTR, @ulFirstElement : UInt32, @ulCountOfElements : UInt32)
    end
  end

  @[Extern]
  struct SPSEMANTICERRORINFO
    property ulLineNumber : UInt32
    property pszScriptLine : Win32cr::Foundation::PWSTR
    property pszSource : Win32cr::Foundation::PWSTR
    property pszDescription : Win32cr::Foundation::PWSTR
    property hrResultCode : Win32cr::Foundation::HRESULT
    def initialize(@ulLineNumber : UInt32, @pszScriptLine : Win32cr::Foundation::PWSTR, @pszSource : Win32cr::Foundation::PWSTR, @pszDescription : Win32cr::Foundation::PWSTR, @hrResultCode : Win32cr::Foundation::HRESULT)
    end
  end

  @[Extern]
  struct SPPHRASE_50
    property cbSize : UInt32
    property lang_id : UInt16
    property wHomophoneGroupId : UInt16
    property ullGrammarID : UInt64
    property ftStartTime : UInt64
    property ullAudioStreamPosition : UInt64
    property ulAudioSizeBytes : UInt32
    property ulRetainedSizeBytes : UInt32
    property ulAudioSizeTime : UInt32
    property rule : Win32cr::Media::Speech::SPPHRASERULE
    property pProperties : Win32cr::Media::Speech::SPPHRASEPROPERTY*
    property pElements : Win32cr::Media::Speech::SPPHRASEELEMENT*
    property cReplacements : UInt32
    property pReplacements : Win32cr::Media::Speech::SPPHRASEREPLACEMENT*
    property sr_engine_id : LibC::GUID
    property ulSREnginePrivateDataSize : UInt32
    property pSREnginePrivateData : UInt8*
    def initialize(@cbSize : UInt32, @lang_id : UInt16, @wHomophoneGroupId : UInt16, @ullGrammarID : UInt64, @ftStartTime : UInt64, @ullAudioStreamPosition : UInt64, @ulAudioSizeBytes : UInt32, @ulRetainedSizeBytes : UInt32, @ulAudioSizeTime : UInt32, @rule : Win32cr::Media::Speech::SPPHRASERULE, @pProperties : Win32cr::Media::Speech::SPPHRASEPROPERTY*, @pElements : Win32cr::Media::Speech::SPPHRASEELEMENT*, @cReplacements : UInt32, @pReplacements : Win32cr::Media::Speech::SPPHRASEREPLACEMENT*, @sr_engine_id : LibC::GUID, @ulSREnginePrivateDataSize : UInt32, @pSREnginePrivateData : UInt8*)
    end
  end

  @[Extern]
  struct SPPHRASE
    property base : Win32cr::Media::Speech::SPPHRASE_50
    property pSML : Win32cr::Foundation::PWSTR
    property pSemanticErrorInfo : Win32cr::Media::Speech::SPSEMANTICERRORINFO*
    def initialize(@base : Win32cr::Media::Speech::SPPHRASE_50, @pSML : Win32cr::Foundation::PWSTR, @pSemanticErrorInfo : Win32cr::Media::Speech::SPSEMANTICERRORINFO*)
    end
  end

  @[Extern]
  struct SPSERIALIZEDPHRASE
    property ulSerializedSize : UInt32
    def initialize(@ulSerializedSize : UInt32)
    end
  end

  @[Extern]
  struct SPRULE
    property pszRuleName : Win32cr::Foundation::PWSTR
    property ulRuleId : UInt32
    property dwAttributes : UInt32
    def initialize(@pszRuleName : Win32cr::Foundation::PWSTR, @ulRuleId : UInt32, @dwAttributes : UInt32)
    end
  end

  @[Extern]
  struct SPBINARYGRAMMAR
    property ulTotalSerializedSize : UInt32
    def initialize(@ulTotalSerializedSize : UInt32)
    end
  end

  @[Extern]
  struct SPWORDPRONUNCIATION
    property pNextWordPronunciation : Win32cr::Media::Speech::SPWORDPRONUNCIATION*
    property eLexiconType : Win32cr::Media::Speech::SPLEXICONTYPE
    property lang_id : UInt16
    property wPronunciationFlags : UInt16
    property ePartOfSpeech : Win32cr::Media::Speech::SPPARTOFSPEECH
    property szPronunciation : UInt16[1]
    def initialize(@pNextWordPronunciation : Win32cr::Media::Speech::SPWORDPRONUNCIATION*, @eLexiconType : Win32cr::Media::Speech::SPLEXICONTYPE, @lang_id : UInt16, @wPronunciationFlags : UInt16, @ePartOfSpeech : Win32cr::Media::Speech::SPPARTOFSPEECH, @szPronunciation : UInt16[1])
    end
  end

  @[Extern]
  struct SPWORDPRONUNCIATIONLIST
    property ulSize : UInt32
    property pvBuffer : UInt8*
    property pFirstWordPronunciation : Win32cr::Media::Speech::SPWORDPRONUNCIATION*
    def initialize(@ulSize : UInt32, @pvBuffer : UInt8*, @pFirstWordPronunciation : Win32cr::Media::Speech::SPWORDPRONUNCIATION*)
    end
  end

  @[Extern]
  struct SPWORD
    property pNextWord : Win32cr::Media::Speech::SPWORD*
    property lang_id : UInt16
    property wReserved : UInt16
    property eWordType : Win32cr::Media::Speech::SPWORDTYPE
    property pszWord : Win32cr::Foundation::PWSTR
    property pFirstWordPronunciation : Win32cr::Media::Speech::SPWORDPRONUNCIATION*
    def initialize(@pNextWord : Win32cr::Media::Speech::SPWORD*, @lang_id : UInt16, @wReserved : UInt16, @eWordType : Win32cr::Media::Speech::SPWORDTYPE, @pszWord : Win32cr::Foundation::PWSTR, @pFirstWordPronunciation : Win32cr::Media::Speech::SPWORDPRONUNCIATION*)
    end
  end

  @[Extern]
  struct SPWORDLIST
    property ulSize : UInt32
    property pvBuffer : UInt8*
    property pFirstWord : Win32cr::Media::Speech::SPWORD*
    def initialize(@ulSize : UInt32, @pvBuffer : UInt8*, @pFirstWord : Win32cr::Media::Speech::SPWORD*)
    end
  end

  @[Extern]
  struct SPSHORTCUTPAIR
    property pNextSHORTCUTPAIR : Win32cr::Media::Speech::SPSHORTCUTPAIR*
    property lang_id : UInt16
    property shType : Win32cr::Media::Speech::SPSHORTCUTTYPE
    property pszDisplay : Win32cr::Foundation::PWSTR
    property pszSpoken : Win32cr::Foundation::PWSTR
    def initialize(@pNextSHORTCUTPAIR : Win32cr::Media::Speech::SPSHORTCUTPAIR*, @lang_id : UInt16, @shType : Win32cr::Media::Speech::SPSHORTCUTTYPE, @pszDisplay : Win32cr::Foundation::PWSTR, @pszSpoken : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct SPSHORTCUTPAIRLIST
    property ulSize : UInt32
    property pvBuffer : UInt8*
    property pFirstShortcutPair : Win32cr::Media::Speech::SPSHORTCUTPAIR*
    def initialize(@ulSize : UInt32, @pvBuffer : UInt8*, @pFirstShortcutPair : Win32cr::Media::Speech::SPSHORTCUTPAIR*)
    end
  end

  @[Extern]
  struct SPVPITCH
    property middle_adj : Int32
    property range_adj : Int32
    def initialize(@middle_adj : Int32, @range_adj : Int32)
    end
  end

  @[Extern]
  struct SPVCONTEXT
    property pCategory : Win32cr::Foundation::PWSTR
    property pBefore : Win32cr::Foundation::PWSTR
    property pAfter : Win32cr::Foundation::PWSTR
    def initialize(@pCategory : Win32cr::Foundation::PWSTR, @pBefore : Win32cr::Foundation::PWSTR, @pAfter : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct SPVSTATE
    property eAction : Win32cr::Media::Speech::SPVACTIONS
    property lang_id : UInt16
    property wReserved : UInt16
    property emph_adj : Int32
    property rate_adj : Int32
    property volume : UInt32
    property pitch_adj : Win32cr::Media::Speech::SPVPITCH
    property silence_m_secs : UInt32
    property pPhoneIds : UInt16*
    property ePartOfSpeech : Win32cr::Media::Speech::SPPARTOFSPEECH
    property context : Win32cr::Media::Speech::SPVCONTEXT
    def initialize(@eAction : Win32cr::Media::Speech::SPVACTIONS, @lang_id : UInt16, @wReserved : UInt16, @emph_adj : Int32, @rate_adj : Int32, @volume : UInt32, @pitch_adj : Win32cr::Media::Speech::SPVPITCH, @silence_m_secs : UInt32, @pPhoneIds : UInt16*, @ePartOfSpeech : Win32cr::Media::Speech::SPPARTOFSPEECH, @context : Win32cr::Media::Speech::SPVCONTEXT)
    end
  end

  @[Extern]
  struct SPVOICESTATUS
    property ulCurrentStream : UInt32
    property ulLastStreamQueued : UInt32
    property hrLastResult : Win32cr::Foundation::HRESULT
    property dwRunningState : UInt32
    property ulInputWordPos : UInt32
    property ulInputWordLen : UInt32
    property ulInputSentPos : UInt32
    property ulInputSentLen : UInt32
    property lBookmarkId : Int32
    property phoneme_id : UInt16
    property viseme_id : Win32cr::Media::Speech::SPVISEMES
    property dwReserved1 : UInt32
    property dwReserved2 : UInt32
    def initialize(@ulCurrentStream : UInt32, @ulLastStreamQueued : UInt32, @hrLastResult : Win32cr::Foundation::HRESULT, @dwRunningState : UInt32, @ulInputWordPos : UInt32, @ulInputWordLen : UInt32, @ulInputSentPos : UInt32, @ulInputSentLen : UInt32, @lBookmarkId : Int32, @phoneme_id : UInt16, @viseme_id : Win32cr::Media::Speech::SPVISEMES, @dwReserved1 : UInt32, @dwReserved2 : UInt32)
    end
  end

  @[Extern]
  struct SPRECORESULTTIMES
    property ftStreamTime : Win32cr::Foundation::FILETIME
    property ullLength : UInt64
    property dwTickCount : UInt32
    property ullStart : UInt64
    def initialize(@ftStreamTime : Win32cr::Foundation::FILETIME, @ullLength : UInt64, @dwTickCount : UInt32, @ullStart : UInt64)
    end
  end

  @[Extern]
  struct SPSERIALIZEDRESULT
    property ulSerializedSize : UInt32
    def initialize(@ulSerializedSize : UInt32)
    end
  end

  @[Extern]
  struct SPTEXTSELECTIONINFO
    property ulStartActiveOffset : UInt32
    property cchActiveChars : UInt32
    property ulStartSelection : UInt32
    property cchSelection : UInt32
    def initialize(@ulStartActiveOffset : UInt32, @cchActiveChars : UInt32, @ulStartSelection : UInt32, @cchSelection : UInt32)
    end
  end

  @[Extern]
  struct SPPROPERTYINFO
    property pszName : Win32cr::Foundation::PWSTR
    property ulId : UInt32
    property pszValue : Win32cr::Foundation::PWSTR
    property vValue : Win32cr::System::Variant::VARIANT
    def initialize(@pszName : Win32cr::Foundation::PWSTR, @ulId : UInt32, @pszValue : Win32cr::Foundation::PWSTR, @vValue : Win32cr::System::Variant::VARIANT)
    end
  end

  @[Extern]
  struct SPRECOCONTEXTSTATUS
    property eInterference : Win32cr::Media::Speech::SPINTERFERENCE
    property szRequestTypeOfUI : UInt16[255]
    property dwReserved1 : UInt32
    property dwReserved2 : UInt32
    def initialize(@eInterference : Win32cr::Media::Speech::SPINTERFERENCE, @szRequestTypeOfUI : UInt16[255], @dwReserved1 : UInt32, @dwReserved2 : UInt32)
    end
  end

  @[Extern]
  struct SPRECOGNIZERSTATUS
    property audio_status : Win32cr::Media::Speech::SPAUDIOSTATUS
    property ullRecognitionStreamPos : UInt64
    property ulStreamNumber : UInt32
    property ulNumActive : UInt32
    property clsidEngine : LibC::GUID
    property cLangIDs : UInt32
    property aLangID : UInt16[20]
    property ullRecognitionStreamTime : UInt64
    def initialize(@audio_status : Win32cr::Media::Speech::SPAUDIOSTATUS, @ullRecognitionStreamPos : UInt64, @ulStreamNumber : UInt32, @ulNumActive : UInt32, @clsidEngine : LibC::GUID, @cLangIDs : UInt32, @aLangID : UInt16[20], @ullRecognitionStreamTime : UInt64)
    end
  end

  @[Extern]
  struct SPNORMALIZATIONLIST
    property ulSize : UInt32
    property ppszzNormalizedList : UInt16**
    def initialize(@ulSize : UInt32, @ppszzNormalizedList : UInt16**)
    end
  end

  @[Extern]
  struct SPDISPLAYTOKEN
    property pszLexical : Win32cr::Foundation::PWSTR
    property pszDisplay : Win32cr::Foundation::PWSTR
    property bDisplayAttributes : UInt8
    def initialize(@pszLexical : Win32cr::Foundation::PWSTR, @pszDisplay : Win32cr::Foundation::PWSTR, @bDisplayAttributes : UInt8)
    end
  end

  @[Extern]
  struct SPDISPLAYPHRASE
    property ulNumTokens : UInt32
    property pTokens : Win32cr::Media::Speech::SPDISPLAYTOKEN*
    def initialize(@ulNumTokens : UInt32, @pTokens : Win32cr::Media::Speech::SPDISPLAYTOKEN*)
    end
  end

  @[Extern]
  struct SPTMTHREADINFO
    property lPoolSize : Int32
    property lPriority : Int32
    property ulConcurrencyLimit : UInt32
    property ulMaxQuickAllocThreads : UInt32
    def initialize(@lPoolSize : Int32, @lPriority : Int32, @ulConcurrencyLimit : UInt32, @ulMaxQuickAllocThreads : UInt32)
    end
  end

  @[Extern]
  struct SPVTEXTFRAG
    property pNext : Win32cr::Media::Speech::SPVTEXTFRAG*
    property state : Win32cr::Media::Speech::SPVSTATE
    property pTextStart : Win32cr::Foundation::PWSTR
    property ulTextLen : UInt32
    property ulTextSrcOffset : UInt32
    def initialize(@pNext : Win32cr::Media::Speech::SPVTEXTFRAG*, @state : Win32cr::Media::Speech::SPVSTATE, @pTextStart : Win32cr::Foundation::PWSTR, @ulTextLen : UInt32, @ulTextSrcOffset : UInt32)
    end
  end

  @[Extern]
  struct SPWORDENTRY
    property hWord : Win32cr::Media::Speech::SPWORDHANDLE
    property lang_id : UInt16
    property pszDisplayText : Win32cr::Foundation::PWSTR
    property pszLexicalForm : Win32cr::Foundation::PWSTR
    property aPhoneId : UInt16*
    property pvClientContext : Void*
    def initialize(@hWord : Win32cr::Media::Speech::SPWORDHANDLE, @lang_id : UInt16, @pszDisplayText : Win32cr::Foundation::PWSTR, @pszLexicalForm : Win32cr::Foundation::PWSTR, @aPhoneId : UInt16*, @pvClientContext : Void*)
    end
  end

  @[Extern]
  struct SPRULEENTRY
    property hRule : Win32cr::Media::Speech::SPRULEHANDLE
    property hInitialState : Win32cr::Media::Speech::SPSTATEHANDLE
    property attributes : UInt32
    property pvClientRuleContext : Void*
    property pvClientGrammarContext : Void*
    def initialize(@hRule : Win32cr::Media::Speech::SPRULEHANDLE, @hInitialState : Win32cr::Media::Speech::SPSTATEHANDLE, @attributes : UInt32, @pvClientRuleContext : Void*, @pvClientGrammarContext : Void*)
    end
  end

  @[Extern]
  struct SPTRANSITIONENTRY
    property id : Win32cr::Media::Speech::SPTRANSITIONID
    property hNextState : Win32cr::Media::Speech::SPSTATEHANDLE
    property type__ : UInt8
    property required_confidence : UInt8
    property anonymous1 : Anonymous1_e__Struct_
    property weight : Float32
    property anonymous2 : Anonymous2_e__Union_

    # Nested Type Anonymous1_e__Struct_
    @[Extern]
    struct Anonymous1_e__Struct_
    property fHasProperty : UInt32
    def initialize(@fHasProperty : UInt32)
    end
    end


    # Nested Type Anonymous2_e__Union_
    @[Extern(union: true)]
    struct Anonymous2_e__Union_
    property anonymous1 : Anonymous1_e__Struct_
    property anonymous2 : Anonymous2_e__Struct_
    property anonymous3 : Anonymous3_e__Struct_

      # Nested Type Anonymous1_e__Struct_
      @[Extern]
      struct Anonymous1_e__Struct_
    property hRuleInitialState : Win32cr::Media::Speech::SPSTATEHANDLE
    property hRule : Win32cr::Media::Speech::SPRULEHANDLE
    property pvClientRuleContext : Void*
    def initialize(@hRuleInitialState : Win32cr::Media::Speech::SPSTATEHANDLE, @hRule : Win32cr::Media::Speech::SPRULEHANDLE, @pvClientRuleContext : Void*)
    end
      end


      # Nested Type Anonymous2_e__Struct_
      @[Extern]
      struct Anonymous2_e__Struct_
    property hWord : Win32cr::Media::Speech::SPWORDHANDLE
    property pvClientWordContext : Void*
    def initialize(@hWord : Win32cr::Media::Speech::SPWORDHANDLE, @pvClientWordContext : Void*)
    end
      end


      # Nested Type Anonymous3_e__Struct_
      @[Extern]
      struct Anonymous3_e__Struct_
    property pvGrammarCookie : Void*
    def initialize(@pvGrammarCookie : Void*)
    end
      end

    def initialize(@anonymous1 : Anonymous1_e__Struct_, @anonymous2 : Anonymous2_e__Struct_, @anonymous3 : Anonymous3_e__Struct_)
    end
    end

    def initialize(@id : Win32cr::Media::Speech::SPTRANSITIONID, @hNextState : Win32cr::Media::Speech::SPSTATEHANDLE, @type__ : UInt8, @required_confidence : UInt8, @anonymous1 : Anonymous1_e__Struct_, @weight : Float32, @anonymous2 : Anonymous2_e__Union_)
    end
  end

  @[Extern]
  struct SPTRANSITIONPROPERTY
    property pszName : Win32cr::Foundation::PWSTR
    property ulId : UInt32
    property pszValue : Win32cr::Foundation::PWSTR
    property vValue : Win32cr::System::Variant::VARIANT
    def initialize(@pszName : Win32cr::Foundation::PWSTR, @ulId : UInt32, @pszValue : Win32cr::Foundation::PWSTR, @vValue : Win32cr::System::Variant::VARIANT)
    end
  end

  @[Extern]
  struct SPSTATEINFO
    property cAllocatedEntries : UInt32
    property pTransitions : Win32cr::Media::Speech::SPTRANSITIONENTRY*
    property cEpsilons : UInt32
    property cRules : UInt32
    property cWords : UInt32
    property cSpecialTransitions : UInt32
    def initialize(@cAllocatedEntries : UInt32, @pTransitions : Win32cr::Media::Speech::SPTRANSITIONENTRY*, @cEpsilons : UInt32, @cRules : UInt32, @cWords : UInt32, @cSpecialTransitions : UInt32)
    end
  end

  @[Extern]
  struct SPPATHENTRY
    property hTransition : Win32cr::Media::Speech::SPTRANSITIONID
    property elem : Win32cr::Media::Speech::SPPHRASEELEMENT
    def initialize(@hTransition : Win32cr::Media::Speech::SPTRANSITIONID, @elem : Win32cr::Media::Speech::SPPHRASEELEMENT)
    end
  end

  @[Extern]
  struct SPPHRASEALT
    property pPhrase : Void*
    property ulStartElementInParent : UInt32
    property cElementsInParent : UInt32
    property cElementsInAlternate : UInt32
    property pvAltExtra : Void*
    property cbAltExtra : UInt32
    def initialize(@pPhrase : Void*, @ulStartElementInParent : UInt32, @cElementsInParent : UInt32, @cElementsInAlternate : UInt32, @pvAltExtra : Void*, @cbAltExtra : UInt32)
    end
  end

  @[Extern]
  struct SPRECORESULTINFO
    property cbSize : UInt32
    property eResultType : Win32cr::Media::Speech::SPRESULTTYPE
    property fHypothesis : Win32cr::Foundation::BOOL
    property fProprietaryAutoPause : Win32cr::Foundation::BOOL
    property ullStreamPosStart : UInt64
    property ullStreamPosEnd : UInt64
    property hGrammar : Win32cr::Media::Speech::SPGRAMMARHANDLE
    property ulSizeEngineData : UInt32
    property pvEngineData : Void*
    property pPhrase : Void*
    property aPhraseAlts : Win32cr::Media::Speech::SPPHRASEALT*
    property ulNumAlts : UInt32
    def initialize(@cbSize : UInt32, @eResultType : Win32cr::Media::Speech::SPRESULTTYPE, @fHypothesis : Win32cr::Foundation::BOOL, @fProprietaryAutoPause : Win32cr::Foundation::BOOL, @ullStreamPosStart : UInt64, @ullStreamPosEnd : UInt64, @hGrammar : Win32cr::Media::Speech::SPGRAMMARHANDLE, @ulSizeEngineData : UInt32, @pvEngineData : Void*, @pPhrase : Void*, @aPhraseAlts : Win32cr::Media::Speech::SPPHRASEALT*, @ulNumAlts : UInt32)
    end
  end

  @[Extern]
  struct SPRECORESULTINFOEX
    property base : Win32cr::Media::Speech::SPRECORESULTINFO
    property ullStreamTimeStart : UInt64
    property ullStreamTimeEnd : UInt64
    def initialize(@base : Win32cr::Media::Speech::SPRECORESULTINFO, @ullStreamTimeStart : UInt64, @ullStreamTimeEnd : UInt64)
    end
  end

  @[Extern]
  struct SPPARSEINFO
    property cbSize : UInt32
    property hRule : Win32cr::Media::Speech::SPRULEHANDLE
    property ullAudioStreamPosition : UInt64
    property ulAudioSize : UInt32
    property cTransitions : UInt32
    property pPath : Win32cr::Media::Speech::SPPATHENTRY*
    property sr_engine_id : LibC::GUID
    property ulSREnginePrivateDataSize : UInt32
    property pSREnginePrivateData : UInt8*
    property fHypothesis : Win32cr::Foundation::BOOL
    def initialize(@cbSize : UInt32, @hRule : Win32cr::Media::Speech::SPRULEHANDLE, @ullAudioStreamPosition : UInt64, @ulAudioSize : UInt32, @cTransitions : UInt32, @pPath : Win32cr::Media::Speech::SPPATHENTRY*, @sr_engine_id : LibC::GUID, @ulSREnginePrivateDataSize : UInt32, @pSREnginePrivateData : UInt8*, @fHypothesis : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  struct SPPHRASEALTREQUEST
    property ulStartElement : UInt32
    property cElements : UInt32
    property ulRequestAltCount : UInt32
    property pvResultExtra : Void*
    property cbResultExtra : UInt32
    property pPhrase : Void*
    property pRecoContext : Void*
    def initialize(@ulStartElement : UInt32, @cElements : UInt32, @ulRequestAltCount : UInt32, @pvResultExtra : Void*, @cbResultExtra : UInt32, @pPhrase : Void*, @pRecoContext : Void*)
    end
  end

  @[Extern]
  struct ISpNotifyCallbackVtable
    getter notify_callback : Proc(ISpNotifyCallback*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    def initialize(@notify_callback)
    end
  end

  @[Extern]
  struct ISpNotifyCallback
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : ISpNotifyCallbackVtable*
    def initialize(@lpVtbl)
    end
    def notify_callback(this : ISpNotifyCallback*, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_callback.call(this, wParam, lParam)
    end

  end

  @[Extern]
  struct ISpNotifySourceVtable
    getter query_interface : Proc(ISpNotifySource*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpNotifySource*, UInt32)
    getter release : Proc(ISpNotifySource*, UInt32)
    getter set_notify_sink : Proc(ISpNotifySource*, Void*, Win32cr::Foundation::HRESULT)
    getter set_notify_window_message : Proc(ISpNotifySource*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_function : Proc(ISpNotifySource*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_interface : Proc(ISpNotifySource*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_win32_event : Proc(ISpNotifySource*, Win32cr::Foundation::HRESULT)
    getter wait_for_notify_event : Proc(ISpNotifySource*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_notify_event_handle : Proc(ISpNotifySource*, Win32cr::Foundation::HANDLE)
    def initialize(@query_interface, @add_ref, @release, @set_notify_sink, @set_notify_window_message, @set_notify_callback_function, @set_notify_callback_interface, @set_notify_win32_event, @wait_for_notify_event, @get_notify_event_handle)
    end
  end

  @[Extern]
  struct ISpNotifySource
    GUID = LibC::GUID.new(0x5eff4aef_u32, 0x8487_u16, 0x11d2_u16, StaticArray[0x96_u8, 0x1c_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])
    getter lpVtbl : ISpNotifySourceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpNotifySource*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpNotifySource*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpNotifySource*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_notify_sink(this : ISpNotifySource*, pNotifySink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_sink.call(this, pNotifySink)
    end
    def set_notify_window_message(this : ISpNotifySource*, hWnd : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_window_message.call(this, hWnd, msg, wParam, lParam)
    end
    def set_notify_callback_function(this : ISpNotifySource*, pfnCallback : Win32cr::Media::Speech::SPNOTIFYCALLBACK, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_function.call(this, Win32cr::LibCBridge.arg(pfnCallback, ::Pointer(Void)), wParam, lParam)
    end
    def set_notify_callback_interface(this : ISpNotifySource*, pSpCallback : Void*, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_interface.call(this, pSpCallback, wParam, lParam)
    end
    def set_notify_win32_event(this : ISpNotifySource*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_win32_event.call(this)
    end
    def wait_for_notify_event(this : ISpNotifySource*, dwMilliseconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_notify_event.call(this, dwMilliseconds)
    end
    def get_notify_event_handle(this : ISpNotifySource*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.get_notify_event_handle.call(this)
    end

  end

  @[Extern]
  struct ISpNotifySinkVtable
    getter query_interface : Proc(ISpNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpNotifySink*, UInt32)
    getter release : Proc(ISpNotifySink*, UInt32)
    getter notify : Proc(ISpNotifySink*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @notify)
    end
  end

  @[Extern]
  struct ISpNotifySink
    GUID = LibC::GUID.new(0x259684dc_u32, 0x37c3_u16, 0x11d2_u16, StaticArray[0x96_u8, 0x3_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])
    getter lpVtbl : ISpNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def notify(this : ISpNotifySink*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify.call(this)
    end

  end

  @[Extern]
  struct ISpNotifyTranslatorVtable
    getter query_interface : Proc(ISpNotifyTranslator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpNotifyTranslator*, UInt32)
    getter release : Proc(ISpNotifyTranslator*, UInt32)
    getter notify : Proc(ISpNotifyTranslator*, Win32cr::Foundation::HRESULT)
    getter init_window_message : Proc(ISpNotifyTranslator*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter init_callback : Proc(ISpNotifyTranslator*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter init_sp_notify_callback : Proc(ISpNotifyTranslator*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter init_win32_event : Proc(ISpNotifyTranslator*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter wait : Proc(ISpNotifyTranslator*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_event_handle : Proc(ISpNotifyTranslator*, Win32cr::Foundation::HANDLE)
    def initialize(@query_interface, @add_ref, @release, @notify, @init_window_message, @init_callback, @init_sp_notify_callback, @init_win32_event, @wait, @get_event_handle)
    end
  end

  @[Extern]
  struct ISpNotifyTranslator
    GUID = LibC::GUID.new(0xaca16614_u32, 0x5d3d_u16, 0x11d2_u16, StaticArray[0x96_u8, 0xe_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])
    getter lpVtbl : ISpNotifyTranslatorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpNotifyTranslator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpNotifyTranslator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpNotifyTranslator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def notify(this : ISpNotifyTranslator*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify.call(this)
    end
    def init_window_message(this : ISpNotifyTranslator*, hWnd : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_window_message.call(this, hWnd, msg, wParam, lParam)
    end
    def init_callback(this : ISpNotifyTranslator*, pfnCallback : Win32cr::Media::Speech::SPNOTIFYCALLBACK, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_callback.call(this, Win32cr::LibCBridge.arg(pfnCallback, ::Pointer(Void)), wParam, lParam)
    end
    def init_sp_notify_callback(this : ISpNotifyTranslator*, pSpCallback : Void*, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_sp_notify_callback.call(this, pSpCallback, wParam, lParam)
    end
    def init_win32_event(this : ISpNotifyTranslator*, hEvent : Win32cr::Foundation::HANDLE, fCloseHandleOnRelease : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_win32_event.call(this, hEvent, fCloseHandleOnRelease)
    end
    def wait(this : ISpNotifyTranslator*, dwMilliseconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait.call(this, dwMilliseconds)
    end
    def get_event_handle(this : ISpNotifyTranslator*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.get_event_handle.call(this)
    end

  end

  @[Extern]
  struct ISpDataKeyVtable
    getter query_interface : Proc(ISpDataKey*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpDataKey*, UInt32)
    getter release : Proc(ISpDataKey*, UInt32)
    getter set_data : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter get_data : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, UInt32*, UInt8*, Win32cr::Foundation::HRESULT)
    getter set_string_value : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_string_value : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_dword : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter get_dword : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter open_key : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_key : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter delete_key : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter delete_value : Proc(ISpDataKey*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter enum_keys : Proc(ISpDataKey*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter enum_values : Proc(ISpDataKey*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_data, @get_data, @set_string_value, @get_string_value, @set_dword, @get_dword, @open_key, @create_key, @delete_key, @delete_value, @enum_keys, @enum_values)
    end
  end

  @[Extern]
  struct ISpDataKey
    GUID = LibC::GUID.new(0x14056581_u32, 0xe16c_u16, 0x11d2_u16, StaticArray[0xbb_u8, 0x90_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0xc0_u8])
    getter lpVtbl : ISpDataKeyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpDataKey*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpDataKey*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpDataKey*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_data(this : ISpDataKey*, pszValueName : Win32cr::Foundation::PWSTR, cbData : UInt32, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_data.call(this, pszValueName, cbData, pData)
    end
    def get_data(this : ISpDataKey*, pszValueName : Win32cr::Foundation::PWSTR, pcbData : UInt32*, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data.call(this, pszValueName, pcbData, pData)
    end
    def set_string_value(this : ISpDataKey*, pszValueName : Win32cr::Foundation::PWSTR, pszValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_string_value.call(this, pszValueName, pszValue)
    end
    def get_string_value(this : ISpDataKey*, pszValueName : Win32cr::Foundation::PWSTR, ppszValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_value.call(this, pszValueName, ppszValue)
    end
    def set_dword(this : ISpDataKey*, pszValueName : Win32cr::Foundation::PWSTR, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_dword.call(this, pszValueName, dwValue)
    end
    def get_dword(this : ISpDataKey*, pszValueName : Win32cr::Foundation::PWSTR, pdwValue : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dword.call(this, pszValueName, pdwValue)
    end
    def open_key(this : ISpDataKey*, pszSubKeyName : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_key.call(this, pszSubKeyName, ppSubKey)
    end
    def create_key(this : ISpDataKey*, pszSubKey : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_key.call(this, pszSubKey, ppSubKey)
    end
    def delete_key(this : ISpDataKey*, pszSubKey : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_key.call(this, pszSubKey)
    end
    def delete_value(this : ISpDataKey*, pszValueName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_value.call(this, pszValueName)
    end
    def enum_keys(this : ISpDataKey*, index : UInt32, ppszSubKeyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_keys.call(this, index, ppszSubKeyName)
    end
    def enum_values(this : ISpDataKey*, index : UInt32, ppszValueName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_values.call(this, index, ppszValueName)
    end

  end

  @[Extern]
  struct ISpRegDataKeyVtable
    getter query_interface : Proc(ISpRegDataKey*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRegDataKey*, UInt32)
    getter release : Proc(ISpRegDataKey*, UInt32)
    getter set_data : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter get_data : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, UInt32*, UInt8*, Win32cr::Foundation::HRESULT)
    getter set_string_value : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_string_value : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_dword : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter get_dword : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter open_key : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_key : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter delete_key : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter delete_value : Proc(ISpRegDataKey*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter enum_keys : Proc(ISpRegDataKey*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter enum_values : Proc(ISpRegDataKey*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_key : Proc(ISpRegDataKey*, Win32cr::System::Registry::HKEY, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_data, @get_data, @set_string_value, @get_string_value, @set_dword, @get_dword, @open_key, @create_key, @delete_key, @delete_value, @enum_keys, @enum_values, @set_key)
    end
  end

  @[Extern]
  struct ISpRegDataKey
    GUID = LibC::GUID.new(0x92a66e2b_u32, 0xc830_u16, 0x4149_u16, StaticArray[0x83_u8, 0xdf_u8, 0x6f_u8, 0xc2_u8, 0xba_u8, 0x1e_u8, 0x7a_u8, 0x5b_u8])
    getter lpVtbl : ISpRegDataKeyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRegDataKey*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRegDataKey*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRegDataKey*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_data(this : ISpRegDataKey*, pszValueName : Win32cr::Foundation::PWSTR, cbData : UInt32, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_data.call(this, pszValueName, cbData, pData)
    end
    def get_data(this : ISpRegDataKey*, pszValueName : Win32cr::Foundation::PWSTR, pcbData : UInt32*, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data.call(this, pszValueName, pcbData, pData)
    end
    def set_string_value(this : ISpRegDataKey*, pszValueName : Win32cr::Foundation::PWSTR, pszValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_string_value.call(this, pszValueName, pszValue)
    end
    def get_string_value(this : ISpRegDataKey*, pszValueName : Win32cr::Foundation::PWSTR, ppszValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_value.call(this, pszValueName, ppszValue)
    end
    def set_dword(this : ISpRegDataKey*, pszValueName : Win32cr::Foundation::PWSTR, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_dword.call(this, pszValueName, dwValue)
    end
    def get_dword(this : ISpRegDataKey*, pszValueName : Win32cr::Foundation::PWSTR, pdwValue : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dword.call(this, pszValueName, pdwValue)
    end
    def open_key(this : ISpRegDataKey*, pszSubKeyName : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_key.call(this, pszSubKeyName, ppSubKey)
    end
    def create_key(this : ISpRegDataKey*, pszSubKey : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_key.call(this, pszSubKey, ppSubKey)
    end
    def delete_key(this : ISpRegDataKey*, pszSubKey : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_key.call(this, pszSubKey)
    end
    def delete_value(this : ISpRegDataKey*, pszValueName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_value.call(this, pszValueName)
    end
    def enum_keys(this : ISpRegDataKey*, index : UInt32, ppszSubKeyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_keys.call(this, index, ppszSubKeyName)
    end
    def enum_values(this : ISpRegDataKey*, index : UInt32, ppszValueName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_values.call(this, index, ppszValueName)
    end
    def set_key(this : ISpRegDataKey*, hkey : Win32cr::System::Registry::HKEY, fReadOnly : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_key.call(this, hkey, fReadOnly)
    end

  end

  @[Extern]
  struct ISpObjectTokenCategoryVtable
    getter query_interface : Proc(ISpObjectTokenCategory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpObjectTokenCategory*, UInt32)
    getter release : Proc(ISpObjectTokenCategory*, UInt32)
    getter set_data : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter get_data : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, UInt32*, UInt8*, Win32cr::Foundation::HRESULT)
    getter set_string_value : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_string_value : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_dword : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter get_dword : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter open_key : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_key : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter delete_key : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter delete_value : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter enum_keys : Proc(ISpObjectTokenCategory*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter enum_values : Proc(ISpObjectTokenCategory*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_id : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_id : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_data_key : Proc(ISpObjectTokenCategory*, Win32cr::Media::Speech::SPDATAKEYLOCATION, Void**, Win32cr::Foundation::HRESULT)
    getter enum_tokens : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter set_default_token_id : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_default_token_id : Proc(ISpObjectTokenCategory*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_data, @get_data, @set_string_value, @get_string_value, @set_dword, @get_dword, @open_key, @create_key, @delete_key, @delete_value, @enum_keys, @enum_values, @set_id, @get_id, @get_data_key, @enum_tokens, @set_default_token_id, @get_default_token_id)
    end
  end

  @[Extern]
  struct ISpObjectTokenCategory
    GUID = LibC::GUID.new(0x2d3d3845_u32, 0x39af_u16, 0x4850_u16, StaticArray[0xbb_u8, 0xf9_u8, 0x40_u8, 0xb4_u8, 0x97_u8, 0x80_u8, 0x1_u8, 0x1d_u8])
    getter lpVtbl : ISpObjectTokenCategoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpObjectTokenCategory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpObjectTokenCategory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpObjectTokenCategory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_data(this : ISpObjectTokenCategory*, pszValueName : Win32cr::Foundation::PWSTR, cbData : UInt32, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_data.call(this, pszValueName, cbData, pData)
    end
    def get_data(this : ISpObjectTokenCategory*, pszValueName : Win32cr::Foundation::PWSTR, pcbData : UInt32*, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data.call(this, pszValueName, pcbData, pData)
    end
    def set_string_value(this : ISpObjectTokenCategory*, pszValueName : Win32cr::Foundation::PWSTR, pszValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_string_value.call(this, pszValueName, pszValue)
    end
    def get_string_value(this : ISpObjectTokenCategory*, pszValueName : Win32cr::Foundation::PWSTR, ppszValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_value.call(this, pszValueName, ppszValue)
    end
    def set_dword(this : ISpObjectTokenCategory*, pszValueName : Win32cr::Foundation::PWSTR, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_dword.call(this, pszValueName, dwValue)
    end
    def get_dword(this : ISpObjectTokenCategory*, pszValueName : Win32cr::Foundation::PWSTR, pdwValue : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dword.call(this, pszValueName, pdwValue)
    end
    def open_key(this : ISpObjectTokenCategory*, pszSubKeyName : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_key.call(this, pszSubKeyName, ppSubKey)
    end
    def create_key(this : ISpObjectTokenCategory*, pszSubKey : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_key.call(this, pszSubKey, ppSubKey)
    end
    def delete_key(this : ISpObjectTokenCategory*, pszSubKey : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_key.call(this, pszSubKey)
    end
    def delete_value(this : ISpObjectTokenCategory*, pszValueName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_value.call(this, pszValueName)
    end
    def enum_keys(this : ISpObjectTokenCategory*, index : UInt32, ppszSubKeyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_keys.call(this, index, ppszSubKeyName)
    end
    def enum_values(this : ISpObjectTokenCategory*, index : UInt32, ppszValueName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_values.call(this, index, ppszValueName)
    end
    def set_id(this : ISpObjectTokenCategory*, pszCategoryId : Win32cr::Foundation::PWSTR, fCreateIfNotExist : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_id.call(this, pszCategoryId, fCreateIfNotExist)
    end
    def get_id(this : ISpObjectTokenCategory*, ppszCoMemCategoryId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_id.call(this, ppszCoMemCategoryId)
    end
    def get_data_key(this : ISpObjectTokenCategory*, spdkl : Win32cr::Media::Speech::SPDATAKEYLOCATION, ppDataKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data_key.call(this, spdkl, ppDataKey)
    end
    def enum_tokens(this : ISpObjectTokenCategory*, pzsReqAttribs : Win32cr::Foundation::PWSTR, pszOptAttribs : Win32cr::Foundation::PWSTR, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_tokens.call(this, pzsReqAttribs, pszOptAttribs, ppEnum)
    end
    def set_default_token_id(this : ISpObjectTokenCategory*, pszTokenId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_default_token_id.call(this, pszTokenId)
    end
    def get_default_token_id(this : ISpObjectTokenCategory*, ppszCoMemTokenId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_default_token_id.call(this, ppszCoMemTokenId)
    end

  end

  @[Extern]
  struct ISpObjectTokenVtable
    getter query_interface : Proc(ISpObjectToken*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpObjectToken*, UInt32)
    getter release : Proc(ISpObjectToken*, UInt32)
    getter set_data : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter get_data : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, UInt32*, UInt8*, Win32cr::Foundation::HRESULT)
    getter set_string_value : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_string_value : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_dword : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter get_dword : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter open_key : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_key : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter delete_key : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter delete_value : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter enum_keys : Proc(ISpObjectToken*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter enum_values : Proc(ISpObjectToken*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_id : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_id : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_category : Proc(ISpObjectToken*, Void**, Win32cr::Foundation::HRESULT)
    getter create_instance : Proc(ISpObjectToken*, Void*, UInt32, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_storage_file_name : Proc(ISpObjectToken*, LibC::GUID*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter remove_storage_file_name : Proc(ISpObjectToken*, LibC::GUID*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter remove : Proc(ISpObjectToken*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter is_ui_supported : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Void*, UInt32, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter display_ui : Proc(ISpObjectToken*, Win32cr::Foundation::HWND, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter matches_attributes : Proc(ISpObjectToken*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_data, @get_data, @set_string_value, @get_string_value, @set_dword, @get_dword, @open_key, @create_key, @delete_key, @delete_value, @enum_keys, @enum_values, @set_id, @get_id, @get_category, @create_instance, @get_storage_file_name, @remove_storage_file_name, @remove, @is_ui_supported, @display_ui, @matches_attributes)
    end
  end

  @[Extern]
  struct ISpObjectToken
    GUID = LibC::GUID.new(0x14056589_u32, 0xe16c_u16, 0x11d2_u16, StaticArray[0xbb_u8, 0x90_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0xc0_u8])
    getter lpVtbl : ISpObjectTokenVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpObjectToken*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpObjectToken*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpObjectToken*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_data(this : ISpObjectToken*, pszValueName : Win32cr::Foundation::PWSTR, cbData : UInt32, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_data.call(this, pszValueName, cbData, pData)
    end
    def get_data(this : ISpObjectToken*, pszValueName : Win32cr::Foundation::PWSTR, pcbData : UInt32*, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data.call(this, pszValueName, pcbData, pData)
    end
    def set_string_value(this : ISpObjectToken*, pszValueName : Win32cr::Foundation::PWSTR, pszValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_string_value.call(this, pszValueName, pszValue)
    end
    def get_string_value(this : ISpObjectToken*, pszValueName : Win32cr::Foundation::PWSTR, ppszValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_value.call(this, pszValueName, ppszValue)
    end
    def set_dword(this : ISpObjectToken*, pszValueName : Win32cr::Foundation::PWSTR, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_dword.call(this, pszValueName, dwValue)
    end
    def get_dword(this : ISpObjectToken*, pszValueName : Win32cr::Foundation::PWSTR, pdwValue : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dword.call(this, pszValueName, pdwValue)
    end
    def open_key(this : ISpObjectToken*, pszSubKeyName : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_key.call(this, pszSubKeyName, ppSubKey)
    end
    def create_key(this : ISpObjectToken*, pszSubKey : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_key.call(this, pszSubKey, ppSubKey)
    end
    def delete_key(this : ISpObjectToken*, pszSubKey : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_key.call(this, pszSubKey)
    end
    def delete_value(this : ISpObjectToken*, pszValueName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_value.call(this, pszValueName)
    end
    def enum_keys(this : ISpObjectToken*, index : UInt32, ppszSubKeyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_keys.call(this, index, ppszSubKeyName)
    end
    def enum_values(this : ISpObjectToken*, index : UInt32, ppszValueName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_values.call(this, index, ppszValueName)
    end
    def set_id(this : ISpObjectToken*, pszCategoryId : Win32cr::Foundation::PWSTR, pszTokenId : Win32cr::Foundation::PWSTR, fCreateIfNotExist : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_id.call(this, pszCategoryId, pszTokenId, fCreateIfNotExist)
    end
    def get_id(this : ISpObjectToken*, ppszCoMemTokenId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_id.call(this, ppszCoMemTokenId)
    end
    def get_category(this : ISpObjectToken*, ppTokenCategory : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_category.call(this, ppTokenCategory)
    end
    def create_instance(this : ISpObjectToken*, pUnkOuter : Void*, dwClsContext : UInt32, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, pUnkOuter, dwClsContext, riid, ppvObject)
    end
    def get_storage_file_name(this : ISpObjectToken*, clsidCaller : LibC::GUID*, pszValueName : Win32cr::Foundation::PWSTR, pszFileNameSpecifier : Win32cr::Foundation::PWSTR, nFolder : UInt32, ppszFilePath : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_storage_file_name.call(this, clsidCaller, pszValueName, pszFileNameSpecifier, nFolder, ppszFilePath)
    end
    def remove_storage_file_name(this : ISpObjectToken*, clsidCaller : LibC::GUID*, pszKeyName : Win32cr::Foundation::PWSTR, fDeleteFile : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_storage_file_name.call(this, clsidCaller, pszKeyName, fDeleteFile)
    end
    def remove(this : ISpObjectToken*, pclsidCaller : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove.call(this, pclsidCaller)
    end
    def is_ui_supported(this : ISpObjectToken*, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32, punkObject : Void*, pfSupported : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_supported.call(this, pszTypeOfUI, pvExtraData, cbExtraData, punkObject, pfSupported)
    end
    def display_ui(this : ISpObjectToken*, hwndParent : Win32cr::Foundation::HWND, pszTitle : Win32cr::Foundation::PWSTR, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32, punkObject : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_ui.call(this, hwndParent, pszTitle, pszTypeOfUI, pvExtraData, cbExtraData, punkObject)
    end
    def matches_attributes(this : ISpObjectToken*, pszAttributes : Win32cr::Foundation::PWSTR, pfMatches : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.matches_attributes.call(this, pszAttributes, pfMatches)
    end

  end

  @[Extern]
  struct ISpObjectTokenInitVtable
    getter query_interface : Proc(ISpObjectTokenInit*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpObjectTokenInit*, UInt32)
    getter release : Proc(ISpObjectTokenInit*, UInt32)
    getter set_data : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter get_data : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, UInt32*, UInt8*, Win32cr::Foundation::HRESULT)
    getter set_string_value : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_string_value : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_dword : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter get_dword : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter open_key : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_key : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter delete_key : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter delete_value : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter enum_keys : Proc(ISpObjectTokenInit*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter enum_values : Proc(ISpObjectTokenInit*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_id : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_id : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_category : Proc(ISpObjectTokenInit*, Void**, Win32cr::Foundation::HRESULT)
    getter create_instance : Proc(ISpObjectTokenInit*, Void*, UInt32, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_storage_file_name : Proc(ISpObjectTokenInit*, LibC::GUID*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter remove_storage_file_name : Proc(ISpObjectTokenInit*, LibC::GUID*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter remove : Proc(ISpObjectTokenInit*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter is_ui_supported : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Void*, UInt32, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter display_ui : Proc(ISpObjectTokenInit*, Win32cr::Foundation::HWND, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter matches_attributes : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter init_from_data_key : Proc(ISpObjectTokenInit*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_data, @get_data, @set_string_value, @get_string_value, @set_dword, @get_dword, @open_key, @create_key, @delete_key, @delete_value, @enum_keys, @enum_values, @set_id, @get_id, @get_category, @create_instance, @get_storage_file_name, @remove_storage_file_name, @remove, @is_ui_supported, @display_ui, @matches_attributes, @init_from_data_key)
    end
  end

  @[Extern]
  struct ISpObjectTokenInit
    GUID = LibC::GUID.new(0xb8aab0cf_u32, 0x346f_u16, 0x49d8_u16, StaticArray[0x94_u8, 0x99_u8, 0xc8_u8, 0xb0_u8, 0x3f_u8, 0x16_u8, 0x1d_u8, 0x51_u8])
    getter lpVtbl : ISpObjectTokenInitVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpObjectTokenInit*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpObjectTokenInit*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpObjectTokenInit*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_data(this : ISpObjectTokenInit*, pszValueName : Win32cr::Foundation::PWSTR, cbData : UInt32, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_data.call(this, pszValueName, cbData, pData)
    end
    def get_data(this : ISpObjectTokenInit*, pszValueName : Win32cr::Foundation::PWSTR, pcbData : UInt32*, pData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data.call(this, pszValueName, pcbData, pData)
    end
    def set_string_value(this : ISpObjectTokenInit*, pszValueName : Win32cr::Foundation::PWSTR, pszValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_string_value.call(this, pszValueName, pszValue)
    end
    def get_string_value(this : ISpObjectTokenInit*, pszValueName : Win32cr::Foundation::PWSTR, ppszValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_value.call(this, pszValueName, ppszValue)
    end
    def set_dword(this : ISpObjectTokenInit*, pszValueName : Win32cr::Foundation::PWSTR, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_dword.call(this, pszValueName, dwValue)
    end
    def get_dword(this : ISpObjectTokenInit*, pszValueName : Win32cr::Foundation::PWSTR, pdwValue : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dword.call(this, pszValueName, pdwValue)
    end
    def open_key(this : ISpObjectTokenInit*, pszSubKeyName : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_key.call(this, pszSubKeyName, ppSubKey)
    end
    def create_key(this : ISpObjectTokenInit*, pszSubKey : Win32cr::Foundation::PWSTR, ppSubKey : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_key.call(this, pszSubKey, ppSubKey)
    end
    def delete_key(this : ISpObjectTokenInit*, pszSubKey : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_key.call(this, pszSubKey)
    end
    def delete_value(this : ISpObjectTokenInit*, pszValueName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_value.call(this, pszValueName)
    end
    def enum_keys(this : ISpObjectTokenInit*, index : UInt32, ppszSubKeyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_keys.call(this, index, ppszSubKeyName)
    end
    def enum_values(this : ISpObjectTokenInit*, index : UInt32, ppszValueName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_values.call(this, index, ppszValueName)
    end
    def set_id(this : ISpObjectTokenInit*, pszCategoryId : Win32cr::Foundation::PWSTR, pszTokenId : Win32cr::Foundation::PWSTR, fCreateIfNotExist : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_id.call(this, pszCategoryId, pszTokenId, fCreateIfNotExist)
    end
    def get_id(this : ISpObjectTokenInit*, ppszCoMemTokenId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_id.call(this, ppszCoMemTokenId)
    end
    def get_category(this : ISpObjectTokenInit*, ppTokenCategory : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_category.call(this, ppTokenCategory)
    end
    def create_instance(this : ISpObjectTokenInit*, pUnkOuter : Void*, dwClsContext : UInt32, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, pUnkOuter, dwClsContext, riid, ppvObject)
    end
    def get_storage_file_name(this : ISpObjectTokenInit*, clsidCaller : LibC::GUID*, pszValueName : Win32cr::Foundation::PWSTR, pszFileNameSpecifier : Win32cr::Foundation::PWSTR, nFolder : UInt32, ppszFilePath : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_storage_file_name.call(this, clsidCaller, pszValueName, pszFileNameSpecifier, nFolder, ppszFilePath)
    end
    def remove_storage_file_name(this : ISpObjectTokenInit*, clsidCaller : LibC::GUID*, pszKeyName : Win32cr::Foundation::PWSTR, fDeleteFile : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_storage_file_name.call(this, clsidCaller, pszKeyName, fDeleteFile)
    end
    def remove(this : ISpObjectTokenInit*, pclsidCaller : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove.call(this, pclsidCaller)
    end
    def is_ui_supported(this : ISpObjectTokenInit*, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32, punkObject : Void*, pfSupported : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_supported.call(this, pszTypeOfUI, pvExtraData, cbExtraData, punkObject, pfSupported)
    end
    def display_ui(this : ISpObjectTokenInit*, hwndParent : Win32cr::Foundation::HWND, pszTitle : Win32cr::Foundation::PWSTR, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32, punkObject : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_ui.call(this, hwndParent, pszTitle, pszTypeOfUI, pvExtraData, cbExtraData, punkObject)
    end
    def matches_attributes(this : ISpObjectTokenInit*, pszAttributes : Win32cr::Foundation::PWSTR, pfMatches : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.matches_attributes.call(this, pszAttributes, pfMatches)
    end
    def init_from_data_key(this : ISpObjectTokenInit*, pszCategoryId : Win32cr::Foundation::PWSTR, pszTokenId : Win32cr::Foundation::PWSTR, pDataKey : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_from_data_key.call(this, pszCategoryId, pszTokenId, pDataKey)
    end

  end

  @[Extern]
  struct IEnumSpObjectTokensVtable
    getter query_interface : Proc(IEnumSpObjectTokens*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumSpObjectTokens*, UInt32)
    getter release : Proc(IEnumSpObjectTokens*, UInt32)
    getter next__ : Proc(IEnumSpObjectTokens*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumSpObjectTokens*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumSpObjectTokens*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumSpObjectTokens*, Void**, Win32cr::Foundation::HRESULT)
    getter item : Proc(IEnumSpObjectTokens*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_count : Proc(IEnumSpObjectTokens*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone, @item, @get_count)
    end
  end

  @[Extern]
  struct IEnumSpObjectTokens
    GUID = LibC::GUID.new(0x6b64f9e_u32, 0x7fda_u16, 0x11d2_u16, StaticArray[0xb4_u8, 0xf2_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x79_u8, 0x73_u8, 0x96_u8])
    getter lpVtbl : IEnumSpObjectTokensVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumSpObjectTokens*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumSpObjectTokens*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumSpObjectTokens*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumSpObjectTokens*, celt : UInt32, pelt : Void**, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, pelt, pceltFetched)
    end
    def skip(this : IEnumSpObjectTokens*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumSpObjectTokens*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumSpObjectTokens*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnum)
    end
    def item(this : IEnumSpObjectTokens*, index : UInt32, ppToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, ppToken)
    end
    def get_count(this : IEnumSpObjectTokens*, pCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pCount)
    end

  end

  @[Extern]
  struct ISpObjectWithTokenVtable
    getter query_interface : Proc(ISpObjectWithToken*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpObjectWithToken*, UInt32)
    getter release : Proc(ISpObjectWithToken*, UInt32)
    getter set_object_token : Proc(ISpObjectWithToken*, Void*, Win32cr::Foundation::HRESULT)
    getter get_object_token : Proc(ISpObjectWithToken*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_object_token, @get_object_token)
    end
  end

  @[Extern]
  struct ISpObjectWithToken
    GUID = LibC::GUID.new(0x5b559f40_u32, 0xe952_u16, 0x11d2_u16, StaticArray[0xbb_u8, 0x91_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0xc0_u8])
    getter lpVtbl : ISpObjectWithTokenVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpObjectWithToken*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpObjectWithToken*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpObjectWithToken*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_object_token(this : ISpObjectWithToken*, pToken : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_object_token.call(this, pToken)
    end
    def get_object_token(this : ISpObjectWithToken*, ppToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_object_token.call(this, ppToken)
    end

  end

  @[Extern]
  struct ISpResourceManagerVtable
    getter query_interface : Proc(ISpResourceManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpResourceManager*, UInt32)
    getter release : Proc(ISpResourceManager*, UInt32)
    getter query_service : Proc(ISpResourceManager*, LibC::GUID*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter set_object : Proc(ISpResourceManager*, LibC::GUID*, Void*, Win32cr::Foundation::HRESULT)
    getter get_object : Proc(ISpResourceManager*, LibC::GUID*, LibC::GUID*, LibC::GUID*, Win32cr::Foundation::BOOL, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_service, @set_object, @get_object)
    end
  end

  @[Extern]
  struct ISpResourceManager
    GUID = LibC::GUID.new(0x93384e18_u32, 0x5014_u16, 0x43d5_u16, StaticArray[0xad_u8, 0xbb_u8, 0xa7_u8, 0x8e_u8, 0x5_u8, 0x59_u8, 0x26_u8, 0xbd_u8])
    getter lpVtbl : ISpResourceManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpResourceManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpResourceManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpResourceManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_service(this : ISpResourceManager*, guidService : LibC::GUID*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_service.call(this, guidService, riid, ppvObject)
    end
    def set_object(this : ISpResourceManager*, guidServiceId : LibC::GUID*, pUnkObject : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_object.call(this, guidServiceId, pUnkObject)
    end
    def get_object(this : ISpResourceManager*, guidServiceId : LibC::GUID*, object_clsid : LibC::GUID*, object_iid : LibC::GUID*, fReleaseWhenLastExternalRefReleased : Win32cr::Foundation::BOOL, ppObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_object.call(this, guidServiceId, object_clsid, object_iid, fReleaseWhenLastExternalRefReleased, ppObject)
    end

  end

  @[Extern]
  struct ISpEventSourceVtable
    getter query_interface : Proc(ISpEventSource*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpEventSource*, UInt32)
    getter release : Proc(ISpEventSource*, UInt32)
    getter set_notify_sink : Proc(ISpEventSource*, Void*, Win32cr::Foundation::HRESULT)
    getter set_notify_window_message : Proc(ISpEventSource*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_function : Proc(ISpEventSource*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_interface : Proc(ISpEventSource*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_win32_event : Proc(ISpEventSource*, Win32cr::Foundation::HRESULT)
    getter wait_for_notify_event : Proc(ISpEventSource*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_notify_event_handle : Proc(ISpEventSource*, Win32cr::Foundation::HANDLE)
    getter set_interest : Proc(ISpEventSource*, UInt64, UInt64, Win32cr::Foundation::HRESULT)
    getter get_events : Proc(ISpEventSource*, UInt32, Win32cr::Media::Speech::SPEVENT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_info : Proc(ISpEventSource*, Win32cr::Media::Speech::SPEVENTSOURCEINFO*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_notify_sink, @set_notify_window_message, @set_notify_callback_function, @set_notify_callback_interface, @set_notify_win32_event, @wait_for_notify_event, @get_notify_event_handle, @set_interest, @get_events, @get_info)
    end
  end

  @[Extern]
  struct ISpEventSource
    GUID = LibC::GUID.new(0xbe7a9cce_u32, 0x5f9e_u16, 0x11d2_u16, StaticArray[0x96_u8, 0xf_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])
    getter lpVtbl : ISpEventSourceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpEventSource*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpEventSource*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpEventSource*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_notify_sink(this : ISpEventSource*, pNotifySink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_sink.call(this, pNotifySink)
    end
    def set_notify_window_message(this : ISpEventSource*, hWnd : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_window_message.call(this, hWnd, msg, wParam, lParam)
    end
    def set_notify_callback_function(this : ISpEventSource*, pfnCallback : Win32cr::Media::Speech::SPNOTIFYCALLBACK, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_function.call(this, Win32cr::LibCBridge.arg(pfnCallback, ::Pointer(Void)), wParam, lParam)
    end
    def set_notify_callback_interface(this : ISpEventSource*, pSpCallback : Void*, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_interface.call(this, pSpCallback, wParam, lParam)
    end
    def set_notify_win32_event(this : ISpEventSource*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_win32_event.call(this)
    end
    def wait_for_notify_event(this : ISpEventSource*, dwMilliseconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_notify_event.call(this, dwMilliseconds)
    end
    def get_notify_event_handle(this : ISpEventSource*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.get_notify_event_handle.call(this)
    end
    def set_interest(this : ISpEventSource*, ullEventInterest : UInt64, ullQueuedInterest : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_interest.call(this, ullEventInterest, ullQueuedInterest)
    end
    def get_events(this : ISpEventSource*, ulCount : UInt32, pEventArray : Win32cr::Media::Speech::SPEVENT*, pulFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_events.call(this, ulCount, pEventArray, pulFetched)
    end
    def get_info(this : ISpEventSource*, pInfo : Win32cr::Media::Speech::SPEVENTSOURCEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_info.call(this, pInfo)
    end

  end

  @[Extern]
  struct ISpEventSource2Vtable
    getter query_interface : Proc(ISpEventSource2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpEventSource2*, UInt32)
    getter release : Proc(ISpEventSource2*, UInt32)
    getter set_notify_sink : Proc(ISpEventSource2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_notify_window_message : Proc(ISpEventSource2*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_function : Proc(ISpEventSource2*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_interface : Proc(ISpEventSource2*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_win32_event : Proc(ISpEventSource2*, Win32cr::Foundation::HRESULT)
    getter wait_for_notify_event : Proc(ISpEventSource2*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_notify_event_handle : Proc(ISpEventSource2*, Win32cr::Foundation::HANDLE)
    getter set_interest : Proc(ISpEventSource2*, UInt64, UInt64, Win32cr::Foundation::HRESULT)
    getter get_events : Proc(ISpEventSource2*, UInt32, Win32cr::Media::Speech::SPEVENT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_info : Proc(ISpEventSource2*, Win32cr::Media::Speech::SPEVENTSOURCEINFO*, Win32cr::Foundation::HRESULT)
    getter get_events_ex : Proc(ISpEventSource2*, UInt32, Win32cr::Media::Speech::SPEVENTEX*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_notify_sink, @set_notify_window_message, @set_notify_callback_function, @set_notify_callback_interface, @set_notify_win32_event, @wait_for_notify_event, @get_notify_event_handle, @set_interest, @get_events, @get_info, @get_events_ex)
    end
  end

  @[Extern]
  struct ISpEventSource2
    GUID = LibC::GUID.new(0x2373a435_u32, 0x6a4b_u16, 0x429e_u16, StaticArray[0xa6_u8, 0xac_u8, 0xd4_u8, 0x23_u8, 0x1a_u8, 0x61_u8, 0x97_u8, 0x5b_u8])
    getter lpVtbl : ISpEventSource2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpEventSource2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpEventSource2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpEventSource2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_notify_sink(this : ISpEventSource2*, pNotifySink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_sink.call(this, pNotifySink)
    end
    def set_notify_window_message(this : ISpEventSource2*, hWnd : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_window_message.call(this, hWnd, msg, wParam, lParam)
    end
    def set_notify_callback_function(this : ISpEventSource2*, pfnCallback : Win32cr::Media::Speech::SPNOTIFYCALLBACK, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_function.call(this, Win32cr::LibCBridge.arg(pfnCallback, ::Pointer(Void)), wParam, lParam)
    end
    def set_notify_callback_interface(this : ISpEventSource2*, pSpCallback : Void*, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_interface.call(this, pSpCallback, wParam, lParam)
    end
    def set_notify_win32_event(this : ISpEventSource2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_win32_event.call(this)
    end
    def wait_for_notify_event(this : ISpEventSource2*, dwMilliseconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_notify_event.call(this, dwMilliseconds)
    end
    def get_notify_event_handle(this : ISpEventSource2*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.get_notify_event_handle.call(this)
    end
    def set_interest(this : ISpEventSource2*, ullEventInterest : UInt64, ullQueuedInterest : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_interest.call(this, ullEventInterest, ullQueuedInterest)
    end
    def get_events(this : ISpEventSource2*, ulCount : UInt32, pEventArray : Win32cr::Media::Speech::SPEVENT*, pulFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_events.call(this, ulCount, pEventArray, pulFetched)
    end
    def get_info(this : ISpEventSource2*, pInfo : Win32cr::Media::Speech::SPEVENTSOURCEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_info.call(this, pInfo)
    end
    def get_events_ex(this : ISpEventSource2*, ulCount : UInt32, pEventArray : Win32cr::Media::Speech::SPEVENTEX*, pulFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_events_ex.call(this, ulCount, pEventArray, pulFetched)
    end

  end

  @[Extern]
  struct ISpEventSinkVtable
    getter query_interface : Proc(ISpEventSink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpEventSink*, UInt32)
    getter release : Proc(ISpEventSink*, UInt32)
    getter add_events : Proc(ISpEventSink*, Win32cr::Media::Speech::SPEVENT*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_event_interest : Proc(ISpEventSink*, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_events, @get_event_interest)
    end
  end

  @[Extern]
  struct ISpEventSink
    GUID = LibC::GUID.new(0xbe7a9cc9_u32, 0x5f9e_u16, 0x11d2_u16, StaticArray[0x96_u8, 0xf_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0x28_u8])
    getter lpVtbl : ISpEventSinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpEventSink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpEventSink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpEventSink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_events(this : ISpEventSink*, pEventArray : Win32cr::Media::Speech::SPEVENT*, ulCount : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_events.call(this, pEventArray, ulCount)
    end
    def get_event_interest(this : ISpEventSink*, pullEventInterest : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_event_interest.call(this, pullEventInterest)
    end

  end

  @[Extern]
  struct ISpStreamFormatVtable
    getter query_interface : Proc(ISpStreamFormat*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpStreamFormat*, UInt32)
    getter release : Proc(ISpStreamFormat*, UInt32)
    getter read : Proc(ISpStreamFormat*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpStreamFormat*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpStreamFormat*, Int64, Win32cr::System::Com::STREAM_SEEK, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_size : Proc(ISpStreamFormat*, UInt64, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(ISpStreamFormat*, Void*, UInt64, UInt64*, UInt64*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpStreamFormat*, Win32cr::System::Com::STGC, Win32cr::Foundation::HRESULT)
    getter revert : Proc(ISpStreamFormat*, Win32cr::Foundation::HRESULT)
    getter lock_region : Proc(ISpStreamFormat*, UInt64, UInt64, Win32cr::System::Com::LOCKTYPE, Win32cr::Foundation::HRESULT)
    getter unlock_region : Proc(ISpStreamFormat*, UInt64, UInt64, UInt32, Win32cr::Foundation::HRESULT)
    getter stat : Proc(ISpStreamFormat*, Win32cr::System::Com::STATSTG*, Win32cr::System::Com::STATFLAG, Win32cr::Foundation::HRESULT)
    getter clone : Proc(ISpStreamFormat*, Void**, Win32cr::Foundation::HRESULT)
    getter get_format : Proc(ISpStreamFormat*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write, @seek, @set_size, @copy_to, @commit, @revert, @lock_region, @unlock_region, @stat, @clone, @get_format)
    end
  end

  @[Extern]
  struct ISpStreamFormat
    GUID = LibC::GUID.new(0xbed530be_u32, 0x2606_u16, 0x4f4d_u16, StaticArray[0xa1_u8, 0xc0_u8, 0x54_u8, 0xc5_u8, 0xcd_u8, 0xa5_u8, 0x56_u8, 0x6f_u8])
    getter lpVtbl : ISpStreamFormatVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpStreamFormat*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpStreamFormat*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpStreamFormat*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ISpStreamFormat*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def write(this : ISpStreamFormat*, pv : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pv, cb, pcbWritten)
    end
    def seek(this : ISpStreamFormat*, dlibMove : Int64, dwOrigin : Win32cr::System::Com::STREAM_SEEK, plibNewPosition : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, dlibMove, dwOrigin, plibNewPosition)
    end
    def set_size(this : ISpStreamFormat*, libNewSize : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_size.call(this, libNewSize)
    end
    def copy_to(this : ISpStreamFormat*, pstm : Void*, cb : UInt64, pcbRead : UInt64*, pcbWritten : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, pstm, cb, pcbRead, pcbWritten)
    end
    def commit(this : ISpStreamFormat*, grfCommitFlags : Win32cr::System::Com::STGC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, grfCommitFlags)
    end
    def revert(this : ISpStreamFormat*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revert.call(this)
    end
    def lock_region(this : ISpStreamFormat*, libOffset : UInt64, cb : UInt64, dwLockType : Win32cr::System::Com::LOCKTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_region.call(this, libOffset, cb, dwLockType)
    end
    def unlock_region(this : ISpStreamFormat*, libOffset : UInt64, cb : UInt64, dwLockType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_region.call(this, libOffset, cb, dwLockType)
    end
    def stat(this : ISpStreamFormat*, pstatstg : Win32cr::System::Com::STATSTG*, grfStatFlag : Win32cr::System::Com::STATFLAG) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stat.call(this, pstatstg, grfStatFlag)
    end
    def clone(this : ISpStreamFormat*, ppstm : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppstm)
    end
    def get_format(this : ISpStreamFormat*, pguidFormatId : LibC::GUID*, ppCoMemWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format.call(this, pguidFormatId, ppCoMemWaveFormatEx)
    end

  end

  @[Extern]
  struct ISpStreamVtable
    getter query_interface : Proc(ISpStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpStream*, UInt32)
    getter release : Proc(ISpStream*, UInt32)
    getter read : Proc(ISpStream*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpStream*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpStream*, Int64, Win32cr::System::Com::STREAM_SEEK, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_size : Proc(ISpStream*, UInt64, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(ISpStream*, Void*, UInt64, UInt64*, UInt64*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpStream*, Win32cr::System::Com::STGC, Win32cr::Foundation::HRESULT)
    getter revert : Proc(ISpStream*, Win32cr::Foundation::HRESULT)
    getter lock_region : Proc(ISpStream*, UInt64, UInt64, Win32cr::System::Com::LOCKTYPE, Win32cr::Foundation::HRESULT)
    getter unlock_region : Proc(ISpStream*, UInt64, UInt64, UInt32, Win32cr::Foundation::HRESULT)
    getter stat : Proc(ISpStream*, Win32cr::System::Com::STATSTG*, Win32cr::System::Com::STATFLAG, Win32cr::Foundation::HRESULT)
    getter clone : Proc(ISpStream*, Void**, Win32cr::Foundation::HRESULT)
    getter get_format : Proc(ISpStream*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter set_base_stream : Proc(ISpStream*, Void*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HRESULT)
    getter get_base_stream : Proc(ISpStream*, Void**, Win32cr::Foundation::HRESULT)
    getter bind_to_file : Proc(ISpStream*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPFILEMODE, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, UInt64, Win32cr::Foundation::HRESULT)
    getter close : Proc(ISpStream*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write, @seek, @set_size, @copy_to, @commit, @revert, @lock_region, @unlock_region, @stat, @clone, @get_format, @set_base_stream, @get_base_stream, @bind_to_file, @close)
    end
  end

  @[Extern]
  struct ISpStream
    GUID = LibC::GUID.new(0x12e3cca9_u32, 0x7518_u16, 0x44c5_u16, StaticArray[0xa5_u8, 0xe7_u8, 0xba_u8, 0x5a_u8, 0x79_u8, 0xcb_u8, 0x92_u8, 0x9e_u8])
    getter lpVtbl : ISpStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ISpStream*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def write(this : ISpStream*, pv : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pv, cb, pcbWritten)
    end
    def seek(this : ISpStream*, dlibMove : Int64, dwOrigin : Win32cr::System::Com::STREAM_SEEK, plibNewPosition : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, dlibMove, dwOrigin, plibNewPosition)
    end
    def set_size(this : ISpStream*, libNewSize : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_size.call(this, libNewSize)
    end
    def copy_to(this : ISpStream*, pstm : Void*, cb : UInt64, pcbRead : UInt64*, pcbWritten : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, pstm, cb, pcbRead, pcbWritten)
    end
    def commit(this : ISpStream*, grfCommitFlags : Win32cr::System::Com::STGC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, grfCommitFlags)
    end
    def revert(this : ISpStream*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revert.call(this)
    end
    def lock_region(this : ISpStream*, libOffset : UInt64, cb : UInt64, dwLockType : Win32cr::System::Com::LOCKTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_region.call(this, libOffset, cb, dwLockType)
    end
    def unlock_region(this : ISpStream*, libOffset : UInt64, cb : UInt64, dwLockType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_region.call(this, libOffset, cb, dwLockType)
    end
    def stat(this : ISpStream*, pstatstg : Win32cr::System::Com::STATSTG*, grfStatFlag : Win32cr::System::Com::STATFLAG) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stat.call(this, pstatstg, grfStatFlag)
    end
    def clone(this : ISpStream*, ppstm : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppstm)
    end
    def get_format(this : ISpStream*, pguidFormatId : LibC::GUID*, ppCoMemWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format.call(this, pguidFormatId, ppCoMemWaveFormatEx)
    end
    def set_base_stream(this : ISpStream*, pStream : Void*, rguidFormat : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_base_stream.call(this, pStream, rguidFormat, pWaveFormatEx)
    end
    def get_base_stream(this : ISpStream*, ppStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_base_stream.call(this, ppStream)
    end
    def bind_to_file(this : ISpStream*, pszFileName : Win32cr::Foundation::PWSTR, eMode : Win32cr::Media::Speech::SPFILEMODE, pFormatId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*, ullEventInterest : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.bind_to_file.call(this, pszFileName, eMode, pFormatId, pWaveFormatEx, ullEventInterest)
    end
    def close(this : ISpStream*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end

  end

  @[Extern]
  struct ISpStreamFormatConverterVtable
    getter query_interface : Proc(ISpStreamFormatConverter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpStreamFormatConverter*, UInt32)
    getter release : Proc(ISpStreamFormatConverter*, UInt32)
    getter read : Proc(ISpStreamFormatConverter*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpStreamFormatConverter*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpStreamFormatConverter*, Int64, Win32cr::System::Com::STREAM_SEEK, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_size : Proc(ISpStreamFormatConverter*, UInt64, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(ISpStreamFormatConverter*, Void*, UInt64, UInt64*, UInt64*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpStreamFormatConverter*, Win32cr::System::Com::STGC, Win32cr::Foundation::HRESULT)
    getter revert : Proc(ISpStreamFormatConverter*, Win32cr::Foundation::HRESULT)
    getter lock_region : Proc(ISpStreamFormatConverter*, UInt64, UInt64, Win32cr::System::Com::LOCKTYPE, Win32cr::Foundation::HRESULT)
    getter unlock_region : Proc(ISpStreamFormatConverter*, UInt64, UInt64, UInt32, Win32cr::Foundation::HRESULT)
    getter stat : Proc(ISpStreamFormatConverter*, Win32cr::System::Com::STATSTG*, Win32cr::System::Com::STATFLAG, Win32cr::Foundation::HRESULT)
    getter clone : Proc(ISpStreamFormatConverter*, Void**, Win32cr::Foundation::HRESULT)
    getter get_format : Proc(ISpStreamFormatConverter*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter set_base_stream : Proc(ISpStreamFormatConverter*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_base_stream : Proc(ISpStreamFormatConverter*, Void**, Win32cr::Foundation::HRESULT)
    getter set_format : Proc(ISpStreamFormatConverter*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HRESULT)
    getter reset_seek_position : Proc(ISpStreamFormatConverter*, Win32cr::Foundation::HRESULT)
    getter scale_converted_to_base_offset : Proc(ISpStreamFormatConverter*, UInt64, UInt64*, Win32cr::Foundation::HRESULT)
    getter scale_base_to_converted_offset : Proc(ISpStreamFormatConverter*, UInt64, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write, @seek, @set_size, @copy_to, @commit, @revert, @lock_region, @unlock_region, @stat, @clone, @get_format, @set_base_stream, @get_base_stream, @set_format, @reset_seek_position, @scale_converted_to_base_offset, @scale_base_to_converted_offset)
    end
  end

  @[Extern]
  struct ISpStreamFormatConverter
    GUID = LibC::GUID.new(0x678a932c_u32, 0xea71_u16, 0x4446_u16, StaticArray[0x9b_u8, 0x41_u8, 0x78_u8, 0xfd_u8, 0xa6_u8, 0x28_u8, 0xa_u8, 0x29_u8])
    getter lpVtbl : ISpStreamFormatConverterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpStreamFormatConverter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpStreamFormatConverter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpStreamFormatConverter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ISpStreamFormatConverter*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def write(this : ISpStreamFormatConverter*, pv : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pv, cb, pcbWritten)
    end
    def seek(this : ISpStreamFormatConverter*, dlibMove : Int64, dwOrigin : Win32cr::System::Com::STREAM_SEEK, plibNewPosition : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, dlibMove, dwOrigin, plibNewPosition)
    end
    def set_size(this : ISpStreamFormatConverter*, libNewSize : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_size.call(this, libNewSize)
    end
    def copy_to(this : ISpStreamFormatConverter*, pstm : Void*, cb : UInt64, pcbRead : UInt64*, pcbWritten : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, pstm, cb, pcbRead, pcbWritten)
    end
    def commit(this : ISpStreamFormatConverter*, grfCommitFlags : Win32cr::System::Com::STGC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, grfCommitFlags)
    end
    def revert(this : ISpStreamFormatConverter*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revert.call(this)
    end
    def lock_region(this : ISpStreamFormatConverter*, libOffset : UInt64, cb : UInt64, dwLockType : Win32cr::System::Com::LOCKTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_region.call(this, libOffset, cb, dwLockType)
    end
    def unlock_region(this : ISpStreamFormatConverter*, libOffset : UInt64, cb : UInt64, dwLockType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_region.call(this, libOffset, cb, dwLockType)
    end
    def stat(this : ISpStreamFormatConverter*, pstatstg : Win32cr::System::Com::STATSTG*, grfStatFlag : Win32cr::System::Com::STATFLAG) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stat.call(this, pstatstg, grfStatFlag)
    end
    def clone(this : ISpStreamFormatConverter*, ppstm : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppstm)
    end
    def get_format(this : ISpStreamFormatConverter*, pguidFormatId : LibC::GUID*, ppCoMemWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format.call(this, pguidFormatId, ppCoMemWaveFormatEx)
    end
    def set_base_stream(this : ISpStreamFormatConverter*, pStream : Void*, fSetFormatToBaseStreamFormat : Win32cr::Foundation::BOOL, fWriteToBaseStream : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_base_stream.call(this, pStream, fSetFormatToBaseStreamFormat, fWriteToBaseStream)
    end
    def get_base_stream(this : ISpStreamFormatConverter*, ppStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_base_stream.call(this, ppStream)
    end
    def set_format(this : ISpStreamFormatConverter*, rguidFormatIdOfConvertedStream : LibC::GUID*, pWaveFormatExOfConvertedStream : Win32cr::Media::Audio::WAVEFORMATEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_format.call(this, rguidFormatIdOfConvertedStream, pWaveFormatExOfConvertedStream)
    end
    def reset_seek_position(this : ISpStreamFormatConverter*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset_seek_position.call(this)
    end
    def scale_converted_to_base_offset(this : ISpStreamFormatConverter*, ullOffsetConvertedStream : UInt64, pullOffsetBaseStream : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scale_converted_to_base_offset.call(this, ullOffsetConvertedStream, pullOffsetBaseStream)
    end
    def scale_base_to_converted_offset(this : ISpStreamFormatConverter*, ullOffsetBaseStream : UInt64, pullOffsetConvertedStream : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scale_base_to_converted_offset.call(this, ullOffsetBaseStream, pullOffsetConvertedStream)
    end

  end

  @[Extern]
  struct ISpAudioVtable
    getter query_interface : Proc(ISpAudio*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpAudio*, UInt32)
    getter release : Proc(ISpAudio*, UInt32)
    getter read : Proc(ISpAudio*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpAudio*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpAudio*, Int64, Win32cr::System::Com::STREAM_SEEK, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_size : Proc(ISpAudio*, UInt64, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(ISpAudio*, Void*, UInt64, UInt64*, UInt64*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpAudio*, Win32cr::System::Com::STGC, Win32cr::Foundation::HRESULT)
    getter revert : Proc(ISpAudio*, Win32cr::Foundation::HRESULT)
    getter lock_region : Proc(ISpAudio*, UInt64, UInt64, Win32cr::System::Com::LOCKTYPE, Win32cr::Foundation::HRESULT)
    getter unlock_region : Proc(ISpAudio*, UInt64, UInt64, UInt32, Win32cr::Foundation::HRESULT)
    getter stat : Proc(ISpAudio*, Win32cr::System::Com::STATSTG*, Win32cr::System::Com::STATFLAG, Win32cr::Foundation::HRESULT)
    getter clone : Proc(ISpAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_format : Proc(ISpAudio*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter set_state : Proc(ISpAudio*, Win32cr::Media::Speech::SPAUDIOSTATE, UInt64, Win32cr::Foundation::HRESULT)
    getter set_format : Proc(ISpAudio*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HRESULT)
    getter get_status : Proc(ISpAudio*, Win32cr::Media::Speech::SPAUDIOSTATUS*, Win32cr::Foundation::HRESULT)
    getter set_buffer_info : Proc(ISpAudio*, Win32cr::Media::Speech::SPAUDIOBUFFERINFO*, Win32cr::Foundation::HRESULT)
    getter get_buffer_info : Proc(ISpAudio*, Win32cr::Media::Speech::SPAUDIOBUFFERINFO*, Win32cr::Foundation::HRESULT)
    getter get_default_format : Proc(ISpAudio*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter event_handle : Proc(ISpAudio*, Win32cr::Foundation::HANDLE)
    getter get_volume_level : Proc(ISpAudio*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_volume_level : Proc(ISpAudio*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_buffer_notify_size : Proc(ISpAudio*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_buffer_notify_size : Proc(ISpAudio*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write, @seek, @set_size, @copy_to, @commit, @revert, @lock_region, @unlock_region, @stat, @clone, @get_format, @set_state, @set_format, @get_status, @set_buffer_info, @get_buffer_info, @get_default_format, @event_handle, @get_volume_level, @set_volume_level, @get_buffer_notify_size, @set_buffer_notify_size)
    end
  end

  @[Extern]
  struct ISpAudio
    GUID = LibC::GUID.new(0xc05c768f_u32, 0xfae8_u16, 0x4ec2_u16, StaticArray[0x8e_u8, 0x7_u8, 0x33_u8, 0x83_u8, 0x21_u8, 0xc1_u8, 0x24_u8, 0x52_u8])
    getter lpVtbl : ISpAudioVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpAudio*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpAudio*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpAudio*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ISpAudio*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def write(this : ISpAudio*, pv : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pv, cb, pcbWritten)
    end
    def seek(this : ISpAudio*, dlibMove : Int64, dwOrigin : Win32cr::System::Com::STREAM_SEEK, plibNewPosition : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, dlibMove, dwOrigin, plibNewPosition)
    end
    def set_size(this : ISpAudio*, libNewSize : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_size.call(this, libNewSize)
    end
    def copy_to(this : ISpAudio*, pstm : Void*, cb : UInt64, pcbRead : UInt64*, pcbWritten : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, pstm, cb, pcbRead, pcbWritten)
    end
    def commit(this : ISpAudio*, grfCommitFlags : Win32cr::System::Com::STGC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, grfCommitFlags)
    end
    def revert(this : ISpAudio*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revert.call(this)
    end
    def lock_region(this : ISpAudio*, libOffset : UInt64, cb : UInt64, dwLockType : Win32cr::System::Com::LOCKTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_region.call(this, libOffset, cb, dwLockType)
    end
    def unlock_region(this : ISpAudio*, libOffset : UInt64, cb : UInt64, dwLockType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_region.call(this, libOffset, cb, dwLockType)
    end
    def stat(this : ISpAudio*, pstatstg : Win32cr::System::Com::STATSTG*, grfStatFlag : Win32cr::System::Com::STATFLAG) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stat.call(this, pstatstg, grfStatFlag)
    end
    def clone(this : ISpAudio*, ppstm : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppstm)
    end
    def get_format(this : ISpAudio*, pguidFormatId : LibC::GUID*, ppCoMemWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format.call(this, pguidFormatId, ppCoMemWaveFormatEx)
    end
    def set_state(this : ISpAudio*, new_state : Win32cr::Media::Speech::SPAUDIOSTATE, ullReserved : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_state.call(this, new_state, ullReserved)
    end
    def set_format(this : ISpAudio*, rguidFmtId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_format.call(this, rguidFmtId, pWaveFormatEx)
    end
    def get_status(this : ISpAudio*, pStatus : Win32cr::Media::Speech::SPAUDIOSTATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status.call(this, pStatus)
    end
    def set_buffer_info(this : ISpAudio*, pBuffInfo : Win32cr::Media::Speech::SPAUDIOBUFFERINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_buffer_info.call(this, pBuffInfo)
    end
    def get_buffer_info(this : ISpAudio*, pBuffInfo : Win32cr::Media::Speech::SPAUDIOBUFFERINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer_info.call(this, pBuffInfo)
    end
    def get_default_format(this : ISpAudio*, pFormatId : LibC::GUID*, ppCoMemWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_default_format.call(this, pFormatId, ppCoMemWaveFormatEx)
    end
    def event_handle(this : ISpAudio*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.event_handle.call(this)
    end
    def get_volume_level(this : ISpAudio*, pLevel : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_volume_level.call(this, pLevel)
    end
    def set_volume_level(this : ISpAudio*, level : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_volume_level.call(this, level)
    end
    def get_buffer_notify_size(this : ISpAudio*, pcbSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer_notify_size.call(this, pcbSize)
    end
    def set_buffer_notify_size(this : ISpAudio*, cbSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_buffer_notify_size.call(this, cbSize)
    end

  end

  @[Extern]
  struct ISpMMSysAudioVtable
    getter query_interface : Proc(ISpMMSysAudio*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpMMSysAudio*, UInt32)
    getter release : Proc(ISpMMSysAudio*, UInt32)
    getter read : Proc(ISpMMSysAudio*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpMMSysAudio*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpMMSysAudio*, Int64, Win32cr::System::Com::STREAM_SEEK, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_size : Proc(ISpMMSysAudio*, UInt64, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(ISpMMSysAudio*, Void*, UInt64, UInt64*, UInt64*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpMMSysAudio*, Win32cr::System::Com::STGC, Win32cr::Foundation::HRESULT)
    getter revert : Proc(ISpMMSysAudio*, Win32cr::Foundation::HRESULT)
    getter lock_region : Proc(ISpMMSysAudio*, UInt64, UInt64, Win32cr::System::Com::LOCKTYPE, Win32cr::Foundation::HRESULT)
    getter unlock_region : Proc(ISpMMSysAudio*, UInt64, UInt64, UInt32, Win32cr::Foundation::HRESULT)
    getter stat : Proc(ISpMMSysAudio*, Win32cr::System::Com::STATSTG*, Win32cr::System::Com::STATFLAG, Win32cr::Foundation::HRESULT)
    getter clone : Proc(ISpMMSysAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_format : Proc(ISpMMSysAudio*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter set_state : Proc(ISpMMSysAudio*, Win32cr::Media::Speech::SPAUDIOSTATE, UInt64, Win32cr::Foundation::HRESULT)
    getter set_format : Proc(ISpMMSysAudio*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HRESULT)
    getter get_status : Proc(ISpMMSysAudio*, Win32cr::Media::Speech::SPAUDIOSTATUS*, Win32cr::Foundation::HRESULT)
    getter set_buffer_info : Proc(ISpMMSysAudio*, Win32cr::Media::Speech::SPAUDIOBUFFERINFO*, Win32cr::Foundation::HRESULT)
    getter get_buffer_info : Proc(ISpMMSysAudio*, Win32cr::Media::Speech::SPAUDIOBUFFERINFO*, Win32cr::Foundation::HRESULT)
    getter get_default_format : Proc(ISpMMSysAudio*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter event_handle : Proc(ISpMMSysAudio*, Win32cr::Foundation::HANDLE)
    getter get_volume_level : Proc(ISpMMSysAudio*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_volume_level : Proc(ISpMMSysAudio*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_buffer_notify_size : Proc(ISpMMSysAudio*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_buffer_notify_size : Proc(ISpMMSysAudio*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_device_id : Proc(ISpMMSysAudio*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_device_id : Proc(ISpMMSysAudio*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_mm_handle : Proc(ISpMMSysAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_line_id : Proc(ISpMMSysAudio*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_line_id : Proc(ISpMMSysAudio*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write, @seek, @set_size, @copy_to, @commit, @revert, @lock_region, @unlock_region, @stat, @clone, @get_format, @set_state, @set_format, @get_status, @set_buffer_info, @get_buffer_info, @get_default_format, @event_handle, @get_volume_level, @set_volume_level, @get_buffer_notify_size, @set_buffer_notify_size, @get_device_id, @set_device_id, @get_mm_handle, @get_line_id, @set_line_id)
    end
  end

  @[Extern]
  struct ISpMMSysAudio
    GUID = LibC::GUID.new(0x15806f6e_u32, 0x1d70_u16, 0x4b48_u16, StaticArray[0x98_u8, 0xe6_u8, 0x3b_u8, 0x1a_u8, 0x0_u8, 0x75_u8, 0x9_u8, 0xab_u8])
    getter lpVtbl : ISpMMSysAudioVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpMMSysAudio*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpMMSysAudio*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpMMSysAudio*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ISpMMSysAudio*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def write(this : ISpMMSysAudio*, pv : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pv, cb, pcbWritten)
    end
    def seek(this : ISpMMSysAudio*, dlibMove : Int64, dwOrigin : Win32cr::System::Com::STREAM_SEEK, plibNewPosition : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, dlibMove, dwOrigin, plibNewPosition)
    end
    def set_size(this : ISpMMSysAudio*, libNewSize : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_size.call(this, libNewSize)
    end
    def copy_to(this : ISpMMSysAudio*, pstm : Void*, cb : UInt64, pcbRead : UInt64*, pcbWritten : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, pstm, cb, pcbRead, pcbWritten)
    end
    def commit(this : ISpMMSysAudio*, grfCommitFlags : Win32cr::System::Com::STGC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, grfCommitFlags)
    end
    def revert(this : ISpMMSysAudio*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revert.call(this)
    end
    def lock_region(this : ISpMMSysAudio*, libOffset : UInt64, cb : UInt64, dwLockType : Win32cr::System::Com::LOCKTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_region.call(this, libOffset, cb, dwLockType)
    end
    def unlock_region(this : ISpMMSysAudio*, libOffset : UInt64, cb : UInt64, dwLockType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_region.call(this, libOffset, cb, dwLockType)
    end
    def stat(this : ISpMMSysAudio*, pstatstg : Win32cr::System::Com::STATSTG*, grfStatFlag : Win32cr::System::Com::STATFLAG) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stat.call(this, pstatstg, grfStatFlag)
    end
    def clone(this : ISpMMSysAudio*, ppstm : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppstm)
    end
    def get_format(this : ISpMMSysAudio*, pguidFormatId : LibC::GUID*, ppCoMemWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format.call(this, pguidFormatId, ppCoMemWaveFormatEx)
    end
    def set_state(this : ISpMMSysAudio*, new_state : Win32cr::Media::Speech::SPAUDIOSTATE, ullReserved : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_state.call(this, new_state, ullReserved)
    end
    def set_format(this : ISpMMSysAudio*, rguidFmtId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_format.call(this, rguidFmtId, pWaveFormatEx)
    end
    def get_status(this : ISpMMSysAudio*, pStatus : Win32cr::Media::Speech::SPAUDIOSTATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status.call(this, pStatus)
    end
    def set_buffer_info(this : ISpMMSysAudio*, pBuffInfo : Win32cr::Media::Speech::SPAUDIOBUFFERINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_buffer_info.call(this, pBuffInfo)
    end
    def get_buffer_info(this : ISpMMSysAudio*, pBuffInfo : Win32cr::Media::Speech::SPAUDIOBUFFERINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer_info.call(this, pBuffInfo)
    end
    def get_default_format(this : ISpMMSysAudio*, pFormatId : LibC::GUID*, ppCoMemWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_default_format.call(this, pFormatId, ppCoMemWaveFormatEx)
    end
    def event_handle(this : ISpMMSysAudio*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.event_handle.call(this)
    end
    def get_volume_level(this : ISpMMSysAudio*, pLevel : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_volume_level.call(this, pLevel)
    end
    def set_volume_level(this : ISpMMSysAudio*, level : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_volume_level.call(this, level)
    end
    def get_buffer_notify_size(this : ISpMMSysAudio*, pcbSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer_notify_size.call(this, pcbSize)
    end
    def set_buffer_notify_size(this : ISpMMSysAudio*, cbSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_buffer_notify_size.call(this, cbSize)
    end
    def get_device_id(this : ISpMMSysAudio*, puDeviceId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_device_id.call(this, puDeviceId)
    end
    def set_device_id(this : ISpMMSysAudio*, uDeviceId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_device_id.call(this, uDeviceId)
    end
    def get_mm_handle(this : ISpMMSysAudio*, pHandle : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_mm_handle.call(this, pHandle)
    end
    def get_line_id(this : ISpMMSysAudio*, puLineId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_line_id.call(this, puLineId)
    end
    def set_line_id(this : ISpMMSysAudio*, uLineId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_line_id.call(this, uLineId)
    end

  end

  @[Extern]
  struct ISpTranscriptVtable
    getter query_interface : Proc(ISpTranscript*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpTranscript*, UInt32)
    getter release : Proc(ISpTranscript*, UInt32)
    getter get_transcript : Proc(ISpTranscript*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter append_transcript : Proc(ISpTranscript*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_transcript, @append_transcript)
    end
  end

  @[Extern]
  struct ISpTranscript
    GUID = LibC::GUID.new(0x10f63bce_u32, 0x201a_u16, 0x11d3_u16, StaticArray[0xac_u8, 0x70_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0xc0_u8])
    getter lpVtbl : ISpTranscriptVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpTranscript*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpTranscript*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpTranscript*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_transcript(this : ISpTranscript*, ppszTranscript : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_transcript.call(this, ppszTranscript)
    end
    def append_transcript(this : ISpTranscript*, pszTranscript : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.append_transcript.call(this, pszTranscript)
    end

  end

  @[Extern]
  struct ISpLexiconVtable
    getter query_interface : Proc(ISpLexicon*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpLexicon*, UInt32)
    getter release : Proc(ISpLexicon*, UInt32)
    getter get_pronunciations : Proc(ISpLexicon*, Win32cr::Foundation::PWSTR, UInt16, UInt32, Win32cr::Media::Speech::SPWORDPRONUNCIATIONLIST*, Win32cr::Foundation::HRESULT)
    getter add_pronunciation : Proc(ISpLexicon*, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Media::Speech::SPPARTOFSPEECH, UInt16*, Win32cr::Foundation::HRESULT)
    getter remove_pronunciation : Proc(ISpLexicon*, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Media::Speech::SPPARTOFSPEECH, UInt16*, Win32cr::Foundation::HRESULT)
    getter get_generation : Proc(ISpLexicon*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_generation_change : Proc(ISpLexicon*, UInt32, UInt32*, Win32cr::Media::Speech::SPWORDLIST*, Win32cr::Foundation::HRESULT)
    getter get_words : Proc(ISpLexicon*, UInt32, UInt32*, UInt32*, Win32cr::Media::Speech::SPWORDLIST*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_pronunciations, @add_pronunciation, @remove_pronunciation, @get_generation, @get_generation_change, @get_words)
    end
  end

  @[Extern]
  struct ISpLexicon
    GUID = LibC::GUID.new(0xda41a7c2_u32, 0x5383_u16, 0x4db2_u16, StaticArray[0x91_u8, 0x6b_u8, 0x6c_u8, 0x17_u8, 0x19_u8, 0xe3_u8, 0xdb_u8, 0x58_u8])
    getter lpVtbl : ISpLexiconVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpLexicon*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpLexicon*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpLexicon*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_pronunciations(this : ISpLexicon*, pszWord : Win32cr::Foundation::PWSTR, lang_id : UInt16, dwFlags : UInt32, pWordPronunciationList : Win32cr::Media::Speech::SPWORDPRONUNCIATIONLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pronunciations.call(this, pszWord, lang_id, dwFlags, pWordPronunciationList)
    end
    def add_pronunciation(this : ISpLexicon*, pszWord : Win32cr::Foundation::PWSTR, lang_id : UInt16, ePartOfSpeech : Win32cr::Media::Speech::SPPARTOFSPEECH, pszPronunciation : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_pronunciation.call(this, pszWord, lang_id, ePartOfSpeech, pszPronunciation)
    end
    def remove_pronunciation(this : ISpLexicon*, pszWord : Win32cr::Foundation::PWSTR, lang_id : UInt16, ePartOfSpeech : Win32cr::Media::Speech::SPPARTOFSPEECH, pszPronunciation : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_pronunciation.call(this, pszWord, lang_id, ePartOfSpeech, pszPronunciation)
    end
    def get_generation(this : ISpLexicon*, pdwGeneration : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_generation.call(this, pdwGeneration)
    end
    def get_generation_change(this : ISpLexicon*, dwFlags : UInt32, pdwGeneration : UInt32*, pWordList : Win32cr::Media::Speech::SPWORDLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_generation_change.call(this, dwFlags, pdwGeneration, pWordList)
    end
    def get_words(this : ISpLexicon*, dwFlags : UInt32, pdwGeneration : UInt32*, pdwCookie : UInt32*, pWordList : Win32cr::Media::Speech::SPWORDLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_words.call(this, dwFlags, pdwGeneration, pdwCookie, pWordList)
    end

  end

  @[Extern]
  struct ISpContainerLexiconVtable
    getter query_interface : Proc(ISpContainerLexicon*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpContainerLexicon*, UInt32)
    getter release : Proc(ISpContainerLexicon*, UInt32)
    getter get_pronunciations : Proc(ISpContainerLexicon*, Win32cr::Foundation::PWSTR, UInt16, UInt32, Win32cr::Media::Speech::SPWORDPRONUNCIATIONLIST*, Win32cr::Foundation::HRESULT)
    getter add_pronunciation : Proc(ISpContainerLexicon*, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Media::Speech::SPPARTOFSPEECH, UInt16*, Win32cr::Foundation::HRESULT)
    getter remove_pronunciation : Proc(ISpContainerLexicon*, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Media::Speech::SPPARTOFSPEECH, UInt16*, Win32cr::Foundation::HRESULT)
    getter get_generation : Proc(ISpContainerLexicon*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_generation_change : Proc(ISpContainerLexicon*, UInt32, UInt32*, Win32cr::Media::Speech::SPWORDLIST*, Win32cr::Foundation::HRESULT)
    getter get_words : Proc(ISpContainerLexicon*, UInt32, UInt32*, UInt32*, Win32cr::Media::Speech::SPWORDLIST*, Win32cr::Foundation::HRESULT)
    getter add_lexicon : Proc(ISpContainerLexicon*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_pronunciations, @add_pronunciation, @remove_pronunciation, @get_generation, @get_generation_change, @get_words, @add_lexicon)
    end
  end

  @[Extern]
  struct ISpContainerLexicon
    GUID = LibC::GUID.new(0x8565572f_u32, 0xc094_u16, 0x41cc_u16, StaticArray[0xb5_u8, 0x6e_u8, 0x10_u8, 0xbd_u8, 0x9c_u8, 0x3f_u8, 0xf0_u8, 0x44_u8])
    getter lpVtbl : ISpContainerLexiconVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpContainerLexicon*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpContainerLexicon*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpContainerLexicon*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_pronunciations(this : ISpContainerLexicon*, pszWord : Win32cr::Foundation::PWSTR, lang_id : UInt16, dwFlags : UInt32, pWordPronunciationList : Win32cr::Media::Speech::SPWORDPRONUNCIATIONLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pronunciations.call(this, pszWord, lang_id, dwFlags, pWordPronunciationList)
    end
    def add_pronunciation(this : ISpContainerLexicon*, pszWord : Win32cr::Foundation::PWSTR, lang_id : UInt16, ePartOfSpeech : Win32cr::Media::Speech::SPPARTOFSPEECH, pszPronunciation : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_pronunciation.call(this, pszWord, lang_id, ePartOfSpeech, pszPronunciation)
    end
    def remove_pronunciation(this : ISpContainerLexicon*, pszWord : Win32cr::Foundation::PWSTR, lang_id : UInt16, ePartOfSpeech : Win32cr::Media::Speech::SPPARTOFSPEECH, pszPronunciation : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_pronunciation.call(this, pszWord, lang_id, ePartOfSpeech, pszPronunciation)
    end
    def get_generation(this : ISpContainerLexicon*, pdwGeneration : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_generation.call(this, pdwGeneration)
    end
    def get_generation_change(this : ISpContainerLexicon*, dwFlags : UInt32, pdwGeneration : UInt32*, pWordList : Win32cr::Media::Speech::SPWORDLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_generation_change.call(this, dwFlags, pdwGeneration, pWordList)
    end
    def get_words(this : ISpContainerLexicon*, dwFlags : UInt32, pdwGeneration : UInt32*, pdwCookie : UInt32*, pWordList : Win32cr::Media::Speech::SPWORDLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_words.call(this, dwFlags, pdwGeneration, pdwCookie, pWordList)
    end
    def add_lexicon(this : ISpContainerLexicon*, pAddLexicon : Void*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_lexicon.call(this, pAddLexicon, dwFlags)
    end

  end

  @[Extern]
  struct ISpShortcutVtable
    getter query_interface : Proc(ISpShortcut*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpShortcut*, UInt32)
    getter release : Proc(ISpShortcut*, UInt32)
    getter add_shortcut : Proc(ISpShortcut*, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPSHORTCUTTYPE, Win32cr::Foundation::HRESULT)
    getter remove_shortcut : Proc(ISpShortcut*, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPSHORTCUTTYPE, Win32cr::Foundation::HRESULT)
    getter get_shortcuts : Proc(ISpShortcut*, UInt16, Win32cr::Media::Speech::SPSHORTCUTPAIRLIST*, Win32cr::Foundation::HRESULT)
    getter get_generation : Proc(ISpShortcut*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_words_from_generation_change : Proc(ISpShortcut*, UInt32*, Win32cr::Media::Speech::SPWORDLIST*, Win32cr::Foundation::HRESULT)
    getter get_words : Proc(ISpShortcut*, UInt32*, UInt32*, Win32cr::Media::Speech::SPWORDLIST*, Win32cr::Foundation::HRESULT)
    getter get_shortcuts_for_generation : Proc(ISpShortcut*, UInt32*, UInt32*, Win32cr::Media::Speech::SPSHORTCUTPAIRLIST*, Win32cr::Foundation::HRESULT)
    getter get_generation_change : Proc(ISpShortcut*, UInt32*, Win32cr::Media::Speech::SPSHORTCUTPAIRLIST*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_shortcut, @remove_shortcut, @get_shortcuts, @get_generation, @get_words_from_generation_change, @get_words, @get_shortcuts_for_generation, @get_generation_change)
    end
  end

  @[Extern]
  struct ISpShortcut
    GUID = LibC::GUID.new(0x3df681e2_u32, 0xea56_u16, 0x11d9_u16, StaticArray[0x8b_u8, 0xde_u8, 0xf6_u8, 0x6b_u8, 0xad_u8, 0x1e_u8, 0x3f_u8, 0x3a_u8])
    getter lpVtbl : ISpShortcutVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpShortcut*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpShortcut*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpShortcut*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_shortcut(this : ISpShortcut*, pszDisplay : Win32cr::Foundation::PWSTR, lang_id : UInt16, pszSpoken : Win32cr::Foundation::PWSTR, shType : Win32cr::Media::Speech::SPSHORTCUTTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_shortcut.call(this, pszDisplay, lang_id, pszSpoken, shType)
    end
    def remove_shortcut(this : ISpShortcut*, pszDisplay : Win32cr::Foundation::PWSTR, lang_id : UInt16, pszSpoken : Win32cr::Foundation::PWSTR, shType : Win32cr::Media::Speech::SPSHORTCUTTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_shortcut.call(this, pszDisplay, lang_id, pszSpoken, shType)
    end
    def get_shortcuts(this : ISpShortcut*, lang_id : UInt16, pShortcutpairList : Win32cr::Media::Speech::SPSHORTCUTPAIRLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_shortcuts.call(this, lang_id, pShortcutpairList)
    end
    def get_generation(this : ISpShortcut*, pdwGeneration : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_generation.call(this, pdwGeneration)
    end
    def get_words_from_generation_change(this : ISpShortcut*, pdwGeneration : UInt32*, pWordList : Win32cr::Media::Speech::SPWORDLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_words_from_generation_change.call(this, pdwGeneration, pWordList)
    end
    def get_words(this : ISpShortcut*, pdwGeneration : UInt32*, pdwCookie : UInt32*, pWordList : Win32cr::Media::Speech::SPWORDLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_words.call(this, pdwGeneration, pdwCookie, pWordList)
    end
    def get_shortcuts_for_generation(this : ISpShortcut*, pdwGeneration : UInt32*, pdwCookie : UInt32*, pShortcutpairList : Win32cr::Media::Speech::SPSHORTCUTPAIRLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_shortcuts_for_generation.call(this, pdwGeneration, pdwCookie, pShortcutpairList)
    end
    def get_generation_change(this : ISpShortcut*, pdwGeneration : UInt32*, pShortcutpairList : Win32cr::Media::Speech::SPSHORTCUTPAIRLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_generation_change.call(this, pdwGeneration, pShortcutpairList)
    end

  end

  @[Extern]
  struct ISpPhoneConverterVtable
    getter query_interface : Proc(ISpPhoneConverter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPhoneConverter*, UInt32)
    getter release : Proc(ISpPhoneConverter*, UInt32)
    getter set_object_token : Proc(ISpPhoneConverter*, Void*, Win32cr::Foundation::HRESULT)
    getter get_object_token : Proc(ISpPhoneConverter*, Void**, Win32cr::Foundation::HRESULT)
    getter phone_to_id : Proc(ISpPhoneConverter*, Win32cr::Foundation::PWSTR, UInt16*, Win32cr::Foundation::HRESULT)
    getter id_to_phone : Proc(ISpPhoneConverter*, UInt16*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_object_token, @get_object_token, @phone_to_id, @id_to_phone)
    end
  end

  @[Extern]
  struct ISpPhoneConverter
    GUID = LibC::GUID.new(0x8445c581_u32, 0xcac_u16, 0x4a38_u16, StaticArray[0xab_u8, 0xfe_u8, 0x9b_u8, 0x2c_u8, 0xe2_u8, 0x82_u8, 0x64_u8, 0x55_u8])
    getter lpVtbl : ISpPhoneConverterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPhoneConverter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPhoneConverter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPhoneConverter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_object_token(this : ISpPhoneConverter*, pToken : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_object_token.call(this, pToken)
    end
    def get_object_token(this : ISpPhoneConverter*, ppToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_object_token.call(this, ppToken)
    end
    def phone_to_id(this : ISpPhoneConverter*, pszPhone : Win32cr::Foundation::PWSTR, pId : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.phone_to_id.call(this, pszPhone, pId)
    end
    def id_to_phone(this : ISpPhoneConverter*, pId : UInt16*, pszPhone : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.id_to_phone.call(this, pId, pszPhone)
    end

  end

  @[Extern]
  struct ISpPhoneticAlphabetConverterVtable
    getter query_interface : Proc(ISpPhoneticAlphabetConverter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPhoneticAlphabetConverter*, UInt32)
    getter release : Proc(ISpPhoneticAlphabetConverter*, UInt32)
    getter get_lang_id : Proc(ISpPhoneticAlphabetConverter*, UInt16*, Win32cr::Foundation::HRESULT)
    getter set_lang_id : Proc(ISpPhoneticAlphabetConverter*, UInt16, Win32cr::Foundation::HRESULT)
    getter sapi2_ups : Proc(ISpPhoneticAlphabetConverter*, UInt16*, UInt16*, UInt32, Win32cr::Foundation::HRESULT)
    getter ups2_sapi : Proc(ISpPhoneticAlphabetConverter*, UInt16*, UInt16*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_max_convert_length : Proc(ISpPhoneticAlphabetConverter*, UInt32, Win32cr::Foundation::BOOL, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_lang_id, @set_lang_id, @sapi2_ups, @ups2_sapi, @get_max_convert_length)
    end
  end

  @[Extern]
  struct ISpPhoneticAlphabetConverter
    GUID = LibC::GUID.new(0x133adcd4_u32, 0x19b4_u16, 0x4020_u16, StaticArray[0x9f_u8, 0xdc_u8, 0x84_u8, 0x2e_u8, 0x78_u8, 0x25_u8, 0x3b_u8, 0x17_u8])
    getter lpVtbl : ISpPhoneticAlphabetConverterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPhoneticAlphabetConverter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPhoneticAlphabetConverter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPhoneticAlphabetConverter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_lang_id(this : ISpPhoneticAlphabetConverter*, pLangID : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lang_id.call(this, pLangID)
    end
    def set_lang_id(this : ISpPhoneticAlphabetConverter*, lang_id : UInt16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_lang_id.call(this, lang_id)
    end
    def sapi2_ups(this : ISpPhoneticAlphabetConverter*, pszSAPIId : UInt16*, pszUPSId : UInt16*, cMaxLength : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.sapi2_ups.call(this, pszSAPIId, pszUPSId, cMaxLength)
    end
    def ups2_sapi(this : ISpPhoneticAlphabetConverter*, pszUPSId : UInt16*, pszSAPIId : UInt16*, cMaxLength : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.ups2_sapi.call(this, pszUPSId, pszSAPIId, cMaxLength)
    end
    def get_max_convert_length(this : ISpPhoneticAlphabetConverter*, cSrcLength : UInt32, bSAPI2UPS : Win32cr::Foundation::BOOL, pcMaxDestLength : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_max_convert_length.call(this, cSrcLength, bSAPI2UPS, pcMaxDestLength)
    end

  end

  @[Extern]
  struct ISpPhoneticAlphabetSelectionVtable
    getter query_interface : Proc(ISpPhoneticAlphabetSelection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPhoneticAlphabetSelection*, UInt32)
    getter release : Proc(ISpPhoneticAlphabetSelection*, UInt32)
    getter is_alphabet_ups : Proc(ISpPhoneticAlphabetSelection*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter set_alphabet_to_ups : Proc(ISpPhoneticAlphabetSelection*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @is_alphabet_ups, @set_alphabet_to_ups)
    end
  end

  @[Extern]
  struct ISpPhoneticAlphabetSelection
    GUID = LibC::GUID.new(0xb2745efd_u32, 0x42ce_u16, 0x48ca_u16, StaticArray[0x81_u8, 0xf1_u8, 0xa9_u8, 0x6e_u8, 0x2_u8, 0x53_u8, 0x8a_u8, 0x90_u8])
    getter lpVtbl : ISpPhoneticAlphabetSelectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPhoneticAlphabetSelection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPhoneticAlphabetSelection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPhoneticAlphabetSelection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def is_alphabet_ups(this : ISpPhoneticAlphabetSelection*, pfIsUPS : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_alphabet_ups.call(this, pfIsUPS)
    end
    def set_alphabet_to_ups(this : ISpPhoneticAlphabetSelection*, fForceUPS : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alphabet_to_ups.call(this, fForceUPS)
    end

  end

  @[Extern]
  struct ISpVoiceVtable
    getter query_interface : Proc(ISpVoice*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpVoice*, UInt32)
    getter release : Proc(ISpVoice*, UInt32)
    getter set_notify_sink : Proc(ISpVoice*, Void*, Win32cr::Foundation::HRESULT)
    getter set_notify_window_message : Proc(ISpVoice*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_function : Proc(ISpVoice*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_interface : Proc(ISpVoice*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_win32_event : Proc(ISpVoice*, Win32cr::Foundation::HRESULT)
    getter wait_for_notify_event : Proc(ISpVoice*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_notify_event_handle : Proc(ISpVoice*, Win32cr::Foundation::HANDLE)
    getter set_interest : Proc(ISpVoice*, UInt64, UInt64, Win32cr::Foundation::HRESULT)
    getter get_events : Proc(ISpVoice*, UInt32, Win32cr::Media::Speech::SPEVENT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_info : Proc(ISpVoice*, Win32cr::Media::Speech::SPEVENTSOURCEINFO*, Win32cr::Foundation::HRESULT)
    getter set_output : Proc(ISpVoice*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_output_object_token : Proc(ISpVoice*, Void**, Win32cr::Foundation::HRESULT)
    getter get_output_stream : Proc(ISpVoice*, Void**, Win32cr::Foundation::HRESULT)
    getter pause : Proc(ISpVoice*, Win32cr::Foundation::HRESULT)
    getter resume : Proc(ISpVoice*, Win32cr::Foundation::HRESULT)
    getter set_voice : Proc(ISpVoice*, Void*, Win32cr::Foundation::HRESULT)
    getter get_voice : Proc(ISpVoice*, Void**, Win32cr::Foundation::HRESULT)
    getter speak : Proc(ISpVoice*, Win32cr::Foundation::PWSTR, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter speak_stream : Proc(ISpVoice*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_status : Proc(ISpVoice*, Win32cr::Media::Speech::SPVOICESTATUS*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(ISpVoice*, Win32cr::Foundation::PWSTR, Int32, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_priority : Proc(ISpVoice*, Win32cr::Media::Speech::SPVPRIORITY, Win32cr::Foundation::HRESULT)
    getter get_priority : Proc(ISpVoice*, Win32cr::Media::Speech::SPVPRIORITY*, Win32cr::Foundation::HRESULT)
    getter set_alert_boundary : Proc(ISpVoice*, Win32cr::Media::Speech::SPEVENTENUM, Win32cr::Foundation::HRESULT)
    getter get_alert_boundary : Proc(ISpVoice*, Win32cr::Media::Speech::SPEVENTENUM*, Win32cr::Foundation::HRESULT)
    getter set_rate : Proc(ISpVoice*, Int32, Win32cr::Foundation::HRESULT)
    getter get_rate : Proc(ISpVoice*, Int32*, Win32cr::Foundation::HRESULT)
    getter set_volume : Proc(ISpVoice*, UInt16, Win32cr::Foundation::HRESULT)
    getter get_volume : Proc(ISpVoice*, UInt16*, Win32cr::Foundation::HRESULT)
    getter wait_until_done : Proc(ISpVoice*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_sync_speak_timeout : Proc(ISpVoice*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_sync_speak_timeout : Proc(ISpVoice*, UInt32*, Win32cr::Foundation::HRESULT)
    getter speak_complete_event : Proc(ISpVoice*, Win32cr::Foundation::HANDLE)
    getter is_ui_supported : Proc(ISpVoice*, Win32cr::Foundation::PWSTR, Void*, UInt32, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter display_ui : Proc(ISpVoice*, Win32cr::Foundation::HWND, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_notify_sink, @set_notify_window_message, @set_notify_callback_function, @set_notify_callback_interface, @set_notify_win32_event, @wait_for_notify_event, @get_notify_event_handle, @set_interest, @get_events, @get_info, @set_output, @get_output_object_token, @get_output_stream, @pause, @resume, @set_voice, @get_voice, @speak, @speak_stream, @get_status, @skip, @set_priority, @get_priority, @set_alert_boundary, @get_alert_boundary, @set_rate, @get_rate, @set_volume, @get_volume, @wait_until_done, @set_sync_speak_timeout, @get_sync_speak_timeout, @speak_complete_event, @is_ui_supported, @display_ui)
    end
  end

  @[Extern]
  struct ISpVoice
    GUID = LibC::GUID.new(0x6c44df74_u32, 0x72b9_u16, 0x4992_u16, StaticArray[0xa1_u8, 0xec_u8, 0xef_u8, 0x99_u8, 0x6e_u8, 0x4_u8, 0x22_u8, 0xd4_u8])
    getter lpVtbl : ISpVoiceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpVoice*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpVoice*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpVoice*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_notify_sink(this : ISpVoice*, pNotifySink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_sink.call(this, pNotifySink)
    end
    def set_notify_window_message(this : ISpVoice*, hWnd : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_window_message.call(this, hWnd, msg, wParam, lParam)
    end
    def set_notify_callback_function(this : ISpVoice*, pfnCallback : Win32cr::Media::Speech::SPNOTIFYCALLBACK, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_function.call(this, Win32cr::LibCBridge.arg(pfnCallback, ::Pointer(Void)), wParam, lParam)
    end
    def set_notify_callback_interface(this : ISpVoice*, pSpCallback : Void*, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_interface.call(this, pSpCallback, wParam, lParam)
    end
    def set_notify_win32_event(this : ISpVoice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_win32_event.call(this)
    end
    def wait_for_notify_event(this : ISpVoice*, dwMilliseconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_notify_event.call(this, dwMilliseconds)
    end
    def get_notify_event_handle(this : ISpVoice*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.get_notify_event_handle.call(this)
    end
    def set_interest(this : ISpVoice*, ullEventInterest : UInt64, ullQueuedInterest : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_interest.call(this, ullEventInterest, ullQueuedInterest)
    end
    def get_events(this : ISpVoice*, ulCount : UInt32, pEventArray : Win32cr::Media::Speech::SPEVENT*, pulFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_events.call(this, ulCount, pEventArray, pulFetched)
    end
    def get_info(this : ISpVoice*, pInfo : Win32cr::Media::Speech::SPEVENTSOURCEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_info.call(this, pInfo)
    end
    def set_output(this : ISpVoice*, pUnkOutput : Void*, fAllowFormatChanges : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_output.call(this, pUnkOutput, fAllowFormatChanges)
    end
    def get_output_object_token(this : ISpVoice*, ppObjectToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_object_token.call(this, ppObjectToken)
    end
    def get_output_stream(this : ISpVoice*, ppStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_stream.call(this, ppStream)
    end
    def pause(this : ISpVoice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pause.call(this)
    end
    def resume(this : ISpVoice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume.call(this)
    end
    def set_voice(this : ISpVoice*, pToken : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_voice.call(this, pToken)
    end
    def get_voice(this : ISpVoice*, ppToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_voice.call(this, ppToken)
    end
    def speak(this : ISpVoice*, pwcs : Win32cr::Foundation::PWSTR, dwFlags : UInt32, pulStreamNumber : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak.call(this, pwcs, dwFlags, pulStreamNumber)
    end
    def speak_stream(this : ISpVoice*, pStream : Void*, dwFlags : UInt32, pulStreamNumber : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_stream.call(this, pStream, dwFlags, pulStreamNumber)
    end
    def get_status(this : ISpVoice*, pStatus : Win32cr::Media::Speech::SPVOICESTATUS*, ppszLastBookmark : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status.call(this, pStatus, ppszLastBookmark)
    end
    def skip(this : ISpVoice*, pItemType : Win32cr::Foundation::PWSTR, lNumItems : Int32, pulNumSkipped : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, pItemType, lNumItems, pulNumSkipped)
    end
    def set_priority(this : ISpVoice*, ePriority : Win32cr::Media::Speech::SPVPRIORITY) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_priority.call(this, ePriority)
    end
    def get_priority(this : ISpVoice*, pePriority : Win32cr::Media::Speech::SPVPRIORITY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_priority.call(this, pePriority)
    end
    def set_alert_boundary(this : ISpVoice*, eBoundary : Win32cr::Media::Speech::SPEVENTENUM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alert_boundary.call(this, eBoundary)
    end
    def get_alert_boundary(this : ISpVoice*, peBoundary : Win32cr::Media::Speech::SPEVENTENUM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_alert_boundary.call(this, peBoundary)
    end
    def set_rate(this : ISpVoice*, rate_adjust : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rate.call(this, rate_adjust)
    end
    def get_rate(this : ISpVoice*, pRateAdjust : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rate.call(this, pRateAdjust)
    end
    def set_volume(this : ISpVoice*, usVolume : UInt16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_volume.call(this, usVolume)
    end
    def get_volume(this : ISpVoice*, pusVolume : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_volume.call(this, pusVolume)
    end
    def wait_until_done(this : ISpVoice*, msTimeout : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_until_done.call(this, msTimeout)
    end
    def set_sync_speak_timeout(this : ISpVoice*, msTimeout : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_sync_speak_timeout.call(this, msTimeout)
    end
    def get_sync_speak_timeout(this : ISpVoice*, pmsTimeout : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_sync_speak_timeout.call(this, pmsTimeout)
    end
    def speak_complete_event(this : ISpVoice*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.speak_complete_event.call(this)
    end
    def is_ui_supported(this : ISpVoice*, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32, pfSupported : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_supported.call(this, pszTypeOfUI, pvExtraData, cbExtraData, pfSupported)
    end
    def display_ui(this : ISpVoice*, hwndParent : Win32cr::Foundation::HWND, pszTitle : Win32cr::Foundation::PWSTR, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_ui.call(this, hwndParent, pszTitle, pszTypeOfUI, pvExtraData, cbExtraData)
    end

  end

  @[Extern]
  struct ISpPhraseVtable
    getter query_interface : Proc(ISpPhrase*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPhrase*, UInt32)
    getter release : Proc(ISpPhrase*, UInt32)
    getter get_phrase : Proc(ISpPhrase*, Win32cr::Media::Speech::SPPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_serialized_phrase : Proc(ISpPhrase*, Win32cr::Media::Speech::SPSERIALIZEDPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_text : Proc(ISpPhrase*, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Foundation::PWSTR*, UInt8*, Win32cr::Foundation::HRESULT)
    getter discard : Proc(ISpPhrase*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_phrase, @get_serialized_phrase, @get_text, @discard)
    end
  end

  @[Extern]
  struct ISpPhrase
    GUID = LibC::GUID.new(0x1a5c0354_u32, 0xb621_u16, 0x4b5a_u16, StaticArray[0x87_u8, 0x91_u8, 0xd3_u8, 0x6_u8, 0xed_u8, 0x37_u8, 0x9e_u8, 0x53_u8])
    getter lpVtbl : ISpPhraseVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPhrase*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPhrase*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPhrase*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_phrase(this : ISpPhrase*, ppCoMemPhrase : Win32cr::Media::Speech::SPPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_phrase.call(this, ppCoMemPhrase)
    end
    def get_serialized_phrase(this : ISpPhrase*, ppCoMemPhrase : Win32cr::Media::Speech::SPSERIALIZEDPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_phrase.call(this, ppCoMemPhrase)
    end
    def get_text(this : ISpPhrase*, ulStart : UInt32, ulCount : UInt32, fUseTextReplacements : Win32cr::Foundation::BOOL, ppszCoMemText : Win32cr::Foundation::PWSTR*, pbDisplayAttributes : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_text.call(this, ulStart, ulCount, fUseTextReplacements, ppszCoMemText, pbDisplayAttributes)
    end
    def discard(this : ISpPhrase*, dwValueTypes : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard.call(this, dwValueTypes)
    end

  end

  @[Extern]
  struct ISpPhraseAltVtable
    getter query_interface : Proc(ISpPhraseAlt*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPhraseAlt*, UInt32)
    getter release : Proc(ISpPhraseAlt*, UInt32)
    getter get_phrase : Proc(ISpPhraseAlt*, Win32cr::Media::Speech::SPPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_serialized_phrase : Proc(ISpPhraseAlt*, Win32cr::Media::Speech::SPSERIALIZEDPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_text : Proc(ISpPhraseAlt*, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Foundation::PWSTR*, UInt8*, Win32cr::Foundation::HRESULT)
    getter discard : Proc(ISpPhraseAlt*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_alt_info : Proc(ISpPhraseAlt*, Void**, UInt32*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpPhraseAlt*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_phrase, @get_serialized_phrase, @get_text, @discard, @get_alt_info, @commit)
    end
  end

  @[Extern]
  struct ISpPhraseAlt
    GUID = LibC::GUID.new(0x8fcebc98_u32, 0x4e49_u16, 0x4067_u16, StaticArray[0x9c_u8, 0x6c_u8, 0xd8_u8, 0x6a_u8, 0xe_u8, 0x9_u8, 0x2e_u8, 0x3d_u8])
    getter lpVtbl : ISpPhraseAltVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPhraseAlt*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPhraseAlt*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPhraseAlt*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_phrase(this : ISpPhraseAlt*, ppCoMemPhrase : Win32cr::Media::Speech::SPPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_phrase.call(this, ppCoMemPhrase)
    end
    def get_serialized_phrase(this : ISpPhraseAlt*, ppCoMemPhrase : Win32cr::Media::Speech::SPSERIALIZEDPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_phrase.call(this, ppCoMemPhrase)
    end
    def get_text(this : ISpPhraseAlt*, ulStart : UInt32, ulCount : UInt32, fUseTextReplacements : Win32cr::Foundation::BOOL, ppszCoMemText : Win32cr::Foundation::PWSTR*, pbDisplayAttributes : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_text.call(this, ulStart, ulCount, fUseTextReplacements, ppszCoMemText, pbDisplayAttributes)
    end
    def discard(this : ISpPhraseAlt*, dwValueTypes : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard.call(this, dwValueTypes)
    end
    def get_alt_info(this : ISpPhraseAlt*, ppParent : Void**, pulStartElementInParent : UInt32*, pcElementsInParent : UInt32*, pcElementsInAlt : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_alt_info.call(this, ppParent, pulStartElementInParent, pcElementsInParent, pcElementsInAlt)
    end
    def commit(this : ISpPhraseAlt*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end

  end

  @[Extern]
  struct ISpPhrase2Vtable
    getter query_interface : Proc(ISpPhrase2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPhrase2*, UInt32)
    getter release : Proc(ISpPhrase2*, UInt32)
    getter get_phrase : Proc(ISpPhrase2*, Win32cr::Media::Speech::SPPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_serialized_phrase : Proc(ISpPhrase2*, Win32cr::Media::Speech::SPSERIALIZEDPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_text : Proc(ISpPhrase2*, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Foundation::PWSTR*, UInt8*, Win32cr::Foundation::HRESULT)
    getter discard : Proc(ISpPhrase2*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_xml_result : Proc(ISpPhrase2*, Win32cr::Foundation::PWSTR*, Win32cr::Media::Speech::SPXMLRESULTOPTIONS, Win32cr::Foundation::HRESULT)
    getter get_xml_error_info : Proc(ISpPhrase2*, Win32cr::Media::Speech::SPSEMANTICERRORINFO*, Win32cr::Foundation::HRESULT)
    getter get_audio : Proc(ISpPhrase2*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_phrase, @get_serialized_phrase, @get_text, @discard, @get_xml_result, @get_xml_error_info, @get_audio)
    end
  end

  @[Extern]
  struct ISpPhrase2
    GUID = LibC::GUID.new(0xf264da52_u32, 0xe457_u16, 0x4696_u16, StaticArray[0xb8_u8, 0x56_u8, 0xa7_u8, 0x37_u8, 0xb7_u8, 0x17_u8, 0xaf_u8, 0x79_u8])
    getter lpVtbl : ISpPhrase2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPhrase2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPhrase2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPhrase2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_phrase(this : ISpPhrase2*, ppCoMemPhrase : Win32cr::Media::Speech::SPPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_phrase.call(this, ppCoMemPhrase)
    end
    def get_serialized_phrase(this : ISpPhrase2*, ppCoMemPhrase : Win32cr::Media::Speech::SPSERIALIZEDPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_phrase.call(this, ppCoMemPhrase)
    end
    def get_text(this : ISpPhrase2*, ulStart : UInt32, ulCount : UInt32, fUseTextReplacements : Win32cr::Foundation::BOOL, ppszCoMemText : Win32cr::Foundation::PWSTR*, pbDisplayAttributes : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_text.call(this, ulStart, ulCount, fUseTextReplacements, ppszCoMemText, pbDisplayAttributes)
    end
    def discard(this : ISpPhrase2*, dwValueTypes : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard.call(this, dwValueTypes)
    end
    def get_xml_result(this : ISpPhrase2*, ppszCoMemXMLResult : Win32cr::Foundation::PWSTR*, options : Win32cr::Media::Speech::SPXMLRESULTOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_result.call(this, ppszCoMemXMLResult, options)
    end
    def get_xml_error_info(this : ISpPhrase2*, pSemanticErrorInfo : Win32cr::Media::Speech::SPSEMANTICERRORINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_error_info.call(this, pSemanticErrorInfo)
    end
    def get_audio(this : ISpPhrase2*, ulStartElement : UInt32, cElements : UInt32, ppStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_audio.call(this, ulStartElement, cElements, ppStream)
    end

  end

  @[Extern]
  struct ISpRecoResultVtable
    getter query_interface : Proc(ISpRecoResult*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRecoResult*, UInt32)
    getter release : Proc(ISpRecoResult*, UInt32)
    getter get_phrase : Proc(ISpRecoResult*, Win32cr::Media::Speech::SPPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_serialized_phrase : Proc(ISpRecoResult*, Win32cr::Media::Speech::SPSERIALIZEDPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_text : Proc(ISpRecoResult*, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Foundation::PWSTR*, UInt8*, Win32cr::Foundation::HRESULT)
    getter discard : Proc(ISpRecoResult*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_result_times : Proc(ISpRecoResult*, Win32cr::Media::Speech::SPRECORESULTTIMES*, Win32cr::Foundation::HRESULT)
    getter get_alternates : Proc(ISpRecoResult*, UInt32, UInt32, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_audio : Proc(ISpRecoResult*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter speak_audio : Proc(ISpRecoResult*, UInt32, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter serialize : Proc(ISpRecoResult*, Win32cr::Media::Speech::SPSERIALIZEDRESULT**, Win32cr::Foundation::HRESULT)
    getter scale_audio : Proc(ISpRecoResult*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HRESULT)
    getter get_reco_context : Proc(ISpRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_phrase, @get_serialized_phrase, @get_text, @discard, @get_result_times, @get_alternates, @get_audio, @speak_audio, @serialize, @scale_audio, @get_reco_context)
    end
  end

  @[Extern]
  struct ISpRecoResult
    GUID = LibC::GUID.new(0x20b053be_u32, 0xe235_u16, 0x43cd_u16, StaticArray[0x9a_u8, 0x2a_u8, 0x8d_u8, 0x17_u8, 0xa4_u8, 0x8b_u8, 0x78_u8, 0x42_u8])
    getter lpVtbl : ISpRecoResultVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRecoResult*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRecoResult*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRecoResult*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_phrase(this : ISpRecoResult*, ppCoMemPhrase : Win32cr::Media::Speech::SPPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_phrase.call(this, ppCoMemPhrase)
    end
    def get_serialized_phrase(this : ISpRecoResult*, ppCoMemPhrase : Win32cr::Media::Speech::SPSERIALIZEDPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_phrase.call(this, ppCoMemPhrase)
    end
    def get_text(this : ISpRecoResult*, ulStart : UInt32, ulCount : UInt32, fUseTextReplacements : Win32cr::Foundation::BOOL, ppszCoMemText : Win32cr::Foundation::PWSTR*, pbDisplayAttributes : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_text.call(this, ulStart, ulCount, fUseTextReplacements, ppszCoMemText, pbDisplayAttributes)
    end
    def discard(this : ISpRecoResult*, dwValueTypes : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard.call(this, dwValueTypes)
    end
    def get_result_times(this : ISpRecoResult*, pTimes : Win32cr::Media::Speech::SPRECORESULTTIMES*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_result_times.call(this, pTimes)
    end
    def get_alternates(this : ISpRecoResult*, ulStartElement : UInt32, cElements : UInt32, ulRequestCount : UInt32, ppPhrases : Void**, pcPhrasesReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_alternates.call(this, ulStartElement, cElements, ulRequestCount, ppPhrases, pcPhrasesReturned)
    end
    def get_audio(this : ISpRecoResult*, ulStartElement : UInt32, cElements : UInt32, ppStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_audio.call(this, ulStartElement, cElements, ppStream)
    end
    def speak_audio(this : ISpRecoResult*, ulStartElement : UInt32, cElements : UInt32, dwFlags : UInt32, pulStreamNumber : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_audio.call(this, ulStartElement, cElements, dwFlags, pulStreamNumber)
    end
    def serialize(this : ISpRecoResult*, ppCoMemSerializedResult : Win32cr::Media::Speech::SPSERIALIZEDRESULT**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.serialize.call(this, ppCoMemSerializedResult)
    end
    def scale_audio(this : ISpRecoResult*, pAudioFormatId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scale_audio.call(this, pAudioFormatId, pWaveFormatEx)
    end
    def get_reco_context(this : ISpRecoResult*, ppRecoContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_reco_context.call(this, ppRecoContext)
    end

  end

  @[Extern]
  struct ISpRecoResult2Vtable
    getter query_interface : Proc(ISpRecoResult2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRecoResult2*, UInt32)
    getter release : Proc(ISpRecoResult2*, UInt32)
    getter get_phrase : Proc(ISpRecoResult2*, Win32cr::Media::Speech::SPPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_serialized_phrase : Proc(ISpRecoResult2*, Win32cr::Media::Speech::SPSERIALIZEDPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_text : Proc(ISpRecoResult2*, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Foundation::PWSTR*, UInt8*, Win32cr::Foundation::HRESULT)
    getter discard : Proc(ISpRecoResult2*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_result_times : Proc(ISpRecoResult2*, Win32cr::Media::Speech::SPRECORESULTTIMES*, Win32cr::Foundation::HRESULT)
    getter get_alternates : Proc(ISpRecoResult2*, UInt32, UInt32, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_audio : Proc(ISpRecoResult2*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter speak_audio : Proc(ISpRecoResult2*, UInt32, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter serialize : Proc(ISpRecoResult2*, Win32cr::Media::Speech::SPSERIALIZEDRESULT**, Win32cr::Foundation::HRESULT)
    getter scale_audio : Proc(ISpRecoResult2*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HRESULT)
    getter get_reco_context : Proc(ISpRecoResult2*, Void**, Win32cr::Foundation::HRESULT)
    getter commit_alternate : Proc(ISpRecoResult2*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter commit_text : Proc(ISpRecoResult2*, UInt32, UInt32, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter set_text_feedback : Proc(ISpRecoResult2*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_phrase, @get_serialized_phrase, @get_text, @discard, @get_result_times, @get_alternates, @get_audio, @speak_audio, @serialize, @scale_audio, @get_reco_context, @commit_alternate, @commit_text, @set_text_feedback)
    end
  end

  @[Extern]
  struct ISpRecoResult2
    GUID = LibC::GUID.new(0x27cac6c4_u32, 0x88f2_u16, 0x41f2_u16, StaticArray[0x88_u8, 0x17_u8, 0xc_u8, 0x95_u8, 0xe5_u8, 0x9f_u8, 0x1e_u8, 0x6e_u8])
    getter lpVtbl : ISpRecoResult2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRecoResult2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRecoResult2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRecoResult2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_phrase(this : ISpRecoResult2*, ppCoMemPhrase : Win32cr::Media::Speech::SPPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_phrase.call(this, ppCoMemPhrase)
    end
    def get_serialized_phrase(this : ISpRecoResult2*, ppCoMemPhrase : Win32cr::Media::Speech::SPSERIALIZEDPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_phrase.call(this, ppCoMemPhrase)
    end
    def get_text(this : ISpRecoResult2*, ulStart : UInt32, ulCount : UInt32, fUseTextReplacements : Win32cr::Foundation::BOOL, ppszCoMemText : Win32cr::Foundation::PWSTR*, pbDisplayAttributes : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_text.call(this, ulStart, ulCount, fUseTextReplacements, ppszCoMemText, pbDisplayAttributes)
    end
    def discard(this : ISpRecoResult2*, dwValueTypes : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard.call(this, dwValueTypes)
    end
    def get_result_times(this : ISpRecoResult2*, pTimes : Win32cr::Media::Speech::SPRECORESULTTIMES*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_result_times.call(this, pTimes)
    end
    def get_alternates(this : ISpRecoResult2*, ulStartElement : UInt32, cElements : UInt32, ulRequestCount : UInt32, ppPhrases : Void**, pcPhrasesReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_alternates.call(this, ulStartElement, cElements, ulRequestCount, ppPhrases, pcPhrasesReturned)
    end
    def get_audio(this : ISpRecoResult2*, ulStartElement : UInt32, cElements : UInt32, ppStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_audio.call(this, ulStartElement, cElements, ppStream)
    end
    def speak_audio(this : ISpRecoResult2*, ulStartElement : UInt32, cElements : UInt32, dwFlags : UInt32, pulStreamNumber : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_audio.call(this, ulStartElement, cElements, dwFlags, pulStreamNumber)
    end
    def serialize(this : ISpRecoResult2*, ppCoMemSerializedResult : Win32cr::Media::Speech::SPSERIALIZEDRESULT**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.serialize.call(this, ppCoMemSerializedResult)
    end
    def scale_audio(this : ISpRecoResult2*, pAudioFormatId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scale_audio.call(this, pAudioFormatId, pWaveFormatEx)
    end
    def get_reco_context(this : ISpRecoResult2*, ppRecoContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_reco_context.call(this, ppRecoContext)
    end
    def commit_alternate(this : ISpRecoResult2*, pPhraseAlt : Void*, ppNewResult : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit_alternate.call(this, pPhraseAlt, ppNewResult)
    end
    def commit_text(this : ISpRecoResult2*, ulStartElement : UInt32, cElements : UInt32, pszCorrectedData : Win32cr::Foundation::PWSTR, eCommitFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit_text.call(this, ulStartElement, cElements, pszCorrectedData, eCommitFlags)
    end
    def set_text_feedback(this : ISpRecoResult2*, pszFeedback : Win32cr::Foundation::PWSTR, fSuccessful : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_text_feedback.call(this, pszFeedback, fSuccessful)
    end

  end

  @[Extern]
  struct ISpXMLRecoResultVtable
    getter query_interface : Proc(ISpXMLRecoResult*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpXMLRecoResult*, UInt32)
    getter release : Proc(ISpXMLRecoResult*, UInt32)
    getter get_phrase : Proc(ISpXMLRecoResult*, Win32cr::Media::Speech::SPPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_serialized_phrase : Proc(ISpXMLRecoResult*, Win32cr::Media::Speech::SPSERIALIZEDPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_text : Proc(ISpXMLRecoResult*, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Foundation::PWSTR*, UInt8*, Win32cr::Foundation::HRESULT)
    getter discard : Proc(ISpXMLRecoResult*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_result_times : Proc(ISpXMLRecoResult*, Win32cr::Media::Speech::SPRECORESULTTIMES*, Win32cr::Foundation::HRESULT)
    getter get_alternates : Proc(ISpXMLRecoResult*, UInt32, UInt32, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_audio : Proc(ISpXMLRecoResult*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter speak_audio : Proc(ISpXMLRecoResult*, UInt32, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter serialize : Proc(ISpXMLRecoResult*, Win32cr::Media::Speech::SPSERIALIZEDRESULT**, Win32cr::Foundation::HRESULT)
    getter scale_audio : Proc(ISpXMLRecoResult*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HRESULT)
    getter get_reco_context : Proc(ISpXMLRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter get_xml_result : Proc(ISpXMLRecoResult*, Win32cr::Foundation::PWSTR*, Win32cr::Media::Speech::SPXMLRESULTOPTIONS, Win32cr::Foundation::HRESULT)
    getter get_xml_error_info : Proc(ISpXMLRecoResult*, Win32cr::Media::Speech::SPSEMANTICERRORINFO*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_phrase, @get_serialized_phrase, @get_text, @discard, @get_result_times, @get_alternates, @get_audio, @speak_audio, @serialize, @scale_audio, @get_reco_context, @get_xml_result, @get_xml_error_info)
    end
  end

  @[Extern]
  struct ISpXMLRecoResult
    GUID = LibC::GUID.new(0xae39362b_u32, 0x45a8_u16, 0x4074_u16, StaticArray[0x9b_u8, 0x9e_u8, 0xcc_u8, 0xf4_u8, 0x9a_u8, 0xa2_u8, 0xd0_u8, 0xb6_u8])
    getter lpVtbl : ISpXMLRecoResultVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpXMLRecoResult*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpXMLRecoResult*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpXMLRecoResult*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_phrase(this : ISpXMLRecoResult*, ppCoMemPhrase : Win32cr::Media::Speech::SPPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_phrase.call(this, ppCoMemPhrase)
    end
    def get_serialized_phrase(this : ISpXMLRecoResult*, ppCoMemPhrase : Win32cr::Media::Speech::SPSERIALIZEDPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_phrase.call(this, ppCoMemPhrase)
    end
    def get_text(this : ISpXMLRecoResult*, ulStart : UInt32, ulCount : UInt32, fUseTextReplacements : Win32cr::Foundation::BOOL, ppszCoMemText : Win32cr::Foundation::PWSTR*, pbDisplayAttributes : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_text.call(this, ulStart, ulCount, fUseTextReplacements, ppszCoMemText, pbDisplayAttributes)
    end
    def discard(this : ISpXMLRecoResult*, dwValueTypes : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard.call(this, dwValueTypes)
    end
    def get_result_times(this : ISpXMLRecoResult*, pTimes : Win32cr::Media::Speech::SPRECORESULTTIMES*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_result_times.call(this, pTimes)
    end
    def get_alternates(this : ISpXMLRecoResult*, ulStartElement : UInt32, cElements : UInt32, ulRequestCount : UInt32, ppPhrases : Void**, pcPhrasesReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_alternates.call(this, ulStartElement, cElements, ulRequestCount, ppPhrases, pcPhrasesReturned)
    end
    def get_audio(this : ISpXMLRecoResult*, ulStartElement : UInt32, cElements : UInt32, ppStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_audio.call(this, ulStartElement, cElements, ppStream)
    end
    def speak_audio(this : ISpXMLRecoResult*, ulStartElement : UInt32, cElements : UInt32, dwFlags : UInt32, pulStreamNumber : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_audio.call(this, ulStartElement, cElements, dwFlags, pulStreamNumber)
    end
    def serialize(this : ISpXMLRecoResult*, ppCoMemSerializedResult : Win32cr::Media::Speech::SPSERIALIZEDRESULT**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.serialize.call(this, ppCoMemSerializedResult)
    end
    def scale_audio(this : ISpXMLRecoResult*, pAudioFormatId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scale_audio.call(this, pAudioFormatId, pWaveFormatEx)
    end
    def get_reco_context(this : ISpXMLRecoResult*, ppRecoContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_reco_context.call(this, ppRecoContext)
    end
    def get_xml_result(this : ISpXMLRecoResult*, ppszCoMemXMLResult : Win32cr::Foundation::PWSTR*, options : Win32cr::Media::Speech::SPXMLRESULTOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_result.call(this, ppszCoMemXMLResult, options)
    end
    def get_xml_error_info(this : ISpXMLRecoResult*, pSemanticErrorInfo : Win32cr::Media::Speech::SPSEMANTICERRORINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_error_info.call(this, pSemanticErrorInfo)
    end

  end

  @[Extern]
  struct ISpGrammarBuilderVtable
    getter query_interface : Proc(ISpGrammarBuilder*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpGrammarBuilder*, UInt32)
    getter release : Proc(ISpGrammarBuilder*, UInt32)
    getter reset_grammar : Proc(ISpGrammarBuilder*, UInt16, Win32cr::Foundation::HRESULT)
    getter get_rule : Proc(ISpGrammarBuilder*, Win32cr::Foundation::PWSTR, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Media::Speech::SPSTATEHANDLE*, Win32cr::Foundation::HRESULT)
    getter clear_rule : Proc(ISpGrammarBuilder*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::HRESULT)
    getter create_new_state : Proc(ISpGrammarBuilder*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE*, Win32cr::Foundation::HRESULT)
    getter add_word_transition : Proc(ISpGrammarBuilder*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPGRAMMARWORDTYPE, Float32, Win32cr::Media::Speech::SPPROPERTYINFO*, Win32cr::Foundation::HRESULT)
    getter add_rule_transition : Proc(ISpGrammarBuilder*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Float32, Win32cr::Media::Speech::SPPROPERTYINFO*, Win32cr::Foundation::HRESULT)
    getter add_resource : Proc(ISpGrammarBuilder*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpGrammarBuilder*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @reset_grammar, @get_rule, @clear_rule, @create_new_state, @add_word_transition, @add_rule_transition, @add_resource, @commit)
    end
  end

  @[Extern]
  struct ISpGrammarBuilder
    GUID = LibC::GUID.new(0x8137828f_u32, 0x591a_u16, 0x4a42_u16, StaticArray[0xbe_u8, 0x58_u8, 0x49_u8, 0xea_u8, 0x7e_u8, 0xba_u8, 0xac_u8, 0x68_u8])
    getter lpVtbl : ISpGrammarBuilderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpGrammarBuilder*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpGrammarBuilder*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpGrammarBuilder*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def reset_grammar(this : ISpGrammarBuilder*, new_language : UInt16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset_grammar.call(this, new_language)
    end
    def get_rule(this : ISpGrammarBuilder*, pszRuleName : Win32cr::Foundation::PWSTR, dwRuleId : UInt32, dwAttributes : UInt32, fCreateIfNotExist : Win32cr::Foundation::BOOL, phInitialState : Win32cr::Media::Speech::SPSTATEHANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rule.call(this, pszRuleName, dwRuleId, dwAttributes, fCreateIfNotExist, phInitialState)
    end
    def clear_rule(this : ISpGrammarBuilder*, hState : Win32cr::Media::Speech::SPSTATEHANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear_rule.call(this, hState)
    end
    def create_new_state(this : ISpGrammarBuilder*, hState : Win32cr::Media::Speech::SPSTATEHANDLE, phState : Win32cr::Media::Speech::SPSTATEHANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_new_state.call(this, hState, phState)
    end
    def add_word_transition(this : ISpGrammarBuilder*, hFromState : Win32cr::Media::Speech::SPSTATEHANDLE, hToState : Win32cr::Media::Speech::SPSTATEHANDLE, psz : Win32cr::Foundation::PWSTR, pszSeparators : Win32cr::Foundation::PWSTR, eWordType : Win32cr::Media::Speech::SPGRAMMARWORDTYPE, weight : Float32, pPropInfo : Win32cr::Media::Speech::SPPROPERTYINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_word_transition.call(this, hFromState, hToState, psz, pszSeparators, eWordType, weight, pPropInfo)
    end
    def add_rule_transition(this : ISpGrammarBuilder*, hFromState : Win32cr::Media::Speech::SPSTATEHANDLE, hToState : Win32cr::Media::Speech::SPSTATEHANDLE, hRule : Win32cr::Media::Speech::SPSTATEHANDLE, weight : Float32, pPropInfo : Win32cr::Media::Speech::SPPROPERTYINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_rule_transition.call(this, hFromState, hToState, hRule, weight, pPropInfo)
    end
    def add_resource(this : ISpGrammarBuilder*, hRuleState : Win32cr::Media::Speech::SPSTATEHANDLE, pszResourceName : Win32cr::Foundation::PWSTR, pszResourceValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_resource.call(this, hRuleState, pszResourceName, pszResourceValue)
    end
    def commit(this : ISpGrammarBuilder*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, dwReserved)
    end

  end

  @[Extern]
  struct ISpRecoGrammarVtable
    getter query_interface : Proc(ISpRecoGrammar*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRecoGrammar*, UInt32)
    getter release : Proc(ISpRecoGrammar*, UInt32)
    getter reset_grammar : Proc(ISpRecoGrammar*, UInt16, Win32cr::Foundation::HRESULT)
    getter get_rule : Proc(ISpRecoGrammar*, Win32cr::Foundation::PWSTR, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Media::Speech::SPSTATEHANDLE*, Win32cr::Foundation::HRESULT)
    getter clear_rule : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::HRESULT)
    getter create_new_state : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE*, Win32cr::Foundation::HRESULT)
    getter add_word_transition : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPGRAMMARWORDTYPE, Float32, Win32cr::Media::Speech::SPPROPERTYINFO*, Win32cr::Foundation::HRESULT)
    getter add_rule_transition : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Float32, Win32cr::Media::Speech::SPPROPERTYINFO*, Win32cr::Foundation::HRESULT)
    getter add_resource : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpRecoGrammar*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_grammar_id : Proc(ISpRecoGrammar*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_reco_context : Proc(ISpRecoGrammar*, Void**, Win32cr::Foundation::HRESULT)
    getter load_cmd_from_file : Proc(ISpRecoGrammar*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::HRESULT)
    getter load_cmd_from_object : Proc(ISpRecoGrammar*, LibC::GUID*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::HRESULT)
    getter load_cmd_from_resource : Proc(ISpRecoGrammar*, Win32cr::Foundation::HMODULE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::HRESULT)
    getter load_cmd_from_memory : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPBINARYGRAMMAR*, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::HRESULT)
    getter load_cmd_from_proprietary_grammar : Proc(ISpRecoGrammar*, LibC::GUID*, Win32cr::Foundation::PWSTR, Void*, UInt32, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::HRESULT)
    getter set_rule_state : Proc(ISpRecoGrammar*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Media::Speech::SPRULESTATE, Win32cr::Foundation::HRESULT)
    getter set_rule_id_state : Proc(ISpRecoGrammar*, UInt32, Win32cr::Media::Speech::SPRULESTATE, Win32cr::Foundation::HRESULT)
    getter load_dictation : Proc(ISpRecoGrammar*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::HRESULT)
    getter unload_dictation : Proc(ISpRecoGrammar*, Win32cr::Foundation::HRESULT)
    getter set_dictation_state : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPRULESTATE, Win32cr::Foundation::HRESULT)
    getter set_word_sequence_data : Proc(ISpRecoGrammar*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Media::Speech::SPTEXTSELECTIONINFO*, Win32cr::Foundation::HRESULT)
    getter set_text_selection : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPTEXTSELECTIONINFO*, Win32cr::Foundation::HRESULT)
    getter is_pronounceable : Proc(ISpRecoGrammar*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPWORDPRONOUNCEABLE*, Win32cr::Foundation::HRESULT)
    getter set_grammar_state : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPGRAMMARSTATE, Win32cr::Foundation::HRESULT)
    getter save_cmd : Proc(ISpRecoGrammar*, Void*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_grammar_state : Proc(ISpRecoGrammar*, Win32cr::Media::Speech::SPGRAMMARSTATE*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @reset_grammar, @get_rule, @clear_rule, @create_new_state, @add_word_transition, @add_rule_transition, @add_resource, @commit, @get_grammar_id, @get_reco_context, @load_cmd_from_file, @load_cmd_from_object, @load_cmd_from_resource, @load_cmd_from_memory, @load_cmd_from_proprietary_grammar, @set_rule_state, @set_rule_id_state, @load_dictation, @unload_dictation, @set_dictation_state, @set_word_sequence_data, @set_text_selection, @is_pronounceable, @set_grammar_state, @save_cmd, @get_grammar_state)
    end
  end

  @[Extern]
  struct ISpRecoGrammar
    GUID = LibC::GUID.new(0x2177db29_u32, 0x7f45_u16, 0x47d0_u16, StaticArray[0x85_u8, 0x54_u8, 0x6_u8, 0x7e_u8, 0x91_u8, 0xc8_u8, 0x5_u8, 0x2_u8])
    getter lpVtbl : ISpRecoGrammarVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRecoGrammar*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRecoGrammar*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRecoGrammar*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def reset_grammar(this : ISpRecoGrammar*, new_language : UInt16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset_grammar.call(this, new_language)
    end
    def get_rule(this : ISpRecoGrammar*, pszRuleName : Win32cr::Foundation::PWSTR, dwRuleId : UInt32, dwAttributes : UInt32, fCreateIfNotExist : Win32cr::Foundation::BOOL, phInitialState : Win32cr::Media::Speech::SPSTATEHANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rule.call(this, pszRuleName, dwRuleId, dwAttributes, fCreateIfNotExist, phInitialState)
    end
    def clear_rule(this : ISpRecoGrammar*, hState : Win32cr::Media::Speech::SPSTATEHANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear_rule.call(this, hState)
    end
    def create_new_state(this : ISpRecoGrammar*, hState : Win32cr::Media::Speech::SPSTATEHANDLE, phState : Win32cr::Media::Speech::SPSTATEHANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_new_state.call(this, hState, phState)
    end
    def add_word_transition(this : ISpRecoGrammar*, hFromState : Win32cr::Media::Speech::SPSTATEHANDLE, hToState : Win32cr::Media::Speech::SPSTATEHANDLE, psz : Win32cr::Foundation::PWSTR, pszSeparators : Win32cr::Foundation::PWSTR, eWordType : Win32cr::Media::Speech::SPGRAMMARWORDTYPE, weight : Float32, pPropInfo : Win32cr::Media::Speech::SPPROPERTYINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_word_transition.call(this, hFromState, hToState, psz, pszSeparators, eWordType, weight, pPropInfo)
    end
    def add_rule_transition(this : ISpRecoGrammar*, hFromState : Win32cr::Media::Speech::SPSTATEHANDLE, hToState : Win32cr::Media::Speech::SPSTATEHANDLE, hRule : Win32cr::Media::Speech::SPSTATEHANDLE, weight : Float32, pPropInfo : Win32cr::Media::Speech::SPPROPERTYINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_rule_transition.call(this, hFromState, hToState, hRule, weight, pPropInfo)
    end
    def add_resource(this : ISpRecoGrammar*, hRuleState : Win32cr::Media::Speech::SPSTATEHANDLE, pszResourceName : Win32cr::Foundation::PWSTR, pszResourceValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_resource.call(this, hRuleState, pszResourceName, pszResourceValue)
    end
    def commit(this : ISpRecoGrammar*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, dwReserved)
    end
    def get_grammar_id(this : ISpRecoGrammar*, pullGrammarId : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_grammar_id.call(this, pullGrammarId)
    end
    def get_reco_context(this : ISpRecoGrammar*, ppRecoCtxt : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_reco_context.call(this, ppRecoCtxt)
    end
    def load_cmd_from_file(this : ISpRecoGrammar*, pszFileName : Win32cr::Foundation::PWSTR, options : Win32cr::Media::Speech::SPLOADOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_cmd_from_file.call(this, pszFileName, options)
    end
    def load_cmd_from_object(this : ISpRecoGrammar*, rcid : LibC::GUID*, pszGrammarName : Win32cr::Foundation::PWSTR, options : Win32cr::Media::Speech::SPLOADOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_cmd_from_object.call(this, rcid, pszGrammarName, options)
    end
    def load_cmd_from_resource(this : ISpRecoGrammar*, hModule : Win32cr::Foundation::HMODULE, pszResourceName : Win32cr::Foundation::PWSTR, pszResourceType : Win32cr::Foundation::PWSTR, wLanguage : UInt16, options : Win32cr::Media::Speech::SPLOADOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_cmd_from_resource.call(this, hModule, pszResourceName, pszResourceType, wLanguage, options)
    end
    def load_cmd_from_memory(this : ISpRecoGrammar*, pGrammar : Win32cr::Media::Speech::SPBINARYGRAMMAR*, options : Win32cr::Media::Speech::SPLOADOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_cmd_from_memory.call(this, pGrammar, options)
    end
    def load_cmd_from_proprietary_grammar(this : ISpRecoGrammar*, rguidParam : LibC::GUID*, pszStringParam : Win32cr::Foundation::PWSTR, pvDataPrarm : Void*, cbDataSize : UInt32, options : Win32cr::Media::Speech::SPLOADOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_cmd_from_proprietary_grammar.call(this, rguidParam, pszStringParam, pvDataPrarm, cbDataSize, options)
    end
    def set_rule_state(this : ISpRecoGrammar*, pszName : Win32cr::Foundation::PWSTR, pReserved : Void*, new_state : Win32cr::Media::Speech::SPRULESTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rule_state.call(this, pszName, pReserved, new_state)
    end
    def set_rule_id_state(this : ISpRecoGrammar*, ulRuleId : UInt32, new_state : Win32cr::Media::Speech::SPRULESTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rule_id_state.call(this, ulRuleId, new_state)
    end
    def load_dictation(this : ISpRecoGrammar*, pszTopicName : Win32cr::Foundation::PWSTR, options : Win32cr::Media::Speech::SPLOADOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_dictation.call(this, pszTopicName, options)
    end
    def unload_dictation(this : ISpRecoGrammar*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unload_dictation.call(this)
    end
    def set_dictation_state(this : ISpRecoGrammar*, new_state : Win32cr::Media::Speech::SPRULESTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_dictation_state.call(this, new_state)
    end
    def set_word_sequence_data(this : ISpRecoGrammar*, pText : Win32cr::Foundation::PWSTR, cchText : UInt32, pInfo : Win32cr::Media::Speech::SPTEXTSELECTIONINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_word_sequence_data.call(this, pText, cchText, pInfo)
    end
    def set_text_selection(this : ISpRecoGrammar*, pInfo : Win32cr::Media::Speech::SPTEXTSELECTIONINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_text_selection.call(this, pInfo)
    end
    def is_pronounceable(this : ISpRecoGrammar*, pszWord : Win32cr::Foundation::PWSTR, pWordPronounceable : Win32cr::Media::Speech::SPWORDPRONOUNCEABLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_pronounceable.call(this, pszWord, pWordPronounceable)
    end
    def set_grammar_state(this : ISpRecoGrammar*, eGrammarState : Win32cr::Media::Speech::SPGRAMMARSTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_grammar_state.call(this, eGrammarState)
    end
    def save_cmd(this : ISpRecoGrammar*, pStream : Void*, ppszCoMemErrorText : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_cmd.call(this, pStream, ppszCoMemErrorText)
    end
    def get_grammar_state(this : ISpRecoGrammar*, peGrammarState : Win32cr::Media::Speech::SPGRAMMARSTATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_grammar_state.call(this, peGrammarState)
    end

  end

  @[Extern]
  struct ISpGrammarBuilder2Vtable
    getter query_interface : Proc(ISpGrammarBuilder2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpGrammarBuilder2*, UInt32)
    getter release : Proc(ISpGrammarBuilder2*, UInt32)
    getter add_text_subset : Proc(ISpGrammarBuilder2*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPMATCHINGMODE, Win32cr::Foundation::HRESULT)
    getter set_phonetic_alphabet : Proc(ISpGrammarBuilder2*, Win32cr::Media::Speech::PHONETICALPHABET, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_text_subset, @set_phonetic_alphabet)
    end
  end

  @[Extern]
  struct ISpGrammarBuilder2
    GUID = LibC::GUID.new(0x8ab10026_u32, 0x20cc_u16, 0x4b20_u16, StaticArray[0x8c_u8, 0x22_u8, 0xa4_u8, 0x9c_u8, 0x9b_u8, 0xa7_u8, 0x8f_u8, 0x60_u8])
    getter lpVtbl : ISpGrammarBuilder2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpGrammarBuilder2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpGrammarBuilder2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpGrammarBuilder2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_text_subset(this : ISpGrammarBuilder2*, hFromState : Win32cr::Media::Speech::SPSTATEHANDLE, hToState : Win32cr::Media::Speech::SPSTATEHANDLE, psz : Win32cr::Foundation::PWSTR, eMatchMode : Win32cr::Media::Speech::SPMATCHINGMODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_text_subset.call(this, hFromState, hToState, psz, eMatchMode)
    end
    def set_phonetic_alphabet(this : ISpGrammarBuilder2*, phoneticALphabet : Win32cr::Media::Speech::PHONETICALPHABET) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_phonetic_alphabet.call(this, phoneticALphabet)
    end

  end

  @[Extern]
  struct ISpRecoGrammar2Vtable
    getter query_interface : Proc(ISpRecoGrammar2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRecoGrammar2*, UInt32)
    getter release : Proc(ISpRecoGrammar2*, UInt32)
    getter get_rules : Proc(ISpRecoGrammar2*, Win32cr::Media::Speech::SPRULE**, UInt32*, Win32cr::Foundation::HRESULT)
    getter load_cmd_from_file2 : Proc(ISpRecoGrammar2*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter load_cmd_from_memory2 : Proc(ISpRecoGrammar2*, Win32cr::Media::Speech::SPBINARYGRAMMAR*, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter set_rule_priority : Proc(ISpRecoGrammar2*, Win32cr::Foundation::PWSTR, UInt32, Int32, Win32cr::Foundation::HRESULT)
    getter set_rule_weight : Proc(ISpRecoGrammar2*, Win32cr::Foundation::PWSTR, UInt32, Float32, Win32cr::Foundation::HRESULT)
    getter set_dictation_weight : Proc(ISpRecoGrammar2*, Float32, Win32cr::Foundation::HRESULT)
    getter set_grammar_loader : Proc(ISpRecoGrammar2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_sml_security_manager : Proc(ISpRecoGrammar2*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_rules, @load_cmd_from_file2, @load_cmd_from_memory2, @set_rule_priority, @set_rule_weight, @set_dictation_weight, @set_grammar_loader, @set_sml_security_manager)
    end
  end

  @[Extern]
  struct ISpRecoGrammar2
    GUID = LibC::GUID.new(0x4b37bc9e_u32, 0x9ed6_u16, 0x44a3_u16, StaticArray[0x93_u8, 0xd3_u8, 0x18_u8, 0xf0_u8, 0x22_u8, 0xb7_u8, 0x9e_u8, 0xc3_u8])
    getter lpVtbl : ISpRecoGrammar2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRecoGrammar2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRecoGrammar2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRecoGrammar2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_rules(this : ISpRecoGrammar2*, ppCoMemRules : Win32cr::Media::Speech::SPRULE**, puNumRules : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rules.call(this, ppCoMemRules, puNumRules)
    end
    def load_cmd_from_file2(this : ISpRecoGrammar2*, pszFileName : Win32cr::Foundation::PWSTR, options : Win32cr::Media::Speech::SPLOADOPTIONS, pszSharingUri : Win32cr::Foundation::PWSTR, pszBaseUri : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_cmd_from_file2.call(this, pszFileName, options, pszSharingUri, pszBaseUri)
    end
    def load_cmd_from_memory2(this : ISpRecoGrammar2*, pGrammar : Win32cr::Media::Speech::SPBINARYGRAMMAR*, options : Win32cr::Media::Speech::SPLOADOPTIONS, pszSharingUri : Win32cr::Foundation::PWSTR, pszBaseUri : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_cmd_from_memory2.call(this, pGrammar, options, pszSharingUri, pszBaseUri)
    end
    def set_rule_priority(this : ISpRecoGrammar2*, pszRuleName : Win32cr::Foundation::PWSTR, ulRuleId : UInt32, nRulePriority : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rule_priority.call(this, pszRuleName, ulRuleId, nRulePriority)
    end
    def set_rule_weight(this : ISpRecoGrammar2*, pszRuleName : Win32cr::Foundation::PWSTR, ulRuleId : UInt32, flWeight : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rule_weight.call(this, pszRuleName, ulRuleId, flWeight)
    end
    def set_dictation_weight(this : ISpRecoGrammar2*, flWeight : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_dictation_weight.call(this, flWeight)
    end
    def set_grammar_loader(this : ISpRecoGrammar2*, pLoader : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_grammar_loader.call(this, pLoader)
    end
    def set_sml_security_manager(this : ISpRecoGrammar2*, pSMLSecurityManager : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_sml_security_manager.call(this, pSMLSecurityManager)
    end

  end

  @[Extern]
  struct ISpeechResourceLoaderVtable
    getter query_interface : Proc(ISpeechResourceLoader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechResourceLoader*, UInt32)
    getter release : Proc(ISpeechResourceLoader*, UInt32)
    getter get_type_info_count : Proc(ISpeechResourceLoader*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechResourceLoader*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechResourceLoader*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechResourceLoader*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter load_resource : Proc(ISpeechResourceLoader*, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Void**, Win32cr::Foundation::BSTR*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_local_copy : Proc(ISpeechResourceLoader*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter release_local_copy : Proc(ISpeechResourceLoader*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @load_resource, @get_local_copy, @release_local_copy)
    end
  end

  @[Extern]
  struct ISpeechResourceLoader
    GUID = LibC::GUID.new(0xb9ac5783_u32, 0xfcd0_u16, 0x4b21_u16, StaticArray[0xb1_u8, 0x19_u8, 0xb4_u8, 0xf8_u8, 0xda_u8, 0x8f_u8, 0xd2_u8, 0xc3_u8])
    getter lpVtbl : ISpeechResourceLoaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechResourceLoader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechResourceLoader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechResourceLoader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechResourceLoader*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechResourceLoader*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechResourceLoader*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechResourceLoader*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def load_resource(this : ISpeechResourceLoader*, bstrResourceUri : Win32cr::Foundation::BSTR, fAlwaysReload : Win32cr::Foundation::VARIANT_BOOL, pStream : Void**, pbstrMIMEType : Win32cr::Foundation::BSTR*, pfModified : Win32cr::Foundation::VARIANT_BOOL*, pbstrRedirectUrl : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_resource.call(this, bstrResourceUri, fAlwaysReload, pStream, pbstrMIMEType, pfModified, pbstrRedirectUrl)
    end
    def get_local_copy(this : ISpeechResourceLoader*, bstrResourceUri : Win32cr::Foundation::BSTR, pbstrLocalPath : Win32cr::Foundation::BSTR*, pbstrMIMEType : Win32cr::Foundation::BSTR*, pbstrRedirectUrl : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_local_copy.call(this, bstrResourceUri, pbstrLocalPath, pbstrMIMEType, pbstrRedirectUrl)
    end
    def release_local_copy(this : ISpeechResourceLoader*, pbstrLocalPath : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_local_copy.call(this, pbstrLocalPath)
    end

  end

  @[Extern]
  struct ISpRecoContextVtable
    getter query_interface : Proc(ISpRecoContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRecoContext*, UInt32)
    getter release : Proc(ISpRecoContext*, UInt32)
    getter set_notify_sink : Proc(ISpRecoContext*, Void*, Win32cr::Foundation::HRESULT)
    getter set_notify_window_message : Proc(ISpRecoContext*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_function : Proc(ISpRecoContext*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_callback_interface : Proc(ISpRecoContext*, Void*, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_notify_win32_event : Proc(ISpRecoContext*, Win32cr::Foundation::HRESULT)
    getter wait_for_notify_event : Proc(ISpRecoContext*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_notify_event_handle : Proc(ISpRecoContext*, Win32cr::Foundation::HANDLE)
    getter set_interest : Proc(ISpRecoContext*, UInt64, UInt64, Win32cr::Foundation::HRESULT)
    getter get_events : Proc(ISpRecoContext*, UInt32, Win32cr::Media::Speech::SPEVENT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_info : Proc(ISpRecoContext*, Win32cr::Media::Speech::SPEVENTSOURCEINFO*, Win32cr::Foundation::HRESULT)
    getter get_recognizer : Proc(ISpRecoContext*, Void**, Win32cr::Foundation::HRESULT)
    getter create_grammar : Proc(ISpRecoContext*, UInt64, Void**, Win32cr::Foundation::HRESULT)
    getter get_status : Proc(ISpRecoContext*, Win32cr::Media::Speech::SPRECOCONTEXTSTATUS*, Win32cr::Foundation::HRESULT)
    getter get_max_alternates : Proc(ISpRecoContext*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_max_alternates : Proc(ISpRecoContext*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_audio_options : Proc(ISpRecoContext*, Win32cr::Media::Speech::SPAUDIOOPTIONS, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HRESULT)
    getter get_audio_options : Proc(ISpRecoContext*, Win32cr::Media::Speech::SPAUDIOOPTIONS*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter deserialize_result : Proc(ISpRecoContext*, Win32cr::Media::Speech::SPSERIALIZEDRESULT*, Void**, Win32cr::Foundation::HRESULT)
    getter bookmark : Proc(ISpRecoContext*, Win32cr::Media::Speech::SPBOOKMARKOPTIONS, UInt64, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter set_adaptation_data : Proc(ISpRecoContext*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter pause : Proc(ISpRecoContext*, UInt32, Win32cr::Foundation::HRESULT)
    getter resume : Proc(ISpRecoContext*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_voice : Proc(ISpRecoContext*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_voice : Proc(ISpRecoContext*, Void**, Win32cr::Foundation::HRESULT)
    getter set_voice_purge_event : Proc(ISpRecoContext*, UInt64, Win32cr::Foundation::HRESULT)
    getter get_voice_purge_event : Proc(ISpRecoContext*, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_context_state : Proc(ISpRecoContext*, Win32cr::Media::Speech::SPCONTEXTSTATE, Win32cr::Foundation::HRESULT)
    getter get_context_state : Proc(ISpRecoContext*, Win32cr::Media::Speech::SPCONTEXTSTATE*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_notify_sink, @set_notify_window_message, @set_notify_callback_function, @set_notify_callback_interface, @set_notify_win32_event, @wait_for_notify_event, @get_notify_event_handle, @set_interest, @get_events, @get_info, @get_recognizer, @create_grammar, @get_status, @get_max_alternates, @set_max_alternates, @set_audio_options, @get_audio_options, @deserialize_result, @bookmark, @set_adaptation_data, @pause, @resume, @set_voice, @get_voice, @set_voice_purge_event, @get_voice_purge_event, @set_context_state, @get_context_state)
    end
  end

  @[Extern]
  struct ISpRecoContext
    GUID = LibC::GUID.new(0xf740a62f_u32, 0x7c15_u16, 0x489e_u16, StaticArray[0x82_u8, 0x34_u8, 0x94_u8, 0xa_u8, 0x33_u8, 0xd9_u8, 0x27_u8, 0x2d_u8])
    getter lpVtbl : ISpRecoContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRecoContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRecoContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRecoContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_notify_sink(this : ISpRecoContext*, pNotifySink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_sink.call(this, pNotifySink)
    end
    def set_notify_window_message(this : ISpRecoContext*, hWnd : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_window_message.call(this, hWnd, msg, wParam, lParam)
    end
    def set_notify_callback_function(this : ISpRecoContext*, pfnCallback : Win32cr::Media::Speech::SPNOTIFYCALLBACK, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_function.call(this, Win32cr::LibCBridge.arg(pfnCallback, ::Pointer(Void)), wParam, lParam)
    end
    def set_notify_callback_interface(this : ISpRecoContext*, pSpCallback : Void*, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_callback_interface.call(this, pSpCallback, wParam, lParam)
    end
    def set_notify_win32_event(this : ISpRecoContext*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_notify_win32_event.call(this)
    end
    def wait_for_notify_event(this : ISpRecoContext*, dwMilliseconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_notify_event.call(this, dwMilliseconds)
    end
    def get_notify_event_handle(this : ISpRecoContext*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.get_notify_event_handle.call(this)
    end
    def set_interest(this : ISpRecoContext*, ullEventInterest : UInt64, ullQueuedInterest : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_interest.call(this, ullEventInterest, ullQueuedInterest)
    end
    def get_events(this : ISpRecoContext*, ulCount : UInt32, pEventArray : Win32cr::Media::Speech::SPEVENT*, pulFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_events.call(this, ulCount, pEventArray, pulFetched)
    end
    def get_info(this : ISpRecoContext*, pInfo : Win32cr::Media::Speech::SPEVENTSOURCEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_info.call(this, pInfo)
    end
    def get_recognizer(this : ISpRecoContext*, ppRecognizer : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_recognizer.call(this, ppRecognizer)
    end
    def create_grammar(this : ISpRecoContext*, ullGrammarId : UInt64, ppGrammar : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_grammar.call(this, ullGrammarId, ppGrammar)
    end
    def get_status(this : ISpRecoContext*, pStatus : Win32cr::Media::Speech::SPRECOCONTEXTSTATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status.call(this, pStatus)
    end
    def get_max_alternates(this : ISpRecoContext*, pcAlternates : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_max_alternates.call(this, pcAlternates)
    end
    def set_max_alternates(this : ISpRecoContext*, cAlternates : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_max_alternates.call(this, cAlternates)
    end
    def set_audio_options(this : ISpRecoContext*, options : Win32cr::Media::Speech::SPAUDIOOPTIONS, pAudioFormatId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_audio_options.call(this, options, pAudioFormatId, pWaveFormatEx)
    end
    def get_audio_options(this : ISpRecoContext*, pOptions : Win32cr::Media::Speech::SPAUDIOOPTIONS*, pAudioFormatId : LibC::GUID*, ppCoMemWFEX : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_audio_options.call(this, pOptions, pAudioFormatId, ppCoMemWFEX)
    end
    def deserialize_result(this : ISpRecoContext*, pSerializedResult : Win32cr::Media::Speech::SPSERIALIZEDRESULT*, ppResult : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.deserialize_result.call(this, pSerializedResult, ppResult)
    end
    def bookmark(this : ISpRecoContext*, options : Win32cr::Media::Speech::SPBOOKMARKOPTIONS, ullStreamPosition : UInt64, lparamEvent : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.bookmark.call(this, options, ullStreamPosition, lparamEvent)
    end
    def set_adaptation_data(this : ISpRecoContext*, pAdaptationData : Win32cr::Foundation::PWSTR, cch : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_adaptation_data.call(this, pAdaptationData, cch)
    end
    def pause(this : ISpRecoContext*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pause.call(this, dwReserved)
    end
    def resume(this : ISpRecoContext*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume.call(this, dwReserved)
    end
    def set_voice(this : ISpRecoContext*, pVoice : Void*, fAllowFormatChanges : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_voice.call(this, pVoice, fAllowFormatChanges)
    end
    def get_voice(this : ISpRecoContext*, ppVoice : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_voice.call(this, ppVoice)
    end
    def set_voice_purge_event(this : ISpRecoContext*, ullEventInterest : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_voice_purge_event.call(this, ullEventInterest)
    end
    def get_voice_purge_event(this : ISpRecoContext*, pullEventInterest : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_voice_purge_event.call(this, pullEventInterest)
    end
    def set_context_state(this : ISpRecoContext*, eContextState : Win32cr::Media::Speech::SPCONTEXTSTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_context_state.call(this, eContextState)
    end
    def get_context_state(this : ISpRecoContext*, peContextState : Win32cr::Media::Speech::SPCONTEXTSTATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_context_state.call(this, peContextState)
    end

  end

  @[Extern]
  struct ISpRecoContext2Vtable
    getter query_interface : Proc(ISpRecoContext2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRecoContext2*, UInt32)
    getter release : Proc(ISpRecoContext2*, UInt32)
    getter set_grammar_options : Proc(ISpRecoContext2*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_grammar_options : Proc(ISpRecoContext2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_adaptation_data2 : Proc(ISpRecoContext2*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Media::Speech::SPADAPTATIONRELEVANCE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_grammar_options, @get_grammar_options, @set_adaptation_data2)
    end
  end

  @[Extern]
  struct ISpRecoContext2
    GUID = LibC::GUID.new(0xbead311c_u32, 0x52ff_u16, 0x437f_u16, StaticArray[0x94_u8, 0x64_u8, 0x6b_u8, 0x21_u8, 0x5_u8, 0x4c_u8, 0xa7_u8, 0x3d_u8])
    getter lpVtbl : ISpRecoContext2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRecoContext2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRecoContext2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRecoContext2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_grammar_options(this : ISpRecoContext2*, eGrammarOptions : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_grammar_options.call(this, eGrammarOptions)
    end
    def get_grammar_options(this : ISpRecoContext2*, peGrammarOptions : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_grammar_options.call(this, peGrammarOptions)
    end
    def set_adaptation_data2(this : ISpRecoContext2*, pAdaptationData : Win32cr::Foundation::PWSTR, cch : UInt32, pTopicName : Win32cr::Foundation::PWSTR, eAdaptationSettings : UInt32, eRelevance : Win32cr::Media::Speech::SPADAPTATIONRELEVANCE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_adaptation_data2.call(this, pAdaptationData, cch, pTopicName, eAdaptationSettings, eRelevance)
    end

  end

  @[Extern]
  struct ISpPropertiesVtable
    getter query_interface : Proc(ISpProperties*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpProperties*, UInt32)
    getter release : Proc(ISpProperties*, UInt32)
    getter set_property_num : Proc(ISpProperties*, Win32cr::Foundation::PWSTR, Int32, Win32cr::Foundation::HRESULT)
    getter get_property_num : Proc(ISpProperties*, Win32cr::Foundation::PWSTR, Int32*, Win32cr::Foundation::HRESULT)
    getter set_property_string : Proc(ISpProperties*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_property_string : Proc(ISpProperties*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_property_num, @get_property_num, @set_property_string, @get_property_string)
    end
  end

  @[Extern]
  struct ISpProperties
    GUID = LibC::GUID.new(0x5b4fb971_u32, 0xb115_u16, 0x4de1_u16, StaticArray[0xad_u8, 0x97_u8, 0xe4_u8, 0x82_u8, 0xe3_u8, 0xbf_u8, 0x6e_u8, 0xe4_u8])
    getter lpVtbl : ISpPropertiesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpProperties*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpProperties*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpProperties*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_property_num(this : ISpProperties*, pName : Win32cr::Foundation::PWSTR, lValue : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_num.call(this, pName, lValue)
    end
    def get_property_num(this : ISpProperties*, pName : Win32cr::Foundation::PWSTR, plValue : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_num.call(this, pName, plValue)
    end
    def set_property_string(this : ISpProperties*, pName : Win32cr::Foundation::PWSTR, pValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_string.call(this, pName, pValue)
    end
    def get_property_string(this : ISpProperties*, pName : Win32cr::Foundation::PWSTR, ppCoMemValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_string.call(this, pName, ppCoMemValue)
    end

  end

  @[Extern]
  struct ISpRecognizerVtable
    getter query_interface : Proc(ISpRecognizer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRecognizer*, UInt32)
    getter release : Proc(ISpRecognizer*, UInt32)
    getter set_property_num : Proc(ISpRecognizer*, Win32cr::Foundation::PWSTR, Int32, Win32cr::Foundation::HRESULT)
    getter get_property_num : Proc(ISpRecognizer*, Win32cr::Foundation::PWSTR, Int32*, Win32cr::Foundation::HRESULT)
    getter set_property_string : Proc(ISpRecognizer*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_property_string : Proc(ISpRecognizer*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_recognizer : Proc(ISpRecognizer*, Void*, Win32cr::Foundation::HRESULT)
    getter get_recognizer : Proc(ISpRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter set_input : Proc(ISpRecognizer*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_input_object_token : Proc(ISpRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter get_input_stream : Proc(ISpRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter create_reco_context : Proc(ISpRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter get_reco_profile : Proc(ISpRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter set_reco_profile : Proc(ISpRecognizer*, Void*, Win32cr::Foundation::HRESULT)
    getter is_shared_instance : Proc(ISpRecognizer*, Win32cr::Foundation::HRESULT)
    getter get_reco_state : Proc(ISpRecognizer*, Win32cr::Media::Speech::SPRECOSTATE*, Win32cr::Foundation::HRESULT)
    getter set_reco_state : Proc(ISpRecognizer*, Win32cr::Media::Speech::SPRECOSTATE, Win32cr::Foundation::HRESULT)
    getter get_status : Proc(ISpRecognizer*, Win32cr::Media::Speech::SPRECOGNIZERSTATUS*, Win32cr::Foundation::HRESULT)
    getter get_format : Proc(ISpRecognizer*, Win32cr::Media::Speech::SPSTREAMFORMATTYPE, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter is_ui_supported : Proc(ISpRecognizer*, Win32cr::Foundation::PWSTR, Void*, UInt32, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter display_ui : Proc(ISpRecognizer*, Win32cr::Foundation::HWND, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter emulate_recognition : Proc(ISpRecognizer*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_property_num, @get_property_num, @set_property_string, @get_property_string, @set_recognizer, @get_recognizer, @set_input, @get_input_object_token, @get_input_stream, @create_reco_context, @get_reco_profile, @set_reco_profile, @is_shared_instance, @get_reco_state, @set_reco_state, @get_status, @get_format, @is_ui_supported, @display_ui, @emulate_recognition)
    end
  end

  @[Extern]
  struct ISpRecognizer
    GUID = LibC::GUID.new(0xc2b5f241_u32, 0xdaa0_u16, 0x4507_u16, StaticArray[0x9e_u8, 0x16_u8, 0x5a_u8, 0x1e_u8, 0xaa_u8, 0x2b_u8, 0x7a_u8, 0x5c_u8])
    getter lpVtbl : ISpRecognizerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRecognizer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRecognizer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRecognizer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_property_num(this : ISpRecognizer*, pName : Win32cr::Foundation::PWSTR, lValue : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_num.call(this, pName, lValue)
    end
    def get_property_num(this : ISpRecognizer*, pName : Win32cr::Foundation::PWSTR, plValue : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_num.call(this, pName, plValue)
    end
    def set_property_string(this : ISpRecognizer*, pName : Win32cr::Foundation::PWSTR, pValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_string.call(this, pName, pValue)
    end
    def get_property_string(this : ISpRecognizer*, pName : Win32cr::Foundation::PWSTR, ppCoMemValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_string.call(this, pName, ppCoMemValue)
    end
    def set_recognizer(this : ISpRecognizer*, pRecognizer : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_recognizer.call(this, pRecognizer)
    end
    def get_recognizer(this : ISpRecognizer*, ppRecognizer : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_recognizer.call(this, ppRecognizer)
    end
    def set_input(this : ISpRecognizer*, pUnkInput : Void*, fAllowFormatChanges : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, pUnkInput, fAllowFormatChanges)
    end
    def get_input_object_token(this : ISpRecognizer*, ppToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_object_token.call(this, ppToken)
    end
    def get_input_stream(this : ISpRecognizer*, ppStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_stream.call(this, ppStream)
    end
    def create_reco_context(this : ISpRecognizer*, ppNewCtxt : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_reco_context.call(this, ppNewCtxt)
    end
    def get_reco_profile(this : ISpRecognizer*, ppToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_reco_profile.call(this, ppToken)
    end
    def set_reco_profile(this : ISpRecognizer*, pToken : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_reco_profile.call(this, pToken)
    end
    def is_shared_instance(this : ISpRecognizer*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_shared_instance.call(this)
    end
    def get_reco_state(this : ISpRecognizer*, pState : Win32cr::Media::Speech::SPRECOSTATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_reco_state.call(this, pState)
    end
    def set_reco_state(this : ISpRecognizer*, new_state : Win32cr::Media::Speech::SPRECOSTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_reco_state.call(this, new_state)
    end
    def get_status(this : ISpRecognizer*, pStatus : Win32cr::Media::Speech::SPRECOGNIZERSTATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status.call(this, pStatus)
    end
    def get_format(this : ISpRecognizer*, wave_format_type : Win32cr::Media::Speech::SPSTREAMFORMATTYPE, pFormatId : LibC::GUID*, ppCoMemWFEX : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format.call(this, wave_format_type, pFormatId, ppCoMemWFEX)
    end
    def is_ui_supported(this : ISpRecognizer*, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32, pfSupported : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_supported.call(this, pszTypeOfUI, pvExtraData, cbExtraData, pfSupported)
    end
    def display_ui(this : ISpRecognizer*, hwndParent : Win32cr::Foundation::HWND, pszTitle : Win32cr::Foundation::PWSTR, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_ui.call(this, hwndParent, pszTitle, pszTypeOfUI, pvExtraData, cbExtraData)
    end
    def emulate_recognition(this : ISpRecognizer*, pPhrase : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.emulate_recognition.call(this, pPhrase)
    end

  end

  @[Extern]
  struct ISpSerializeStateVtable
    getter query_interface : Proc(ISpSerializeState*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpSerializeState*, UInt32)
    getter release : Proc(ISpSerializeState*, UInt32)
    getter get_serialized_state : Proc(ISpSerializeState*, UInt8**, UInt32*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_serialized_state : Proc(ISpSerializeState*, UInt8*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_serialized_state, @set_serialized_state)
    end
  end

  @[Extern]
  struct ISpSerializeState
    GUID = LibC::GUID.new(0x21b501a0_u32, 0xec7_u16, 0x46c9_u16, StaticArray[0x92_u8, 0xc3_u8, 0xa2_u8, 0xbc_u8, 0x78_u8, 0x4c_u8, 0x54_u8, 0xb9_u8])
    getter lpVtbl : ISpSerializeStateVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpSerializeState*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpSerializeState*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpSerializeState*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_serialized_state(this : ISpSerializeState*, ppbData : UInt8**, pulSize : UInt32*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_state.call(this, ppbData, pulSize, dwReserved)
    end
    def set_serialized_state(this : ISpSerializeState*, pbData : UInt8*, ulSize : UInt32, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_serialized_state.call(this, pbData, ulSize, dwReserved)
    end

  end

  @[Extern]
  struct ISpRecognizer2Vtable
    getter query_interface : Proc(ISpRecognizer2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpRecognizer2*, UInt32)
    getter release : Proc(ISpRecognizer2*, UInt32)
    getter emulate_recognition_ex : Proc(ISpRecognizer2*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_training_state : Proc(ISpRecognizer2*, Win32cr::Foundation::BOOL, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter reset_acoustic_model_adaptation : Proc(ISpRecognizer2*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @emulate_recognition_ex, @set_training_state, @reset_acoustic_model_adaptation)
    end
  end

  @[Extern]
  struct ISpRecognizer2
    GUID = LibC::GUID.new(0x8fc6d974_u32, 0xc81e_u16, 0x4098_u16, StaticArray[0x93_u8, 0xc5_u8, 0x1_u8, 0x47_u8, 0xf6_u8, 0x1e_u8, 0xd4_u8, 0xd3_u8])
    getter lpVtbl : ISpRecognizer2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpRecognizer2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpRecognizer2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpRecognizer2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def emulate_recognition_ex(this : ISpRecognizer2*, pPhrase : Void*, dwCompareFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.emulate_recognition_ex.call(this, pPhrase, dwCompareFlags)
    end
    def set_training_state(this : ISpRecognizer2*, fDoingTraining : Win32cr::Foundation::BOOL, fAdaptFromTrainingData : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_training_state.call(this, fDoingTraining, fAdaptFromTrainingData)
    end
    def reset_acoustic_model_adaptation(this : ISpRecognizer2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset_acoustic_model_adaptation.call(this)
    end

  end

  @[Extern]
  struct ISpEnginePronunciationVtable
    getter query_interface : Proc(ISpEnginePronunciation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpEnginePronunciation*, UInt32)
    getter release : Proc(ISpEnginePronunciation*, UInt32)
    getter normalize : Proc(ISpEnginePronunciation*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Media::Speech::SPNORMALIZATIONLIST*, Win32cr::Foundation::HRESULT)
    getter get_pronunciations : Proc(ISpEnginePronunciation*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt16, Win32cr::Media::Speech::SPWORDPRONUNCIATIONLIST*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @normalize, @get_pronunciations)
    end
  end

  @[Extern]
  struct ISpEnginePronunciation
    GUID = LibC::GUID.new(0xc360ce4b_u32, 0x76d1_u16, 0x4214_u16, StaticArray[0xad_u8, 0x68_u8, 0x52_u8, 0x65_u8, 0x7d_u8, 0x50_u8, 0x83_u8, 0xda_u8])
    getter lpVtbl : ISpEnginePronunciationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpEnginePronunciation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpEnginePronunciation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpEnginePronunciation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def normalize(this : ISpEnginePronunciation*, pszWord : Win32cr::Foundation::PWSTR, pszLeftContext : Win32cr::Foundation::PWSTR, pszRightContext : Win32cr::Foundation::PWSTR, lang_id : UInt16, pNormalizationList : Win32cr::Media::Speech::SPNORMALIZATIONLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.normalize.call(this, pszWord, pszLeftContext, pszRightContext, lang_id, pNormalizationList)
    end
    def get_pronunciations(this : ISpEnginePronunciation*, pszWord : Win32cr::Foundation::PWSTR, pszLeftContext : Win32cr::Foundation::PWSTR, pszRightContext : Win32cr::Foundation::PWSTR, lang_id : UInt16, pEnginePronunciationList : Win32cr::Media::Speech::SPWORDPRONUNCIATIONLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pronunciations.call(this, pszWord, pszLeftContext, pszRightContext, lang_id, pEnginePronunciationList)
    end

  end

  @[Extern]
  struct ISpDisplayAlternatesVtable
    getter query_interface : Proc(ISpDisplayAlternates*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpDisplayAlternates*, UInt32)
    getter release : Proc(ISpDisplayAlternates*, UInt32)
    getter get_display_alternates : Proc(ISpDisplayAlternates*, Win32cr::Media::Speech::SPDISPLAYPHRASE*, UInt32, Win32cr::Media::Speech::SPDISPLAYPHRASE**, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_full_stop_trail_space : Proc(ISpDisplayAlternates*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_display_alternates, @set_full_stop_trail_space)
    end
  end

  @[Extern]
  struct ISpDisplayAlternates
    GUID = LibC::GUID.new(0xc8d7c7e2_u32, 0xdde_u16, 0x44b7_u16, StaticArray[0xaf_u8, 0xe3_u8, 0xb0_u8, 0xc9_u8, 0x91_u8, 0xfb_u8, 0xeb_u8, 0x5e_u8])
    getter lpVtbl : ISpDisplayAlternatesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpDisplayAlternates*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpDisplayAlternates*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpDisplayAlternates*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_display_alternates(this : ISpDisplayAlternates*, pPhrase : Win32cr::Media::Speech::SPDISPLAYPHRASE*, cRequestCount : UInt32, ppCoMemPhrases : Win32cr::Media::Speech::SPDISPLAYPHRASE**, pcPhrasesReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_display_alternates.call(this, pPhrase, cRequestCount, ppCoMemPhrases, pcPhrasesReturned)
    end
    def set_full_stop_trail_space(this : ISpDisplayAlternates*, ulTrailSpace : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_full_stop_trail_space.call(this, ulTrailSpace)
    end

  end

  @[Extern]
  struct ISpeechDataKeyVtable
    getter query_interface : Proc(ISpeechDataKey*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechDataKey*, UInt32)
    getter release : Proc(ISpeechDataKey*, UInt32)
    getter get_type_info_count : Proc(ISpeechDataKey*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechDataKey*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechDataKey*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechDataKey*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_binary_value : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT, Win32cr::Foundation::HRESULT)
    getter get_binary_value : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter set_string_value : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_string_value : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter set_long_value : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Int32, Win32cr::Foundation::HRESULT)
    getter get_long_value : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Int32*, Win32cr::Foundation::HRESULT)
    getter open_key : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_key : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter delete_key : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter delete_value : Proc(ISpeechDataKey*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter enum_keys : Proc(ISpeechDataKey*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter enum_values : Proc(ISpeechDataKey*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @set_binary_value, @get_binary_value, @set_string_value, @get_string_value, @set_long_value, @get_long_value, @open_key, @create_key, @delete_key, @delete_value, @enum_keys, @enum_values)
    end
  end

  @[Extern]
  struct ISpeechDataKey
    GUID = LibC::GUID.new(0xce17c09b_u32, 0x4efa_u16, 0x44d5_u16, StaticArray[0xa4_u8, 0xc9_u8, 0x59_u8, 0xd9_u8, 0x58_u8, 0x5a_u8, 0xb0_u8, 0xcd_u8])
    getter lpVtbl : ISpeechDataKeyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechDataKey*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechDataKey*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechDataKey*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechDataKey*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechDataKey*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechDataKey*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechDataKey*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def set_binary_value(this : ISpeechDataKey*, value_name : Win32cr::Foundation::BSTR, value : Win32cr::System::Variant::VARIANT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_binary_value.call(this, value_name, value)
    end
    def get_binary_value(this : ISpeechDataKey*, value_name : Win32cr::Foundation::BSTR, value : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_binary_value.call(this, value_name, value)
    end
    def set_string_value(this : ISpeechDataKey*, value_name : Win32cr::Foundation::BSTR, value : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_string_value.call(this, value_name, value)
    end
    def get_string_value(this : ISpeechDataKey*, value_name : Win32cr::Foundation::BSTR, value : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_value.call(this, value_name, value)
    end
    def set_long_value(this : ISpeechDataKey*, value_name : Win32cr::Foundation::BSTR, value : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_long_value.call(this, value_name, value)
    end
    def get_long_value(this : ISpeechDataKey*, value_name : Win32cr::Foundation::BSTR, value : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_long_value.call(this, value_name, value)
    end
    def open_key(this : ISpeechDataKey*, sub_key_name : Win32cr::Foundation::BSTR, sub_key : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_key.call(this, sub_key_name, sub_key)
    end
    def create_key(this : ISpeechDataKey*, sub_key_name : Win32cr::Foundation::BSTR, sub_key : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_key.call(this, sub_key_name, sub_key)
    end
    def delete_key(this : ISpeechDataKey*, sub_key_name : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_key.call(this, sub_key_name)
    end
    def delete_value(this : ISpeechDataKey*, value_name : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_value.call(this, value_name)
    end
    def enum_keys(this : ISpeechDataKey*, index : Int32, sub_key_name : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_keys.call(this, index, sub_key_name)
    end
    def enum_values(this : ISpeechDataKey*, index : Int32, value_name : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_values.call(this, index, value_name)
    end

  end

  @[Extern]
  struct ISpeechObjectTokenVtable
    getter query_interface : Proc(ISpeechObjectToken*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechObjectToken*, UInt32)
    getter release : Proc(ISpeechObjectToken*, UInt32)
    getter get_type_info_count : Proc(ISpeechObjectToken*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechObjectToken*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechObjectToken*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechObjectToken*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Id : Proc(ISpeechObjectToken*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_DataKey : Proc(ISpeechObjectToken*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Category : Proc(ISpeechObjectToken*, Void**, Win32cr::Foundation::HRESULT)
    getter get_description : Proc(ISpeechObjectToken*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter set_id : Proc(ISpeechObjectToken*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter get_attribute : Proc(ISpeechObjectToken*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter create_instance : Proc(ISpeechObjectToken*, Void*, Win32cr::Media::Speech::SpeechTokenContext, Void**, Win32cr::Foundation::HRESULT)
    getter remove : Proc(ISpeechObjectToken*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_storage_file_name : Proc(ISpeechObjectToken*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechTokenShellFolder, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter remove_storage_file_name : Proc(ISpeechObjectToken*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter is_ui_supported : Proc(ISpeechObjectToken*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Void*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter display_ui : Proc(ISpeechObjectToken*, Int32, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Void*, Win32cr::Foundation::HRESULT)
    getter matches_attributes : Proc(ISpeechObjectToken*, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Id, @get_DataKey, @get_Category, @get_description, @set_id, @get_attribute, @create_instance, @remove, @get_storage_file_name, @remove_storage_file_name, @is_ui_supported, @display_ui, @matches_attributes)
    end
  end

  @[Extern]
  struct ISpeechObjectToken
    GUID = LibC::GUID.new(0xc74a3adc_u32, 0xb727_u16, 0x4500_u16, StaticArray[0xa8_u8, 0x4a_u8, 0xb5_u8, 0x26_u8, 0x72_u8, 0x1c_u8, 0x8b_u8, 0x8c_u8])
    getter lpVtbl : ISpeechObjectTokenVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechObjectToken*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechObjectToken*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechObjectToken*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechObjectToken*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechObjectToken*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechObjectToken*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechObjectToken*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Id(this : ISpeechObjectToken*, object_id : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Id.call(this, object_id)
    end
    def get_DataKey(this : ISpeechObjectToken*, data_key : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DataKey.call(this, data_key)
    end
    def get_Category(this : ISpeechObjectToken*, category : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Category.call(this, category)
    end
    def get_description(this : ISpeechObjectToken*, locale : Int32, description : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_description.call(this, locale, description)
    end
    def set_id(this : ISpeechObjectToken*, id : Win32cr::Foundation::BSTR, category_id : Win32cr::Foundation::BSTR, create_if_not_exist : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_id.call(this, id, category_id, create_if_not_exist)
    end
    def get_attribute(this : ISpeechObjectToken*, attribute_name : Win32cr::Foundation::BSTR, attribute_value : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute.call(this, attribute_name, attribute_value)
    end
    def create_instance(this : ISpeechObjectToken*, pUnkOuter : Void*, cls_context : Win32cr::Media::Speech::SpeechTokenContext, object : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, pUnkOuter, cls_context, object)
    end
    def remove(this : ISpeechObjectToken*, object_storage_clsid : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove.call(this, object_storage_clsid)
    end
    def get_storage_file_name(this : ISpeechObjectToken*, object_storage_clsid : Win32cr::Foundation::BSTR, key_name : Win32cr::Foundation::BSTR, file_name : Win32cr::Foundation::BSTR, folder : Win32cr::Media::Speech::SpeechTokenShellFolder, file_path : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_storage_file_name.call(this, object_storage_clsid, key_name, file_name, folder, file_path)
    end
    def remove_storage_file_name(this : ISpeechObjectToken*, object_storage_clsid : Win32cr::Foundation::BSTR, key_name : Win32cr::Foundation::BSTR, delete_file : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_storage_file_name.call(this, object_storage_clsid, key_name, delete_file)
    end
    def is_ui_supported(this : ISpeechObjectToken*, type_of_ui : Win32cr::Foundation::BSTR, extra_data : Win32cr::System::Variant::VARIANT*, object : Void*, supported : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_supported.call(this, type_of_ui, extra_data, object, supported)
    end
    def display_ui(this : ISpeechObjectToken*, hWnd : Int32, title : Win32cr::Foundation::BSTR, type_of_ui : Win32cr::Foundation::BSTR, extra_data : Win32cr::System::Variant::VARIANT*, object : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_ui.call(this, hWnd, title, type_of_ui, extra_data, object)
    end
    def matches_attributes(this : ISpeechObjectToken*, attributes : Win32cr::Foundation::BSTR, matches : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.matches_attributes.call(this, attributes, matches)
    end

  end

  @[Extern]
  struct ISpeechObjectTokensVtable
    getter query_interface : Proc(ISpeechObjectTokens*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechObjectTokens*, UInt32)
    getter release : Proc(ISpeechObjectTokens*, UInt32)
    getter get_type_info_count : Proc(ISpeechObjectTokens*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechObjectTokens*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechObjectTokens*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechObjectTokens*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechObjectTokens*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechObjectTokens*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechObjectTokens*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechObjectTokens
    GUID = LibC::GUID.new(0x9285b776_u32, 0x2e7b_u16, 0x4bc0_u16, StaticArray[0xb5_u8, 0x3e_u8, 0x58_u8, 0xe_u8, 0xb6_u8, 0xfa_u8, 0x96_u8, 0x7f_u8])
    getter lpVtbl : ISpeechObjectTokensVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechObjectTokens*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechObjectTokens*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechObjectTokens*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechObjectTokens*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechObjectTokens*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechObjectTokens*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechObjectTokens*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechObjectTokens*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechObjectTokens*, index : Int32, token : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, token)
    end
    def get__NewEnum(this : ISpeechObjectTokens*, ppEnumVARIANT : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, ppEnumVARIANT)
    end

  end

  @[Extern]
  struct ISpeechObjectTokenCategoryVtable
    getter query_interface : Proc(ISpeechObjectTokenCategory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechObjectTokenCategory*, UInt32)
    getter release : Proc(ISpeechObjectTokenCategory*, UInt32)
    getter get_type_info_count : Proc(ISpeechObjectTokenCategory*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechObjectTokenCategory*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechObjectTokenCategory*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechObjectTokenCategory*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Id : Proc(ISpeechObjectTokenCategory*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_Default : Proc(ISpeechObjectTokenCategory*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_Default : Proc(ISpeechObjectTokenCategory*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter set_id : Proc(ISpeechObjectTokenCategory*, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter get_data_key : Proc(ISpeechObjectTokenCategory*, Win32cr::Media::Speech::SpeechDataKeyLocation, Void**, Win32cr::Foundation::HRESULT)
    getter enumerate_tokens : Proc(ISpeechObjectTokenCategory*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Id, @put_Default, @get_Default, @set_id, @get_data_key, @enumerate_tokens)
    end
  end

  @[Extern]
  struct ISpeechObjectTokenCategory
    GUID = LibC::GUID.new(0xca7eac50_u32, 0x2d01_u16, 0x4145_u16, StaticArray[0x86_u8, 0xd4_u8, 0x5a_u8, 0xe7_u8, 0xd7_u8, 0xf_u8, 0x44_u8, 0x69_u8])
    getter lpVtbl : ISpeechObjectTokenCategoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechObjectTokenCategory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechObjectTokenCategory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechObjectTokenCategory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechObjectTokenCategory*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechObjectTokenCategory*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechObjectTokenCategory*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechObjectTokenCategory*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Id(this : ISpeechObjectTokenCategory*, id : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Id.call(this, id)
    end
    def put_Default(this : ISpeechObjectTokenCategory*, token_id : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Default.call(this, token_id)
    end
    def get_Default(this : ISpeechObjectTokenCategory*, token_id : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Default.call(this, token_id)
    end
    def set_id(this : ISpeechObjectTokenCategory*, id : Win32cr::Foundation::BSTR, create_if_not_exist : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_id.call(this, id, create_if_not_exist)
    end
    def get_data_key(this : ISpeechObjectTokenCategory*, location : Win32cr::Media::Speech::SpeechDataKeyLocation, data_key : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data_key.call(this, location, data_key)
    end
    def enumerate_tokens(this : ISpeechObjectTokenCategory*, required_attributes : Win32cr::Foundation::BSTR, optional_attributes : Win32cr::Foundation::BSTR, tokens : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_tokens.call(this, required_attributes, optional_attributes, tokens)
    end

  end

  @[Extern]
  struct ISpeechAudioBufferInfoVtable
    getter query_interface : Proc(ISpeechAudioBufferInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechAudioBufferInfo*, UInt32)
    getter release : Proc(ISpeechAudioBufferInfo*, UInt32)
    getter get_type_info_count : Proc(ISpeechAudioBufferInfo*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechAudioBufferInfo*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechAudioBufferInfo*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechAudioBufferInfo*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_MinNotification : Proc(ISpeechAudioBufferInfo*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_MinNotification : Proc(ISpeechAudioBufferInfo*, Int32, Win32cr::Foundation::HRESULT)
    getter get_BufferSize : Proc(ISpeechAudioBufferInfo*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_BufferSize : Proc(ISpeechAudioBufferInfo*, Int32, Win32cr::Foundation::HRESULT)
    getter get_EventBias : Proc(ISpeechAudioBufferInfo*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_EventBias : Proc(ISpeechAudioBufferInfo*, Int32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_MinNotification, @put_MinNotification, @get_BufferSize, @put_BufferSize, @get_EventBias, @put_EventBias)
    end
  end

  @[Extern]
  struct ISpeechAudioBufferInfo
    GUID = LibC::GUID.new(0x11b103d8_u32, 0x1142_u16, 0x4edf_u16, StaticArray[0xa0_u8, 0x93_u8, 0x82_u8, 0xfb_u8, 0x39_u8, 0x15_u8, 0xf8_u8, 0xcc_u8])
    getter lpVtbl : ISpeechAudioBufferInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechAudioBufferInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechAudioBufferInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechAudioBufferInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechAudioBufferInfo*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechAudioBufferInfo*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechAudioBufferInfo*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechAudioBufferInfo*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_MinNotification(this : ISpeechAudioBufferInfo*, min_notification : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_MinNotification.call(this, min_notification)
    end
    def put_MinNotification(this : ISpeechAudioBufferInfo*, min_notification : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_MinNotification.call(this, min_notification)
    end
    def get_BufferSize(this : ISpeechAudioBufferInfo*, buffer_size : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BufferSize.call(this, buffer_size)
    end
    def put_BufferSize(this : ISpeechAudioBufferInfo*, buffer_size : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_BufferSize.call(this, buffer_size)
    end
    def get_EventBias(this : ISpeechAudioBufferInfo*, event_bias : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventBias.call(this, event_bias)
    end
    def put_EventBias(this : ISpeechAudioBufferInfo*, event_bias : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventBias.call(this, event_bias)
    end

  end

  @[Extern]
  struct ISpeechAudioStatusVtable
    getter query_interface : Proc(ISpeechAudioStatus*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechAudioStatus*, UInt32)
    getter release : Proc(ISpeechAudioStatus*, UInt32)
    getter get_type_info_count : Proc(ISpeechAudioStatus*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechAudioStatus*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechAudioStatus*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechAudioStatus*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_FreeBufferSpace : Proc(ISpeechAudioStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_NonBlockingIO : Proc(ISpeechAudioStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_State : Proc(ISpeechAudioStatus*, Win32cr::Media::Speech::SpeechAudioState*, Win32cr::Foundation::HRESULT)
    getter get_CurrentSeekPosition : Proc(ISpeechAudioStatus*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_CurrentDevicePosition : Proc(ISpeechAudioStatus*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_FreeBufferSpace, @get_NonBlockingIO, @get_State, @get_CurrentSeekPosition, @get_CurrentDevicePosition)
    end
  end

  @[Extern]
  struct ISpeechAudioStatus
    GUID = LibC::GUID.new(0xc62d9c91_u32, 0x7458_u16, 0x47f6_u16, StaticArray[0x86_u8, 0x2d_u8, 0x1e_u8, 0xf8_u8, 0x6f_u8, 0xb0_u8, 0xb2_u8, 0x78_u8])
    getter lpVtbl : ISpeechAudioStatusVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechAudioStatus*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechAudioStatus*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechAudioStatus*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechAudioStatus*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechAudioStatus*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechAudioStatus*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechAudioStatus*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_FreeBufferSpace(this : ISpeechAudioStatus*, free_buffer_space : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FreeBufferSpace.call(this, free_buffer_space)
    end
    def get_NonBlockingIO(this : ISpeechAudioStatus*, non_blocking_io : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NonBlockingIO.call(this, non_blocking_io)
    end
    def get_State(this : ISpeechAudioStatus*, state : Win32cr::Media::Speech::SpeechAudioState*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_State.call(this, state)
    end
    def get_CurrentSeekPosition(this : ISpeechAudioStatus*, current_seek_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CurrentSeekPosition.call(this, current_seek_position)
    end
    def get_CurrentDevicePosition(this : ISpeechAudioStatus*, current_device_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CurrentDevicePosition.call(this, current_device_position)
    end

  end

  @[Extern]
  struct ISpeechAudioFormatVtable
    getter query_interface : Proc(ISpeechAudioFormat*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechAudioFormat*, UInt32)
    getter release : Proc(ISpeechAudioFormat*, UInt32)
    getter get_type_info_count : Proc(ISpeechAudioFormat*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechAudioFormat*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechAudioFormat*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechAudioFormat*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Type : Proc(ISpeechAudioFormat*, Win32cr::Media::Speech::SpeechAudioFormatType*, Win32cr::Foundation::HRESULT)
    getter put_Type : Proc(ISpeechAudioFormat*, Win32cr::Media::Speech::SpeechAudioFormatType, Win32cr::Foundation::HRESULT)
    getter get_Guid : Proc(ISpeechAudioFormat*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_Guid : Proc(ISpeechAudioFormat*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_wave_format_ex : Proc(ISpeechAudioFormat*, Void**, Win32cr::Foundation::HRESULT)
    getter set_wave_format_ex : Proc(ISpeechAudioFormat*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Type, @put_Type, @get_Guid, @put_Guid, @get_wave_format_ex, @set_wave_format_ex)
    end
  end

  @[Extern]
  struct ISpeechAudioFormat
    GUID = LibC::GUID.new(0xe6e9c590_u32, 0x3e18_u16, 0x40e3_u16, StaticArray[0x82_u8, 0x99_u8, 0x6_u8, 0x1f_u8, 0x98_u8, 0xbd_u8, 0xe7_u8, 0xc7_u8])
    getter lpVtbl : ISpeechAudioFormatVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechAudioFormat*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechAudioFormat*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechAudioFormat*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechAudioFormat*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechAudioFormat*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechAudioFormat*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechAudioFormat*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Type(this : ISpeechAudioFormat*, audio_format : Win32cr::Media::Speech::SpeechAudioFormatType*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Type.call(this, audio_format)
    end
    def put_Type(this : ISpeechAudioFormat*, audio_format : Win32cr::Media::Speech::SpeechAudioFormatType) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Type.call(this, audio_format)
    end
    def get_Guid(this : ISpeechAudioFormat*, guid : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Guid.call(this, guid)
    end
    def put_Guid(this : ISpeechAudioFormat*, guid : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Guid.call(this, guid)
    end
    def get_wave_format_ex(this : ISpeechAudioFormat*, speech_wave_format_ex : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_wave_format_ex.call(this, speech_wave_format_ex)
    end
    def set_wave_format_ex(this : ISpeechAudioFormat*, speech_wave_format_ex : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_wave_format_ex.call(this, speech_wave_format_ex)
    end

  end

  @[Extern]
  struct ISpeechWaveFormatExVtable
    getter query_interface : Proc(ISpeechWaveFormatEx*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechWaveFormatEx*, UInt32)
    getter release : Proc(ISpeechWaveFormatEx*, UInt32)
    getter get_type_info_count : Proc(ISpeechWaveFormatEx*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechWaveFormatEx*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechWaveFormatEx*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechWaveFormatEx*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_FormatTag : Proc(ISpeechWaveFormatEx*, Int16*, Win32cr::Foundation::HRESULT)
    getter put_FormatTag : Proc(ISpeechWaveFormatEx*, Int16, Win32cr::Foundation::HRESULT)
    getter get_Channels : Proc(ISpeechWaveFormatEx*, Int16*, Win32cr::Foundation::HRESULT)
    getter put_Channels : Proc(ISpeechWaveFormatEx*, Int16, Win32cr::Foundation::HRESULT)
    getter get_SamplesPerSec : Proc(ISpeechWaveFormatEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_SamplesPerSec : Proc(ISpeechWaveFormatEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_AvgBytesPerSec : Proc(ISpeechWaveFormatEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_AvgBytesPerSec : Proc(ISpeechWaveFormatEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_BlockAlign : Proc(ISpeechWaveFormatEx*, Int16*, Win32cr::Foundation::HRESULT)
    getter put_BlockAlign : Proc(ISpeechWaveFormatEx*, Int16, Win32cr::Foundation::HRESULT)
    getter get_BitsPerSample : Proc(ISpeechWaveFormatEx*, Int16*, Win32cr::Foundation::HRESULT)
    getter put_BitsPerSample : Proc(ISpeechWaveFormatEx*, Int16, Win32cr::Foundation::HRESULT)
    getter get_ExtraData : Proc(ISpeechWaveFormatEx*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter put_ExtraData : Proc(ISpeechWaveFormatEx*, Win32cr::System::Variant::VARIANT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_FormatTag, @put_FormatTag, @get_Channels, @put_Channels, @get_SamplesPerSec, @put_SamplesPerSec, @get_AvgBytesPerSec, @put_AvgBytesPerSec, @get_BlockAlign, @put_BlockAlign, @get_BitsPerSample, @put_BitsPerSample, @get_ExtraData, @put_ExtraData)
    end
  end

  @[Extern]
  struct ISpeechWaveFormatEx
    GUID = LibC::GUID.new(0x7a1ef0d5_u32, 0x1581_u16, 0x4741_u16, StaticArray[0x88_u8, 0xe4_u8, 0x20_u8, 0x9a_u8, 0x49_u8, 0xf1_u8, 0x1a_u8, 0x10_u8])
    getter lpVtbl : ISpeechWaveFormatExVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechWaveFormatEx*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechWaveFormatEx*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechWaveFormatEx*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechWaveFormatEx*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechWaveFormatEx*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechWaveFormatEx*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechWaveFormatEx*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_FormatTag(this : ISpeechWaveFormatEx*, format_tag : Int16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FormatTag.call(this, format_tag)
    end
    def put_FormatTag(this : ISpeechWaveFormatEx*, format_tag : Int16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_FormatTag.call(this, format_tag)
    end
    def get_Channels(this : ISpeechWaveFormatEx*, channels : Int16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Channels.call(this, channels)
    end
    def put_Channels(this : ISpeechWaveFormatEx*, channels : Int16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Channels.call(this, channels)
    end
    def get_SamplesPerSec(this : ISpeechWaveFormatEx*, samples_per_sec : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SamplesPerSec.call(this, samples_per_sec)
    end
    def put_SamplesPerSec(this : ISpeechWaveFormatEx*, samples_per_sec : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_SamplesPerSec.call(this, samples_per_sec)
    end
    def get_AvgBytesPerSec(this : ISpeechWaveFormatEx*, avg_bytes_per_sec : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AvgBytesPerSec.call(this, avg_bytes_per_sec)
    end
    def put_AvgBytesPerSec(this : ISpeechWaveFormatEx*, avg_bytes_per_sec : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AvgBytesPerSec.call(this, avg_bytes_per_sec)
    end
    def get_BlockAlign(this : ISpeechWaveFormatEx*, block_align : Int16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BlockAlign.call(this, block_align)
    end
    def put_BlockAlign(this : ISpeechWaveFormatEx*, block_align : Int16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_BlockAlign.call(this, block_align)
    end
    def get_BitsPerSample(this : ISpeechWaveFormatEx*, bits_per_sample : Int16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BitsPerSample.call(this, bits_per_sample)
    end
    def put_BitsPerSample(this : ISpeechWaveFormatEx*, bits_per_sample : Int16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_BitsPerSample.call(this, bits_per_sample)
    end
    def get_ExtraData(this : ISpeechWaveFormatEx*, extra_data : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ExtraData.call(this, extra_data)
    end
    def put_ExtraData(this : ISpeechWaveFormatEx*, extra_data : Win32cr::System::Variant::VARIANT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ExtraData.call(this, extra_data)
    end

  end

  @[Extern]
  struct ISpeechBaseStreamVtable
    getter query_interface : Proc(ISpeechBaseStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechBaseStream*, UInt32)
    getter release : Proc(ISpeechBaseStream*, UInt32)
    getter get_type_info_count : Proc(ISpeechBaseStream*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechBaseStream*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechBaseStream*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechBaseStream*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Format : Proc(ISpeechBaseStream*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_Format : Proc(ISpeechBaseStream*, Void*, Win32cr::Foundation::HRESULT)
    getter read : Proc(ISpeechBaseStream*, Win32cr::System::Variant::VARIANT*, Int32, Int32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpeechBaseStream*, Win32cr::System::Variant::VARIANT, Int32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpeechBaseStream*, Win32cr::System::Variant::VARIANT, Win32cr::Media::Speech::SpeechStreamSeekPositionType, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Format, @putref_Format, @read, @write, @seek)
    end
  end

  @[Extern]
  struct ISpeechBaseStream
    GUID = LibC::GUID.new(0x6450336f_u32, 0x7d49_u16, 0x4ced_u16, StaticArray[0x80_u8, 0x97_u8, 0x49_u8, 0xd6_u8, 0xde_u8, 0xe3_u8, 0x72_u8, 0x94_u8])
    getter lpVtbl : ISpeechBaseStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechBaseStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechBaseStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechBaseStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechBaseStream*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechBaseStream*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechBaseStream*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechBaseStream*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Format(this : ISpeechBaseStream*, audio_format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Format.call(this, audio_format)
    end
    def putref_Format(this : ISpeechBaseStream*, audio_format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Format.call(this, audio_format)
    end
    def read(this : ISpeechBaseStream*, buffer : Win32cr::System::Variant::VARIANT*, number_of_bytes : Int32, bytes_read : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, buffer, number_of_bytes, bytes_read)
    end
    def write(this : ISpeechBaseStream*, buffer : Win32cr::System::Variant::VARIANT, bytes_written : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, buffer, bytes_written)
    end
    def seek(this : ISpeechBaseStream*, position : Win32cr::System::Variant::VARIANT, origin : Win32cr::Media::Speech::SpeechStreamSeekPositionType, new_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, position, origin, new_position)
    end

  end

  @[Extern]
  struct ISpeechFileStreamVtable
    getter query_interface : Proc(ISpeechFileStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechFileStream*, UInt32)
    getter release : Proc(ISpeechFileStream*, UInt32)
    getter get_type_info_count : Proc(ISpeechFileStream*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechFileStream*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechFileStream*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechFileStream*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Format : Proc(ISpeechFileStream*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_Format : Proc(ISpeechFileStream*, Void*, Win32cr::Foundation::HRESULT)
    getter read : Proc(ISpeechFileStream*, Win32cr::System::Variant::VARIANT*, Int32, Int32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpeechFileStream*, Win32cr::System::Variant::VARIANT, Int32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpeechFileStream*, Win32cr::System::Variant::VARIANT, Win32cr::Media::Speech::SpeechStreamSeekPositionType, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter open : Proc(ISpeechFileStream*, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechStreamFileMode, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter close : Proc(ISpeechFileStream*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Format, @putref_Format, @read, @write, @seek, @open, @close)
    end
  end

  @[Extern]
  struct ISpeechFileStream
    GUID = LibC::GUID.new(0xaf67f125_u32, 0xab39_u16, 0x4e93_u16, StaticArray[0xb4_u8, 0xa2_u8, 0xcc_u8, 0x2e_u8, 0x66_u8, 0xe1_u8, 0x82_u8, 0xa7_u8])
    getter lpVtbl : ISpeechFileStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechFileStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechFileStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechFileStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechFileStream*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechFileStream*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechFileStream*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechFileStream*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Format(this : ISpeechFileStream*, audio_format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Format.call(this, audio_format)
    end
    def putref_Format(this : ISpeechFileStream*, audio_format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Format.call(this, audio_format)
    end
    def read(this : ISpeechFileStream*, buffer : Win32cr::System::Variant::VARIANT*, number_of_bytes : Int32, bytes_read : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, buffer, number_of_bytes, bytes_read)
    end
    def write(this : ISpeechFileStream*, buffer : Win32cr::System::Variant::VARIANT, bytes_written : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, buffer, bytes_written)
    end
    def seek(this : ISpeechFileStream*, position : Win32cr::System::Variant::VARIANT, origin : Win32cr::Media::Speech::SpeechStreamSeekPositionType, new_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, position, origin, new_position)
    end
    def open(this : ISpeechFileStream*, file_name : Win32cr::Foundation::BSTR, file_mode : Win32cr::Media::Speech::SpeechStreamFileMode, do_events : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open.call(this, file_name, file_mode, do_events)
    end
    def close(this : ISpeechFileStream*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end

  end

  @[Extern]
  struct ISpeechMemoryStreamVtable
    getter query_interface : Proc(ISpeechMemoryStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechMemoryStream*, UInt32)
    getter release : Proc(ISpeechMemoryStream*, UInt32)
    getter get_type_info_count : Proc(ISpeechMemoryStream*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechMemoryStream*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechMemoryStream*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechMemoryStream*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Format : Proc(ISpeechMemoryStream*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_Format : Proc(ISpeechMemoryStream*, Void*, Win32cr::Foundation::HRESULT)
    getter read : Proc(ISpeechMemoryStream*, Win32cr::System::Variant::VARIANT*, Int32, Int32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpeechMemoryStream*, Win32cr::System::Variant::VARIANT, Int32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpeechMemoryStream*, Win32cr::System::Variant::VARIANT, Win32cr::Media::Speech::SpeechStreamSeekPositionType, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter set_data : Proc(ISpeechMemoryStream*, Win32cr::System::Variant::VARIANT, Win32cr::Foundation::HRESULT)
    getter get_data : Proc(ISpeechMemoryStream*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Format, @putref_Format, @read, @write, @seek, @set_data, @get_data)
    end
  end

  @[Extern]
  struct ISpeechMemoryStream
    GUID = LibC::GUID.new(0xeeb14b68_u32, 0x808b_u16, 0x4abe_u16, StaticArray[0xa5_u8, 0xea_u8, 0xb5_u8, 0x1d_u8, 0xa7_u8, 0x58_u8, 0x80_u8, 0x8_u8])
    getter lpVtbl : ISpeechMemoryStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechMemoryStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechMemoryStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechMemoryStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechMemoryStream*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechMemoryStream*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechMemoryStream*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechMemoryStream*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Format(this : ISpeechMemoryStream*, audio_format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Format.call(this, audio_format)
    end
    def putref_Format(this : ISpeechMemoryStream*, audio_format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Format.call(this, audio_format)
    end
    def read(this : ISpeechMemoryStream*, buffer : Win32cr::System::Variant::VARIANT*, number_of_bytes : Int32, bytes_read : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, buffer, number_of_bytes, bytes_read)
    end
    def write(this : ISpeechMemoryStream*, buffer : Win32cr::System::Variant::VARIANT, bytes_written : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, buffer, bytes_written)
    end
    def seek(this : ISpeechMemoryStream*, position : Win32cr::System::Variant::VARIANT, origin : Win32cr::Media::Speech::SpeechStreamSeekPositionType, new_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, position, origin, new_position)
    end
    def set_data(this : ISpeechMemoryStream*, data : Win32cr::System::Variant::VARIANT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_data.call(this, data)
    end
    def get_data(this : ISpeechMemoryStream*, pData : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data.call(this, pData)
    end

  end

  @[Extern]
  struct ISpeechCustomStreamVtable
    getter query_interface : Proc(ISpeechCustomStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechCustomStream*, UInt32)
    getter release : Proc(ISpeechCustomStream*, UInt32)
    getter get_type_info_count : Proc(ISpeechCustomStream*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechCustomStream*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechCustomStream*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechCustomStream*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Format : Proc(ISpeechCustomStream*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_Format : Proc(ISpeechCustomStream*, Void*, Win32cr::Foundation::HRESULT)
    getter read : Proc(ISpeechCustomStream*, Win32cr::System::Variant::VARIANT*, Int32, Int32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpeechCustomStream*, Win32cr::System::Variant::VARIANT, Int32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpeechCustomStream*, Win32cr::System::Variant::VARIANT, Win32cr::Media::Speech::SpeechStreamSeekPositionType, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_BaseStream : Proc(ISpeechCustomStream*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_BaseStream : Proc(ISpeechCustomStream*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Format, @putref_Format, @read, @write, @seek, @get_BaseStream, @putref_BaseStream)
    end
  end

  @[Extern]
  struct ISpeechCustomStream
    GUID = LibC::GUID.new(0x1a9e9f4f_u32, 0x104f_u16, 0x4db8_u16, StaticArray[0xa1_u8, 0x15_u8, 0xef_u8, 0xd7_u8, 0xfd_u8, 0xc_u8, 0x97_u8, 0xae_u8])
    getter lpVtbl : ISpeechCustomStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechCustomStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechCustomStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechCustomStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechCustomStream*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechCustomStream*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechCustomStream*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechCustomStream*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Format(this : ISpeechCustomStream*, audio_format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Format.call(this, audio_format)
    end
    def putref_Format(this : ISpeechCustomStream*, audio_format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Format.call(this, audio_format)
    end
    def read(this : ISpeechCustomStream*, buffer : Win32cr::System::Variant::VARIANT*, number_of_bytes : Int32, bytes_read : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, buffer, number_of_bytes, bytes_read)
    end
    def write(this : ISpeechCustomStream*, buffer : Win32cr::System::Variant::VARIANT, bytes_written : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, buffer, bytes_written)
    end
    def seek(this : ISpeechCustomStream*, position : Win32cr::System::Variant::VARIANT, origin : Win32cr::Media::Speech::SpeechStreamSeekPositionType, new_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, position, origin, new_position)
    end
    def get_BaseStream(this : ISpeechCustomStream*, ppUnkStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BaseStream.call(this, ppUnkStream)
    end
    def putref_BaseStream(this : ISpeechCustomStream*, pUnkStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_BaseStream.call(this, pUnkStream)
    end

  end

  @[Extern]
  struct ISpeechAudioVtable
    getter query_interface : Proc(ISpeechAudio*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechAudio*, UInt32)
    getter release : Proc(ISpeechAudio*, UInt32)
    getter get_type_info_count : Proc(ISpeechAudio*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechAudio*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechAudio*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechAudio*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Format : Proc(ISpeechAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_Format : Proc(ISpeechAudio*, Void*, Win32cr::Foundation::HRESULT)
    getter read : Proc(ISpeechAudio*, Win32cr::System::Variant::VARIANT*, Int32, Int32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpeechAudio*, Win32cr::System::Variant::VARIANT, Int32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpeechAudio*, Win32cr::System::Variant::VARIANT, Win32cr::Media::Speech::SpeechStreamSeekPositionType, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_Status : Proc(ISpeechAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_BufferInfo : Proc(ISpeechAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_DefaultFormat : Proc(ISpeechAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Volume : Proc(ISpeechAudio*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_Volume : Proc(ISpeechAudio*, Int32, Win32cr::Foundation::HRESULT)
    getter get_BufferNotifySize : Proc(ISpeechAudio*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_BufferNotifySize : Proc(ISpeechAudio*, Int32, Win32cr::Foundation::HRESULT)
    getter get_EventHandle : Proc(ISpeechAudio*, Int32*, Win32cr::Foundation::HRESULT)
    getter set_state : Proc(ISpeechAudio*, Win32cr::Media::Speech::SpeechAudioState, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Format, @putref_Format, @read, @write, @seek, @get_Status, @get_BufferInfo, @get_DefaultFormat, @get_Volume, @put_Volume, @get_BufferNotifySize, @put_BufferNotifySize, @get_EventHandle, @set_state)
    end
  end

  @[Extern]
  struct ISpeechAudio
    GUID = LibC::GUID.new(0xcff8e175_u32, 0x19e_u16, 0x11d3_u16, StaticArray[0xa0_u8, 0x8e_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xf9_u8, 0xb5_u8])
    getter lpVtbl : ISpeechAudioVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechAudio*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechAudio*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechAudio*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechAudio*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechAudio*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechAudio*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechAudio*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Format(this : ISpeechAudio*, audio_format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Format.call(this, audio_format)
    end
    def putref_Format(this : ISpeechAudio*, audio_format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Format.call(this, audio_format)
    end
    def read(this : ISpeechAudio*, buffer : Win32cr::System::Variant::VARIANT*, number_of_bytes : Int32, bytes_read : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, buffer, number_of_bytes, bytes_read)
    end
    def write(this : ISpeechAudio*, buffer : Win32cr::System::Variant::VARIANT, bytes_written : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, buffer, bytes_written)
    end
    def seek(this : ISpeechAudio*, position : Win32cr::System::Variant::VARIANT, origin : Win32cr::Media::Speech::SpeechStreamSeekPositionType, new_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, position, origin, new_position)
    end
    def get_Status(this : ISpeechAudio*, status : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Status.call(this, status)
    end
    def get_BufferInfo(this : ISpeechAudio*, buffer_info : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BufferInfo.call(this, buffer_info)
    end
    def get_DefaultFormat(this : ISpeechAudio*, stream_format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DefaultFormat.call(this, stream_format)
    end
    def get_Volume(this : ISpeechAudio*, volume : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Volume.call(this, volume)
    end
    def put_Volume(this : ISpeechAudio*, volume : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Volume.call(this, volume)
    end
    def get_BufferNotifySize(this : ISpeechAudio*, buffer_notify_size : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BufferNotifySize.call(this, buffer_notify_size)
    end
    def put_BufferNotifySize(this : ISpeechAudio*, buffer_notify_size : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_BufferNotifySize.call(this, buffer_notify_size)
    end
    def get_EventHandle(this : ISpeechAudio*, event_handle : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventHandle.call(this, event_handle)
    end
    def set_state(this : ISpeechAudio*, state : Win32cr::Media::Speech::SpeechAudioState) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_state.call(this, state)
    end

  end

  @[Extern]
  struct ISpeechMMSysAudioVtable
    getter query_interface : Proc(ISpeechMMSysAudio*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechMMSysAudio*, UInt32)
    getter release : Proc(ISpeechMMSysAudio*, UInt32)
    getter get_type_info_count : Proc(ISpeechMMSysAudio*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechMMSysAudio*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechMMSysAudio*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechMMSysAudio*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Format : Proc(ISpeechMMSysAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_Format : Proc(ISpeechMMSysAudio*, Void*, Win32cr::Foundation::HRESULT)
    getter read : Proc(ISpeechMMSysAudio*, Win32cr::System::Variant::VARIANT*, Int32, Int32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISpeechMMSysAudio*, Win32cr::System::Variant::VARIANT, Int32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(ISpeechMMSysAudio*, Win32cr::System::Variant::VARIANT, Win32cr::Media::Speech::SpeechStreamSeekPositionType, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_Status : Proc(ISpeechMMSysAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_BufferInfo : Proc(ISpeechMMSysAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_DefaultFormat : Proc(ISpeechMMSysAudio*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Volume : Proc(ISpeechMMSysAudio*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_Volume : Proc(ISpeechMMSysAudio*, Int32, Win32cr::Foundation::HRESULT)
    getter get_BufferNotifySize : Proc(ISpeechMMSysAudio*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_BufferNotifySize : Proc(ISpeechMMSysAudio*, Int32, Win32cr::Foundation::HRESULT)
    getter get_EventHandle : Proc(ISpeechMMSysAudio*, Int32*, Win32cr::Foundation::HRESULT)
    getter set_state : Proc(ISpeechMMSysAudio*, Win32cr::Media::Speech::SpeechAudioState, Win32cr::Foundation::HRESULT)
    getter get_DeviceId : Proc(ISpeechMMSysAudio*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_DeviceId : Proc(ISpeechMMSysAudio*, Int32, Win32cr::Foundation::HRESULT)
    getter get_LineId : Proc(ISpeechMMSysAudio*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_LineId : Proc(ISpeechMMSysAudio*, Int32, Win32cr::Foundation::HRESULT)
    getter get_MMHandle : Proc(ISpeechMMSysAudio*, Int32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Format, @putref_Format, @read, @write, @seek, @get_Status, @get_BufferInfo, @get_DefaultFormat, @get_Volume, @put_Volume, @get_BufferNotifySize, @put_BufferNotifySize, @get_EventHandle, @set_state, @get_DeviceId, @put_DeviceId, @get_LineId, @put_LineId, @get_MMHandle)
    end
  end

  @[Extern]
  struct ISpeechMMSysAudio
    GUID = LibC::GUID.new(0x3c76af6d_u32, 0x1fd7_u16, 0x4831_u16, StaticArray[0x81_u8, 0xd1_u8, 0x3b_u8, 0x71_u8, 0xd5_u8, 0xa1_u8, 0x3c_u8, 0x44_u8])
    getter lpVtbl : ISpeechMMSysAudioVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechMMSysAudio*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechMMSysAudio*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechMMSysAudio*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechMMSysAudio*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechMMSysAudio*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechMMSysAudio*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechMMSysAudio*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Format(this : ISpeechMMSysAudio*, audio_format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Format.call(this, audio_format)
    end
    def putref_Format(this : ISpeechMMSysAudio*, audio_format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Format.call(this, audio_format)
    end
    def read(this : ISpeechMMSysAudio*, buffer : Win32cr::System::Variant::VARIANT*, number_of_bytes : Int32, bytes_read : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, buffer, number_of_bytes, bytes_read)
    end
    def write(this : ISpeechMMSysAudio*, buffer : Win32cr::System::Variant::VARIANT, bytes_written : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, buffer, bytes_written)
    end
    def seek(this : ISpeechMMSysAudio*, position : Win32cr::System::Variant::VARIANT, origin : Win32cr::Media::Speech::SpeechStreamSeekPositionType, new_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, position, origin, new_position)
    end
    def get_Status(this : ISpeechMMSysAudio*, status : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Status.call(this, status)
    end
    def get_BufferInfo(this : ISpeechMMSysAudio*, buffer_info : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BufferInfo.call(this, buffer_info)
    end
    def get_DefaultFormat(this : ISpeechMMSysAudio*, stream_format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DefaultFormat.call(this, stream_format)
    end
    def get_Volume(this : ISpeechMMSysAudio*, volume : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Volume.call(this, volume)
    end
    def put_Volume(this : ISpeechMMSysAudio*, volume : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Volume.call(this, volume)
    end
    def get_BufferNotifySize(this : ISpeechMMSysAudio*, buffer_notify_size : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BufferNotifySize.call(this, buffer_notify_size)
    end
    def put_BufferNotifySize(this : ISpeechMMSysAudio*, buffer_notify_size : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_BufferNotifySize.call(this, buffer_notify_size)
    end
    def get_EventHandle(this : ISpeechMMSysAudio*, event_handle : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventHandle.call(this, event_handle)
    end
    def set_state(this : ISpeechMMSysAudio*, state : Win32cr::Media::Speech::SpeechAudioState) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_state.call(this, state)
    end
    def get_DeviceId(this : ISpeechMMSysAudio*, device_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DeviceId.call(this, device_id)
    end
    def put_DeviceId(this : ISpeechMMSysAudio*, device_id : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_DeviceId.call(this, device_id)
    end
    def get_LineId(this : ISpeechMMSysAudio*, line_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LineId.call(this, line_id)
    end
    def put_LineId(this : ISpeechMMSysAudio*, line_id : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_LineId.call(this, line_id)
    end
    def get_MMHandle(this : ISpeechMMSysAudio*, handle : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_MMHandle.call(this, handle)
    end

  end

  @[Extern]
  struct ISpeechVoiceVtable
    getter query_interface : Proc(ISpeechVoice*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechVoice*, UInt32)
    getter release : Proc(ISpeechVoice*, UInt32)
    getter get_type_info_count : Proc(ISpeechVoice*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechVoice*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechVoice*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechVoice*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Status : Proc(ISpeechVoice*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Voice : Proc(ISpeechVoice*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_Voice : Proc(ISpeechVoice*, Void*, Win32cr::Foundation::HRESULT)
    getter get_AudioOutput : Proc(ISpeechVoice*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_AudioOutput : Proc(ISpeechVoice*, Void*, Win32cr::Foundation::HRESULT)
    getter get_AudioOutputStream : Proc(ISpeechVoice*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_AudioOutputStream : Proc(ISpeechVoice*, Void*, Win32cr::Foundation::HRESULT)
    getter get_Rate : Proc(ISpeechVoice*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_Rate : Proc(ISpeechVoice*, Int32, Win32cr::Foundation::HRESULT)
    getter get_Volume : Proc(ISpeechVoice*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_Volume : Proc(ISpeechVoice*, Int32, Win32cr::Foundation::HRESULT)
    getter put_AllowAudioOutputFormatChangesOnNextSet : Proc(ISpeechVoice*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter get_AllowAudioOutputFormatChangesOnNextSet : Proc(ISpeechVoice*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter get_EventInterests : Proc(ISpeechVoice*, Win32cr::Media::Speech::SpeechVoiceEvents*, Win32cr::Foundation::HRESULT)
    getter put_EventInterests : Proc(ISpeechVoice*, Win32cr::Media::Speech::SpeechVoiceEvents, Win32cr::Foundation::HRESULT)
    getter put_Priority : Proc(ISpeechVoice*, Win32cr::Media::Speech::SpeechVoicePriority, Win32cr::Foundation::HRESULT)
    getter get_Priority : Proc(ISpeechVoice*, Win32cr::Media::Speech::SpeechVoicePriority*, Win32cr::Foundation::HRESULT)
    getter put_AlertBoundary : Proc(ISpeechVoice*, Win32cr::Media::Speech::SpeechVoiceEvents, Win32cr::Foundation::HRESULT)
    getter get_AlertBoundary : Proc(ISpeechVoice*, Win32cr::Media::Speech::SpeechVoiceEvents*, Win32cr::Foundation::HRESULT)
    getter put_SynchronousSpeakTimeout : Proc(ISpeechVoice*, Int32, Win32cr::Foundation::HRESULT)
    getter get_SynchronousSpeakTimeout : Proc(ISpeechVoice*, Int32*, Win32cr::Foundation::HRESULT)
    getter speak : Proc(ISpeechVoice*, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechVoiceSpeakFlags, Int32*, Win32cr::Foundation::HRESULT)
    getter speak_stream : Proc(ISpeechVoice*, Void*, Win32cr::Media::Speech::SpeechVoiceSpeakFlags, Int32*, Win32cr::Foundation::HRESULT)
    getter pause : Proc(ISpeechVoice*, Win32cr::Foundation::HRESULT)
    getter resume : Proc(ISpeechVoice*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(ISpeechVoice*, Win32cr::Foundation::BSTR, Int32, Int32*, Win32cr::Foundation::HRESULT)
    getter get_voices : Proc(ISpeechVoice*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter get_audio_outputs : Proc(ISpeechVoice*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter wait_until_done : Proc(ISpeechVoice*, Int32, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter speak_complete_event : Proc(ISpeechVoice*, Int32*, Win32cr::Foundation::HRESULT)
    getter is_ui_supported : Proc(ISpeechVoice*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter display_ui : Proc(ISpeechVoice*, Int32, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Status, @get_Voice, @putref_Voice, @get_AudioOutput, @putref_AudioOutput, @get_AudioOutputStream, @putref_AudioOutputStream, @get_Rate, @put_Rate, @get_Volume, @put_Volume, @put_AllowAudioOutputFormatChangesOnNextSet, @get_AllowAudioOutputFormatChangesOnNextSet, @get_EventInterests, @put_EventInterests, @put_Priority, @get_Priority, @put_AlertBoundary, @get_AlertBoundary, @put_SynchronousSpeakTimeout, @get_SynchronousSpeakTimeout, @speak, @speak_stream, @pause, @resume, @skip, @get_voices, @get_audio_outputs, @wait_until_done, @speak_complete_event, @is_ui_supported, @display_ui)
    end
  end

  @[Extern]
  struct ISpeechVoice
    GUID = LibC::GUID.new(0x269316d8_u32, 0x57bd_u16, 0x11d2_u16, StaticArray[0x9e_u8, 0xee_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x79_u8, 0x73_u8, 0x96_u8])
    getter lpVtbl : ISpeechVoiceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechVoice*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechVoice*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechVoice*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechVoice*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechVoice*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechVoice*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechVoice*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Status(this : ISpeechVoice*, status : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Status.call(this, status)
    end
    def get_Voice(this : ISpeechVoice*, voice : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Voice.call(this, voice)
    end
    def putref_Voice(this : ISpeechVoice*, voice : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Voice.call(this, voice)
    end
    def get_AudioOutput(this : ISpeechVoice*, audio_output : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioOutput.call(this, audio_output)
    end
    def putref_AudioOutput(this : ISpeechVoice*, audio_output : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_AudioOutput.call(this, audio_output)
    end
    def get_AudioOutputStream(this : ISpeechVoice*, audio_output_stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioOutputStream.call(this, audio_output_stream)
    end
    def putref_AudioOutputStream(this : ISpeechVoice*, audio_output_stream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_AudioOutputStream.call(this, audio_output_stream)
    end
    def get_Rate(this : ISpeechVoice*, rate : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Rate.call(this, rate)
    end
    def put_Rate(this : ISpeechVoice*, rate : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Rate.call(this, rate)
    end
    def get_Volume(this : ISpeechVoice*, volume : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Volume.call(this, volume)
    end
    def put_Volume(this : ISpeechVoice*, volume : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Volume.call(this, volume)
    end
    def put_AllowAudioOutputFormatChangesOnNextSet(this : ISpeechVoice*, allow : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AllowAudioOutputFormatChangesOnNextSet.call(this, allow)
    end
    def get_AllowAudioOutputFormatChangesOnNextSet(this : ISpeechVoice*, allow : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AllowAudioOutputFormatChangesOnNextSet.call(this, allow)
    end
    def get_EventInterests(this : ISpeechVoice*, event_interest_flags : Win32cr::Media::Speech::SpeechVoiceEvents*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventInterests.call(this, event_interest_flags)
    end
    def put_EventInterests(this : ISpeechVoice*, event_interest_flags : Win32cr::Media::Speech::SpeechVoiceEvents) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventInterests.call(this, event_interest_flags)
    end
    def put_Priority(this : ISpeechVoice*, priority : Win32cr::Media::Speech::SpeechVoicePriority) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Priority.call(this, priority)
    end
    def get_Priority(this : ISpeechVoice*, priority : Win32cr::Media::Speech::SpeechVoicePriority*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Priority.call(this, priority)
    end
    def put_AlertBoundary(this : ISpeechVoice*, boundary : Win32cr::Media::Speech::SpeechVoiceEvents) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AlertBoundary.call(this, boundary)
    end
    def get_AlertBoundary(this : ISpeechVoice*, boundary : Win32cr::Media::Speech::SpeechVoiceEvents*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AlertBoundary.call(this, boundary)
    end
    def put_SynchronousSpeakTimeout(this : ISpeechVoice*, msTimeout : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_SynchronousSpeakTimeout.call(this, msTimeout)
    end
    def get_SynchronousSpeakTimeout(this : ISpeechVoice*, msTimeout : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SynchronousSpeakTimeout.call(this, msTimeout)
    end
    def speak(this : ISpeechVoice*, text : Win32cr::Foundation::BSTR, flags : Win32cr::Media::Speech::SpeechVoiceSpeakFlags, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak.call(this, text, flags, stream_number)
    end
    def speak_stream(this : ISpeechVoice*, stream : Void*, flags : Win32cr::Media::Speech::SpeechVoiceSpeakFlags, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_stream.call(this, stream, flags, stream_number)
    end
    def pause(this : ISpeechVoice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pause.call(this)
    end
    def resume(this : ISpeechVoice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume.call(this)
    end
    def skip(this : ISpeechVoice*, type__ : Win32cr::Foundation::BSTR, num_items : Int32, num_skipped : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, type__, num_items, num_skipped)
    end
    def get_voices(this : ISpeechVoice*, required_attributes : Win32cr::Foundation::BSTR, optional_attributes : Win32cr::Foundation::BSTR, object_tokens : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_voices.call(this, required_attributes, optional_attributes, object_tokens)
    end
    def get_audio_outputs(this : ISpeechVoice*, required_attributes : Win32cr::Foundation::BSTR, optional_attributes : Win32cr::Foundation::BSTR, object_tokens : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_audio_outputs.call(this, required_attributes, optional_attributes, object_tokens)
    end
    def wait_until_done(this : ISpeechVoice*, msTimeout : Int32, done : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_until_done.call(this, msTimeout, done)
    end
    def speak_complete_event(this : ISpeechVoice*, handle : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_complete_event.call(this, handle)
    end
    def is_ui_supported(this : ISpeechVoice*, type_of_ui : Win32cr::Foundation::BSTR, extra_data : Win32cr::System::Variant::VARIANT*, supported : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_supported.call(this, type_of_ui, extra_data, supported)
    end
    def display_ui(this : ISpeechVoice*, hWndParent : Int32, title : Win32cr::Foundation::BSTR, type_of_ui : Win32cr::Foundation::BSTR, extra_data : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_ui.call(this, hWndParent, title, type_of_ui, extra_data)
    end

  end

  @[Extern]
  struct ISpeechVoiceStatusVtable
    getter query_interface : Proc(ISpeechVoiceStatus*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechVoiceStatus*, UInt32)
    getter release : Proc(ISpeechVoiceStatus*, UInt32)
    getter get_type_info_count : Proc(ISpeechVoiceStatus*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechVoiceStatus*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechVoiceStatus*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechVoiceStatus*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_CurrentStreamNumber : Proc(ISpeechVoiceStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_LastStreamNumberQueued : Proc(ISpeechVoiceStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_LastHResult : Proc(ISpeechVoiceStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_RunningState : Proc(ISpeechVoiceStatus*, Win32cr::Media::Speech::SpeechRunState*, Win32cr::Foundation::HRESULT)
    getter get_InputWordPosition : Proc(ISpeechVoiceStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_InputWordLength : Proc(ISpeechVoiceStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_InputSentencePosition : Proc(ISpeechVoiceStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_InputSentenceLength : Proc(ISpeechVoiceStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_LastBookmark : Proc(ISpeechVoiceStatus*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_LastBookmarkId : Proc(ISpeechVoiceStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_PhonemeId : Proc(ISpeechVoiceStatus*, Int16*, Win32cr::Foundation::HRESULT)
    getter get_VisemeId : Proc(ISpeechVoiceStatus*, Int16*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_CurrentStreamNumber, @get_LastStreamNumberQueued, @get_LastHResult, @get_RunningState, @get_InputWordPosition, @get_InputWordLength, @get_InputSentencePosition, @get_InputSentenceLength, @get_LastBookmark, @get_LastBookmarkId, @get_PhonemeId, @get_VisemeId)
    end
  end

  @[Extern]
  struct ISpeechVoiceStatus
    GUID = LibC::GUID.new(0x8be47b07_u32, 0x57f6_u16, 0x11d2_u16, StaticArray[0x9e_u8, 0xee_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x79_u8, 0x73_u8, 0x96_u8])
    getter lpVtbl : ISpeechVoiceStatusVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechVoiceStatus*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechVoiceStatus*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechVoiceStatus*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechVoiceStatus*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechVoiceStatus*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechVoiceStatus*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechVoiceStatus*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_CurrentStreamNumber(this : ISpeechVoiceStatus*, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CurrentStreamNumber.call(this, stream_number)
    end
    def get_LastStreamNumberQueued(this : ISpeechVoiceStatus*, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LastStreamNumberQueued.call(this, stream_number)
    end
    def get_LastHResult(this : ISpeechVoiceStatus*, h_result : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LastHResult.call(this, h_result)
    end
    def get_RunningState(this : ISpeechVoiceStatus*, state : Win32cr::Media::Speech::SpeechRunState*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RunningState.call(this, state)
    end
    def get_InputWordPosition(this : ISpeechVoiceStatus*, position : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_InputWordPosition.call(this, position)
    end
    def get_InputWordLength(this : ISpeechVoiceStatus*, length : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_InputWordLength.call(this, length)
    end
    def get_InputSentencePosition(this : ISpeechVoiceStatus*, position : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_InputSentencePosition.call(this, position)
    end
    def get_InputSentenceLength(this : ISpeechVoiceStatus*, length : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_InputSentenceLength.call(this, length)
    end
    def get_LastBookmark(this : ISpeechVoiceStatus*, bookmark : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LastBookmark.call(this, bookmark)
    end
    def get_LastBookmarkId(this : ISpeechVoiceStatus*, bookmark_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LastBookmarkId.call(this, bookmark_id)
    end
    def get_PhonemeId(this : ISpeechVoiceStatus*, phone_id : Int16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PhonemeId.call(this, phone_id)
    end
    def get_VisemeId(this : ISpeechVoiceStatus*, viseme_id : Int16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_VisemeId.call(this, viseme_id)
    end

  end

  @[Extern]
  struct ISpeechVoiceEvents_Vtable
    getter query_interface : Proc(ISpeechVoiceEvents_*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechVoiceEvents_*, UInt32)
    getter release : Proc(ISpeechVoiceEvents_*, UInt32)
    getter get_type_info_count : Proc(ISpeechVoiceEvents_*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechVoiceEvents_*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechVoiceEvents_*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechVoiceEvents_*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke)
    end
  end

  @[Extern]
  struct ISpeechVoiceEvents_
    GUID = LibC::GUID.new(0xa372acd1_u32, 0x3bef_u16, 0x4bbd_u16, StaticArray[0x8f_u8, 0xfb_u8, 0xcb_u8, 0x3e_u8, 0x2b_u8, 0x41_u8, 0x6a_u8, 0xf8_u8])
    getter lpVtbl : ISpeechVoiceEvents_Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechVoiceEvents_*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechVoiceEvents_*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechVoiceEvents_*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechVoiceEvents_*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechVoiceEvents_*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechVoiceEvents_*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechVoiceEvents_*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end

  end

  @[Extern]
  struct ISpeechRecognizerVtable
    getter query_interface : Proc(ISpeechRecognizer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecognizer*, UInt32)
    getter release : Proc(ISpeechRecognizer*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecognizer*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecognizer*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecognizer*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecognizer*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter putref_Recognizer : Proc(ISpeechRecognizer*, Void*, Win32cr::Foundation::HRESULT)
    getter get_Recognizer : Proc(ISpeechRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter put_AllowAudioInputFormatChangesOnNextSet : Proc(ISpeechRecognizer*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter get_AllowAudioInputFormatChangesOnNextSet : Proc(ISpeechRecognizer*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter putref_AudioInput : Proc(ISpeechRecognizer*, Void*, Win32cr::Foundation::HRESULT)
    getter get_AudioInput : Proc(ISpeechRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_AudioInputStream : Proc(ISpeechRecognizer*, Void*, Win32cr::Foundation::HRESULT)
    getter get_AudioInputStream : Proc(ISpeechRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter get_IsShared : Proc(ISpeechRecognizer*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter put_State : Proc(ISpeechRecognizer*, Win32cr::Media::Speech::SpeechRecognizerState, Win32cr::Foundation::HRESULT)
    getter get_State : Proc(ISpeechRecognizer*, Win32cr::Media::Speech::SpeechRecognizerState*, Win32cr::Foundation::HRESULT)
    getter get_Status : Proc(ISpeechRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_Profile : Proc(ISpeechRecognizer*, Void*, Win32cr::Foundation::HRESULT)
    getter get_Profile : Proc(ISpeechRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter emulate_recognition : Proc(ISpeechRecognizer*, Win32cr::System::Variant::VARIANT, Win32cr::System::Variant::VARIANT*, Int32, Win32cr::Foundation::HRESULT)
    getter create_reco_context : Proc(ISpeechRecognizer*, Void**, Win32cr::Foundation::HRESULT)
    getter get_format : Proc(ISpeechRecognizer*, Win32cr::Media::Speech::SpeechFormatType, Void**, Win32cr::Foundation::HRESULT)
    getter set_property_number : Proc(ISpeechRecognizer*, Win32cr::Foundation::BSTR, Int32, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter get_property_number : Proc(ISpeechRecognizer*, Win32cr::Foundation::BSTR, Int32*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter set_property_string : Proc(ISpeechRecognizer*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter get_property_string : Proc(ISpeechRecognizer*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter is_ui_supported : Proc(ISpeechRecognizer*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter display_ui : Proc(ISpeechRecognizer*, Int32, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_recognizers : Proc(ISpeechRecognizer*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter get_audio_inputs : Proc(ISpeechRecognizer*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter get_profiles : Proc(ISpeechRecognizer*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @putref_Recognizer, @get_Recognizer, @put_AllowAudioInputFormatChangesOnNextSet, @get_AllowAudioInputFormatChangesOnNextSet, @putref_AudioInput, @get_AudioInput, @putref_AudioInputStream, @get_AudioInputStream, @get_IsShared, @put_State, @get_State, @get_Status, @putref_Profile, @get_Profile, @emulate_recognition, @create_reco_context, @get_format, @set_property_number, @get_property_number, @set_property_string, @get_property_string, @is_ui_supported, @display_ui, @get_recognizers, @get_audio_inputs, @get_profiles)
    end
  end

  @[Extern]
  struct ISpeechRecognizer
    GUID = LibC::GUID.new(0x2d5f1c0c_u32, 0xbd75_u16, 0x4b08_u16, StaticArray[0x94_u8, 0x78_u8, 0x3b_u8, 0x11_u8, 0xfe_u8, 0xa2_u8, 0x58_u8, 0x6c_u8])
    getter lpVtbl : ISpeechRecognizerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecognizer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecognizer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecognizer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecognizer*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecognizer*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecognizer*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecognizer*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def putref_Recognizer(this : ISpeechRecognizer*, recognizer : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Recognizer.call(this, recognizer)
    end
    def get_Recognizer(this : ISpeechRecognizer*, recognizer : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Recognizer.call(this, recognizer)
    end
    def put_AllowAudioInputFormatChangesOnNextSet(this : ISpeechRecognizer*, allow : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AllowAudioInputFormatChangesOnNextSet.call(this, allow)
    end
    def get_AllowAudioInputFormatChangesOnNextSet(this : ISpeechRecognizer*, allow : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AllowAudioInputFormatChangesOnNextSet.call(this, allow)
    end
    def putref_AudioInput(this : ISpeechRecognizer*, audio_input : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_AudioInput.call(this, audio_input)
    end
    def get_AudioInput(this : ISpeechRecognizer*, audio_input : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioInput.call(this, audio_input)
    end
    def putref_AudioInputStream(this : ISpeechRecognizer*, audio_input_stream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_AudioInputStream.call(this, audio_input_stream)
    end
    def get_AudioInputStream(this : ISpeechRecognizer*, audio_input_stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioInputStream.call(this, audio_input_stream)
    end
    def get_IsShared(this : ISpeechRecognizer*, shared : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_IsShared.call(this, shared)
    end
    def put_State(this : ISpeechRecognizer*, state : Win32cr::Media::Speech::SpeechRecognizerState) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_State.call(this, state)
    end
    def get_State(this : ISpeechRecognizer*, state : Win32cr::Media::Speech::SpeechRecognizerState*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_State.call(this, state)
    end
    def get_Status(this : ISpeechRecognizer*, status : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Status.call(this, status)
    end
    def putref_Profile(this : ISpeechRecognizer*, profile : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Profile.call(this, profile)
    end
    def get_Profile(this : ISpeechRecognizer*, profile : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Profile.call(this, profile)
    end
    def emulate_recognition(this : ISpeechRecognizer*, text_elements : Win32cr::System::Variant::VARIANT, element_display_attributes : Win32cr::System::Variant::VARIANT*, language_id : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.emulate_recognition.call(this, text_elements, element_display_attributes, language_id)
    end
    def create_reco_context(this : ISpeechRecognizer*, new_context : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_reco_context.call(this, new_context)
    end
    def get_format(this : ISpeechRecognizer*, type__ : Win32cr::Media::Speech::SpeechFormatType, format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_format.call(this, type__, format)
    end
    def set_property_number(this : ISpeechRecognizer*, name : Win32cr::Foundation::BSTR, value : Int32, supported : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_number.call(this, name, value, supported)
    end
    def get_property_number(this : ISpeechRecognizer*, name : Win32cr::Foundation::BSTR, value : Int32*, supported : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_number.call(this, name, value, supported)
    end
    def set_property_string(this : ISpeechRecognizer*, name : Win32cr::Foundation::BSTR, value : Win32cr::Foundation::BSTR, supported : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_string.call(this, name, value, supported)
    end
    def get_property_string(this : ISpeechRecognizer*, name : Win32cr::Foundation::BSTR, value : Win32cr::Foundation::BSTR*, supported : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_string.call(this, name, value, supported)
    end
    def is_ui_supported(this : ISpeechRecognizer*, type_of_ui : Win32cr::Foundation::BSTR, extra_data : Win32cr::System::Variant::VARIANT*, supported : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_supported.call(this, type_of_ui, extra_data, supported)
    end
    def display_ui(this : ISpeechRecognizer*, hWndParent : Int32, title : Win32cr::Foundation::BSTR, type_of_ui : Win32cr::Foundation::BSTR, extra_data : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_ui.call(this, hWndParent, title, type_of_ui, extra_data)
    end
    def get_recognizers(this : ISpeechRecognizer*, required_attributes : Win32cr::Foundation::BSTR, optional_attributes : Win32cr::Foundation::BSTR, object_tokens : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_recognizers.call(this, required_attributes, optional_attributes, object_tokens)
    end
    def get_audio_inputs(this : ISpeechRecognizer*, required_attributes : Win32cr::Foundation::BSTR, optional_attributes : Win32cr::Foundation::BSTR, object_tokens : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_audio_inputs.call(this, required_attributes, optional_attributes, object_tokens)
    end
    def get_profiles(this : ISpeechRecognizer*, required_attributes : Win32cr::Foundation::BSTR, optional_attributes : Win32cr::Foundation::BSTR, object_tokens : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_profiles.call(this, required_attributes, optional_attributes, object_tokens)
    end

  end

  @[Extern]
  struct ISpeechRecognizerStatusVtable
    getter query_interface : Proc(ISpeechRecognizerStatus*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecognizerStatus*, UInt32)
    getter release : Proc(ISpeechRecognizerStatus*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecognizerStatus*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecognizerStatus*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecognizerStatus*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecognizerStatus*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_AudioStatus : Proc(ISpeechRecognizerStatus*, Void**, Win32cr::Foundation::HRESULT)
    getter get_CurrentStreamPosition : Proc(ISpeechRecognizerStatus*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_CurrentStreamNumber : Proc(ISpeechRecognizerStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_NumberOfActiveRules : Proc(ISpeechRecognizerStatus*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_ClsidEngine : Proc(ISpeechRecognizerStatus*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_SupportedLanguages : Proc(ISpeechRecognizerStatus*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_AudioStatus, @get_CurrentStreamPosition, @get_CurrentStreamNumber, @get_NumberOfActiveRules, @get_ClsidEngine, @get_SupportedLanguages)
    end
  end

  @[Extern]
  struct ISpeechRecognizerStatus
    GUID = LibC::GUID.new(0xbff9e781_u32, 0x53ec_u16, 0x484e_u16, StaticArray[0xbb_u8, 0x8a_u8, 0xe_u8, 0x1b_u8, 0x55_u8, 0x51_u8, 0xe3_u8, 0x5c_u8])
    getter lpVtbl : ISpeechRecognizerStatusVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecognizerStatus*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecognizerStatus*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecognizerStatus*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecognizerStatus*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecognizerStatus*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecognizerStatus*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecognizerStatus*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_AudioStatus(this : ISpeechRecognizerStatus*, audio_status : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioStatus.call(this, audio_status)
    end
    def get_CurrentStreamPosition(this : ISpeechRecognizerStatus*, pCurrentStreamPos : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CurrentStreamPosition.call(this, pCurrentStreamPos)
    end
    def get_CurrentStreamNumber(this : ISpeechRecognizerStatus*, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CurrentStreamNumber.call(this, stream_number)
    end
    def get_NumberOfActiveRules(this : ISpeechRecognizerStatus*, number_of_active_rules : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NumberOfActiveRules.call(this, number_of_active_rules)
    end
    def get_ClsidEngine(this : ISpeechRecognizerStatus*, clsid_engine : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ClsidEngine.call(this, clsid_engine)
    end
    def get_SupportedLanguages(this : ISpeechRecognizerStatus*, supported_languages : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SupportedLanguages.call(this, supported_languages)
    end

  end

  @[Extern]
  struct ISpeechRecoContextVtable
    getter query_interface : Proc(ISpeechRecoContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecoContext*, UInt32)
    getter release : Proc(ISpeechRecoContext*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecoContext*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecoContext*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecoContext*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecoContext*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Recognizer : Proc(ISpeechRecoContext*, Void**, Win32cr::Foundation::HRESULT)
    getter get_AudioInputInterferenceStatus : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechInterference*, Win32cr::Foundation::HRESULT)
    getter get_RequestedUIType : Proc(ISpeechRecoContext*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter putref_Voice : Proc(ISpeechRecoContext*, Void*, Win32cr::Foundation::HRESULT)
    getter get_Voice : Proc(ISpeechRecoContext*, Void**, Win32cr::Foundation::HRESULT)
    getter put_AllowVoiceFormatMatchingOnNextSet : Proc(ISpeechRecoContext*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter get_AllowVoiceFormatMatchingOnNextSet : Proc(ISpeechRecoContext*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter put_VoicePurgeEvent : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechRecoEvents, Win32cr::Foundation::HRESULT)
    getter get_VoicePurgeEvent : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechRecoEvents*, Win32cr::Foundation::HRESULT)
    getter put_EventInterests : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechRecoEvents, Win32cr::Foundation::HRESULT)
    getter get_EventInterests : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechRecoEvents*, Win32cr::Foundation::HRESULT)
    getter put_CmdMaxAlternates : Proc(ISpeechRecoContext*, Int32, Win32cr::Foundation::HRESULT)
    getter get_CmdMaxAlternates : Proc(ISpeechRecoContext*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_State : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechRecoContextState, Win32cr::Foundation::HRESULT)
    getter get_State : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechRecoContextState*, Win32cr::Foundation::HRESULT)
    getter put_RetainedAudio : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechRetainedAudioOptions, Win32cr::Foundation::HRESULT)
    getter get_RetainedAudio : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechRetainedAudioOptions*, Win32cr::Foundation::HRESULT)
    getter putref_RetainedAudioFormat : Proc(ISpeechRecoContext*, Void*, Win32cr::Foundation::HRESULT)
    getter get_RetainedAudioFormat : Proc(ISpeechRecoContext*, Void**, Win32cr::Foundation::HRESULT)
    getter pause : Proc(ISpeechRecoContext*, Win32cr::Foundation::HRESULT)
    getter resume : Proc(ISpeechRecoContext*, Win32cr::Foundation::HRESULT)
    getter create_grammar : Proc(ISpeechRecoContext*, Win32cr::System::Variant::VARIANT, Void**, Win32cr::Foundation::HRESULT)
    getter create_result_from_memory : Proc(ISpeechRecoContext*, Win32cr::System::Variant::VARIANT*, Void**, Win32cr::Foundation::HRESULT)
    getter bookmark : Proc(ISpeechRecoContext*, Win32cr::Media::Speech::SpeechBookmarkOptions, Win32cr::System::Variant::VARIANT, Win32cr::System::Variant::VARIANT, Win32cr::Foundation::HRESULT)
    getter set_adaptation_data : Proc(ISpeechRecoContext*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Recognizer, @get_AudioInputInterferenceStatus, @get_RequestedUIType, @putref_Voice, @get_Voice, @put_AllowVoiceFormatMatchingOnNextSet, @get_AllowVoiceFormatMatchingOnNextSet, @put_VoicePurgeEvent, @get_VoicePurgeEvent, @put_EventInterests, @get_EventInterests, @put_CmdMaxAlternates, @get_CmdMaxAlternates, @put_State, @get_State, @put_RetainedAudio, @get_RetainedAudio, @putref_RetainedAudioFormat, @get_RetainedAudioFormat, @pause, @resume, @create_grammar, @create_result_from_memory, @bookmark, @set_adaptation_data)
    end
  end

  @[Extern]
  struct ISpeechRecoContext
    GUID = LibC::GUID.new(0x580aa49d_u32, 0x7e1e_u16, 0x4809_u16, StaticArray[0xb8_u8, 0xe2_u8, 0x57_u8, 0xda_u8, 0x80_u8, 0x61_u8, 0x4_u8, 0xb8_u8])
    getter lpVtbl : ISpeechRecoContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecoContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecoContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecoContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecoContext*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecoContext*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecoContext*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecoContext*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Recognizer(this : ISpeechRecoContext*, recognizer : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Recognizer.call(this, recognizer)
    end
    def get_AudioInputInterferenceStatus(this : ISpeechRecoContext*, interference : Win32cr::Media::Speech::SpeechInterference*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioInputInterferenceStatus.call(this, interference)
    end
    def get_RequestedUIType(this : ISpeechRecoContext*, ui_type : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RequestedUIType.call(this, ui_type)
    end
    def putref_Voice(this : ISpeechRecoContext*, voice : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_Voice.call(this, voice)
    end
    def get_Voice(this : ISpeechRecoContext*, voice : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Voice.call(this, voice)
    end
    def put_AllowVoiceFormatMatchingOnNextSet(this : ISpeechRecoContext*, allow : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AllowVoiceFormatMatchingOnNextSet.call(this, allow)
    end
    def get_AllowVoiceFormatMatchingOnNextSet(this : ISpeechRecoContext*, pAllow : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AllowVoiceFormatMatchingOnNextSet.call(this, pAllow)
    end
    def put_VoicePurgeEvent(this : ISpeechRecoContext*, event_interest : Win32cr::Media::Speech::SpeechRecoEvents) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_VoicePurgeEvent.call(this, event_interest)
    end
    def get_VoicePurgeEvent(this : ISpeechRecoContext*, event_interest : Win32cr::Media::Speech::SpeechRecoEvents*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_VoicePurgeEvent.call(this, event_interest)
    end
    def put_EventInterests(this : ISpeechRecoContext*, event_interest : Win32cr::Media::Speech::SpeechRecoEvents) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventInterests.call(this, event_interest)
    end
    def get_EventInterests(this : ISpeechRecoContext*, event_interest : Win32cr::Media::Speech::SpeechRecoEvents*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventInterests.call(this, event_interest)
    end
    def put_CmdMaxAlternates(this : ISpeechRecoContext*, max_alternates : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_CmdMaxAlternates.call(this, max_alternates)
    end
    def get_CmdMaxAlternates(this : ISpeechRecoContext*, max_alternates : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CmdMaxAlternates.call(this, max_alternates)
    end
    def put_State(this : ISpeechRecoContext*, state : Win32cr::Media::Speech::SpeechRecoContextState) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_State.call(this, state)
    end
    def get_State(this : ISpeechRecoContext*, state : Win32cr::Media::Speech::SpeechRecoContextState*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_State.call(this, state)
    end
    def put_RetainedAudio(this : ISpeechRecoContext*, option : Win32cr::Media::Speech::SpeechRetainedAudioOptions) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_RetainedAudio.call(this, option)
    end
    def get_RetainedAudio(this : ISpeechRecoContext*, option : Win32cr::Media::Speech::SpeechRetainedAudioOptions*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RetainedAudio.call(this, option)
    end
    def putref_RetainedAudioFormat(this : ISpeechRecoContext*, format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_RetainedAudioFormat.call(this, format)
    end
    def get_RetainedAudioFormat(this : ISpeechRecoContext*, format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RetainedAudioFormat.call(this, format)
    end
    def pause(this : ISpeechRecoContext*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pause.call(this)
    end
    def resume(this : ISpeechRecoContext*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume.call(this)
    end
    def create_grammar(this : ISpeechRecoContext*, grammar_id : Win32cr::System::Variant::VARIANT, grammar : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_grammar.call(this, grammar_id, grammar)
    end
    def create_result_from_memory(this : ISpeechRecoContext*, result_block : Win32cr::System::Variant::VARIANT*, result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_result_from_memory.call(this, result_block, result)
    end
    def bookmark(this : ISpeechRecoContext*, options : Win32cr::Media::Speech::SpeechBookmarkOptions, stream_pos : Win32cr::System::Variant::VARIANT, bookmark_id : Win32cr::System::Variant::VARIANT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.bookmark.call(this, options, stream_pos, bookmark_id)
    end
    def set_adaptation_data(this : ISpeechRecoContext*, adaptation_string : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_adaptation_data.call(this, adaptation_string)
    end

  end

  @[Extern]
  struct ISpeechRecoGrammarVtable
    getter query_interface : Proc(ISpeechRecoGrammar*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecoGrammar*, UInt32)
    getter release : Proc(ISpeechRecoGrammar*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecoGrammar*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecoGrammar*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecoGrammar*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecoGrammar*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Id : Proc(ISpeechRecoGrammar*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_RecoContext : Proc(ISpeechRecoGrammar*, Void**, Win32cr::Foundation::HRESULT)
    getter put_State : Proc(ISpeechRecoGrammar*, Win32cr::Media::Speech::SpeechGrammarState, Win32cr::Foundation::HRESULT)
    getter get_State : Proc(ISpeechRecoGrammar*, Win32cr::Media::Speech::SpeechGrammarState*, Win32cr::Foundation::HRESULT)
    getter get_Rules : Proc(ISpeechRecoGrammar*, Void**, Win32cr::Foundation::HRESULT)
    getter reset : Proc(ISpeechRecoGrammar*, Int32, Win32cr::Foundation::HRESULT)
    getter cmd_load_from_file : Proc(ISpeechRecoGrammar*, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechLoadOption, Win32cr::Foundation::HRESULT)
    getter cmd_load_from_object : Proc(ISpeechRecoGrammar*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechLoadOption, Win32cr::Foundation::HRESULT)
    getter cmd_load_from_resource : Proc(ISpeechRecoGrammar*, Int32, Win32cr::System::Variant::VARIANT, Win32cr::System::Variant::VARIANT, Int32, Win32cr::Media::Speech::SpeechLoadOption, Win32cr::Foundation::HRESULT)
    getter cmd_load_from_memory : Proc(ISpeechRecoGrammar*, Win32cr::System::Variant::VARIANT, Win32cr::Media::Speech::SpeechLoadOption, Win32cr::Foundation::HRESULT)
    getter cmd_load_from_proprietary_grammar : Proc(ISpeechRecoGrammar*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT, Win32cr::Media::Speech::SpeechLoadOption, Win32cr::Foundation::HRESULT)
    getter cmd_set_rule_state : Proc(ISpeechRecoGrammar*, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechRuleState, Win32cr::Foundation::HRESULT)
    getter cmd_set_rule_id_state : Proc(ISpeechRecoGrammar*, Int32, Win32cr::Media::Speech::SpeechRuleState, Win32cr::Foundation::HRESULT)
    getter dictation_load : Proc(ISpeechRecoGrammar*, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechLoadOption, Win32cr::Foundation::HRESULT)
    getter dictation_unload : Proc(ISpeechRecoGrammar*, Win32cr::Foundation::HRESULT)
    getter dictation_set_state : Proc(ISpeechRecoGrammar*, Win32cr::Media::Speech::SpeechRuleState, Win32cr::Foundation::HRESULT)
    getter set_word_sequence_data : Proc(ISpeechRecoGrammar*, Win32cr::Foundation::BSTR, Int32, Void*, Win32cr::Foundation::HRESULT)
    getter set_text_selection : Proc(ISpeechRecoGrammar*, Void*, Win32cr::Foundation::HRESULT)
    getter is_pronounceable : Proc(ISpeechRecoGrammar*, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechWordPronounceable*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Id, @get_RecoContext, @put_State, @get_State, @get_Rules, @reset, @cmd_load_from_file, @cmd_load_from_object, @cmd_load_from_resource, @cmd_load_from_memory, @cmd_load_from_proprietary_grammar, @cmd_set_rule_state, @cmd_set_rule_id_state, @dictation_load, @dictation_unload, @dictation_set_state, @set_word_sequence_data, @set_text_selection, @is_pronounceable)
    end
  end

  @[Extern]
  struct ISpeechRecoGrammar
    GUID = LibC::GUID.new(0xb6d6f79f_u32, 0x2158_u16, 0x4e50_u16, StaticArray[0xb5_u8, 0xbc_u8, 0x9a_u8, 0x9c_u8, 0xcd_u8, 0x85_u8, 0x2a_u8, 0x9_u8])
    getter lpVtbl : ISpeechRecoGrammarVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecoGrammar*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecoGrammar*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecoGrammar*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecoGrammar*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecoGrammar*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecoGrammar*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecoGrammar*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Id(this : ISpeechRecoGrammar*, id : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Id.call(this, id)
    end
    def get_RecoContext(this : ISpeechRecoGrammar*, reco_context : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RecoContext.call(this, reco_context)
    end
    def put_State(this : ISpeechRecoGrammar*, state : Win32cr::Media::Speech::SpeechGrammarState) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_State.call(this, state)
    end
    def get_State(this : ISpeechRecoGrammar*, state : Win32cr::Media::Speech::SpeechGrammarState*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_State.call(this, state)
    end
    def get_Rules(this : ISpeechRecoGrammar*, rules : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Rules.call(this, rules)
    end
    def reset(this : ISpeechRecoGrammar*, new_language : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this, new_language)
    end
    def cmd_load_from_file(this : ISpeechRecoGrammar*, file_name : Win32cr::Foundation::BSTR, load_option : Win32cr::Media::Speech::SpeechLoadOption) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cmd_load_from_file.call(this, file_name, load_option)
    end
    def cmd_load_from_object(this : ISpeechRecoGrammar*, class_id : Win32cr::Foundation::BSTR, grammar_name : Win32cr::Foundation::BSTR, load_option : Win32cr::Media::Speech::SpeechLoadOption) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cmd_load_from_object.call(this, class_id, grammar_name, load_option)
    end
    def cmd_load_from_resource(this : ISpeechRecoGrammar*, hModule : Int32, resource_name : Win32cr::System::Variant::VARIANT, resource_type : Win32cr::System::Variant::VARIANT, language_id : Int32, load_option : Win32cr::Media::Speech::SpeechLoadOption) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cmd_load_from_resource.call(this, hModule, resource_name, resource_type, language_id, load_option)
    end
    def cmd_load_from_memory(this : ISpeechRecoGrammar*, grammar_data : Win32cr::System::Variant::VARIANT, load_option : Win32cr::Media::Speech::SpeechLoadOption) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cmd_load_from_memory.call(this, grammar_data, load_option)
    end
    def cmd_load_from_proprietary_grammar(this : ISpeechRecoGrammar*, proprietary_guid : Win32cr::Foundation::BSTR, proprietary_string : Win32cr::Foundation::BSTR, proprietary_data : Win32cr::System::Variant::VARIANT, load_option : Win32cr::Media::Speech::SpeechLoadOption) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cmd_load_from_proprietary_grammar.call(this, proprietary_guid, proprietary_string, proprietary_data, load_option)
    end
    def cmd_set_rule_state(this : ISpeechRecoGrammar*, name : Win32cr::Foundation::BSTR, state : Win32cr::Media::Speech::SpeechRuleState) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cmd_set_rule_state.call(this, name, state)
    end
    def cmd_set_rule_id_state(this : ISpeechRecoGrammar*, rule_id : Int32, state : Win32cr::Media::Speech::SpeechRuleState) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cmd_set_rule_id_state.call(this, rule_id, state)
    end
    def dictation_load(this : ISpeechRecoGrammar*, topic_name : Win32cr::Foundation::BSTR, load_option : Win32cr::Media::Speech::SpeechLoadOption) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.dictation_load.call(this, topic_name, load_option)
    end
    def dictation_unload(this : ISpeechRecoGrammar*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.dictation_unload.call(this)
    end
    def dictation_set_state(this : ISpeechRecoGrammar*, state : Win32cr::Media::Speech::SpeechRuleState) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.dictation_set_state.call(this, state)
    end
    def set_word_sequence_data(this : ISpeechRecoGrammar*, text : Win32cr::Foundation::BSTR, text_length : Int32, info : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_word_sequence_data.call(this, text, text_length, info)
    end
    def set_text_selection(this : ISpeechRecoGrammar*, info : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_text_selection.call(this, info)
    end
    def is_pronounceable(this : ISpeechRecoGrammar*, word : Win32cr::Foundation::BSTR, word_pronounceable : Win32cr::Media::Speech::SpeechWordPronounceable*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_pronounceable.call(this, word, word_pronounceable)
    end

  end

  @[Extern]
  struct ISpeechRecoContextEvents_Vtable
    getter query_interface : Proc(ISpeechRecoContextEvents_*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecoContextEvents_*, UInt32)
    getter release : Proc(ISpeechRecoContextEvents_*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecoContextEvents_*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecoContextEvents_*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecoContextEvents_*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecoContextEvents_*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke)
    end
  end

  @[Extern]
  struct ISpeechRecoContextEvents_
    GUID = LibC::GUID.new(0x7b8fcb42_u32, 0xe9d_u16, 0x4f00_u16, StaticArray[0xa0_u8, 0x48_u8, 0x7b_u8, 0x4_u8, 0xd6_u8, 0x17_u8, 0x9d_u8, 0x3d_u8])
    getter lpVtbl : ISpeechRecoContextEvents_Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecoContextEvents_*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecoContextEvents_*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecoContextEvents_*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecoContextEvents_*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecoContextEvents_*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecoContextEvents_*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecoContextEvents_*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end

  end

  @[Extern]
  struct ISpeechGrammarRuleVtable
    getter query_interface : Proc(ISpeechGrammarRule*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechGrammarRule*, UInt32)
    getter release : Proc(ISpeechGrammarRule*, UInt32)
    getter get_type_info_count : Proc(ISpeechGrammarRule*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechGrammarRule*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechGrammarRule*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechGrammarRule*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Attributes : Proc(ISpeechGrammarRule*, Win32cr::Media::Speech::SpeechRuleAttributes*, Win32cr::Foundation::HRESULT)
    getter get_InitialState : Proc(ISpeechGrammarRule*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Name : Proc(ISpeechGrammarRule*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Id : Proc(ISpeechGrammarRule*, Int32*, Win32cr::Foundation::HRESULT)
    getter clear : Proc(ISpeechGrammarRule*, Win32cr::Foundation::HRESULT)
    getter add_resource : Proc(ISpeechGrammarRule*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter add_state : Proc(ISpeechGrammarRule*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Attributes, @get_InitialState, @get_Name, @get_Id, @clear, @add_resource, @add_state)
    end
  end

  @[Extern]
  struct ISpeechGrammarRule
    GUID = LibC::GUID.new(0xafe719cf_u32, 0x5dd1_u16, 0x44f2_u16, StaticArray[0x99_u8, 0x9c_u8, 0x7a_u8, 0x39_u8, 0x9f_u8, 0x1c_u8, 0xfc_u8, 0xcc_u8])
    getter lpVtbl : ISpeechGrammarRuleVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechGrammarRule*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechGrammarRule*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechGrammarRule*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechGrammarRule*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechGrammarRule*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechGrammarRule*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechGrammarRule*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Attributes(this : ISpeechGrammarRule*, attributes : Win32cr::Media::Speech::SpeechRuleAttributes*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Attributes.call(this, attributes)
    end
    def get_InitialState(this : ISpeechGrammarRule*, state : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_InitialState.call(this, state)
    end
    def get_Name(this : ISpeechGrammarRule*, name : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Name.call(this, name)
    end
    def get_Id(this : ISpeechGrammarRule*, id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Id.call(this, id)
    end
    def clear(this : ISpeechGrammarRule*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear.call(this)
    end
    def add_resource(this : ISpeechGrammarRule*, resource_name : Win32cr::Foundation::BSTR, resource_value : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_resource.call(this, resource_name, resource_value)
    end
    def add_state(this : ISpeechGrammarRule*, state : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_state.call(this, state)
    end

  end

  @[Extern]
  struct ISpeechGrammarRulesVtable
    getter query_interface : Proc(ISpeechGrammarRules*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechGrammarRules*, UInt32)
    getter release : Proc(ISpeechGrammarRules*, UInt32)
    getter get_type_info_count : Proc(ISpeechGrammarRules*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechGrammarRules*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechGrammarRules*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechGrammarRules*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechGrammarRules*, Int32*, Win32cr::Foundation::HRESULT)
    getter find_rule : Proc(ISpeechGrammarRules*, Win32cr::System::Variant::VARIANT, Void**, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechGrammarRules*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechGrammarRules*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Dynamic : Proc(ISpeechGrammarRules*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter add : Proc(ISpeechGrammarRules*, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechRuleAttributes, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpeechGrammarRules*, Win32cr::Foundation::HRESULT)
    getter commit_and_save : Proc(ISpeechGrammarRules*, Win32cr::Foundation::BSTR*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @find_rule, @item, @get__NewEnum, @get_Dynamic, @add, @commit, @commit_and_save)
    end
  end

  @[Extern]
  struct ISpeechGrammarRules
    GUID = LibC::GUID.new(0x6ffa3b44_u32, 0xfc2d_u16, 0x40d1_u16, StaticArray[0x8a_u8, 0xfc_u8, 0x32_u8, 0x91_u8, 0x1c_u8, 0x7f_u8, 0x1a_u8, 0xd1_u8])
    getter lpVtbl : ISpeechGrammarRulesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechGrammarRules*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechGrammarRules*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechGrammarRules*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechGrammarRules*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechGrammarRules*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechGrammarRules*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechGrammarRules*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechGrammarRules*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def find_rule(this : ISpeechGrammarRules*, rule_name_or_id : Win32cr::System::Variant::VARIANT, rule : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.find_rule.call(this, rule_name_or_id, rule)
    end
    def item(this : ISpeechGrammarRules*, index : Int32, rule : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, rule)
    end
    def get__NewEnum(this : ISpeechGrammarRules*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end
    def get_Dynamic(this : ISpeechGrammarRules*, dynamic : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Dynamic.call(this, dynamic)
    end
    def add(this : ISpeechGrammarRules*, rule_name : Win32cr::Foundation::BSTR, attributes : Win32cr::Media::Speech::SpeechRuleAttributes, rule_id : Int32, rule : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add.call(this, rule_name, attributes, rule_id, rule)
    end
    def commit(this : ISpeechGrammarRules*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end
    def commit_and_save(this : ISpeechGrammarRules*, error_text : Win32cr::Foundation::BSTR*, save_stream : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit_and_save.call(this, error_text, save_stream)
    end

  end

  @[Extern]
  struct ISpeechGrammarRuleStateVtable
    getter query_interface : Proc(ISpeechGrammarRuleState*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechGrammarRuleState*, UInt32)
    getter release : Proc(ISpeechGrammarRuleState*, UInt32)
    getter get_type_info_count : Proc(ISpeechGrammarRuleState*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechGrammarRuleState*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechGrammarRuleState*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechGrammarRuleState*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Rule : Proc(ISpeechGrammarRuleState*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Transitions : Proc(ISpeechGrammarRuleState*, Void**, Win32cr::Foundation::HRESULT)
    getter add_word_transition : Proc(ISpeechGrammarRuleState*, Void*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Media::Speech::SpeechGrammarWordType, Win32cr::Foundation::BSTR, Int32, Win32cr::System::Variant::VARIANT*, Float32, Win32cr::Foundation::HRESULT)
    getter add_rule_transition : Proc(ISpeechGrammarRuleState*, Void*, Void*, Win32cr::Foundation::BSTR, Int32, Win32cr::System::Variant::VARIANT*, Float32, Win32cr::Foundation::HRESULT)
    getter add_special_transition : Proc(ISpeechGrammarRuleState*, Void*, Win32cr::Media::Speech::SpeechSpecialTransitionType, Win32cr::Foundation::BSTR, Int32, Win32cr::System::Variant::VARIANT*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Rule, @get_Transitions, @add_word_transition, @add_rule_transition, @add_special_transition)
    end
  end

  @[Extern]
  struct ISpeechGrammarRuleState
    GUID = LibC::GUID.new(0xd4286f2c_u32, 0xee67_u16, 0x45ae_u16, StaticArray[0xb9_u8, 0x28_u8, 0x28_u8, 0xd6_u8, 0x95_u8, 0x36_u8, 0x2e_u8, 0xda_u8])
    getter lpVtbl : ISpeechGrammarRuleStateVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechGrammarRuleState*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechGrammarRuleState*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechGrammarRuleState*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechGrammarRuleState*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechGrammarRuleState*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechGrammarRuleState*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechGrammarRuleState*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Rule(this : ISpeechGrammarRuleState*, rule : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Rule.call(this, rule)
    end
    def get_Transitions(this : ISpeechGrammarRuleState*, transitions : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Transitions.call(this, transitions)
    end
    def add_word_transition(this : ISpeechGrammarRuleState*, dest_state : Void*, words : Win32cr::Foundation::BSTR, separators : Win32cr::Foundation::BSTR, type__ : Win32cr::Media::Speech::SpeechGrammarWordType, property_name : Win32cr::Foundation::BSTR, property_id : Int32, property_value : Win32cr::System::Variant::VARIANT*, weight : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_word_transition.call(this, dest_state, words, separators, type__, property_name, property_id, property_value, weight)
    end
    def add_rule_transition(this : ISpeechGrammarRuleState*, destination_state : Void*, rule : Void*, property_name : Win32cr::Foundation::BSTR, property_id : Int32, property_value : Win32cr::System::Variant::VARIANT*, weight : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_rule_transition.call(this, destination_state, rule, property_name, property_id, property_value, weight)
    end
    def add_special_transition(this : ISpeechGrammarRuleState*, destination_state : Void*, type__ : Win32cr::Media::Speech::SpeechSpecialTransitionType, property_name : Win32cr::Foundation::BSTR, property_id : Int32, property_value : Win32cr::System::Variant::VARIANT*, weight : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_special_transition.call(this, destination_state, type__, property_name, property_id, property_value, weight)
    end

  end

  @[Extern]
  struct ISpeechGrammarRuleStateTransitionVtable
    getter query_interface : Proc(ISpeechGrammarRuleStateTransition*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechGrammarRuleStateTransition*, UInt32)
    getter release : Proc(ISpeechGrammarRuleStateTransition*, UInt32)
    getter get_type_info_count : Proc(ISpeechGrammarRuleStateTransition*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechGrammarRuleStateTransition*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechGrammarRuleStateTransition*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechGrammarRuleStateTransition*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Type : Proc(ISpeechGrammarRuleStateTransition*, Win32cr::Media::Speech::SpeechGrammarRuleStateTransitionType*, Win32cr::Foundation::HRESULT)
    getter get_Text : Proc(ISpeechGrammarRuleStateTransition*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Rule : Proc(ISpeechGrammarRuleStateTransition*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Weight : Proc(ISpeechGrammarRuleStateTransition*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_PropertyName : Proc(ISpeechGrammarRuleStateTransition*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_PropertyId : Proc(ISpeechGrammarRuleStateTransition*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_PropertyValue : Proc(ISpeechGrammarRuleStateTransition*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_NextState : Proc(ISpeechGrammarRuleStateTransition*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Type, @get_Text, @get_Rule, @get_Weight, @get_PropertyName, @get_PropertyId, @get_PropertyValue, @get_NextState)
    end
  end

  @[Extern]
  struct ISpeechGrammarRuleStateTransition
    GUID = LibC::GUID.new(0xcafd1db1_u32, 0x41d1_u16, 0x4a06_u16, StaticArray[0x98_u8, 0x63_u8, 0xe2_u8, 0xe8_u8, 0x1d_u8, 0xa1_u8, 0x7a_u8, 0x9a_u8])
    getter lpVtbl : ISpeechGrammarRuleStateTransitionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechGrammarRuleStateTransition*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechGrammarRuleStateTransition*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechGrammarRuleStateTransition*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechGrammarRuleStateTransition*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechGrammarRuleStateTransition*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechGrammarRuleStateTransition*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechGrammarRuleStateTransition*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Type(this : ISpeechGrammarRuleStateTransition*, type__ : Win32cr::Media::Speech::SpeechGrammarRuleStateTransitionType*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Type.call(this, type__)
    end
    def get_Text(this : ISpeechGrammarRuleStateTransition*, text : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Text.call(this, text)
    end
    def get_Rule(this : ISpeechGrammarRuleStateTransition*, rule : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Rule.call(this, rule)
    end
    def get_Weight(this : ISpeechGrammarRuleStateTransition*, weight : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Weight.call(this, weight)
    end
    def get_PropertyName(this : ISpeechGrammarRuleStateTransition*, property_name : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PropertyName.call(this, property_name)
    end
    def get_PropertyId(this : ISpeechGrammarRuleStateTransition*, property_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PropertyId.call(this, property_id)
    end
    def get_PropertyValue(this : ISpeechGrammarRuleStateTransition*, property_value : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PropertyValue.call(this, property_value)
    end
    def get_NextState(this : ISpeechGrammarRuleStateTransition*, next_state : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NextState.call(this, next_state)
    end

  end

  @[Extern]
  struct ISpeechGrammarRuleStateTransitionsVtable
    getter query_interface : Proc(ISpeechGrammarRuleStateTransitions*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechGrammarRuleStateTransitions*, UInt32)
    getter release : Proc(ISpeechGrammarRuleStateTransitions*, UInt32)
    getter get_type_info_count : Proc(ISpeechGrammarRuleStateTransitions*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechGrammarRuleStateTransitions*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechGrammarRuleStateTransitions*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechGrammarRuleStateTransitions*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechGrammarRuleStateTransitions*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechGrammarRuleStateTransitions*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechGrammarRuleStateTransitions*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechGrammarRuleStateTransitions
    GUID = LibC::GUID.new(0xeabce657_u32, 0x75bc_u16, 0x44a2_u16, StaticArray[0xaa_u8, 0x7f_u8, 0xc5_u8, 0x64_u8, 0x76_u8, 0x74_u8, 0x29_u8, 0x63_u8])
    getter lpVtbl : ISpeechGrammarRuleStateTransitionsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechGrammarRuleStateTransitions*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechGrammarRuleStateTransitions*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechGrammarRuleStateTransitions*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechGrammarRuleStateTransitions*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechGrammarRuleStateTransitions*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechGrammarRuleStateTransitions*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechGrammarRuleStateTransitions*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechGrammarRuleStateTransitions*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechGrammarRuleStateTransitions*, index : Int32, transition : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, transition)
    end
    def get__NewEnum(this : ISpeechGrammarRuleStateTransitions*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end

  end

  @[Extern]
  struct ISpeechTextSelectionInformationVtable
    getter query_interface : Proc(ISpeechTextSelectionInformation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechTextSelectionInformation*, UInt32)
    getter release : Proc(ISpeechTextSelectionInformation*, UInt32)
    getter get_type_info_count : Proc(ISpeechTextSelectionInformation*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechTextSelectionInformation*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechTextSelectionInformation*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechTextSelectionInformation*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter put_ActiveOffset : Proc(ISpeechTextSelectionInformation*, Int32, Win32cr::Foundation::HRESULT)
    getter get_ActiveOffset : Proc(ISpeechTextSelectionInformation*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_ActiveLength : Proc(ISpeechTextSelectionInformation*, Int32, Win32cr::Foundation::HRESULT)
    getter get_ActiveLength : Proc(ISpeechTextSelectionInformation*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_SelectionOffset : Proc(ISpeechTextSelectionInformation*, Int32, Win32cr::Foundation::HRESULT)
    getter get_SelectionOffset : Proc(ISpeechTextSelectionInformation*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_SelectionLength : Proc(ISpeechTextSelectionInformation*, Int32, Win32cr::Foundation::HRESULT)
    getter get_SelectionLength : Proc(ISpeechTextSelectionInformation*, Int32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @put_ActiveOffset, @get_ActiveOffset, @put_ActiveLength, @get_ActiveLength, @put_SelectionOffset, @get_SelectionOffset, @put_SelectionLength, @get_SelectionLength)
    end
  end

  @[Extern]
  struct ISpeechTextSelectionInformation
    GUID = LibC::GUID.new(0x3b9c7e7a_u32, 0x6eee_u16, 0x4ded_u16, StaticArray[0x90_u8, 0x92_u8, 0x11_u8, 0x65_u8, 0x72_u8, 0x79_u8, 0xad_u8, 0xbe_u8])
    getter lpVtbl : ISpeechTextSelectionInformationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechTextSelectionInformation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechTextSelectionInformation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechTextSelectionInformation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechTextSelectionInformation*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechTextSelectionInformation*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechTextSelectionInformation*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechTextSelectionInformation*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def put_ActiveOffset(this : ISpeechTextSelectionInformation*, active_offset : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ActiveOffset.call(this, active_offset)
    end
    def get_ActiveOffset(this : ISpeechTextSelectionInformation*, active_offset : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ActiveOffset.call(this, active_offset)
    end
    def put_ActiveLength(this : ISpeechTextSelectionInformation*, active_length : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ActiveLength.call(this, active_length)
    end
    def get_ActiveLength(this : ISpeechTextSelectionInformation*, active_length : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ActiveLength.call(this, active_length)
    end
    def put_SelectionOffset(this : ISpeechTextSelectionInformation*, selection_offset : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_SelectionOffset.call(this, selection_offset)
    end
    def get_SelectionOffset(this : ISpeechTextSelectionInformation*, selection_offset : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SelectionOffset.call(this, selection_offset)
    end
    def put_SelectionLength(this : ISpeechTextSelectionInformation*, selection_length : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_SelectionLength.call(this, selection_length)
    end
    def get_SelectionLength(this : ISpeechTextSelectionInformation*, selection_length : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SelectionLength.call(this, selection_length)
    end

  end

  @[Extern]
  struct ISpeechRecoResultVtable
    getter query_interface : Proc(ISpeechRecoResult*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecoResult*, UInt32)
    getter release : Proc(ISpeechRecoResult*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecoResult*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecoResult*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecoResult*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecoResult*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_RecoContext : Proc(ISpeechRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Times : Proc(ISpeechRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_AudioFormat : Proc(ISpeechRecoResult*, Void*, Win32cr::Foundation::HRESULT)
    getter get_AudioFormat : Proc(ISpeechRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter get_PhraseInfo : Proc(ISpeechRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter alternates : Proc(ISpeechRecoResult*, Int32, Int32, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter audio : Proc(ISpeechRecoResult*, Int32, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter speak_audio : Proc(ISpeechRecoResult*, Int32, Int32, Win32cr::Media::Speech::SpeechVoiceSpeakFlags, Int32*, Win32cr::Foundation::HRESULT)
    getter save_to_memory : Proc(ISpeechRecoResult*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter discard_result_info : Proc(ISpeechRecoResult*, Win32cr::Media::Speech::SpeechDiscardType, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_RecoContext, @get_Times, @putref_AudioFormat, @get_AudioFormat, @get_PhraseInfo, @alternates, @audio, @speak_audio, @save_to_memory, @discard_result_info)
    end
  end

  @[Extern]
  struct ISpeechRecoResult
    GUID = LibC::GUID.new(0xed2879cf_u32, 0xced9_u16, 0x4ee6_u16, StaticArray[0xa5_u8, 0x34_u8, 0xde_u8, 0x1_u8, 0x91_u8, 0xd5_u8, 0x46_u8, 0x8d_u8])
    getter lpVtbl : ISpeechRecoResultVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecoResult*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecoResult*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecoResult*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecoResult*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecoResult*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecoResult*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecoResult*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_RecoContext(this : ISpeechRecoResult*, reco_context : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RecoContext.call(this, reco_context)
    end
    def get_Times(this : ISpeechRecoResult*, times : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Times.call(this, times)
    end
    def putref_AudioFormat(this : ISpeechRecoResult*, format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_AudioFormat.call(this, format)
    end
    def get_AudioFormat(this : ISpeechRecoResult*, format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioFormat.call(this, format)
    end
    def get_PhraseInfo(this : ISpeechRecoResult*, phrase_info : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PhraseInfo.call(this, phrase_info)
    end
    def alternates(this : ISpeechRecoResult*, request_count : Int32, start_element : Int32, elements : Int32, alternates : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.alternates.call(this, request_count, start_element, elements, alternates)
    end
    def audio(this : ISpeechRecoResult*, start_element : Int32, elements : Int32, stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.audio.call(this, start_element, elements, stream)
    end
    def speak_audio(this : ISpeechRecoResult*, start_element : Int32, elements : Int32, flags : Win32cr::Media::Speech::SpeechVoiceSpeakFlags, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_audio.call(this, start_element, elements, flags, stream_number)
    end
    def save_to_memory(this : ISpeechRecoResult*, result_block : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_to_memory.call(this, result_block)
    end
    def discard_result_info(this : ISpeechRecoResult*, value_types : Win32cr::Media::Speech::SpeechDiscardType) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard_result_info.call(this, value_types)
    end

  end

  @[Extern]
  struct ISpeechRecoResult2Vtable
    getter query_interface : Proc(ISpeechRecoResult2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecoResult2*, UInt32)
    getter release : Proc(ISpeechRecoResult2*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecoResult2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecoResult2*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecoResult2*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecoResult2*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_RecoContext : Proc(ISpeechRecoResult2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Times : Proc(ISpeechRecoResult2*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_AudioFormat : Proc(ISpeechRecoResult2*, Void*, Win32cr::Foundation::HRESULT)
    getter get_AudioFormat : Proc(ISpeechRecoResult2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_PhraseInfo : Proc(ISpeechRecoResult2*, Void**, Win32cr::Foundation::HRESULT)
    getter alternates : Proc(ISpeechRecoResult2*, Int32, Int32, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter audio : Proc(ISpeechRecoResult2*, Int32, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter speak_audio : Proc(ISpeechRecoResult2*, Int32, Int32, Win32cr::Media::Speech::SpeechVoiceSpeakFlags, Int32*, Win32cr::Foundation::HRESULT)
    getter save_to_memory : Proc(ISpeechRecoResult2*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter discard_result_info : Proc(ISpeechRecoResult2*, Win32cr::Media::Speech::SpeechDiscardType, Win32cr::Foundation::HRESULT)
    getter set_text_feedback : Proc(ISpeechRecoResult2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_RecoContext, @get_Times, @putref_AudioFormat, @get_AudioFormat, @get_PhraseInfo, @alternates, @audio, @speak_audio, @save_to_memory, @discard_result_info, @set_text_feedback)
    end
  end

  @[Extern]
  struct ISpeechRecoResult2
    GUID = LibC::GUID.new(0x8e0a246d_u32, 0xd3c8_u16, 0x45de_u16, StaticArray[0x86_u8, 0x57_u8, 0x4_u8, 0x29_u8, 0xc_u8, 0x45_u8, 0x8c_u8, 0x3c_u8])
    getter lpVtbl : ISpeechRecoResult2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecoResult2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecoResult2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecoResult2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecoResult2*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecoResult2*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecoResult2*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecoResult2*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_RecoContext(this : ISpeechRecoResult2*, reco_context : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RecoContext.call(this, reco_context)
    end
    def get_Times(this : ISpeechRecoResult2*, times : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Times.call(this, times)
    end
    def putref_AudioFormat(this : ISpeechRecoResult2*, format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_AudioFormat.call(this, format)
    end
    def get_AudioFormat(this : ISpeechRecoResult2*, format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioFormat.call(this, format)
    end
    def get_PhraseInfo(this : ISpeechRecoResult2*, phrase_info : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PhraseInfo.call(this, phrase_info)
    end
    def alternates(this : ISpeechRecoResult2*, request_count : Int32, start_element : Int32, elements : Int32, alternates : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.alternates.call(this, request_count, start_element, elements, alternates)
    end
    def audio(this : ISpeechRecoResult2*, start_element : Int32, elements : Int32, stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.audio.call(this, start_element, elements, stream)
    end
    def speak_audio(this : ISpeechRecoResult2*, start_element : Int32, elements : Int32, flags : Win32cr::Media::Speech::SpeechVoiceSpeakFlags, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_audio.call(this, start_element, elements, flags, stream_number)
    end
    def save_to_memory(this : ISpeechRecoResult2*, result_block : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_to_memory.call(this, result_block)
    end
    def discard_result_info(this : ISpeechRecoResult2*, value_types : Win32cr::Media::Speech::SpeechDiscardType) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard_result_info.call(this, value_types)
    end
    def set_text_feedback(this : ISpeechRecoResult2*, feedback : Win32cr::Foundation::BSTR, was_successful : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_text_feedback.call(this, feedback, was_successful)
    end

  end

  @[Extern]
  struct ISpeechRecoResultTimesVtable
    getter query_interface : Proc(ISpeechRecoResultTimes*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecoResultTimes*, UInt32)
    getter release : Proc(ISpeechRecoResultTimes*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecoResultTimes*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecoResultTimes*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecoResultTimes*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecoResultTimes*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_StreamTime : Proc(ISpeechRecoResultTimes*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_Length : Proc(ISpeechRecoResultTimes*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_TickCount : Proc(ISpeechRecoResultTimes*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_OffsetFromStart : Proc(ISpeechRecoResultTimes*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_StreamTime, @get_Length, @get_TickCount, @get_OffsetFromStart)
    end
  end

  @[Extern]
  struct ISpeechRecoResultTimes
    GUID = LibC::GUID.new(0x62b3b8fb_u32, 0xf6e7_u16, 0x41be_u16, StaticArray[0xbd_u8, 0xcb_u8, 0x5_u8, 0x6b_u8, 0x1c_u8, 0x29_u8, 0xef_u8, 0xc0_u8])
    getter lpVtbl : ISpeechRecoResultTimesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecoResultTimes*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecoResultTimes*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecoResultTimes*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecoResultTimes*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecoResultTimes*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecoResultTimes*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecoResultTimes*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_StreamTime(this : ISpeechRecoResultTimes*, time : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_StreamTime.call(this, time)
    end
    def get_Length(this : ISpeechRecoResultTimes*, length : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Length.call(this, length)
    end
    def get_TickCount(this : ISpeechRecoResultTimes*, tick_count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TickCount.call(this, tick_count)
    end
    def get_OffsetFromStart(this : ISpeechRecoResultTimes*, offset_from_start : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_OffsetFromStart.call(this, offset_from_start)
    end

  end

  @[Extern]
  struct ISpeechPhraseAlternateVtable
    getter query_interface : Proc(ISpeechPhraseAlternate*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseAlternate*, UInt32)
    getter release : Proc(ISpeechPhraseAlternate*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseAlternate*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseAlternate*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseAlternate*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseAlternate*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_RecoResult : Proc(ISpeechPhraseAlternate*, Void**, Win32cr::Foundation::HRESULT)
    getter get_StartElementInResult : Proc(ISpeechPhraseAlternate*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_NumberOfElementsInResult : Proc(ISpeechPhraseAlternate*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_PhraseInfo : Proc(ISpeechPhraseAlternate*, Void**, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpeechPhraseAlternate*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_RecoResult, @get_StartElementInResult, @get_NumberOfElementsInResult, @get_PhraseInfo, @commit)
    end
  end

  @[Extern]
  struct ISpeechPhraseAlternate
    GUID = LibC::GUID.new(0x27864a2a_u32, 0x2b9f_u16, 0x4cb8_u16, StaticArray[0x92_u8, 0xd3_u8, 0xd_u8, 0x27_u8, 0x22_u8, 0xfd_u8, 0x1e_u8, 0x73_u8])
    getter lpVtbl : ISpeechPhraseAlternateVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseAlternate*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseAlternate*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseAlternate*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseAlternate*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseAlternate*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseAlternate*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseAlternate*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_RecoResult(this : ISpeechPhraseAlternate*, reco_result : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RecoResult.call(this, reco_result)
    end
    def get_StartElementInResult(this : ISpeechPhraseAlternate*, start_element : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_StartElementInResult.call(this, start_element)
    end
    def get_NumberOfElementsInResult(this : ISpeechPhraseAlternate*, number_of_elements : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NumberOfElementsInResult.call(this, number_of_elements)
    end
    def get_PhraseInfo(this : ISpeechPhraseAlternate*, phrase_info : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PhraseInfo.call(this, phrase_info)
    end
    def commit(this : ISpeechPhraseAlternate*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end

  end

  @[Extern]
  struct ISpeechPhraseAlternatesVtable
    getter query_interface : Proc(ISpeechPhraseAlternates*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseAlternates*, UInt32)
    getter release : Proc(ISpeechPhraseAlternates*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseAlternates*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseAlternates*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseAlternates*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseAlternates*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechPhraseAlternates*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechPhraseAlternates*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechPhraseAlternates*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechPhraseAlternates
    GUID = LibC::GUID.new(0xb238b6d5_u32, 0xf276_u16, 0x4c3d_u16, StaticArray[0xa6_u8, 0xc1_u8, 0x29_u8, 0x74_u8, 0x80_u8, 0x1c_u8, 0x3c_u8, 0xc2_u8])
    getter lpVtbl : ISpeechPhraseAlternatesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseAlternates*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseAlternates*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseAlternates*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseAlternates*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseAlternates*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseAlternates*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseAlternates*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechPhraseAlternates*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechPhraseAlternates*, index : Int32, phrase_alternate : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, phrase_alternate)
    end
    def get__NewEnum(this : ISpeechPhraseAlternates*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end

  end

  @[Extern]
  struct ISpeechPhraseInfoVtable
    getter query_interface : Proc(ISpeechPhraseInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseInfo*, UInt32)
    getter release : Proc(ISpeechPhraseInfo*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseInfo*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseInfo*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseInfo*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseInfo*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_LanguageId : Proc(ISpeechPhraseInfo*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_GrammarId : Proc(ISpeechPhraseInfo*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_StartTime : Proc(ISpeechPhraseInfo*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_AudioStreamPosition : Proc(ISpeechPhraseInfo*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_AudioSizeBytes : Proc(ISpeechPhraseInfo*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_RetainedSizeBytes : Proc(ISpeechPhraseInfo*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_AudioSizeTime : Proc(ISpeechPhraseInfo*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_Rule : Proc(ISpeechPhraseInfo*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Properties : Proc(ISpeechPhraseInfo*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Elements : Proc(ISpeechPhraseInfo*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Replacements : Proc(ISpeechPhraseInfo*, Void**, Win32cr::Foundation::HRESULT)
    getter get_EngineId : Proc(ISpeechPhraseInfo*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_EnginePrivateData : Proc(ISpeechPhraseInfo*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter save_to_memory : Proc(ISpeechPhraseInfo*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_text : Proc(ISpeechPhraseInfo*, Int32, Int32, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_display_attributes : Proc(ISpeechPhraseInfo*, Int32, Int32, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Media::Speech::SpeechDisplayAttributes*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_LanguageId, @get_GrammarId, @get_StartTime, @get_AudioStreamPosition, @get_AudioSizeBytes, @get_RetainedSizeBytes, @get_AudioSizeTime, @get_Rule, @get_Properties, @get_Elements, @get_Replacements, @get_EngineId, @get_EnginePrivateData, @save_to_memory, @get_text, @get_display_attributes)
    end
  end

  @[Extern]
  struct ISpeechPhraseInfo
    GUID = LibC::GUID.new(0x961559cf_u32, 0x4e67_u16, 0x4662_u16, StaticArray[0x8b_u8, 0xf0_u8, 0xd9_u8, 0x3f_u8, 0x1f_u8, 0xcd_u8, 0x61_u8, 0xb3_u8])
    getter lpVtbl : ISpeechPhraseInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseInfo*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseInfo*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseInfo*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseInfo*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_LanguageId(this : ISpeechPhraseInfo*, language_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LanguageId.call(this, language_id)
    end
    def get_GrammarId(this : ISpeechPhraseInfo*, grammar_id : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_GrammarId.call(this, grammar_id)
    end
    def get_StartTime(this : ISpeechPhraseInfo*, start_time : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_StartTime.call(this, start_time)
    end
    def get_AudioStreamPosition(this : ISpeechPhraseInfo*, audio_stream_position : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioStreamPosition.call(this, audio_stream_position)
    end
    def get_AudioSizeBytes(this : ISpeechPhraseInfo*, pAudioSizeBytes : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioSizeBytes.call(this, pAudioSizeBytes)
    end
    def get_RetainedSizeBytes(this : ISpeechPhraseInfo*, retained_size_bytes : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RetainedSizeBytes.call(this, retained_size_bytes)
    end
    def get_AudioSizeTime(this : ISpeechPhraseInfo*, audio_size_time : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioSizeTime.call(this, audio_size_time)
    end
    def get_Rule(this : ISpeechPhraseInfo*, rule : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Rule.call(this, rule)
    end
    def get_Properties(this : ISpeechPhraseInfo*, properties : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Properties.call(this, properties)
    end
    def get_Elements(this : ISpeechPhraseInfo*, elements : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Elements.call(this, elements)
    end
    def get_Replacements(this : ISpeechPhraseInfo*, replacements : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Replacements.call(this, replacements)
    end
    def get_EngineId(this : ISpeechPhraseInfo*, engine_id_guid : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EngineId.call(this, engine_id_guid)
    end
    def get_EnginePrivateData(this : ISpeechPhraseInfo*, private_data : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EnginePrivateData.call(this, private_data)
    end
    def save_to_memory(this : ISpeechPhraseInfo*, phrase_block : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_to_memory.call(this, phrase_block)
    end
    def get_text(this : ISpeechPhraseInfo*, start_element : Int32, elements : Int32, use_replacements : Win32cr::Foundation::VARIANT_BOOL, text : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_text.call(this, start_element, elements, use_replacements, text)
    end
    def get_display_attributes(this : ISpeechPhraseInfo*, start_element : Int32, elements : Int32, use_replacements : Win32cr::Foundation::VARIANT_BOOL, display_attributes : Win32cr::Media::Speech::SpeechDisplayAttributes*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_display_attributes.call(this, start_element, elements, use_replacements, display_attributes)
    end

  end

  @[Extern]
  struct ISpeechPhraseElementVtable
    getter query_interface : Proc(ISpeechPhraseElement*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseElement*, UInt32)
    getter release : Proc(ISpeechPhraseElement*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseElement*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseElement*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseElement*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseElement*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_AudioTimeOffset : Proc(ISpeechPhraseElement*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_AudioSizeTime : Proc(ISpeechPhraseElement*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_AudioStreamOffset : Proc(ISpeechPhraseElement*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_AudioSizeBytes : Proc(ISpeechPhraseElement*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_RetainedStreamOffset : Proc(ISpeechPhraseElement*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_RetainedSizeBytes : Proc(ISpeechPhraseElement*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_DisplayText : Proc(ISpeechPhraseElement*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_LexicalForm : Proc(ISpeechPhraseElement*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Pronunciation : Proc(ISpeechPhraseElement*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_DisplayAttributes : Proc(ISpeechPhraseElement*, Win32cr::Media::Speech::SpeechDisplayAttributes*, Win32cr::Foundation::HRESULT)
    getter get_RequiredConfidence : Proc(ISpeechPhraseElement*, Win32cr::Media::Speech::SpeechEngineConfidence*, Win32cr::Foundation::HRESULT)
    getter get_ActualConfidence : Proc(ISpeechPhraseElement*, Win32cr::Media::Speech::SpeechEngineConfidence*, Win32cr::Foundation::HRESULT)
    getter get_EngineConfidence : Proc(ISpeechPhraseElement*, Float32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_AudioTimeOffset, @get_AudioSizeTime, @get_AudioStreamOffset, @get_AudioSizeBytes, @get_RetainedStreamOffset, @get_RetainedSizeBytes, @get_DisplayText, @get_LexicalForm, @get_Pronunciation, @get_DisplayAttributes, @get_RequiredConfidence, @get_ActualConfidence, @get_EngineConfidence)
    end
  end

  @[Extern]
  struct ISpeechPhraseElement
    GUID = LibC::GUID.new(0xe6176f96_u32, 0xe373_u16, 0x4801_u16, StaticArray[0xb2_u8, 0x23_u8, 0x3b_u8, 0x62_u8, 0xc0_u8, 0x68_u8, 0xc0_u8, 0xb4_u8])
    getter lpVtbl : ISpeechPhraseElementVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseElement*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseElement*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseElement*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseElement*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseElement*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseElement*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseElement*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_AudioTimeOffset(this : ISpeechPhraseElement*, audio_time_offset : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioTimeOffset.call(this, audio_time_offset)
    end
    def get_AudioSizeTime(this : ISpeechPhraseElement*, audio_size_time : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioSizeTime.call(this, audio_size_time)
    end
    def get_AudioStreamOffset(this : ISpeechPhraseElement*, audio_stream_offset : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioStreamOffset.call(this, audio_stream_offset)
    end
    def get_AudioSizeBytes(this : ISpeechPhraseElement*, audio_size_bytes : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioSizeBytes.call(this, audio_size_bytes)
    end
    def get_RetainedStreamOffset(this : ISpeechPhraseElement*, retained_stream_offset : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RetainedStreamOffset.call(this, retained_stream_offset)
    end
    def get_RetainedSizeBytes(this : ISpeechPhraseElement*, retained_size_bytes : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RetainedSizeBytes.call(this, retained_size_bytes)
    end
    def get_DisplayText(this : ISpeechPhraseElement*, display_text : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DisplayText.call(this, display_text)
    end
    def get_LexicalForm(this : ISpeechPhraseElement*, lexical_form : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LexicalForm.call(this, lexical_form)
    end
    def get_Pronunciation(this : ISpeechPhraseElement*, pronunciation : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Pronunciation.call(this, pronunciation)
    end
    def get_DisplayAttributes(this : ISpeechPhraseElement*, display_attributes : Win32cr::Media::Speech::SpeechDisplayAttributes*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DisplayAttributes.call(this, display_attributes)
    end
    def get_RequiredConfidence(this : ISpeechPhraseElement*, required_confidence : Win32cr::Media::Speech::SpeechEngineConfidence*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RequiredConfidence.call(this, required_confidence)
    end
    def get_ActualConfidence(this : ISpeechPhraseElement*, actual_confidence : Win32cr::Media::Speech::SpeechEngineConfidence*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ActualConfidence.call(this, actual_confidence)
    end
    def get_EngineConfidence(this : ISpeechPhraseElement*, engine_confidence : Float32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EngineConfidence.call(this, engine_confidence)
    end

  end

  @[Extern]
  struct ISpeechPhraseElementsVtable
    getter query_interface : Proc(ISpeechPhraseElements*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseElements*, UInt32)
    getter release : Proc(ISpeechPhraseElements*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseElements*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseElements*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseElements*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseElements*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechPhraseElements*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechPhraseElements*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechPhraseElements*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechPhraseElements
    GUID = LibC::GUID.new(0x626b328_u32, 0x3478_u16, 0x467d_u16, StaticArray[0xa0_u8, 0xb3_u8, 0xd0_u8, 0x85_u8, 0x3b_u8, 0x93_u8, 0xdd_u8, 0xa3_u8])
    getter lpVtbl : ISpeechPhraseElementsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseElements*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseElements*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseElements*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseElements*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseElements*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseElements*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseElements*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechPhraseElements*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechPhraseElements*, index : Int32, element : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, element)
    end
    def get__NewEnum(this : ISpeechPhraseElements*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end

  end

  @[Extern]
  struct ISpeechPhraseReplacementVtable
    getter query_interface : Proc(ISpeechPhraseReplacement*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseReplacement*, UInt32)
    getter release : Proc(ISpeechPhraseReplacement*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseReplacement*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseReplacement*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseReplacement*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseReplacement*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_DisplayAttributes : Proc(ISpeechPhraseReplacement*, Win32cr::Media::Speech::SpeechDisplayAttributes*, Win32cr::Foundation::HRESULT)
    getter get_Text : Proc(ISpeechPhraseReplacement*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_FirstElement : Proc(ISpeechPhraseReplacement*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_NumberOfElements : Proc(ISpeechPhraseReplacement*, Int32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_DisplayAttributes, @get_Text, @get_FirstElement, @get_NumberOfElements)
    end
  end

  @[Extern]
  struct ISpeechPhraseReplacement
    GUID = LibC::GUID.new(0x2890a410_u32, 0x53a7_u16, 0x4fb5_u16, StaticArray[0x94_u8, 0xec_u8, 0x6_u8, 0xd4_u8, 0x99_u8, 0x8e_u8, 0x3d_u8, 0x2_u8])
    getter lpVtbl : ISpeechPhraseReplacementVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseReplacement*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseReplacement*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseReplacement*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseReplacement*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseReplacement*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseReplacement*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseReplacement*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_DisplayAttributes(this : ISpeechPhraseReplacement*, display_attributes : Win32cr::Media::Speech::SpeechDisplayAttributes*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DisplayAttributes.call(this, display_attributes)
    end
    def get_Text(this : ISpeechPhraseReplacement*, text : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Text.call(this, text)
    end
    def get_FirstElement(this : ISpeechPhraseReplacement*, first_element : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FirstElement.call(this, first_element)
    end
    def get_NumberOfElements(this : ISpeechPhraseReplacement*, number_of_elements : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NumberOfElements.call(this, number_of_elements)
    end

  end

  @[Extern]
  struct ISpeechPhraseReplacementsVtable
    getter query_interface : Proc(ISpeechPhraseReplacements*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseReplacements*, UInt32)
    getter release : Proc(ISpeechPhraseReplacements*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseReplacements*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseReplacements*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseReplacements*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseReplacements*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechPhraseReplacements*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechPhraseReplacements*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechPhraseReplacements*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechPhraseReplacements
    GUID = LibC::GUID.new(0x38bc662f_u32, 0x2257_u16, 0x4525_u16, StaticArray[0x95_u8, 0x9e_u8, 0x20_u8, 0x69_u8, 0xd2_u8, 0x59_u8, 0x6c_u8, 0x5_u8])
    getter lpVtbl : ISpeechPhraseReplacementsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseReplacements*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseReplacements*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseReplacements*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseReplacements*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseReplacements*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseReplacements*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseReplacements*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechPhraseReplacements*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechPhraseReplacements*, index : Int32, reps : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, reps)
    end
    def get__NewEnum(this : ISpeechPhraseReplacements*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end

  end

  @[Extern]
  struct ISpeechPhrasePropertyVtable
    getter query_interface : Proc(ISpeechPhraseProperty*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseProperty*, UInt32)
    getter release : Proc(ISpeechPhraseProperty*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseProperty*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseProperty*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseProperty*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseProperty*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Name : Proc(ISpeechPhraseProperty*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Id : Proc(ISpeechPhraseProperty*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_Value : Proc(ISpeechPhraseProperty*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_FirstElement : Proc(ISpeechPhraseProperty*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_NumberOfElements : Proc(ISpeechPhraseProperty*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_EngineConfidence : Proc(ISpeechPhraseProperty*, Float32*, Win32cr::Foundation::HRESULT)
    getter get_Confidence : Proc(ISpeechPhraseProperty*, Win32cr::Media::Speech::SpeechEngineConfidence*, Win32cr::Foundation::HRESULT)
    getter get_Parent : Proc(ISpeechPhraseProperty*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Children : Proc(ISpeechPhraseProperty*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Name, @get_Id, @get_Value, @get_FirstElement, @get_NumberOfElements, @get_EngineConfidence, @get_Confidence, @get_Parent, @get_Children)
    end
  end

  @[Extern]
  struct ISpeechPhraseProperty
    GUID = LibC::GUID.new(0xce563d48_u32, 0x961e_u16, 0x4732_u16, StaticArray[0xa2_u8, 0xe1_u8, 0x37_u8, 0x8a_u8, 0x42_u8, 0xb4_u8, 0x30_u8, 0xbe_u8])
    getter lpVtbl : ISpeechPhrasePropertyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseProperty*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseProperty*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseProperty*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseProperty*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseProperty*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseProperty*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseProperty*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Name(this : ISpeechPhraseProperty*, name : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Name.call(this, name)
    end
    def get_Id(this : ISpeechPhraseProperty*, id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Id.call(this, id)
    end
    def get_Value(this : ISpeechPhraseProperty*, value : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Value.call(this, value)
    end
    def get_FirstElement(this : ISpeechPhraseProperty*, first_element : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FirstElement.call(this, first_element)
    end
    def get_NumberOfElements(this : ISpeechPhraseProperty*, number_of_elements : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NumberOfElements.call(this, number_of_elements)
    end
    def get_EngineConfidence(this : ISpeechPhraseProperty*, confidence : Float32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EngineConfidence.call(this, confidence)
    end
    def get_Confidence(this : ISpeechPhraseProperty*, confidence : Win32cr::Media::Speech::SpeechEngineConfidence*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Confidence.call(this, confidence)
    end
    def get_Parent(this : ISpeechPhraseProperty*, parent_property : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Parent.call(this, parent_property)
    end
    def get_Children(this : ISpeechPhraseProperty*, children : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Children.call(this, children)
    end

  end

  @[Extern]
  struct ISpeechPhrasePropertiesVtable
    getter query_interface : Proc(ISpeechPhraseProperties*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseProperties*, UInt32)
    getter release : Proc(ISpeechPhraseProperties*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseProperties*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseProperties*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseProperties*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseProperties*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechPhraseProperties*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechPhraseProperties*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechPhraseProperties*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechPhraseProperties
    GUID = LibC::GUID.new(0x8166b47_u32, 0x102e_u16, 0x4b23_u16, StaticArray[0xa5_u8, 0x99_u8, 0xbd_u8, 0xb9_u8, 0x8d_u8, 0xbf_u8, 0xd1_u8, 0xf4_u8])
    getter lpVtbl : ISpeechPhrasePropertiesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseProperties*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseProperties*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseProperties*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseProperties*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseProperties*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseProperties*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseProperties*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechPhraseProperties*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechPhraseProperties*, index : Int32, property : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, property)
    end
    def get__NewEnum(this : ISpeechPhraseProperties*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end

  end

  @[Extern]
  struct ISpeechPhraseRuleVtable
    getter query_interface : Proc(ISpeechPhraseRule*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseRule*, UInt32)
    getter release : Proc(ISpeechPhraseRule*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseRule*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseRule*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseRule*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseRule*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Name : Proc(ISpeechPhraseRule*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Id : Proc(ISpeechPhraseRule*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_FirstElement : Proc(ISpeechPhraseRule*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_NumberOfElements : Proc(ISpeechPhraseRule*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_Parent : Proc(ISpeechPhraseRule*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Children : Proc(ISpeechPhraseRule*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Confidence : Proc(ISpeechPhraseRule*, Win32cr::Media::Speech::SpeechEngineConfidence*, Win32cr::Foundation::HRESULT)
    getter get_EngineConfidence : Proc(ISpeechPhraseRule*, Float32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Name, @get_Id, @get_FirstElement, @get_NumberOfElements, @get_Parent, @get_Children, @get_Confidence, @get_EngineConfidence)
    end
  end

  @[Extern]
  struct ISpeechPhraseRule
    GUID = LibC::GUID.new(0xa7bfe112_u32, 0xa4a0_u16, 0x48d9_u16, StaticArray[0xb6_u8, 0x2_u8, 0xc3_u8, 0x13_u8, 0x84_u8, 0x3f_u8, 0x69_u8, 0x64_u8])
    getter lpVtbl : ISpeechPhraseRuleVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseRule*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseRule*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseRule*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseRule*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseRule*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseRule*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseRule*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Name(this : ISpeechPhraseRule*, name : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Name.call(this, name)
    end
    def get_Id(this : ISpeechPhraseRule*, id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Id.call(this, id)
    end
    def get_FirstElement(this : ISpeechPhraseRule*, first_element : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FirstElement.call(this, first_element)
    end
    def get_NumberOfElements(this : ISpeechPhraseRule*, number_of_elements : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NumberOfElements.call(this, number_of_elements)
    end
    def get_Parent(this : ISpeechPhraseRule*, parent : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Parent.call(this, parent)
    end
    def get_Children(this : ISpeechPhraseRule*, children : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Children.call(this, children)
    end
    def get_Confidence(this : ISpeechPhraseRule*, actual_confidence : Win32cr::Media::Speech::SpeechEngineConfidence*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Confidence.call(this, actual_confidence)
    end
    def get_EngineConfidence(this : ISpeechPhraseRule*, engine_confidence : Float32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EngineConfidence.call(this, engine_confidence)
    end

  end

  @[Extern]
  struct ISpeechPhraseRulesVtable
    getter query_interface : Proc(ISpeechPhraseRules*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseRules*, UInt32)
    getter release : Proc(ISpeechPhraseRules*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseRules*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseRules*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseRules*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseRules*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechPhraseRules*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechPhraseRules*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechPhraseRules*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechPhraseRules
    GUID = LibC::GUID.new(0x9047d593_u32, 0x1dd_u16, 0x4b72_u16, StaticArray[0x81_u8, 0xa3_u8, 0xe4_u8, 0xa0_u8, 0xca_u8, 0x69_u8, 0xf4_u8, 0x7_u8])
    getter lpVtbl : ISpeechPhraseRulesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseRules*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseRules*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseRules*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseRules*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseRules*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseRules*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseRules*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechPhraseRules*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechPhraseRules*, index : Int32, rule : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, rule)
    end
    def get__NewEnum(this : ISpeechPhraseRules*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end

  end

  @[Extern]
  struct ISpeechLexiconVtable
    getter query_interface : Proc(ISpeechLexicon*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechLexicon*, UInt32)
    getter release : Proc(ISpeechLexicon*, UInt32)
    getter get_type_info_count : Proc(ISpeechLexicon*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechLexicon*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechLexicon*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechLexicon*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_GenerationId : Proc(ISpeechLexicon*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_words : Proc(ISpeechLexicon*, Win32cr::Media::Speech::SpeechLexiconType, Int32*, Void**, Win32cr::Foundation::HRESULT)
    getter add_pronunciation : Proc(ISpeechLexicon*, Win32cr::Foundation::BSTR, Int32, Win32cr::Media::Speech::SpeechPartOfSpeech, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter add_pronunciation_by_phone_ids : Proc(ISpeechLexicon*, Win32cr::Foundation::BSTR, Int32, Win32cr::Media::Speech::SpeechPartOfSpeech, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter remove_pronunciation : Proc(ISpeechLexicon*, Win32cr::Foundation::BSTR, Int32, Win32cr::Media::Speech::SpeechPartOfSpeech, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter remove_pronunciation_by_phone_ids : Proc(ISpeechLexicon*, Win32cr::Foundation::BSTR, Int32, Win32cr::Media::Speech::SpeechPartOfSpeech, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_pronunciations : Proc(ISpeechLexicon*, Win32cr::Foundation::BSTR, Int32, Win32cr::Media::Speech::SpeechLexiconType, Void**, Win32cr::Foundation::HRESULT)
    getter get_generation_change : Proc(ISpeechLexicon*, Int32*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_GenerationId, @get_words, @add_pronunciation, @add_pronunciation_by_phone_ids, @remove_pronunciation, @remove_pronunciation_by_phone_ids, @get_pronunciations, @get_generation_change)
    end
  end

  @[Extern]
  struct ISpeechLexicon
    GUID = LibC::GUID.new(0x3da7627a_u32, 0xc7ae_u16, 0x4b23_u16, StaticArray[0x87_u8, 0x8_u8, 0x63_u8, 0x8c_u8, 0x50_u8, 0x36_u8, 0x2c_u8, 0x25_u8])
    getter lpVtbl : ISpeechLexiconVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechLexicon*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechLexicon*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechLexicon*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechLexicon*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechLexicon*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechLexicon*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechLexicon*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_GenerationId(this : ISpeechLexicon*, generation_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_GenerationId.call(this, generation_id)
    end
    def get_words(this : ISpeechLexicon*, flags : Win32cr::Media::Speech::SpeechLexiconType, generation_id : Int32*, words : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_words.call(this, flags, generation_id, words)
    end
    def add_pronunciation(this : ISpeechLexicon*, bstrWord : Win32cr::Foundation::BSTR, lang_id : Int32, part_of_speech : Win32cr::Media::Speech::SpeechPartOfSpeech, bstrPronunciation : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_pronunciation.call(this, bstrWord, lang_id, part_of_speech, bstrPronunciation)
    end
    def add_pronunciation_by_phone_ids(this : ISpeechLexicon*, bstrWord : Win32cr::Foundation::BSTR, lang_id : Int32, part_of_speech : Win32cr::Media::Speech::SpeechPartOfSpeech, phone_ids : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_pronunciation_by_phone_ids.call(this, bstrWord, lang_id, part_of_speech, phone_ids)
    end
    def remove_pronunciation(this : ISpeechLexicon*, bstrWord : Win32cr::Foundation::BSTR, lang_id : Int32, part_of_speech : Win32cr::Media::Speech::SpeechPartOfSpeech, bstrPronunciation : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_pronunciation.call(this, bstrWord, lang_id, part_of_speech, bstrPronunciation)
    end
    def remove_pronunciation_by_phone_ids(this : ISpeechLexicon*, bstrWord : Win32cr::Foundation::BSTR, lang_id : Int32, part_of_speech : Win32cr::Media::Speech::SpeechPartOfSpeech, phone_ids : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_pronunciation_by_phone_ids.call(this, bstrWord, lang_id, part_of_speech, phone_ids)
    end
    def get_pronunciations(this : ISpeechLexicon*, bstrWord : Win32cr::Foundation::BSTR, lang_id : Int32, type_flags : Win32cr::Media::Speech::SpeechLexiconType, ppPronunciations : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pronunciations.call(this, bstrWord, lang_id, type_flags, ppPronunciations)
    end
    def get_generation_change(this : ISpeechLexicon*, generation_id : Int32*, ppWords : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_generation_change.call(this, generation_id, ppWords)
    end

  end

  @[Extern]
  struct ISpeechLexiconWordsVtable
    getter query_interface : Proc(ISpeechLexiconWords*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechLexiconWords*, UInt32)
    getter release : Proc(ISpeechLexiconWords*, UInt32)
    getter get_type_info_count : Proc(ISpeechLexiconWords*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechLexiconWords*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechLexiconWords*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechLexiconWords*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechLexiconWords*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechLexiconWords*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechLexiconWords*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechLexiconWords
    GUID = LibC::GUID.new(0x8d199862_u32, 0x415e_u16, 0x47d5_u16, StaticArray[0xac_u8, 0x4f_u8, 0xfa_u8, 0xa6_u8, 0x8_u8, 0xb4_u8, 0x24_u8, 0xe6_u8])
    getter lpVtbl : ISpeechLexiconWordsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechLexiconWords*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechLexiconWords*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechLexiconWords*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechLexiconWords*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechLexiconWords*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechLexiconWords*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechLexiconWords*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechLexiconWords*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechLexiconWords*, index : Int32, word : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, word)
    end
    def get__NewEnum(this : ISpeechLexiconWords*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end

  end

  @[Extern]
  struct ISpeechLexiconWordVtable
    getter query_interface : Proc(ISpeechLexiconWord*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechLexiconWord*, UInt32)
    getter release : Proc(ISpeechLexiconWord*, UInt32)
    getter get_type_info_count : Proc(ISpeechLexiconWord*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechLexiconWord*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechLexiconWord*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechLexiconWord*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_LangId : Proc(ISpeechLexiconWord*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_Type : Proc(ISpeechLexiconWord*, Win32cr::Media::Speech::SpeechWordType*, Win32cr::Foundation::HRESULT)
    getter get_Word : Proc(ISpeechLexiconWord*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Pronunciations : Proc(ISpeechLexiconWord*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_LangId, @get_Type, @get_Word, @get_Pronunciations)
    end
  end

  @[Extern]
  struct ISpeechLexiconWord
    GUID = LibC::GUID.new(0x4e5b933c_u32, 0xc9be_u16, 0x48ed_u16, StaticArray[0x88_u8, 0x42_u8, 0x1e_u8, 0xe5_u8, 0x1b_u8, 0xb1_u8, 0xd4_u8, 0xff_u8])
    getter lpVtbl : ISpeechLexiconWordVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechLexiconWord*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechLexiconWord*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechLexiconWord*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechLexiconWord*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechLexiconWord*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechLexiconWord*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechLexiconWord*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_LangId(this : ISpeechLexiconWord*, lang_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LangId.call(this, lang_id)
    end
    def get_Type(this : ISpeechLexiconWord*, word_type : Win32cr::Media::Speech::SpeechWordType*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Type.call(this, word_type)
    end
    def get_Word(this : ISpeechLexiconWord*, word : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Word.call(this, word)
    end
    def get_Pronunciations(this : ISpeechLexiconWord*, pronunciations : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Pronunciations.call(this, pronunciations)
    end

  end

  @[Extern]
  struct ISpeechLexiconPronunciationsVtable
    getter query_interface : Proc(ISpeechLexiconPronunciations*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechLexiconPronunciations*, UInt32)
    getter release : Proc(ISpeechLexiconPronunciations*, UInt32)
    getter get_type_info_count : Proc(ISpeechLexiconPronunciations*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechLexiconPronunciations*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechLexiconPronunciations*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechLexiconPronunciations*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(ISpeechLexiconPronunciations*, Int32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpeechLexiconPronunciations*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(ISpeechLexiconPronunciations*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Count, @item, @get__NewEnum)
    end
  end

  @[Extern]
  struct ISpeechLexiconPronunciations
    GUID = LibC::GUID.new(0x72829128_u32, 0x5682_u16, 0x4704_u16, StaticArray[0xa0_u8, 0xd4_u8, 0x3e_u8, 0x2b_u8, 0xb6_u8, 0xf2_u8, 0xea_u8, 0xd3_u8])
    getter lpVtbl : ISpeechLexiconPronunciationsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechLexiconPronunciations*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechLexiconPronunciations*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechLexiconPronunciations*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechLexiconPronunciations*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechLexiconPronunciations*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechLexiconPronunciations*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechLexiconPronunciations*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Count(this : ISpeechLexiconPronunciations*, count : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, count)
    end
    def item(this : ISpeechLexiconPronunciations*, index : Int32, pronunciation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, pronunciation)
    end
    def get__NewEnum(this : ISpeechLexiconPronunciations*, enum_variant : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, enum_variant)
    end

  end

  @[Extern]
  struct ISpeechLexiconPronunciationVtable
    getter query_interface : Proc(ISpeechLexiconPronunciation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechLexiconPronunciation*, UInt32)
    getter release : Proc(ISpeechLexiconPronunciation*, UInt32)
    getter get_type_info_count : Proc(ISpeechLexiconPronunciation*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechLexiconPronunciation*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechLexiconPronunciation*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechLexiconPronunciation*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Type : Proc(ISpeechLexiconPronunciation*, Win32cr::Media::Speech::SpeechLexiconType*, Win32cr::Foundation::HRESULT)
    getter get_LangId : Proc(ISpeechLexiconPronunciation*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_PartOfSpeech : Proc(ISpeechLexiconPronunciation*, Win32cr::Media::Speech::SpeechPartOfSpeech*, Win32cr::Foundation::HRESULT)
    getter get_PhoneIds : Proc(ISpeechLexiconPronunciation*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_Symbolic : Proc(ISpeechLexiconPronunciation*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Type, @get_LangId, @get_PartOfSpeech, @get_PhoneIds, @get_Symbolic)
    end
  end

  @[Extern]
  struct ISpeechLexiconPronunciation
    GUID = LibC::GUID.new(0x95252c5d_u32, 0x9e43_u16, 0x4f4a_u16, StaticArray[0x98_u8, 0x99_u8, 0x48_u8, 0xee_u8, 0x73_u8, 0x35_u8, 0x2f_u8, 0x9f_u8])
    getter lpVtbl : ISpeechLexiconPronunciationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechLexiconPronunciation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechLexiconPronunciation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechLexiconPronunciation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechLexiconPronunciation*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechLexiconPronunciation*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechLexiconPronunciation*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechLexiconPronunciation*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Type(this : ISpeechLexiconPronunciation*, lexicon_type : Win32cr::Media::Speech::SpeechLexiconType*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Type.call(this, lexicon_type)
    end
    def get_LangId(this : ISpeechLexiconPronunciation*, lang_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LangId.call(this, lang_id)
    end
    def get_PartOfSpeech(this : ISpeechLexiconPronunciation*, part_of_speech : Win32cr::Media::Speech::SpeechPartOfSpeech*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PartOfSpeech.call(this, part_of_speech)
    end
    def get_PhoneIds(this : ISpeechLexiconPronunciation*, phone_ids : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PhoneIds.call(this, phone_ids)
    end
    def get_Symbolic(this : ISpeechLexiconPronunciation*, symbolic : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Symbolic.call(this, symbolic)
    end

  end

  @[Extern]
  struct ISpeechXMLRecoResultVtable
    getter query_interface : Proc(ISpeechXMLRecoResult*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechXMLRecoResult*, UInt32)
    getter release : Proc(ISpeechXMLRecoResult*, UInt32)
    getter get_type_info_count : Proc(ISpeechXMLRecoResult*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechXMLRecoResult*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechXMLRecoResult*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechXMLRecoResult*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_RecoContext : Proc(ISpeechXMLRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Times : Proc(ISpeechXMLRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_AudioFormat : Proc(ISpeechXMLRecoResult*, Void*, Win32cr::Foundation::HRESULT)
    getter get_AudioFormat : Proc(ISpeechXMLRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter get_PhraseInfo : Proc(ISpeechXMLRecoResult*, Void**, Win32cr::Foundation::HRESULT)
    getter alternates : Proc(ISpeechXMLRecoResult*, Int32, Int32, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter audio : Proc(ISpeechXMLRecoResult*, Int32, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter speak_audio : Proc(ISpeechXMLRecoResult*, Int32, Int32, Win32cr::Media::Speech::SpeechVoiceSpeakFlags, Int32*, Win32cr::Foundation::HRESULT)
    getter save_to_memory : Proc(ISpeechXMLRecoResult*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter discard_result_info : Proc(ISpeechXMLRecoResult*, Win32cr::Media::Speech::SpeechDiscardType, Win32cr::Foundation::HRESULT)
    getter get_xml_result : Proc(ISpeechXMLRecoResult*, Win32cr::Media::Speech::SPXMLRESULTOPTIONS, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_xml_error_info : Proc(ISpeechXMLRecoResult*, Int32*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, Int32*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_RecoContext, @get_Times, @putref_AudioFormat, @get_AudioFormat, @get_PhraseInfo, @alternates, @audio, @speak_audio, @save_to_memory, @discard_result_info, @get_xml_result, @get_xml_error_info)
    end
  end

  @[Extern]
  struct ISpeechXMLRecoResult
    GUID = LibC::GUID.new(0xaaec54af_u32, 0x8f85_u16, 0x4924_u16, StaticArray[0x94_u8, 0x4d_u8, 0xb7_u8, 0x9d_u8, 0x39_u8, 0xd7_u8, 0x2e_u8, 0x19_u8])
    getter lpVtbl : ISpeechXMLRecoResultVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechXMLRecoResult*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechXMLRecoResult*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechXMLRecoResult*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechXMLRecoResult*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechXMLRecoResult*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechXMLRecoResult*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechXMLRecoResult*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_RecoContext(this : ISpeechXMLRecoResult*, reco_context : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RecoContext.call(this, reco_context)
    end
    def get_Times(this : ISpeechXMLRecoResult*, times : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Times.call(this, times)
    end
    def putref_AudioFormat(this : ISpeechXMLRecoResult*, format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_AudioFormat.call(this, format)
    end
    def get_AudioFormat(this : ISpeechXMLRecoResult*, format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioFormat.call(this, format)
    end
    def get_PhraseInfo(this : ISpeechXMLRecoResult*, phrase_info : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PhraseInfo.call(this, phrase_info)
    end
    def alternates(this : ISpeechXMLRecoResult*, request_count : Int32, start_element : Int32, elements : Int32, alternates : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.alternates.call(this, request_count, start_element, elements, alternates)
    end
    def audio(this : ISpeechXMLRecoResult*, start_element : Int32, elements : Int32, stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.audio.call(this, start_element, elements, stream)
    end
    def speak_audio(this : ISpeechXMLRecoResult*, start_element : Int32, elements : Int32, flags : Win32cr::Media::Speech::SpeechVoiceSpeakFlags, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_audio.call(this, start_element, elements, flags, stream_number)
    end
    def save_to_memory(this : ISpeechXMLRecoResult*, result_block : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_to_memory.call(this, result_block)
    end
    def discard_result_info(this : ISpeechXMLRecoResult*, value_types : Win32cr::Media::Speech::SpeechDiscardType) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard_result_info.call(this, value_types)
    end
    def get_xml_result(this : ISpeechXMLRecoResult*, options : Win32cr::Media::Speech::SPXMLRESULTOPTIONS, pResult : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_result.call(this, options, pResult)
    end
    def get_xml_error_info(this : ISpeechXMLRecoResult*, line_number : Int32*, script_line : Win32cr::Foundation::BSTR*, source : Win32cr::Foundation::BSTR*, description : Win32cr::Foundation::BSTR*, result_code : Int32*, is_error : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_error_info.call(this, line_number, script_line, source, description, result_code, is_error)
    end

  end

  @[Extern]
  struct ISpeechRecoResultDispatchVtable
    getter query_interface : Proc(ISpeechRecoResultDispatch*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechRecoResultDispatch*, UInt32)
    getter release : Proc(ISpeechRecoResultDispatch*, UInt32)
    getter get_type_info_count : Proc(ISpeechRecoResultDispatch*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechRecoResultDispatch*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechRecoResultDispatch*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechRecoResultDispatch*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_RecoContext : Proc(ISpeechRecoResultDispatch*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Times : Proc(ISpeechRecoResultDispatch*, Void**, Win32cr::Foundation::HRESULT)
    getter putref_AudioFormat : Proc(ISpeechRecoResultDispatch*, Void*, Win32cr::Foundation::HRESULT)
    getter get_AudioFormat : Proc(ISpeechRecoResultDispatch*, Void**, Win32cr::Foundation::HRESULT)
    getter get_PhraseInfo : Proc(ISpeechRecoResultDispatch*, Void**, Win32cr::Foundation::HRESULT)
    getter alternates : Proc(ISpeechRecoResultDispatch*, Int32, Int32, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter audio : Proc(ISpeechRecoResultDispatch*, Int32, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter speak_audio : Proc(ISpeechRecoResultDispatch*, Int32, Int32, Win32cr::Media::Speech::SpeechVoiceSpeakFlags, Int32*, Win32cr::Foundation::HRESULT)
    getter save_to_memory : Proc(ISpeechRecoResultDispatch*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter discard_result_info : Proc(ISpeechRecoResultDispatch*, Win32cr::Media::Speech::SpeechDiscardType, Win32cr::Foundation::HRESULT)
    getter get_xml_result : Proc(ISpeechRecoResultDispatch*, Win32cr::Media::Speech::SPXMLRESULTOPTIONS, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_xml_error_info : Proc(ISpeechRecoResultDispatch*, Int32*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter set_text_feedback : Proc(ISpeechRecoResultDispatch*, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_RecoContext, @get_Times, @putref_AudioFormat, @get_AudioFormat, @get_PhraseInfo, @alternates, @audio, @speak_audio, @save_to_memory, @discard_result_info, @get_xml_result, @get_xml_error_info, @set_text_feedback)
    end
  end

  @[Extern]
  struct ISpeechRecoResultDispatch
    GUID = LibC::GUID.new(0x6d60eb64_u32, 0xaced_u16, 0x40a6_u16, StaticArray[0xbb_u8, 0xf3_u8, 0x4e_u8, 0x55_u8, 0x7f_u8, 0x71_u8, 0xde_u8, 0xe2_u8])
    getter lpVtbl : ISpeechRecoResultDispatchVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechRecoResultDispatch*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechRecoResultDispatch*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechRecoResultDispatch*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechRecoResultDispatch*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechRecoResultDispatch*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechRecoResultDispatch*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechRecoResultDispatch*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_RecoContext(this : ISpeechRecoResultDispatch*, reco_context : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RecoContext.call(this, reco_context)
    end
    def get_Times(this : ISpeechRecoResultDispatch*, times : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Times.call(this, times)
    end
    def putref_AudioFormat(this : ISpeechRecoResultDispatch*, format : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.putref_AudioFormat.call(this, format)
    end
    def get_AudioFormat(this : ISpeechRecoResultDispatch*, format : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AudioFormat.call(this, format)
    end
    def get_PhraseInfo(this : ISpeechRecoResultDispatch*, phrase_info : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PhraseInfo.call(this, phrase_info)
    end
    def alternates(this : ISpeechRecoResultDispatch*, request_count : Int32, start_element : Int32, elements : Int32, alternates : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.alternates.call(this, request_count, start_element, elements, alternates)
    end
    def audio(this : ISpeechRecoResultDispatch*, start_element : Int32, elements : Int32, stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.audio.call(this, start_element, elements, stream)
    end
    def speak_audio(this : ISpeechRecoResultDispatch*, start_element : Int32, elements : Int32, flags : Win32cr::Media::Speech::SpeechVoiceSpeakFlags, stream_number : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak_audio.call(this, start_element, elements, flags, stream_number)
    end
    def save_to_memory(this : ISpeechRecoResultDispatch*, result_block : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_to_memory.call(this, result_block)
    end
    def discard_result_info(this : ISpeechRecoResultDispatch*, value_types : Win32cr::Media::Speech::SpeechDiscardType) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard_result_info.call(this, value_types)
    end
    def get_xml_result(this : ISpeechRecoResultDispatch*, options : Win32cr::Media::Speech::SPXMLRESULTOPTIONS, pResult : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_result.call(this, options, pResult)
    end
    def get_xml_error_info(this : ISpeechRecoResultDispatch*, line_number : Int32*, script_line : Win32cr::Foundation::BSTR*, source : Win32cr::Foundation::BSTR*, description : Win32cr::Foundation::BSTR*, result_code : Win32cr::Foundation::HRESULT*, is_error : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_error_info.call(this, line_number, script_line, source, description, result_code, is_error)
    end
    def set_text_feedback(this : ISpeechRecoResultDispatch*, feedback : Win32cr::Foundation::BSTR, was_successful : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_text_feedback.call(this, feedback, was_successful)
    end

  end

  @[Extern]
  struct ISpeechPhraseInfoBuilderVtable
    getter query_interface : Proc(ISpeechPhraseInfoBuilder*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhraseInfoBuilder*, UInt32)
    getter release : Proc(ISpeechPhraseInfoBuilder*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhraseInfoBuilder*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhraseInfoBuilder*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhraseInfoBuilder*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhraseInfoBuilder*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter restore_phrase_from_memory : Proc(ISpeechPhraseInfoBuilder*, Win32cr::System::Variant::VARIANT*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @restore_phrase_from_memory)
    end
  end

  @[Extern]
  struct ISpeechPhraseInfoBuilder
    GUID = LibC::GUID.new(0x3b151836_u32, 0xdf3a_u16, 0x4e0a_u16, StaticArray[0x84_u8, 0x6c_u8, 0xd2_u8, 0xad_u8, 0xc9_u8, 0x33_u8, 0x43_u8, 0x33_u8])
    getter lpVtbl : ISpeechPhraseInfoBuilderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhraseInfoBuilder*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhraseInfoBuilder*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhraseInfoBuilder*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhraseInfoBuilder*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhraseInfoBuilder*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhraseInfoBuilder*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhraseInfoBuilder*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def restore_phrase_from_memory(this : ISpeechPhraseInfoBuilder*, phrase_in_memory : Win32cr::System::Variant::VARIANT*, phrase_info : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.restore_phrase_from_memory.call(this, phrase_in_memory, phrase_info)
    end

  end

  @[Extern]
  struct ISpeechPhoneConverterVtable
    getter query_interface : Proc(ISpeechPhoneConverter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpeechPhoneConverter*, UInt32)
    getter release : Proc(ISpeechPhoneConverter*, UInt32)
    getter get_type_info_count : Proc(ISpeechPhoneConverter*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISpeechPhoneConverter*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISpeechPhoneConverter*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISpeechPhoneConverter*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_LanguageId : Proc(ISpeechPhoneConverter*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_LanguageId : Proc(ISpeechPhoneConverter*, Int32, Win32cr::Foundation::HRESULT)
    getter phone_to_id : Proc(ISpeechPhoneConverter*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter id_to_phone : Proc(ISpeechPhoneConverter*, Win32cr::System::Variant::VARIANT, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_LanguageId, @put_LanguageId, @phone_to_id, @id_to_phone)
    end
  end

  @[Extern]
  struct ISpeechPhoneConverter
    GUID = LibC::GUID.new(0xc3e4f353_u32, 0x433f_u16, 0x43d6_u16, StaticArray[0x89_u8, 0xa1_u8, 0x6a_u8, 0x62_u8, 0xa7_u8, 0x5_u8, 0x4c_u8, 0x3d_u8])
    getter lpVtbl : ISpeechPhoneConverterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpeechPhoneConverter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpeechPhoneConverter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpeechPhoneConverter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISpeechPhoneConverter*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISpeechPhoneConverter*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISpeechPhoneConverter*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISpeechPhoneConverter*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_LanguageId(this : ISpeechPhoneConverter*, language_id : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LanguageId.call(this, language_id)
    end
    def put_LanguageId(this : ISpeechPhoneConverter*, language_id : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_LanguageId.call(this, language_id)
    end
    def phone_to_id(this : ISpeechPhoneConverter*, phonemes : Win32cr::Foundation::BSTR, id_array : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.phone_to_id.call(this, phonemes, id_array)
    end
    def id_to_phone(this : ISpeechPhoneConverter*, id_array : Win32cr::System::Variant::VARIANT, phonemes : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.id_to_phone.call(this, id_array, phonemes)
    end

  end

  @[Extern]
  struct ISpTokenUIVtable
    getter query_interface : Proc(ISpTokenUI*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpTokenUI*, UInt32)
    getter release : Proc(ISpTokenUI*, UInt32)
    getter is_ui_supported : Proc(ISpTokenUI*, Win32cr::Foundation::PWSTR, Void*, UInt32, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter display_ui : Proc(ISpTokenUI*, Win32cr::Foundation::HWND, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void*, UInt32, Void*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @is_ui_supported, @display_ui)
    end
  end

  @[Extern]
  struct ISpTokenUI
    GUID = LibC::GUID.new(0xf8e690f0_u32, 0x39cb_u16, 0x4843_u16, StaticArray[0xb8_u8, 0xd7_u8, 0xc8_u8, 0x46_u8, 0x96_u8, 0xe1_u8, 0x11_u8, 0x9d_u8])
    getter lpVtbl : ISpTokenUIVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpTokenUI*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpTokenUI*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpTokenUI*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def is_ui_supported(this : ISpTokenUI*, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32, punkObject : Void*, pfSupported : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_supported.call(this, pszTypeOfUI, pvExtraData, cbExtraData, punkObject, pfSupported)
    end
    def display_ui(this : ISpTokenUI*, hwndParent : Win32cr::Foundation::HWND, pszTitle : Win32cr::Foundation::PWSTR, pszTypeOfUI : Win32cr::Foundation::PWSTR, pvExtraData : Void*, cbExtraData : UInt32, pToken : Void*, punkObject : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_ui.call(this, hwndParent, pszTitle, pszTypeOfUI, pvExtraData, cbExtraData, pToken, punkObject)
    end

  end

  @[Extern]
  struct ISpObjectTokenEnumBuilderVtable
    getter query_interface : Proc(ISpObjectTokenEnumBuilder*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpObjectTokenEnumBuilder*, UInt32)
    getter release : Proc(ISpObjectTokenEnumBuilder*, UInt32)
    getter next__ : Proc(ISpObjectTokenEnumBuilder*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(ISpObjectTokenEnumBuilder*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(ISpObjectTokenEnumBuilder*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(ISpObjectTokenEnumBuilder*, Void**, Win32cr::Foundation::HRESULT)
    getter item : Proc(ISpObjectTokenEnumBuilder*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_count : Proc(ISpObjectTokenEnumBuilder*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_attribs : Proc(ISpObjectTokenEnumBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter add_tokens : Proc(ISpObjectTokenEnumBuilder*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter add_tokens_from_data_key : Proc(ISpObjectTokenEnumBuilder*, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter add_tokens_from_token_enum : Proc(ISpObjectTokenEnumBuilder*, Void*, Win32cr::Foundation::HRESULT)
    getter sort : Proc(ISpObjectTokenEnumBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone, @item, @get_count, @set_attribs, @add_tokens, @add_tokens_from_data_key, @add_tokens_from_token_enum, @sort)
    end
  end

  @[Extern]
  struct ISpObjectTokenEnumBuilder
    GUID = LibC::GUID.new(0x6b64f9f_u32, 0x7fda_u16, 0x11d2_u16, StaticArray[0xb4_u8, 0xf2_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x79_u8, 0x73_u8, 0x96_u8])
    getter lpVtbl : ISpObjectTokenEnumBuilderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpObjectTokenEnumBuilder*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpObjectTokenEnumBuilder*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpObjectTokenEnumBuilder*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : ISpObjectTokenEnumBuilder*, celt : UInt32, pelt : Void**, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, pelt, pceltFetched)
    end
    def skip(this : ISpObjectTokenEnumBuilder*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : ISpObjectTokenEnumBuilder*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : ISpObjectTokenEnumBuilder*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnum)
    end
    def item(this : ISpObjectTokenEnumBuilder*, index : UInt32, ppToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, index, ppToken)
    end
    def get_count(this : ISpObjectTokenEnumBuilder*, pCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pCount)
    end
    def set_attribs(this : ISpObjectTokenEnumBuilder*, pszReqAttribs : Win32cr::Foundation::PWSTR, pszOptAttribs : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_attribs.call(this, pszReqAttribs, pszOptAttribs)
    end
    def add_tokens(this : ISpObjectTokenEnumBuilder*, cTokens : UInt32, pToken : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_tokens.call(this, cTokens, pToken)
    end
    def add_tokens_from_data_key(this : ISpObjectTokenEnumBuilder*, pDataKey : Void*, pszSubKey : Win32cr::Foundation::PWSTR, pszCategoryId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_tokens_from_data_key.call(this, pDataKey, pszSubKey, pszCategoryId)
    end
    def add_tokens_from_token_enum(this : ISpObjectTokenEnumBuilder*, pTokenEnum : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_tokens_from_token_enum.call(this, pTokenEnum)
    end
    def sort(this : ISpObjectTokenEnumBuilder*, pszTokenIdToListFirst : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.sort.call(this, pszTokenIdToListFirst)
    end

  end

  @[Extern]
  struct ISpErrorLogVtable
    getter query_interface : Proc(ISpErrorLog*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpErrorLog*, UInt32)
    getter release : Proc(ISpErrorLog*, UInt32)
    getter add_error : Proc(ISpErrorLog*, Int32, Win32cr::Foundation::HRESULT, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_error)
    end
  end

  @[Extern]
  struct ISpErrorLog
    GUID = LibC::GUID.new(0xf4711347_u32, 0xe608_u16, 0x11d2_u16, StaticArray[0xa0_u8, 0x86_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xf9_u8, 0xb5_u8])
    getter lpVtbl : ISpErrorLogVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpErrorLog*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpErrorLog*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpErrorLog*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_error(this : ISpErrorLog*, lLineNumber : Int32, hr : Win32cr::Foundation::HRESULT, pszDescription : Win32cr::Foundation::PWSTR, pszHelpFile : Win32cr::Foundation::PWSTR, dwHelpContext : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_error.call(this, lLineNumber, hr, pszDescription, pszHelpFile, dwHelpContext)
    end

  end

  @[Extern]
  struct ISpGrammarCompilerVtable
    getter query_interface : Proc(ISpGrammarCompiler*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpGrammarCompiler*, UInt32)
    getter release : Proc(ISpGrammarCompiler*, UInt32)
    getter compile_stream : Proc(ISpGrammarCompiler*, Void*, Void*, Void*, Void*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @compile_stream)
    end
  end

  @[Extern]
  struct ISpGrammarCompiler
    GUID = LibC::GUID.new(0xb1e29d58_u32, 0xa675_u16, 0x11d2_u16, StaticArray[0x83_u8, 0x2_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0xc0_u8])
    getter lpVtbl : ISpGrammarCompilerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpGrammarCompiler*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpGrammarCompiler*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpGrammarCompiler*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def compile_stream(this : ISpGrammarCompiler*, pSource : Void*, pDest : Void*, pHeader : Void*, pReserved : Void*, pErrorLog : Void*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.compile_stream.call(this, pSource, pDest, pHeader, pReserved, pErrorLog, dwFlags)
    end

  end

  @[Extern]
  struct ISpGramCompBackendVtable
    getter query_interface : Proc(ISpGramCompBackend*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpGramCompBackend*, UInt32)
    getter release : Proc(ISpGramCompBackend*, UInt32)
    getter reset_grammar : Proc(ISpGramCompBackend*, UInt16, Win32cr::Foundation::HRESULT)
    getter get_rule : Proc(ISpGramCompBackend*, Win32cr::Foundation::PWSTR, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Media::Speech::SPSTATEHANDLE*, Win32cr::Foundation::HRESULT)
    getter clear_rule : Proc(ISpGramCompBackend*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::HRESULT)
    getter create_new_state : Proc(ISpGramCompBackend*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE*, Win32cr::Foundation::HRESULT)
    getter add_word_transition : Proc(ISpGramCompBackend*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPGRAMMARWORDTYPE, Float32, Win32cr::Media::Speech::SPPROPERTYINFO*, Win32cr::Foundation::HRESULT)
    getter add_rule_transition : Proc(ISpGramCompBackend*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEHANDLE, Float32, Win32cr::Media::Speech::SPPROPERTYINFO*, Win32cr::Foundation::HRESULT)
    getter add_resource : Proc(ISpGramCompBackend*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpGramCompBackend*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_save_objects : Proc(ISpGramCompBackend*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter init_from_binary_grammar : Proc(ISpGramCompBackend*, Win32cr::Media::Speech::SPBINARYGRAMMAR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @reset_grammar, @get_rule, @clear_rule, @create_new_state, @add_word_transition, @add_rule_transition, @add_resource, @commit, @set_save_objects, @init_from_binary_grammar)
    end
  end

  @[Extern]
  struct ISpGramCompBackend
    GUID = LibC::GUID.new(0x3ddca27c_u32, 0x665c_u16, 0x4786_u16, StaticArray[0x9f_u8, 0x97_u8, 0x8c_u8, 0x90_u8, 0xc3_u8, 0x48_u8, 0x8b_u8, 0x61_u8])
    getter lpVtbl : ISpGramCompBackendVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpGramCompBackend*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpGramCompBackend*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpGramCompBackend*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def reset_grammar(this : ISpGramCompBackend*, new_language : UInt16) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset_grammar.call(this, new_language)
    end
    def get_rule(this : ISpGramCompBackend*, pszRuleName : Win32cr::Foundation::PWSTR, dwRuleId : UInt32, dwAttributes : UInt32, fCreateIfNotExist : Win32cr::Foundation::BOOL, phInitialState : Win32cr::Media::Speech::SPSTATEHANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rule.call(this, pszRuleName, dwRuleId, dwAttributes, fCreateIfNotExist, phInitialState)
    end
    def clear_rule(this : ISpGramCompBackend*, hState : Win32cr::Media::Speech::SPSTATEHANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear_rule.call(this, hState)
    end
    def create_new_state(this : ISpGramCompBackend*, hState : Win32cr::Media::Speech::SPSTATEHANDLE, phState : Win32cr::Media::Speech::SPSTATEHANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_new_state.call(this, hState, phState)
    end
    def add_word_transition(this : ISpGramCompBackend*, hFromState : Win32cr::Media::Speech::SPSTATEHANDLE, hToState : Win32cr::Media::Speech::SPSTATEHANDLE, psz : Win32cr::Foundation::PWSTR, pszSeparators : Win32cr::Foundation::PWSTR, eWordType : Win32cr::Media::Speech::SPGRAMMARWORDTYPE, weight : Float32, pPropInfo : Win32cr::Media::Speech::SPPROPERTYINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_word_transition.call(this, hFromState, hToState, psz, pszSeparators, eWordType, weight, pPropInfo)
    end
    def add_rule_transition(this : ISpGramCompBackend*, hFromState : Win32cr::Media::Speech::SPSTATEHANDLE, hToState : Win32cr::Media::Speech::SPSTATEHANDLE, hRule : Win32cr::Media::Speech::SPSTATEHANDLE, weight : Float32, pPropInfo : Win32cr::Media::Speech::SPPROPERTYINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_rule_transition.call(this, hFromState, hToState, hRule, weight, pPropInfo)
    end
    def add_resource(this : ISpGramCompBackend*, hRuleState : Win32cr::Media::Speech::SPSTATEHANDLE, pszResourceName : Win32cr::Foundation::PWSTR, pszResourceValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_resource.call(this, hRuleState, pszResourceName, pszResourceValue)
    end
    def commit(this : ISpGramCompBackend*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, dwReserved)
    end
    def set_save_objects(this : ISpGramCompBackend*, pStream : Void*, pErrorLog : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_save_objects.call(this, pStream, pErrorLog)
    end
    def init_from_binary_grammar(this : ISpGramCompBackend*, pBinaryData : Win32cr::Media::Speech::SPBINARYGRAMMAR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_from_binary_grammar.call(this, pBinaryData)
    end

  end

  @[Extern]
  struct ISpITNProcessorVtable
    getter query_interface : Proc(ISpITNProcessor*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpITNProcessor*, UInt32)
    getter release : Proc(ISpITNProcessor*, UInt32)
    getter load_itn_grammar : Proc(ISpITNProcessor*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter itn_phrase : Proc(ISpITNProcessor*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @load_itn_grammar, @itn_phrase)
    end
  end

  @[Extern]
  struct ISpITNProcessor
    GUID = LibC::GUID.new(0x12d7360f_u32, 0xa1c9_u16, 0x11d3_u16, StaticArray[0xbc_u8, 0x90_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x72_u8, 0xdf_u8, 0x9f_u8])
    getter lpVtbl : ISpITNProcessorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpITNProcessor*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpITNProcessor*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpITNProcessor*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def load_itn_grammar(this : ISpITNProcessor*, pszCLSID : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_itn_grammar.call(this, pszCLSID)
    end
    def itn_phrase(this : ISpITNProcessor*, pPhrase : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.itn_phrase.call(this, pPhrase)
    end

  end

  @[Extern]
  struct ISpPhraseBuilderVtable
    getter query_interface : Proc(ISpPhraseBuilder*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPhraseBuilder*, UInt32)
    getter release : Proc(ISpPhraseBuilder*, UInt32)
    getter get_phrase : Proc(ISpPhraseBuilder*, Win32cr::Media::Speech::SPPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_serialized_phrase : Proc(ISpPhraseBuilder*, Win32cr::Media::Speech::SPSERIALIZEDPHRASE**, Win32cr::Foundation::HRESULT)
    getter get_text : Proc(ISpPhraseBuilder*, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Foundation::PWSTR*, UInt8*, Win32cr::Foundation::HRESULT)
    getter discard : Proc(ISpPhraseBuilder*, UInt32, Win32cr::Foundation::HRESULT)
    getter init_from_phrase : Proc(ISpPhraseBuilder*, Win32cr::Media::Speech::SPPHRASE*, Win32cr::Foundation::HRESULT)
    getter init_from_serialized_phrase : Proc(ISpPhraseBuilder*, Win32cr::Media::Speech::SPSERIALIZEDPHRASE*, Win32cr::Foundation::HRESULT)
    getter add_elements : Proc(ISpPhraseBuilder*, UInt32, Win32cr::Media::Speech::SPPHRASEELEMENT*, Win32cr::Foundation::HRESULT)
    getter add_rules : Proc(ISpPhraseBuilder*, Win32cr::Media::Speech::SPPHRASERULEHANDLE, Win32cr::Media::Speech::SPPHRASERULE*, Win32cr::Media::Speech::SPPHRASERULEHANDLE*, Win32cr::Foundation::HRESULT)
    getter add_properties : Proc(ISpPhraseBuilder*, Win32cr::Media::Speech::SPPHRASEPROPERTYHANDLE, Win32cr::Media::Speech::SPPHRASEPROPERTY*, Win32cr::Media::Speech::SPPHRASEPROPERTYHANDLE*, Win32cr::Foundation::HRESULT)
    getter add_replacements : Proc(ISpPhraseBuilder*, UInt32, Win32cr::Media::Speech::SPPHRASEREPLACEMENT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_phrase, @get_serialized_phrase, @get_text, @discard, @init_from_phrase, @init_from_serialized_phrase, @add_elements, @add_rules, @add_properties, @add_replacements)
    end
  end

  @[Extern]
  struct ISpPhraseBuilder
    GUID = LibC::GUID.new(0x88a3342a_u32, 0xbed_u16, 0x4834_u16, StaticArray[0x92_u8, 0x2b_u8, 0x88_u8, 0xd4_u8, 0x31_u8, 0x73_u8, 0x16_u8, 0x2f_u8])
    getter lpVtbl : ISpPhraseBuilderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPhraseBuilder*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPhraseBuilder*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPhraseBuilder*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_phrase(this : ISpPhraseBuilder*, ppCoMemPhrase : Win32cr::Media::Speech::SPPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_phrase.call(this, ppCoMemPhrase)
    end
    def get_serialized_phrase(this : ISpPhraseBuilder*, ppCoMemPhrase : Win32cr::Media::Speech::SPSERIALIZEDPHRASE**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_phrase.call(this, ppCoMemPhrase)
    end
    def get_text(this : ISpPhraseBuilder*, ulStart : UInt32, ulCount : UInt32, fUseTextReplacements : Win32cr::Foundation::BOOL, ppszCoMemText : Win32cr::Foundation::PWSTR*, pbDisplayAttributes : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_text.call(this, ulStart, ulCount, fUseTextReplacements, ppszCoMemText, pbDisplayAttributes)
    end
    def discard(this : ISpPhraseBuilder*, dwValueTypes : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.discard.call(this, dwValueTypes)
    end
    def init_from_phrase(this : ISpPhraseBuilder*, pPhrase : Win32cr::Media::Speech::SPPHRASE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_from_phrase.call(this, pPhrase)
    end
    def init_from_serialized_phrase(this : ISpPhraseBuilder*, pPhrase : Win32cr::Media::Speech::SPSERIALIZEDPHRASE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_from_serialized_phrase.call(this, pPhrase)
    end
    def add_elements(this : ISpPhraseBuilder*, cElements : UInt32, pElement : Win32cr::Media::Speech::SPPHRASEELEMENT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_elements.call(this, cElements, pElement)
    end
    def add_rules(this : ISpPhraseBuilder*, hParent : Win32cr::Media::Speech::SPPHRASERULEHANDLE, pRule : Win32cr::Media::Speech::SPPHRASERULE*, phNewRule : Win32cr::Media::Speech::SPPHRASERULEHANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_rules.call(this, hParent, pRule, phNewRule)
    end
    def add_properties(this : ISpPhraseBuilder*, hParent : Win32cr::Media::Speech::SPPHRASEPROPERTYHANDLE, pProperty : Win32cr::Media::Speech::SPPHRASEPROPERTY*, phNewProperty : Win32cr::Media::Speech::SPPHRASEPROPERTYHANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_properties.call(this, hParent, pProperty, phNewProperty)
    end
    def add_replacements(this : ISpPhraseBuilder*, cReplacements : UInt32, pReplacements : Win32cr::Media::Speech::SPPHRASEREPLACEMENT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_replacements.call(this, cReplacements, pReplacements)
    end

  end

  @[Extern]
  struct ISpTaskVtable
    getter execute : Proc(ISpTask*, Void*, Int32*, Win32cr::Foundation::HRESULT)
    def initialize(@execute)
    end
  end

  @[Extern]
  struct ISpTask
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : ISpTaskVtable*
    def initialize(@lpVtbl)
    end
    def execute(this : ISpTask*, pvTaskData : Void*, pfContinueProcessing : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.execute.call(this, pvTaskData, pfContinueProcessing)
    end

  end

  @[Extern]
  struct ISpThreadTaskVtable
    getter init_thread : Proc(ISpThreadTask*, Void*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter thread_proc : Proc(ISpThreadTask*, Void*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HWND, Int32*, Win32cr::Foundation::HRESULT)
    getter window_message : Proc(ISpThreadTask*, Void*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::LRESULT)
    def initialize(@init_thread, @thread_proc, @window_message)
    end
  end

  @[Extern]
  struct ISpThreadTask
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : ISpThreadTaskVtable*
    def initialize(@lpVtbl)
    end
    def init_thread(this : ISpThreadTask*, pvTaskData : Void*, hwnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_thread.call(this, pvTaskData, hwnd)
    end
    def thread_proc(this : ISpThreadTask*, pvTaskData : Void*, hExitThreadEvent : Win32cr::Foundation::HANDLE, hNotifyEvent : Win32cr::Foundation::HANDLE, hwndWorker : Win32cr::Foundation::HWND, pfContinueProcessing : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.thread_proc.call(this, pvTaskData, hExitThreadEvent, hNotifyEvent, hwndWorker, pfContinueProcessing)
    end
    def window_message(this : ISpThreadTask*, pvTaskData : Void*, hWnd : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::LRESULT
      @lpVtbl.try &.value.window_message.call(this, pvTaskData, hWnd, msg, wParam, lParam)
    end

  end

  @[Extern]
  struct ISpThreadControlVtable
    getter query_interface : Proc(ISpThreadControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpThreadControl*, UInt32)
    getter release : Proc(ISpThreadControl*, UInt32)
    getter notify : Proc(ISpThreadControl*, Win32cr::Foundation::HRESULT)
    getter start_thread : Proc(ISpThreadControl*, UInt32, Win32cr::Foundation::HWND*, Win32cr::Foundation::HRESULT)
    getter wait_for_thread_done : Proc(ISpThreadControl*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT*, UInt32, Win32cr::Foundation::HRESULT)
    getter terminate_thread : Proc(ISpThreadControl*, Win32cr::Foundation::HRESULT)
    getter thread_handle : Proc(ISpThreadControl*, Win32cr::Foundation::HANDLE)
    getter thread_id : Proc(ISpThreadControl*, UInt32)
    getter notify_event : Proc(ISpThreadControl*, Win32cr::Foundation::HANDLE)
    getter window_handle : Proc(ISpThreadControl*, Win32cr::Foundation::HWND)
    getter thread_complete_event : Proc(ISpThreadControl*, Win32cr::Foundation::HANDLE)
    getter exit_thread_event : Proc(ISpThreadControl*, Win32cr::Foundation::HANDLE)
    def initialize(@query_interface, @add_ref, @release, @notify, @start_thread, @wait_for_thread_done, @terminate_thread, @thread_handle, @thread_id, @notify_event, @window_handle, @thread_complete_event, @exit_thread_event)
    end
  end

  @[Extern]
  struct ISpThreadControl
    GUID = LibC::GUID.new(0xa6be4d73_u32, 0x4403_u16, 0x4358_u16, StaticArray[0xb2_u8, 0x2d_u8, 0x3_u8, 0x46_u8, 0xe2_u8, 0x3b_u8, 0x17_u8, 0x64_u8])
    getter lpVtbl : ISpThreadControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpThreadControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpThreadControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpThreadControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def notify(this : ISpThreadControl*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify.call(this)
    end
    def start_thread(this : ISpThreadControl*, dwFlags : UInt32, phwnd : Win32cr::Foundation::HWND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_thread.call(this, dwFlags, phwnd)
    end
    def wait_for_thread_done(this : ISpThreadControl*, fForceStop : Win32cr::Foundation::BOOL, phrThreadResult : Win32cr::Foundation::HRESULT*, msTimeOut : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_thread_done.call(this, fForceStop, phrThreadResult, msTimeOut)
    end
    def terminate_thread(this : ISpThreadControl*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate_thread.call(this)
    end
    def thread_handle(this : ISpThreadControl*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.thread_handle.call(this)
    end
    def thread_id(this : ISpThreadControl*) : UInt32
      @lpVtbl.try &.value.thread_id.call(this)
    end
    def notify_event(this : ISpThreadControl*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.notify_event.call(this)
    end
    def window_handle(this : ISpThreadControl*) : Win32cr::Foundation::HWND
      @lpVtbl.try &.value.window_handle.call(this)
    end
    def thread_complete_event(this : ISpThreadControl*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.thread_complete_event.call(this)
    end
    def exit_thread_event(this : ISpThreadControl*) : Win32cr::Foundation::HANDLE
      @lpVtbl.try &.value.exit_thread_event.call(this)
    end

  end

  @[Extern]
  struct ISpTaskManagerVtable
    getter query_interface : Proc(ISpTaskManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpTaskManager*, UInt32)
    getter release : Proc(ISpTaskManager*, UInt32)
    getter set_thread_pool_info : Proc(ISpTaskManager*, Win32cr::Media::Speech::SPTMTHREADINFO*, Win32cr::Foundation::HRESULT)
    getter get_thread_pool_info : Proc(ISpTaskManager*, Win32cr::Media::Speech::SPTMTHREADINFO*, Win32cr::Foundation::HRESULT)
    getter queue_task : Proc(ISpTaskManager*, Void*, Void*, Win32cr::Foundation::HANDLE, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter create_reoccurring_task : Proc(ISpTaskManager*, Void*, Void*, Win32cr::Foundation::HANDLE, Void**, Win32cr::Foundation::HRESULT)
    getter create_thread_control : Proc(ISpTaskManager*, Void*, Void*, Int32, Void**, Win32cr::Foundation::HRESULT)
    getter terminate_task : Proc(ISpTaskManager*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter terminate_task_group : Proc(ISpTaskManager*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_thread_pool_info, @get_thread_pool_info, @queue_task, @create_reoccurring_task, @create_thread_control, @terminate_task, @terminate_task_group)
    end
  end

  @[Extern]
  struct ISpTaskManager
    GUID = LibC::GUID.new(0x2baeef81_u32, 0x2ca3_u16, 0x4331_u16, StaticArray[0x98_u8, 0xf3_u8, 0x26_u8, 0xec_u8, 0x5a_u8, 0xbe_u8, 0xfb_u8, 0x3_u8])
    getter lpVtbl : ISpTaskManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpTaskManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpTaskManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpTaskManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_thread_pool_info(this : ISpTaskManager*, pPoolInfo : Win32cr::Media::Speech::SPTMTHREADINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_thread_pool_info.call(this, pPoolInfo)
    end
    def get_thread_pool_info(this : ISpTaskManager*, pPoolInfo : Win32cr::Media::Speech::SPTMTHREADINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_thread_pool_info.call(this, pPoolInfo)
    end
    def queue_task(this : ISpTaskManager*, pTask : Void*, pvTaskData : Void*, hCompEvent : Win32cr::Foundation::HANDLE, pdwGroupId : UInt32*, pTaskID : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.queue_task.call(this, pTask, pvTaskData, hCompEvent, pdwGroupId, pTaskID)
    end
    def create_reoccurring_task(this : ISpTaskManager*, pTask : Void*, pvTaskData : Void*, hCompEvent : Win32cr::Foundation::HANDLE, ppTaskCtrl : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_reoccurring_task.call(this, pTask, pvTaskData, hCompEvent, ppTaskCtrl)
    end
    def create_thread_control(this : ISpTaskManager*, pTask : Void*, pvTaskData : Void*, nPriority : Int32, ppTaskCtrl : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_thread_control.call(this, pTask, pvTaskData, nPriority, ppTaskCtrl)
    end
    def terminate_task(this : ISpTaskManager*, dwTaskId : UInt32, ulWaitPeriod : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate_task.call(this, dwTaskId, ulWaitPeriod)
    end
    def terminate_task_group(this : ISpTaskManager*, dwGroupId : UInt32, ulWaitPeriod : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate_task_group.call(this, dwGroupId, ulWaitPeriod)
    end

  end

  @[Extern]
  struct ISpTTSEngineSiteVtable
    getter query_interface : Proc(ISpTTSEngineSite*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpTTSEngineSite*, UInt32)
    getter release : Proc(ISpTTSEngineSite*, UInt32)
    getter add_events : Proc(ISpTTSEngineSite*, Win32cr::Media::Speech::SPEVENT*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_event_interest : Proc(ISpTTSEngineSite*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_actions : Proc(ISpTTSEngineSite*, UInt32)
    getter write : Proc(ISpTTSEngineSite*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_rate : Proc(ISpTTSEngineSite*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_volume : Proc(ISpTTSEngineSite*, UInt16*, Win32cr::Foundation::HRESULT)
    getter get_skip_info : Proc(ISpTTSEngineSite*, Win32cr::Media::Speech::SPVSKIPTYPE*, Int32*, Win32cr::Foundation::HRESULT)
    getter complete_skip : Proc(ISpTTSEngineSite*, Int32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_events, @get_event_interest, @get_actions, @write, @get_rate, @get_volume, @get_skip_info, @complete_skip)
    end
  end

  @[Extern]
  struct ISpTTSEngineSite
    GUID = LibC::GUID.new(0x9880499b_u32, 0xcce9_u16, 0x11d2_u16, StaticArray[0xb5_u8, 0x3_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x79_u8, 0x73_u8, 0x96_u8])
    getter lpVtbl : ISpTTSEngineSiteVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpTTSEngineSite*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpTTSEngineSite*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpTTSEngineSite*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_events(this : ISpTTSEngineSite*, pEventArray : Win32cr::Media::Speech::SPEVENT*, ulCount : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_events.call(this, pEventArray, ulCount)
    end
    def get_event_interest(this : ISpTTSEngineSite*, pullEventInterest : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_event_interest.call(this, pullEventInterest)
    end
    def get_actions(this : ISpTTSEngineSite*) : UInt32
      @lpVtbl.try &.value.get_actions.call(this)
    end
    def write(this : ISpTTSEngineSite*, pBuff : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pBuff, cb, pcbWritten)
    end
    def get_rate(this : ISpTTSEngineSite*, pRateAdjust : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rate.call(this, pRateAdjust)
    end
    def get_volume(this : ISpTTSEngineSite*, pusVolume : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_volume.call(this, pusVolume)
    end
    def get_skip_info(this : ISpTTSEngineSite*, peType : Win32cr::Media::Speech::SPVSKIPTYPE*, plNumItems : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_skip_info.call(this, peType, plNumItems)
    end
    def complete_skip(this : ISpTTSEngineSite*, ulNumSkipped : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.complete_skip.call(this, ulNumSkipped)
    end

  end

  @[Extern]
  struct ISpTTSEngineVtable
    getter query_interface : Proc(ISpTTSEngine*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpTTSEngine*, UInt32)
    getter release : Proc(ISpTTSEngine*, UInt32)
    getter speak : Proc(ISpTTSEngine*, UInt32, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Media::Speech::SPVTEXTFRAG*, Void*, Win32cr::Foundation::HRESULT)
    getter get_output_format : Proc(ISpTTSEngine*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @speak, @get_output_format)
    end
  end

  @[Extern]
  struct ISpTTSEngine
    GUID = LibC::GUID.new(0xa74d7c8e_u32, 0x4cc5_u16, 0x4f2f_u16, StaticArray[0xa6_u8, 0xeb_u8, 0x80_u8, 0x4d_u8, 0xee_u8, 0x18_u8, 0x50_u8, 0xe_u8])
    getter lpVtbl : ISpTTSEngineVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpTTSEngine*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpTTSEngine*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpTTSEngine*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def speak(this : ISpTTSEngine*, dwSpeakFlags : UInt32, rguidFormatId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*, pTextFragList : Win32cr::Media::Speech::SPVTEXTFRAG*, pOutputSite : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.speak.call(this, dwSpeakFlags, rguidFormatId, pWaveFormatEx, pTextFragList, pOutputSite)
    end
    def get_output_format(this : ISpTTSEngine*, pTargetFmtId : LibC::GUID*, pTargetWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*, pOutputFormatId : LibC::GUID*, ppCoMemOutputWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_format.call(this, pTargetFmtId, pTargetWaveFormatEx, pOutputFormatId, ppCoMemOutputWaveFormatEx)
    end

  end

  @[Extern]
  struct ISpCFGInterpreterSiteVtable
    getter query_interface : Proc(ISpCFGInterpreterSite*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpCFGInterpreterSite*, UInt32)
    getter release : Proc(ISpCFGInterpreterSite*, UInt32)
    getter add_text_replacement : Proc(ISpCFGInterpreterSite*, Win32cr::Media::Speech::SPPHRASEREPLACEMENT*, Win32cr::Foundation::HRESULT)
    getter add_property : Proc(ISpCFGInterpreterSite*, Win32cr::Media::Speech::SPPHRASEPROPERTY*, Win32cr::Foundation::HRESULT)
    getter get_resource_value : Proc(ISpCFGInterpreterSite*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_text_replacement, @add_property, @get_resource_value)
    end
  end

  @[Extern]
  struct ISpCFGInterpreterSite
    GUID = LibC::GUID.new(0x6a6ffad8_u32, 0x78b6_u16, 0x473d_u16, StaticArray[0xb8_u8, 0x44_u8, 0x98_u8, 0x15_u8, 0x2e_u8, 0x4f_u8, 0xb1_u8, 0x6b_u8])
    getter lpVtbl : ISpCFGInterpreterSiteVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpCFGInterpreterSite*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpCFGInterpreterSite*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpCFGInterpreterSite*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_text_replacement(this : ISpCFGInterpreterSite*, pReplace : Win32cr::Media::Speech::SPPHRASEREPLACEMENT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_text_replacement.call(this, pReplace)
    end
    def add_property(this : ISpCFGInterpreterSite*, pProperty : Win32cr::Media::Speech::SPPHRASEPROPERTY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_property.call(this, pProperty)
    end
    def get_resource_value(this : ISpCFGInterpreterSite*, pszResourceName : Win32cr::Foundation::PWSTR, ppCoMemResource : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_value.call(this, pszResourceName, ppCoMemResource)
    end

  end

  @[Extern]
  struct ISpCFGInterpreterVtable
    getter query_interface : Proc(ISpCFGInterpreter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpCFGInterpreter*, UInt32)
    getter release : Proc(ISpCFGInterpreter*, UInt32)
    getter init_grammar : Proc(ISpCFGInterpreter*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter interpret : Proc(ISpCFGInterpreter*, Void*, UInt32, UInt32, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @init_grammar, @interpret)
    end
  end

  @[Extern]
  struct ISpCFGInterpreter
    GUID = LibC::GUID.new(0xf3d3f926_u32, 0x11fc_u16, 0x11d3_u16, StaticArray[0xbb_u8, 0x97_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xe6_u8, 0xc0_u8])
    getter lpVtbl : ISpCFGInterpreterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpCFGInterpreter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpCFGInterpreter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpCFGInterpreter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def init_grammar(this : ISpCFGInterpreter*, pszGrammarName : Win32cr::Foundation::PWSTR, pvGrammarData : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_grammar.call(this, pszGrammarName, pvGrammarData)
    end
    def interpret(this : ISpCFGInterpreter*, pPhrase : Void*, ulFirstElement : UInt32, ulCountOfElements : UInt32, pSite : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.interpret.call(this, pPhrase, ulFirstElement, ulCountOfElements, pSite)
    end

  end

  @[Extern]
  struct ISpSREngineSiteVtable
    getter query_interface : Proc(ISpSREngineSite*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpSREngineSite*, UInt32)
    getter release : Proc(ISpSREngineSite*, UInt32)
    getter read : Proc(ISpSREngineSite*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter data_available : Proc(ISpSREngineSite*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_buffer_notify_size : Proc(ISpSREngineSite*, UInt32, Win32cr::Foundation::HRESULT)
    getter parse_from_transitions : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPPARSEINFO*, Void**, Win32cr::Foundation::HRESULT)
    getter recognition : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPRECORESULTINFO*, Win32cr::Foundation::HRESULT)
    getter add_event : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPEVENT*, Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, Win32cr::Foundation::HRESULT)
    getter synchronize : Proc(ISpSREngineSite*, UInt64, Win32cr::Foundation::HRESULT)
    getter get_word_info : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPWORDENTRY*, Win32cr::Media::Speech::SPWORDINFOOPT, Win32cr::Foundation::HRESULT)
    getter set_word_client_context : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPWORDHANDLE, Void*, Win32cr::Foundation::HRESULT)
    getter get_rule_info : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPRULEENTRY*, Win32cr::Media::Speech::SPRULEINFOOPT, Win32cr::Foundation::HRESULT)
    getter set_rule_client_context : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPRULEHANDLE, Void*, Win32cr::Foundation::HRESULT)
    getter get_state_info : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEINFO*, Win32cr::Foundation::HRESULT)
    getter get_resource : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPRULEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_transition_property : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPTRANSITIONID, Win32cr::Media::Speech::SPTRANSITIONPROPERTY**, Win32cr::Foundation::HRESULT)
    getter is_alternate : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPRULEHANDLE, Win32cr::Media::Speech::SPRULEHANDLE, Win32cr::Foundation::HRESULT)
    getter get_max_alternates : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPRULEHANDLE, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_context_max_alternates : Proc(ISpSREngineSite*, Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, UInt32*, Win32cr::Foundation::HRESULT)
    getter update_reco_pos : Proc(ISpSREngineSite*, UInt64, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @data_available, @set_buffer_notify_size, @parse_from_transitions, @recognition, @add_event, @synchronize, @get_word_info, @set_word_client_context, @get_rule_info, @set_rule_client_context, @get_state_info, @get_resource, @get_transition_property, @is_alternate, @get_max_alternates, @get_context_max_alternates, @update_reco_pos)
    end
  end

  @[Extern]
  struct ISpSREngineSite
    GUID = LibC::GUID.new(0x3b414aec_u32, 0x720c_u16, 0x4883_u16, StaticArray[0xb9_u8, 0xef_u8, 0x17_u8, 0x8c_u8, 0xd3_u8, 0x94_u8, 0xfb_u8, 0x3a_u8])
    getter lpVtbl : ISpSREngineSiteVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpSREngineSite*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpSREngineSite*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpSREngineSite*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ISpSREngineSite*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def data_available(this : ISpSREngineSite*, pcb : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.data_available.call(this, pcb)
    end
    def set_buffer_notify_size(this : ISpSREngineSite*, cbSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_buffer_notify_size.call(this, cbSize)
    end
    def parse_from_transitions(this : ISpSREngineSite*, pParseInfo : Win32cr::Media::Speech::SPPARSEINFO*, ppNewPhrase : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.parse_from_transitions.call(this, pParseInfo, ppNewPhrase)
    end
    def recognition(this : ISpSREngineSite*, pResultInfo : Win32cr::Media::Speech::SPRECORESULTINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.recognition.call(this, pResultInfo)
    end
    def add_event(this : ISpSREngineSite*, pEvent : Win32cr::Media::Speech::SPEVENT*, hSAPIRecoContext : Win32cr::Media::Speech::SPRECOCONTEXTHANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_event.call(this, pEvent, hSAPIRecoContext)
    end
    def synchronize(this : ISpSREngineSite*, ullProcessedThruPos : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.synchronize.call(this, ullProcessedThruPos)
    end
    def get_word_info(this : ISpSREngineSite*, pWordEntry : Win32cr::Media::Speech::SPWORDENTRY*, options : Win32cr::Media::Speech::SPWORDINFOOPT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_word_info.call(this, pWordEntry, options)
    end
    def set_word_client_context(this : ISpSREngineSite*, hWord : Win32cr::Media::Speech::SPWORDHANDLE, pvClientContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_word_client_context.call(this, hWord, pvClientContext)
    end
    def get_rule_info(this : ISpSREngineSite*, pRuleEntry : Win32cr::Media::Speech::SPRULEENTRY*, options : Win32cr::Media::Speech::SPRULEINFOOPT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rule_info.call(this, pRuleEntry, options)
    end
    def set_rule_client_context(this : ISpSREngineSite*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, pvClientContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rule_client_context.call(this, hRule, pvClientContext)
    end
    def get_state_info(this : ISpSREngineSite*, hState : Win32cr::Media::Speech::SPSTATEHANDLE, pStateInfo : Win32cr::Media::Speech::SPSTATEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_state_info.call(this, hState, pStateInfo)
    end
    def get_resource(this : ISpSREngineSite*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, pszResourceName : Win32cr::Foundation::PWSTR, ppCoMemResource : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource.call(this, hRule, pszResourceName, ppCoMemResource)
    end
    def get_transition_property(this : ISpSREngineSite*, id : Win32cr::Media::Speech::SPTRANSITIONID, ppCoMemProperty : Win32cr::Media::Speech::SPTRANSITIONPROPERTY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_transition_property.call(this, id, ppCoMemProperty)
    end
    def is_alternate(this : ISpSREngineSite*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, hAltRule : Win32cr::Media::Speech::SPRULEHANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_alternate.call(this, hRule, hAltRule)
    end
    def get_max_alternates(this : ISpSREngineSite*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, pulNumAlts : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_max_alternates.call(this, hRule, pulNumAlts)
    end
    def get_context_max_alternates(this : ISpSREngineSite*, hContext : Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, pulNumAlts : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_context_max_alternates.call(this, hContext, pulNumAlts)
    end
    def update_reco_pos(this : ISpSREngineSite*, ullCurrentRecoPos : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_reco_pos.call(this, ullCurrentRecoPos)
    end

  end

  @[Extern]
  struct ISpSREngineSite2Vtable
    getter query_interface : Proc(ISpSREngineSite2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpSREngineSite2*, UInt32)
    getter release : Proc(ISpSREngineSite2*, UInt32)
    getter read : Proc(ISpSREngineSite2*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter data_available : Proc(ISpSREngineSite2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_buffer_notify_size : Proc(ISpSREngineSite2*, UInt32, Win32cr::Foundation::HRESULT)
    getter parse_from_transitions : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPPARSEINFO*, Void**, Win32cr::Foundation::HRESULT)
    getter recognition : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPRECORESULTINFO*, Win32cr::Foundation::HRESULT)
    getter add_event : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPEVENT*, Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, Win32cr::Foundation::HRESULT)
    getter synchronize : Proc(ISpSREngineSite2*, UInt64, Win32cr::Foundation::HRESULT)
    getter get_word_info : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPWORDENTRY*, Win32cr::Media::Speech::SPWORDINFOOPT, Win32cr::Foundation::HRESULT)
    getter set_word_client_context : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPWORDHANDLE, Void*, Win32cr::Foundation::HRESULT)
    getter get_rule_info : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPRULEENTRY*, Win32cr::Media::Speech::SPRULEINFOOPT, Win32cr::Foundation::HRESULT)
    getter set_rule_client_context : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPRULEHANDLE, Void*, Win32cr::Foundation::HRESULT)
    getter get_state_info : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPSTATEHANDLE, Win32cr::Media::Speech::SPSTATEINFO*, Win32cr::Foundation::HRESULT)
    getter get_resource : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPRULEHANDLE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_transition_property : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPTRANSITIONID, Win32cr::Media::Speech::SPTRANSITIONPROPERTY**, Win32cr::Foundation::HRESULT)
    getter is_alternate : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPRULEHANDLE, Win32cr::Media::Speech::SPRULEHANDLE, Win32cr::Foundation::HRESULT)
    getter get_max_alternates : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPRULEHANDLE, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_context_max_alternates : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, UInt32*, Win32cr::Foundation::HRESULT)
    getter update_reco_pos : Proc(ISpSREngineSite2*, UInt64, Win32cr::Foundation::HRESULT)
    getter add_event_ex : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPEVENTEX*, Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, Win32cr::Foundation::HRESULT)
    getter update_reco_pos_ex : Proc(ISpSREngineSite2*, UInt64, UInt64, Win32cr::Foundation::HRESULT)
    getter get_rule_transition : Proc(ISpSREngineSite2*, UInt32, UInt32, Win32cr::Media::Speech::SPTRANSITIONENTRY*, Win32cr::Foundation::HRESULT)
    getter recognition_ex : Proc(ISpSREngineSite2*, Win32cr::Media::Speech::SPRECORESULTINFOEX*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @data_available, @set_buffer_notify_size, @parse_from_transitions, @recognition, @add_event, @synchronize, @get_word_info, @set_word_client_context, @get_rule_info, @set_rule_client_context, @get_state_info, @get_resource, @get_transition_property, @is_alternate, @get_max_alternates, @get_context_max_alternates, @update_reco_pos, @add_event_ex, @update_reco_pos_ex, @get_rule_transition, @recognition_ex)
    end
  end

  @[Extern]
  struct ISpSREngineSite2
    GUID = LibC::GUID.new(0x7bc6e012_u32, 0x684a_u16, 0x493e_u16, StaticArray[0xbd_u8, 0xd4_u8, 0x2b_u8, 0xf5_u8, 0xfb_u8, 0xf4_u8, 0x8c_u8, 0xfe_u8])
    getter lpVtbl : ISpSREngineSite2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpSREngineSite2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpSREngineSite2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpSREngineSite2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ISpSREngineSite2*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def data_available(this : ISpSREngineSite2*, pcb : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.data_available.call(this, pcb)
    end
    def set_buffer_notify_size(this : ISpSREngineSite2*, cbSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_buffer_notify_size.call(this, cbSize)
    end
    def parse_from_transitions(this : ISpSREngineSite2*, pParseInfo : Win32cr::Media::Speech::SPPARSEINFO*, ppNewPhrase : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.parse_from_transitions.call(this, pParseInfo, ppNewPhrase)
    end
    def recognition(this : ISpSREngineSite2*, pResultInfo : Win32cr::Media::Speech::SPRECORESULTINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.recognition.call(this, pResultInfo)
    end
    def add_event(this : ISpSREngineSite2*, pEvent : Win32cr::Media::Speech::SPEVENT*, hSAPIRecoContext : Win32cr::Media::Speech::SPRECOCONTEXTHANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_event.call(this, pEvent, hSAPIRecoContext)
    end
    def synchronize(this : ISpSREngineSite2*, ullProcessedThruPos : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.synchronize.call(this, ullProcessedThruPos)
    end
    def get_word_info(this : ISpSREngineSite2*, pWordEntry : Win32cr::Media::Speech::SPWORDENTRY*, options : Win32cr::Media::Speech::SPWORDINFOOPT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_word_info.call(this, pWordEntry, options)
    end
    def set_word_client_context(this : ISpSREngineSite2*, hWord : Win32cr::Media::Speech::SPWORDHANDLE, pvClientContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_word_client_context.call(this, hWord, pvClientContext)
    end
    def get_rule_info(this : ISpSREngineSite2*, pRuleEntry : Win32cr::Media::Speech::SPRULEENTRY*, options : Win32cr::Media::Speech::SPRULEINFOOPT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rule_info.call(this, pRuleEntry, options)
    end
    def set_rule_client_context(this : ISpSREngineSite2*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, pvClientContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rule_client_context.call(this, hRule, pvClientContext)
    end
    def get_state_info(this : ISpSREngineSite2*, hState : Win32cr::Media::Speech::SPSTATEHANDLE, pStateInfo : Win32cr::Media::Speech::SPSTATEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_state_info.call(this, hState, pStateInfo)
    end
    def get_resource(this : ISpSREngineSite2*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, pszResourceName : Win32cr::Foundation::PWSTR, ppCoMemResource : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource.call(this, hRule, pszResourceName, ppCoMemResource)
    end
    def get_transition_property(this : ISpSREngineSite2*, id : Win32cr::Media::Speech::SPTRANSITIONID, ppCoMemProperty : Win32cr::Media::Speech::SPTRANSITIONPROPERTY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_transition_property.call(this, id, ppCoMemProperty)
    end
    def is_alternate(this : ISpSREngineSite2*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, hAltRule : Win32cr::Media::Speech::SPRULEHANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_alternate.call(this, hRule, hAltRule)
    end
    def get_max_alternates(this : ISpSREngineSite2*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, pulNumAlts : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_max_alternates.call(this, hRule, pulNumAlts)
    end
    def get_context_max_alternates(this : ISpSREngineSite2*, hContext : Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, pulNumAlts : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_context_max_alternates.call(this, hContext, pulNumAlts)
    end
    def update_reco_pos(this : ISpSREngineSite2*, ullCurrentRecoPos : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_reco_pos.call(this, ullCurrentRecoPos)
    end
    def add_event_ex(this : ISpSREngineSite2*, pEvent : Win32cr::Media::Speech::SPEVENTEX*, hSAPIRecoContext : Win32cr::Media::Speech::SPRECOCONTEXTHANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_event_ex.call(this, pEvent, hSAPIRecoContext)
    end
    def update_reco_pos_ex(this : ISpSREngineSite2*, ullCurrentRecoPos : UInt64, ullCurrentRecoTime : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_reco_pos_ex.call(this, ullCurrentRecoPos, ullCurrentRecoTime)
    end
    def get_rule_transition(this : ISpSREngineSite2*, ulGrammarID : UInt32, rule_index : UInt32, pTrans : Win32cr::Media::Speech::SPTRANSITIONENTRY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rule_transition.call(this, ulGrammarID, rule_index, pTrans)
    end
    def recognition_ex(this : ISpSREngineSite2*, pResultInfo : Win32cr::Media::Speech::SPRECORESULTINFOEX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.recognition_ex.call(this, pResultInfo)
    end

  end

  @[Extern]
  struct ISpSREngineVtable
    getter query_interface : Proc(ISpSREngine*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpSREngine*, UInt32)
    getter release : Proc(ISpSREngine*, UInt32)
    getter set_site : Proc(ISpSREngine*, Void*, Win32cr::Foundation::HRESULT)
    getter get_input_audio_format : Proc(ISpSREngine*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter recognize_stream : Proc(ISpSREngine*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HANDLE, Win32cr::Foundation::BOOL, Win32cr::Foundation::BOOL, Void*, Win32cr::Foundation::HRESULT)
    getter set_reco_profile : Proc(ISpSREngine*, Void*, Win32cr::Foundation::HRESULT)
    getter on_create_grammar : Proc(ISpSREngine*, Void*, Win32cr::Media::Speech::SPGRAMMARHANDLE, Void**, Win32cr::Foundation::HRESULT)
    getter on_delete_grammar : Proc(ISpSREngine*, Void*, Win32cr::Foundation::HRESULT)
    getter load_proprietary_grammar : Proc(ISpSREngine*, Void*, LibC::GUID*, Win32cr::Foundation::PWSTR, Void*, UInt32, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::HRESULT)
    getter unload_proprietary_grammar : Proc(ISpSREngine*, Void*, Win32cr::Foundation::HRESULT)
    getter set_proprietary_rule_state : Proc(ISpSREngine*, Void*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Media::Speech::SPRULESTATE, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_proprietary_rule_id_state : Proc(ISpSREngine*, Void*, UInt32, Win32cr::Media::Speech::SPRULESTATE, Win32cr::Foundation::HRESULT)
    getter load_slm : Proc(ISpSREngine*, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter unload_slm : Proc(ISpSREngine*, Void*, Win32cr::Foundation::HRESULT)
    getter set_slm_state : Proc(ISpSREngine*, Void*, Win32cr::Media::Speech::SPRULESTATE, Win32cr::Foundation::HRESULT)
    getter set_word_sequence_data : Proc(ISpSREngine*, Void*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Media::Speech::SPTEXTSELECTIONINFO*, Win32cr::Foundation::HRESULT)
    getter set_text_selection : Proc(ISpSREngine*, Void*, Win32cr::Media::Speech::SPTEXTSELECTIONINFO*, Win32cr::Foundation::HRESULT)
    getter is_pronounceable : Proc(ISpSREngine*, Void*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPWORDPRONOUNCEABLE*, Win32cr::Foundation::HRESULT)
    getter on_create_reco_context : Proc(ISpSREngine*, Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, Void**, Win32cr::Foundation::HRESULT)
    getter on_delete_reco_context : Proc(ISpSREngine*, Void*, Win32cr::Foundation::HRESULT)
    getter private_call : Proc(ISpSREngine*, Void*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_adaptation_data : Proc(ISpSREngine*, Void*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter set_property_num : Proc(ISpSREngine*, Win32cr::Media::Speech::SPPROPSRC, Void*, Win32cr::Foundation::PWSTR, Int32, Win32cr::Foundation::HRESULT)
    getter get_property_num : Proc(ISpSREngine*, Win32cr::Media::Speech::SPPROPSRC, Void*, Win32cr::Foundation::PWSTR, Int32*, Win32cr::Foundation::HRESULT)
    getter set_property_string : Proc(ISpSREngine*, Win32cr::Media::Speech::SPPROPSRC, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_property_string : Proc(ISpSREngine*, Win32cr::Media::Speech::SPPROPSRC, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_grammar_state : Proc(ISpSREngine*, Void*, Win32cr::Media::Speech::SPGRAMMARSTATE, Win32cr::Foundation::HRESULT)
    getter word_notify : Proc(ISpSREngine*, Win32cr::Media::Speech::SPCFGNOTIFY, UInt32, Win32cr::Media::Speech::SPWORDENTRY*, Win32cr::Foundation::HRESULT)
    getter rule_notify : Proc(ISpSREngine*, Win32cr::Media::Speech::SPCFGNOTIFY, UInt32, Win32cr::Media::Speech::SPRULEENTRY*, Win32cr::Foundation::HRESULT)
    getter private_call_ex : Proc(ISpSREngine*, Void*, Void*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_context_state : Proc(ISpSREngine*, Void*, Win32cr::Media::Speech::SPCONTEXTSTATE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_site, @get_input_audio_format, @recognize_stream, @set_reco_profile, @on_create_grammar, @on_delete_grammar, @load_proprietary_grammar, @unload_proprietary_grammar, @set_proprietary_rule_state, @set_proprietary_rule_id_state, @load_slm, @unload_slm, @set_slm_state, @set_word_sequence_data, @set_text_selection, @is_pronounceable, @on_create_reco_context, @on_delete_reco_context, @private_call, @set_adaptation_data, @set_property_num, @get_property_num, @set_property_string, @get_property_string, @set_grammar_state, @word_notify, @rule_notify, @private_call_ex, @set_context_state)
    end
  end

  @[Extern]
  struct ISpSREngine
    GUID = LibC::GUID.new(0x2f472991_u32, 0x854b_u16, 0x4465_u16, StaticArray[0xb6_u8, 0x13_u8, 0xfb_u8, 0xaf_u8, 0xb3_u8, 0xad_u8, 0x8e_u8, 0xd8_u8])
    getter lpVtbl : ISpSREngineVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpSREngine*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpSREngine*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpSREngine*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_site(this : ISpSREngine*, pSite : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_site.call(this, pSite)
    end
    def get_input_audio_format(this : ISpSREngine*, pguidSourceFormatId : LibC::GUID*, pSourceWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*, pguidDesiredFormatId : LibC::GUID*, ppCoMemDesiredWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_audio_format.call(this, pguidSourceFormatId, pSourceWaveFormatEx, pguidDesiredFormatId, ppCoMemDesiredWaveFormatEx)
    end
    def recognize_stream(this : ISpSREngine*, rguidFmtId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*, hRequestSync : Win32cr::Foundation::HANDLE, hDataAvailable : Win32cr::Foundation::HANDLE, hExit : Win32cr::Foundation::HANDLE, fNewAudioStream : Win32cr::Foundation::BOOL, fRealTimeAudio : Win32cr::Foundation::BOOL, pAudioObjectToken : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.recognize_stream.call(this, rguidFmtId, pWaveFormatEx, hRequestSync, hDataAvailable, hExit, fNewAudioStream, fRealTimeAudio, pAudioObjectToken)
    end
    def set_reco_profile(this : ISpSREngine*, pProfile : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_reco_profile.call(this, pProfile)
    end
    def on_create_grammar(this : ISpSREngine*, pvEngineRecoContext : Void*, hSAPIGrammar : Win32cr::Media::Speech::SPGRAMMARHANDLE, ppvEngineGrammarContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_create_grammar.call(this, pvEngineRecoContext, hSAPIGrammar, ppvEngineGrammarContext)
    end
    def on_delete_grammar(this : ISpSREngine*, pvEngineGrammar : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_delete_grammar.call(this, pvEngineGrammar)
    end
    def load_proprietary_grammar(this : ISpSREngine*, pvEngineGrammar : Void*, rguidParam : LibC::GUID*, pszStringParam : Win32cr::Foundation::PWSTR, pvDataParam : Void*, ulDataSize : UInt32, options : Win32cr::Media::Speech::SPLOADOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_proprietary_grammar.call(this, pvEngineGrammar, rguidParam, pszStringParam, pvDataParam, ulDataSize, options)
    end
    def unload_proprietary_grammar(this : ISpSREngine*, pvEngineGrammar : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unload_proprietary_grammar.call(this, pvEngineGrammar)
    end
    def set_proprietary_rule_state(this : ISpSREngine*, pvEngineGrammar : Void*, pszName : Win32cr::Foundation::PWSTR, pReserved : Void*, new_state : Win32cr::Media::Speech::SPRULESTATE, pcRulesChanged : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_proprietary_rule_state.call(this, pvEngineGrammar, pszName, pReserved, new_state, pcRulesChanged)
    end
    def set_proprietary_rule_id_state(this : ISpSREngine*, pvEngineGrammar : Void*, dwRuleId : UInt32, new_state : Win32cr::Media::Speech::SPRULESTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_proprietary_rule_id_state.call(this, pvEngineGrammar, dwRuleId, new_state)
    end
    def load_slm(this : ISpSREngine*, pvEngineGrammar : Void*, pszTopicName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_slm.call(this, pvEngineGrammar, pszTopicName)
    end
    def unload_slm(this : ISpSREngine*, pvEngineGrammar : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unload_slm.call(this, pvEngineGrammar)
    end
    def set_slm_state(this : ISpSREngine*, pvEngineGrammar : Void*, new_state : Win32cr::Media::Speech::SPRULESTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_slm_state.call(this, pvEngineGrammar, new_state)
    end
    def set_word_sequence_data(this : ISpSREngine*, pvEngineGrammar : Void*, pText : Win32cr::Foundation::PWSTR, cchText : UInt32, pInfo : Win32cr::Media::Speech::SPTEXTSELECTIONINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_word_sequence_data.call(this, pvEngineGrammar, pText, cchText, pInfo)
    end
    def set_text_selection(this : ISpSREngine*, pvEngineGrammar : Void*, pInfo : Win32cr::Media::Speech::SPTEXTSELECTIONINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_text_selection.call(this, pvEngineGrammar, pInfo)
    end
    def is_pronounceable(this : ISpSREngine*, pvEngineGrammar : Void*, pszWord : Win32cr::Foundation::PWSTR, pWordPronounceable : Win32cr::Media::Speech::SPWORDPRONOUNCEABLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_pronounceable.call(this, pvEngineGrammar, pszWord, pWordPronounceable)
    end
    def on_create_reco_context(this : ISpSREngine*, hSAPIRecoContext : Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, ppvEngineContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_create_reco_context.call(this, hSAPIRecoContext, ppvEngineContext)
    end
    def on_delete_reco_context(this : ISpSREngine*, pvEngineContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_delete_reco_context.call(this, pvEngineContext)
    end
    def private_call(this : ISpSREngine*, pvEngineContext : Void*, pCallFrame : Void*, ulCallFrameSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.private_call.call(this, pvEngineContext, pCallFrame, ulCallFrameSize)
    end
    def set_adaptation_data(this : ISpSREngine*, pvEngineContext : Void*, pAdaptationData : Win32cr::Foundation::PWSTR, cch : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_adaptation_data.call(this, pvEngineContext, pAdaptationData, cch)
    end
    def set_property_num(this : ISpSREngine*, eSrc : Win32cr::Media::Speech::SPPROPSRC, pvSrcObj : Void*, pName : Win32cr::Foundation::PWSTR, lValue : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_num.call(this, eSrc, pvSrcObj, pName, lValue)
    end
    def get_property_num(this : ISpSREngine*, eSrc : Win32cr::Media::Speech::SPPROPSRC, pvSrcObj : Void*, pName : Win32cr::Foundation::PWSTR, lValue : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_num.call(this, eSrc, pvSrcObj, pName, lValue)
    end
    def set_property_string(this : ISpSREngine*, eSrc : Win32cr::Media::Speech::SPPROPSRC, pvSrcObj : Void*, pName : Win32cr::Foundation::PWSTR, pValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_string.call(this, eSrc, pvSrcObj, pName, pValue)
    end
    def get_property_string(this : ISpSREngine*, eSrc : Win32cr::Media::Speech::SPPROPSRC, pvSrcObj : Void*, pName : Win32cr::Foundation::PWSTR, ppCoMemValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_string.call(this, eSrc, pvSrcObj, pName, ppCoMemValue)
    end
    def set_grammar_state(this : ISpSREngine*, pvEngineGrammar : Void*, eGrammarState : Win32cr::Media::Speech::SPGRAMMARSTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_grammar_state.call(this, pvEngineGrammar, eGrammarState)
    end
    def word_notify(this : ISpSREngine*, action : Win32cr::Media::Speech::SPCFGNOTIFY, cWords : UInt32, pWords : Win32cr::Media::Speech::SPWORDENTRY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.word_notify.call(this, action, cWords, pWords)
    end
    def rule_notify(this : ISpSREngine*, action : Win32cr::Media::Speech::SPCFGNOTIFY, cRules : UInt32, pRules : Win32cr::Media::Speech::SPRULEENTRY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.rule_notify.call(this, action, cRules, pRules)
    end
    def private_call_ex(this : ISpSREngine*, pvEngineContext : Void*, pInCallFrame : Void*, ulInCallFrameSize : UInt32, ppvCoMemResponse : Void**, pulResponseSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.private_call_ex.call(this, pvEngineContext, pInCallFrame, ulInCallFrameSize, ppvCoMemResponse, pulResponseSize)
    end
    def set_context_state(this : ISpSREngine*, pvEngineContext : Void*, eContextState : Win32cr::Media::Speech::SPCONTEXTSTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_context_state.call(this, pvEngineContext, eContextState)
    end

  end

  @[Extern]
  struct ISpSREngine2Vtable
    getter query_interface : Proc(ISpSREngine2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpSREngine2*, UInt32)
    getter release : Proc(ISpSREngine2*, UInt32)
    getter set_site : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::HRESULT)
    getter get_input_audio_format : Proc(ISpSREngine2*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter recognize_stream : Proc(ISpSREngine2*, LibC::GUID*, Win32cr::Media::Audio::WAVEFORMATEX*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HANDLE, Win32cr::Foundation::BOOL, Win32cr::Foundation::BOOL, Void*, Win32cr::Foundation::HRESULT)
    getter set_reco_profile : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::HRESULT)
    getter on_create_grammar : Proc(ISpSREngine2*, Void*, Win32cr::Media::Speech::SPGRAMMARHANDLE, Void**, Win32cr::Foundation::HRESULT)
    getter on_delete_grammar : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::HRESULT)
    getter load_proprietary_grammar : Proc(ISpSREngine2*, Void*, LibC::GUID*, Win32cr::Foundation::PWSTR, Void*, UInt32, Win32cr::Media::Speech::SPLOADOPTIONS, Win32cr::Foundation::HRESULT)
    getter unload_proprietary_grammar : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_proprietary_rule_state : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Media::Speech::SPRULESTATE, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_proprietary_rule_id_state : Proc(ISpSREngine2*, Void*, UInt32, Win32cr::Media::Speech::SPRULESTATE, Win32cr::Foundation::HRESULT)
    getter load_slm : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter unload_slm : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_slm_state : Proc(ISpSREngine2*, Void*, Win32cr::Media::Speech::SPRULESTATE, Win32cr::Foundation::HRESULT)
    getter set_word_sequence_data : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Media::Speech::SPTEXTSELECTIONINFO*, Win32cr::Foundation::HRESULT)
    getter set_text_selection : Proc(ISpSREngine2*, Void*, Win32cr::Media::Speech::SPTEXTSELECTIONINFO*, Win32cr::Foundation::HRESULT)
    getter is_pronounceable : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPWORDPRONOUNCEABLE*, Win32cr::Foundation::HRESULT)
    getter on_create_reco_context : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, Void**, Win32cr::Foundation::HRESULT)
    getter on_delete_reco_context : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::HRESULT)
    getter private_call : Proc(ISpSREngine2*, Void*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_adaptation_data : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter set_property_num : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPPROPSRC, Void*, Win32cr::Foundation::PWSTR, Int32, Win32cr::Foundation::HRESULT)
    getter get_property_num : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPPROPSRC, Void*, Win32cr::Foundation::PWSTR, Int32*, Win32cr::Foundation::HRESULT)
    getter set_property_string : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPPROPSRC, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_property_string : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPPROPSRC, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_grammar_state : Proc(ISpSREngine2*, Void*, Win32cr::Media::Speech::SPGRAMMARSTATE, Win32cr::Foundation::HRESULT)
    getter word_notify : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPCFGNOTIFY, UInt32, Win32cr::Media::Speech::SPWORDENTRY*, Win32cr::Foundation::HRESULT)
    getter rule_notify : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPCFGNOTIFY, UInt32, Win32cr::Media::Speech::SPRULEENTRY*, Win32cr::Foundation::HRESULT)
    getter private_call_ex : Proc(ISpSREngine2*, Void*, Void*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_context_state : Proc(ISpSREngine2*, Void*, Win32cr::Media::Speech::SPCONTEXTSTATE, Win32cr::Foundation::HRESULT)
    getter private_call_immediate : Proc(ISpSREngine2*, Void*, Void*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_adaptation_data2 : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPADAPTATIONSETTINGS, Win32cr::Media::Speech::SPADAPTATIONRELEVANCE, Win32cr::Foundation::HRESULT)
    getter set_grammar_prefix : Proc(ISpSREngine2*, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_rule_priority : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPRULEHANDLE, Void*, Int32, Win32cr::Foundation::HRESULT)
    getter emulate_recognition : Proc(ISpSREngine2*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_slm_weight : Proc(ISpSREngine2*, Void*, Float32, Win32cr::Foundation::HRESULT)
    getter set_rule_weight : Proc(ISpSREngine2*, Win32cr::Media::Speech::SPRULEHANDLE, Void*, Float32, Win32cr::Foundation::HRESULT)
    getter set_training_state : Proc(ISpSREngine2*, Win32cr::Foundation::BOOL, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter reset_acoustic_model_adaptation : Proc(ISpSREngine2*, Win32cr::Foundation::HRESULT)
    getter on_load_cfg : Proc(ISpSREngine2*, Void*, Win32cr::Media::Speech::SPBINARYGRAMMAR*, UInt32, Win32cr::Foundation::HRESULT)
    getter on_unload_cfg : Proc(ISpSREngine2*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_site, @get_input_audio_format, @recognize_stream, @set_reco_profile, @on_create_grammar, @on_delete_grammar, @load_proprietary_grammar, @unload_proprietary_grammar, @set_proprietary_rule_state, @set_proprietary_rule_id_state, @load_slm, @unload_slm, @set_slm_state, @set_word_sequence_data, @set_text_selection, @is_pronounceable, @on_create_reco_context, @on_delete_reco_context, @private_call, @set_adaptation_data, @set_property_num, @get_property_num, @set_property_string, @get_property_string, @set_grammar_state, @word_notify, @rule_notify, @private_call_ex, @set_context_state, @private_call_immediate, @set_adaptation_data2, @set_grammar_prefix, @set_rule_priority, @emulate_recognition, @set_slm_weight, @set_rule_weight, @set_training_state, @reset_acoustic_model_adaptation, @on_load_cfg, @on_unload_cfg)
    end
  end

  @[Extern]
  struct ISpSREngine2
    GUID = LibC::GUID.new(0x7ba627d8_u32, 0x33f9_u16, 0x4375_u16, StaticArray[0x90_u8, 0xc5_u8, 0x99_u8, 0x85_u8, 0xae_u8, 0xe5_u8, 0xed_u8, 0xe5_u8])
    getter lpVtbl : ISpSREngine2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpSREngine2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpSREngine2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpSREngine2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_site(this : ISpSREngine2*, pSite : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_site.call(this, pSite)
    end
    def get_input_audio_format(this : ISpSREngine2*, pguidSourceFormatId : LibC::GUID*, pSourceWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*, pguidDesiredFormatId : LibC::GUID*, ppCoMemDesiredWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_audio_format.call(this, pguidSourceFormatId, pSourceWaveFormatEx, pguidDesiredFormatId, ppCoMemDesiredWaveFormatEx)
    end
    def recognize_stream(this : ISpSREngine2*, rguidFmtId : LibC::GUID*, pWaveFormatEx : Win32cr::Media::Audio::WAVEFORMATEX*, hRequestSync : Win32cr::Foundation::HANDLE, hDataAvailable : Win32cr::Foundation::HANDLE, hExit : Win32cr::Foundation::HANDLE, fNewAudioStream : Win32cr::Foundation::BOOL, fRealTimeAudio : Win32cr::Foundation::BOOL, pAudioObjectToken : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.recognize_stream.call(this, rguidFmtId, pWaveFormatEx, hRequestSync, hDataAvailable, hExit, fNewAudioStream, fRealTimeAudio, pAudioObjectToken)
    end
    def set_reco_profile(this : ISpSREngine2*, pProfile : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_reco_profile.call(this, pProfile)
    end
    def on_create_grammar(this : ISpSREngine2*, pvEngineRecoContext : Void*, hSAPIGrammar : Win32cr::Media::Speech::SPGRAMMARHANDLE, ppvEngineGrammarContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_create_grammar.call(this, pvEngineRecoContext, hSAPIGrammar, ppvEngineGrammarContext)
    end
    def on_delete_grammar(this : ISpSREngine2*, pvEngineGrammar : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_delete_grammar.call(this, pvEngineGrammar)
    end
    def load_proprietary_grammar(this : ISpSREngine2*, pvEngineGrammar : Void*, rguidParam : LibC::GUID*, pszStringParam : Win32cr::Foundation::PWSTR, pvDataParam : Void*, ulDataSize : UInt32, options : Win32cr::Media::Speech::SPLOADOPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_proprietary_grammar.call(this, pvEngineGrammar, rguidParam, pszStringParam, pvDataParam, ulDataSize, options)
    end
    def unload_proprietary_grammar(this : ISpSREngine2*, pvEngineGrammar : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unload_proprietary_grammar.call(this, pvEngineGrammar)
    end
    def set_proprietary_rule_state(this : ISpSREngine2*, pvEngineGrammar : Void*, pszName : Win32cr::Foundation::PWSTR, pReserved : Void*, new_state : Win32cr::Media::Speech::SPRULESTATE, pcRulesChanged : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_proprietary_rule_state.call(this, pvEngineGrammar, pszName, pReserved, new_state, pcRulesChanged)
    end
    def set_proprietary_rule_id_state(this : ISpSREngine2*, pvEngineGrammar : Void*, dwRuleId : UInt32, new_state : Win32cr::Media::Speech::SPRULESTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_proprietary_rule_id_state.call(this, pvEngineGrammar, dwRuleId, new_state)
    end
    def load_slm(this : ISpSREngine2*, pvEngineGrammar : Void*, pszTopicName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_slm.call(this, pvEngineGrammar, pszTopicName)
    end
    def unload_slm(this : ISpSREngine2*, pvEngineGrammar : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unload_slm.call(this, pvEngineGrammar)
    end
    def set_slm_state(this : ISpSREngine2*, pvEngineGrammar : Void*, new_state : Win32cr::Media::Speech::SPRULESTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_slm_state.call(this, pvEngineGrammar, new_state)
    end
    def set_word_sequence_data(this : ISpSREngine2*, pvEngineGrammar : Void*, pText : Win32cr::Foundation::PWSTR, cchText : UInt32, pInfo : Win32cr::Media::Speech::SPTEXTSELECTIONINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_word_sequence_data.call(this, pvEngineGrammar, pText, cchText, pInfo)
    end
    def set_text_selection(this : ISpSREngine2*, pvEngineGrammar : Void*, pInfo : Win32cr::Media::Speech::SPTEXTSELECTIONINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_text_selection.call(this, pvEngineGrammar, pInfo)
    end
    def is_pronounceable(this : ISpSREngine2*, pvEngineGrammar : Void*, pszWord : Win32cr::Foundation::PWSTR, pWordPronounceable : Win32cr::Media::Speech::SPWORDPRONOUNCEABLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_pronounceable.call(this, pvEngineGrammar, pszWord, pWordPronounceable)
    end
    def on_create_reco_context(this : ISpSREngine2*, hSAPIRecoContext : Win32cr::Media::Speech::SPRECOCONTEXTHANDLE, ppvEngineContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_create_reco_context.call(this, hSAPIRecoContext, ppvEngineContext)
    end
    def on_delete_reco_context(this : ISpSREngine2*, pvEngineContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_delete_reco_context.call(this, pvEngineContext)
    end
    def private_call(this : ISpSREngine2*, pvEngineContext : Void*, pCallFrame : Void*, ulCallFrameSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.private_call.call(this, pvEngineContext, pCallFrame, ulCallFrameSize)
    end
    def set_adaptation_data(this : ISpSREngine2*, pvEngineContext : Void*, pAdaptationData : Win32cr::Foundation::PWSTR, cch : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_adaptation_data.call(this, pvEngineContext, pAdaptationData, cch)
    end
    def set_property_num(this : ISpSREngine2*, eSrc : Win32cr::Media::Speech::SPPROPSRC, pvSrcObj : Void*, pName : Win32cr::Foundation::PWSTR, lValue : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_num.call(this, eSrc, pvSrcObj, pName, lValue)
    end
    def get_property_num(this : ISpSREngine2*, eSrc : Win32cr::Media::Speech::SPPROPSRC, pvSrcObj : Void*, pName : Win32cr::Foundation::PWSTR, lValue : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_num.call(this, eSrc, pvSrcObj, pName, lValue)
    end
    def set_property_string(this : ISpSREngine2*, eSrc : Win32cr::Media::Speech::SPPROPSRC, pvSrcObj : Void*, pName : Win32cr::Foundation::PWSTR, pValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property_string.call(this, eSrc, pvSrcObj, pName, pValue)
    end
    def get_property_string(this : ISpSREngine2*, eSrc : Win32cr::Media::Speech::SPPROPSRC, pvSrcObj : Void*, pName : Win32cr::Foundation::PWSTR, ppCoMemValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_string.call(this, eSrc, pvSrcObj, pName, ppCoMemValue)
    end
    def set_grammar_state(this : ISpSREngine2*, pvEngineGrammar : Void*, eGrammarState : Win32cr::Media::Speech::SPGRAMMARSTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_grammar_state.call(this, pvEngineGrammar, eGrammarState)
    end
    def word_notify(this : ISpSREngine2*, action : Win32cr::Media::Speech::SPCFGNOTIFY, cWords : UInt32, pWords : Win32cr::Media::Speech::SPWORDENTRY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.word_notify.call(this, action, cWords, pWords)
    end
    def rule_notify(this : ISpSREngine2*, action : Win32cr::Media::Speech::SPCFGNOTIFY, cRules : UInt32, pRules : Win32cr::Media::Speech::SPRULEENTRY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.rule_notify.call(this, action, cRules, pRules)
    end
    def private_call_ex(this : ISpSREngine2*, pvEngineContext : Void*, pInCallFrame : Void*, ulInCallFrameSize : UInt32, ppvCoMemResponse : Void**, pulResponseSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.private_call_ex.call(this, pvEngineContext, pInCallFrame, ulInCallFrameSize, ppvCoMemResponse, pulResponseSize)
    end
    def set_context_state(this : ISpSREngine2*, pvEngineContext : Void*, eContextState : Win32cr::Media::Speech::SPCONTEXTSTATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_context_state.call(this, pvEngineContext, eContextState)
    end
    def private_call_immediate(this : ISpSREngine2*, pvEngineContext : Void*, pInCallFrame : Void*, ulInCallFrameSize : UInt32, ppvCoMemResponse : Void**, pulResponseSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.private_call_immediate.call(this, pvEngineContext, pInCallFrame, ulInCallFrameSize, ppvCoMemResponse, pulResponseSize)
    end
    def set_adaptation_data2(this : ISpSREngine2*, pvEngineContext : Void*, pAdaptationData : Win32cr::Foundation::PWSTR, cch : UInt32, pTopicName : Win32cr::Foundation::PWSTR, eSettings : Win32cr::Media::Speech::SPADAPTATIONSETTINGS, eRelevance : Win32cr::Media::Speech::SPADAPTATIONRELEVANCE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_adaptation_data2.call(this, pvEngineContext, pAdaptationData, cch, pTopicName, eSettings, eRelevance)
    end
    def set_grammar_prefix(this : ISpSREngine2*, pvEngineGrammar : Void*, pszPrefix : Win32cr::Foundation::PWSTR, fIsPrefixRequired : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_grammar_prefix.call(this, pvEngineGrammar, pszPrefix, fIsPrefixRequired)
    end
    def set_rule_priority(this : ISpSREngine2*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, pvClientRuleContext : Void*, nRulePriority : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rule_priority.call(this, hRule, pvClientRuleContext, nRulePriority)
    end
    def emulate_recognition(this : ISpSREngine2*, pPhrase : Void*, dwCompareFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.emulate_recognition.call(this, pPhrase, dwCompareFlags)
    end
    def set_slm_weight(this : ISpSREngine2*, pvEngineGrammar : Void*, flWeight : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_slm_weight.call(this, pvEngineGrammar, flWeight)
    end
    def set_rule_weight(this : ISpSREngine2*, hRule : Win32cr::Media::Speech::SPRULEHANDLE, pvClientRuleContext : Void*, flWeight : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rule_weight.call(this, hRule, pvClientRuleContext, flWeight)
    end
    def set_training_state(this : ISpSREngine2*, fDoingTraining : Win32cr::Foundation::BOOL, fAdaptFromTrainingData : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_training_state.call(this, fDoingTraining, fAdaptFromTrainingData)
    end
    def reset_acoustic_model_adaptation(this : ISpSREngine2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset_acoustic_model_adaptation.call(this)
    end
    def on_load_cfg(this : ISpSREngine2*, pvEngineGrammar : Void*, pGrammarData : Win32cr::Media::Speech::SPBINARYGRAMMAR*, ulGrammarID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_load_cfg.call(this, pvEngineGrammar, pGrammarData, ulGrammarID)
    end
    def on_unload_cfg(this : ISpSREngine2*, pvEngineGrammar : Void*, ulGrammarID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_unload_cfg.call(this, pvEngineGrammar, ulGrammarID)
    end

  end

  @[Extern]
  struct ISpSRAlternatesVtable
    getter query_interface : Proc(ISpSRAlternates*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpSRAlternates*, UInt32)
    getter release : Proc(ISpSRAlternates*, UInt32)
    getter get_alternates : Proc(ISpSRAlternates*, Win32cr::Media::Speech::SPPHRASEALTREQUEST*, Win32cr::Media::Speech::SPPHRASEALT**, UInt32*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpSRAlternates*, Win32cr::Media::Speech::SPPHRASEALTREQUEST*, Win32cr::Media::Speech::SPPHRASEALT*, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_alternates, @commit)
    end
  end

  @[Extern]
  struct ISpSRAlternates
    GUID = LibC::GUID.new(0xfece8294_u32, 0x2be1_u16, 0x408f_u16, StaticArray[0x8e_u8, 0x68_u8, 0x2d_u8, 0xe3_u8, 0x77_u8, 0x9_u8, 0x2f_u8, 0xe_u8])
    getter lpVtbl : ISpSRAlternatesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpSRAlternates*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpSRAlternates*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpSRAlternates*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_alternates(this : ISpSRAlternates*, pAltRequest : Win32cr::Media::Speech::SPPHRASEALTREQUEST*, ppAlts : Win32cr::Media::Speech::SPPHRASEALT**, pcAlts : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_alternates.call(this, pAltRequest, ppAlts, pcAlts)
    end
    def commit(this : ISpSRAlternates*, pAltRequest : Win32cr::Media::Speech::SPPHRASEALTREQUEST*, pAlt : Win32cr::Media::Speech::SPPHRASEALT*, ppvResultExtra : Void**, pcbResultExtra : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, pAltRequest, pAlt, ppvResultExtra, pcbResultExtra)
    end

  end

  @[Extern]
  struct ISpSRAlternates2Vtable
    getter query_interface : Proc(ISpSRAlternates2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpSRAlternates2*, UInt32)
    getter release : Proc(ISpSRAlternates2*, UInt32)
    getter get_alternates : Proc(ISpSRAlternates2*, Win32cr::Media::Speech::SPPHRASEALTREQUEST*, Win32cr::Media::Speech::SPPHRASEALT**, UInt32*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(ISpSRAlternates2*, Win32cr::Media::Speech::SPPHRASEALTREQUEST*, Win32cr::Media::Speech::SPPHRASEALT*, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter commit_text : Proc(ISpSRAlternates2*, Win32cr::Media::Speech::SPPHRASEALTREQUEST*, Win32cr::Foundation::PWSTR, Win32cr::Media::Speech::SPCOMMITFLAGS, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_alternates, @commit, @commit_text)
    end
  end

  @[Extern]
  struct ISpSRAlternates2
    GUID = LibC::GUID.new(0xf338f437_u32, 0xcb33_u16, 0x4020_u16, StaticArray[0x9c_u8, 0xab_u8, 0xc7_u8, 0x1f_u8, 0xf9_u8, 0xce_u8, 0x12_u8, 0xd3_u8])
    getter lpVtbl : ISpSRAlternates2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpSRAlternates2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpSRAlternates2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpSRAlternates2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_alternates(this : ISpSRAlternates2*, pAltRequest : Win32cr::Media::Speech::SPPHRASEALTREQUEST*, ppAlts : Win32cr::Media::Speech::SPPHRASEALT**, pcAlts : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_alternates.call(this, pAltRequest, ppAlts, pcAlts)
    end
    def commit(this : ISpSRAlternates2*, pAltRequest : Win32cr::Media::Speech::SPPHRASEALTREQUEST*, pAlt : Win32cr::Media::Speech::SPPHRASEALT*, ppvResultExtra : Void**, pcbResultExtra : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, pAltRequest, pAlt, ppvResultExtra, pcbResultExtra)
    end
    def commit_text(this : ISpSRAlternates2*, pAltRequest : Win32cr::Media::Speech::SPPHRASEALTREQUEST*, pcszNewText : Win32cr::Foundation::PWSTR, commitFlags : Win32cr::Media::Speech::SPCOMMITFLAGS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit_text.call(this, pAltRequest, pcszNewText, commitFlags)
    end

  end

  @[Extern]
  struct ISpPrivateEngineCall_Vtable
    getter query_interface : Proc(ISpPrivateEngineCall_*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPrivateEngineCall_*, UInt32)
    getter release : Proc(ISpPrivateEngineCall_*, UInt32)
    getter call_engine : Proc(ISpPrivateEngineCall_*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter call_engine_ex : Proc(ISpPrivateEngineCall_*, Void*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @call_engine, @call_engine_ex)
    end
  end

  @[Extern]
  struct ISpPrivateEngineCall_
    GUID = LibC::GUID.new(0x8e7c791e_u32, 0x4467_u16, 0x11d3_u16, StaticArray[0x97_u8, 0x23_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x72_u8, 0xdb_u8, 0x8_u8])
    getter lpVtbl : ISpPrivateEngineCall_Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPrivateEngineCall_*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPrivateEngineCall_*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPrivateEngineCall_*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def call_engine(this : ISpPrivateEngineCall_*, pCallFrame : Void*, ulCallFrameSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.call_engine.call(this, pCallFrame, ulCallFrameSize)
    end
    def call_engine_ex(this : ISpPrivateEngineCall_*, pInFrame : Void*, ulInFrameSize : UInt32, ppCoMemOutFrame : Void**, pulOutFrameSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.call_engine_ex.call(this, pInFrame, ulInFrameSize, ppCoMemOutFrame, pulOutFrameSize)
    end

  end

  @[Extern]
  struct ISpPrivateEngineCallExVtable
    getter query_interface : Proc(ISpPrivateEngineCallEx*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISpPrivateEngineCallEx*, UInt32)
    getter release : Proc(ISpPrivateEngineCallEx*, UInt32)
    getter call_engine_synchronize : Proc(ISpPrivateEngineCallEx*, Void*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter call_engine_immediate : Proc(ISpPrivateEngineCallEx*, Void*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @call_engine_synchronize, @call_engine_immediate)
    end
  end

  @[Extern]
  struct ISpPrivateEngineCallEx
    GUID = LibC::GUID.new(0xdefd682a_u32, 0xfe0a_u16, 0x42b9_u16, StaticArray[0xbf_u8, 0xa1_u8, 0x56_u8, 0xd3_u8, 0xd6_u8, 0xce_u8, 0xcf_u8, 0xaf_u8])
    getter lpVtbl : ISpPrivateEngineCallExVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISpPrivateEngineCallEx*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISpPrivateEngineCallEx*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISpPrivateEngineCallEx*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def call_engine_synchronize(this : ISpPrivateEngineCallEx*, pInFrame : Void*, ulInFrameSize : UInt32, ppCoMemOutFrame : Void**, pulOutFrameSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.call_engine_synchronize.call(this, pInFrame, ulInFrameSize, ppCoMemOutFrame, pulOutFrameSize)
    end
    def call_engine_immediate(this : ISpPrivateEngineCallEx*, pInFrame : Void*, ulInFrameSize : UInt32, ppCoMemOutFrame : Void**, pulOutFrameSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.call_engine_immediate.call(this, pInFrame, ulInFrameSize, ppCoMemOutFrame, pulOutFrameSize)
    end

  end

end