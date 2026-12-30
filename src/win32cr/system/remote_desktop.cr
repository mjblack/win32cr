require "./../foundation.cr"
require "./com.cr"
require "./../media/audio.cr"
require "./../media/audio/apo.cr"
require "./../security.cr"
require "./com/structured_storage.cr"
require "./variant.cr"
require "./win_rt.cr"
require "./../ui/windows_and_messaging.cr"
require "./../libc_bridge.cr"

module Win32cr::System::RemoteDesktop
  extend self
  alias WTS_CLOUD_AUTH_HANDLE = Void*
  alias PCHANNEL_INIT_EVENT_FN = Proc(Void*, UInt32, Void*, UInt32, Nil)

  alias PCHANNEL_OPEN_EVENT_FN = Proc(UInt32, UInt32, Void*, UInt32, UInt32, UInt32, Nil)

  alias PVIRTUALCHANNELINIT = Proc(Void**, Win32cr::System::RemoteDesktop::CHANNEL_DEF*, Int32, UInt32, Win32cr::System::RemoteDesktop::PCHANNEL_INIT_EVENT_FN, UInt32)

  alias PVIRTUALCHANNELOPEN = Proc(Void*, UInt32*, Win32cr::Foundation::PSTR, Win32cr::System::RemoteDesktop::PCHANNEL_OPEN_EVENT_FN, UInt32)

  alias PVIRTUALCHANNELCLOSE = Proc(UInt32, UInt32)

  alias PVIRTUALCHANNELWRITE = Proc(UInt32, Void*, UInt32, Void*, UInt32)

  alias PVIRTUALCHANNELENTRY = Proc(Win32cr::System::RemoteDesktop::CHANNEL_ENTRY_POINTS*, Win32cr::Foundation::BOOL)

  WTS_CURRENT_SERVER = Win32cr::Foundation::HANDLE.new(0x0_u64)
  WTS_CURRENT_SERVER_HANDLE = Win32cr::Foundation::HANDLE.new(0x0_u64)
  WTS_DOMAIN_LENGTH = 255_u32
  WTS_USERNAME_LENGTH = 255_u32
  WTS_PASSWORD_LENGTH = 255_u32
  WTS_DIRECTORY_LENGTH = 256_u32
  WTS_INITIALPROGRAM_LENGTH = 256_u32
  WTS_PROTOCOL_NAME_LENGTH = 8_u32
  WTS_DRIVER_NAME_LENGTH = 8_u32
  WTS_DEVICE_NAME_LENGTH = 19_u32
  WTS_IMEFILENAME_LENGTH = 32_u32
  WTS_CLIENTNAME_LENGTH = 20_u32
  WTS_CLIENTADDRESS_LENGTH = 30_u32
  WTS_CLIENT_PRODUCT_ID_LENGTH = 32_u32
  WTS_MAX_PROTOCOL_CACHE = 4_u32
  WTS_MAX_CACHE_RESERVED = 20_u32
  WTS_MAX_RESERVED = 100_u32
  WTS_MAX_COUNTERS = 100_u32
  WTS_MAX_DISPLAY_IOCTL_DATA = 256_u32
  WTS_PERF_DISABLE_NOTHING = 0_u32
  WTS_PERF_DISABLE_WALLPAPER = 1_u32
  WTS_PERF_DISABLE_FULLWINDOWDRAG = 2_u32
  WTS_PERF_DISABLE_MENUANIMATIONS = 4_u32
  WTS_PERF_DISABLE_THEMING = 8_u32
  WTS_PERF_ENABLE_ENHANCED_GRAPHICS = 16_u32
  WTS_PERF_DISABLE_CURSOR_SHADOW = 32_u32
  WTS_PERF_DISABLE_CURSORSETTINGS = 64_u32
  WTS_PERF_ENABLE_FONT_SMOOTHING = 128_u32
  WTS_PERF_ENABLE_DESKTOP_COMPOSITION = 256_u32
  WTS_VALUE_TYPE_ULONG = 1_u32
  WTS_VALUE_TYPE_STRING = 2_u32
  WTS_VALUE_TYPE_BINARY = 3_u32
  WTS_VALUE_TYPE_GUID = 4_u32
  WTS_KEY_EXCHANGE_ALG_RSA = 1_u32
  WTS_KEY_EXCHANGE_ALG_DH = 2_u32
  WTS_LICENSE_PROTOCOL_VERSION = 65536_u32
  WTS_LICENSE_PREAMBLE_VERSION = 3_u32
  WRDS_DOMAIN_LENGTH = 255_u32
  WRDS_USERNAME_LENGTH = 255_u32
  WRDS_PASSWORD_LENGTH = 255_u32
  WRDS_DIRECTORY_LENGTH = 256_u32
  WRDS_INITIALPROGRAM_LENGTH = 256_u32
  WRDS_PROTOCOL_NAME_LENGTH = 8_u32
  WRDS_DRIVER_NAME_LENGTH = 8_u32
  WRDS_DEVICE_NAME_LENGTH = 19_u32
  WRDS_IMEFILENAME_LENGTH = 32_u32
  WRDS_CLIENTNAME_LENGTH = 20_u32
  WRDS_CLIENTADDRESS_LENGTH = 30_u32
  WRDS_CLIENT_PRODUCT_ID_LENGTH = 32_u32
  WRDS_MAX_PROTOCOL_CACHE = 4_u32
  WRDS_MAX_CACHE_RESERVED = 20_u32
  WRDS_MAX_RESERVED = 100_u32
  WRDS_MAX_COUNTERS = 100_u32
  WRDS_MAX_DISPLAY_IOCTL_DATA = 256_u32
  WRDS_PERF_DISABLE_NOTHING = 0_u32
  WRDS_PERF_DISABLE_WALLPAPER = 1_u32
  WRDS_PERF_DISABLE_FULLWINDOWDRAG = 2_u32
  WRDS_PERF_DISABLE_MENUANIMATIONS = 4_u32
  WRDS_PERF_DISABLE_THEMING = 8_u32
  WRDS_PERF_ENABLE_ENHANCED_GRAPHICS = 16_u32
  WRDS_PERF_DISABLE_CURSOR_SHADOW = 32_u32
  WRDS_PERF_DISABLE_CURSORSETTINGS = 64_u32
  WRDS_PERF_ENABLE_FONT_SMOOTHING = 128_u32
  WRDS_PERF_ENABLE_DESKTOP_COMPOSITION = 256_u32
  WRDS_VALUE_TYPE_ULONG = 1_u32
  WRDS_VALUE_TYPE_STRING = 2_u32
  WRDS_VALUE_TYPE_BINARY = 3_u32
  WRDS_VALUE_TYPE_GUID = 4_u32
  WRDS_KEY_EXCHANGE_ALG_RSA = 1_u32
  WRDS_KEY_EXCHANGE_ALG_DH = 2_u32
  WRDS_LICENSE_PROTOCOL_VERSION = 65536_u32
  WRDS_LICENSE_PREAMBLE_VERSION = 3_u32
  WRDS_CREDENTIAL_SCENARIO_INTERACTIVE_UNLOCK = LibC::GUID.new(0xb419e9ce_u32, 0x25cd_u16, 0x44bc_u16, StaticArray[0x8d_u8, 0xa5_u8, 0x6f_u8, 0xf7_u8, 0x5e_u8, 0xdd_u8, 0x1e_u8, 0x28_u8])
  WRDS_CREDENTIAL_SCENARIO_INTERACTIVE_LOGON = LibC::GUID.new(0x75cc6d06_u32, 0x3a48_u16, 0x43a1_u16, StaticArray[0xbc_u8, 0xd0_u8, 0xcb_u8, 0x46_u8, 0xeb_u8, 0x8f_u8, 0x9a_u8, 0xae_u8])
  SINGLE_SESSION = 1_u32
  FORCE_REJOIN = 2_u32
  FORCE_REJOIN_IN_CLUSTERMODE = 3_u32
  RESERVED_FOR_LEGACY = 4_u32
  KEEP_EXISTING_SESSIONS = 8_u32
  CHANNEL_EVENT_INITIALIZED = 0_u32
  CHANNEL_EVENT_CONNECTED = 1_u32
  CHANNEL_EVENT_V1_CONNECTED = 2_u32
  CHANNEL_EVENT_DISCONNECTED = 3_u32
  CHANNEL_EVENT_TERMINATED = 4_u32
  CHANNEL_EVENT_DATA_RECEIVED = 10_u32
  CHANNEL_EVENT_WRITE_COMPLETE = 11_u32
  CHANNEL_EVENT_WRITE_CANCELLED = 12_u32
  CHANNEL_RC_OK = 0_u32
  CHANNEL_RC_ALREADY_INITIALIZED = 1_u32
  CHANNEL_RC_NOT_INITIALIZED = 2_u32
  CHANNEL_RC_ALREADY_CONNECTED = 3_u32
  CHANNEL_RC_NOT_CONNECTED = 4_u32
  CHANNEL_RC_TOO_MANY_CHANNELS = 5_u32
  CHANNEL_RC_BAD_CHANNEL = 6_u32
  CHANNEL_RC_BAD_CHANNEL_HANDLE = 7_u32
  CHANNEL_RC_NO_BUFFER = 8_u32
  CHANNEL_RC_BAD_INIT_HANDLE = 9_u32
  CHANNEL_RC_NOT_OPEN = 10_u32
  CHANNEL_RC_BAD_PROC = 11_u32
  CHANNEL_RC_NO_MEMORY = 12_u32
  CHANNEL_RC_UNKNOWN_CHANNEL_NAME = 13_u32
  CHANNEL_RC_ALREADY_OPEN = 14_u32
  CHANNEL_RC_NOT_IN_VIRTUALCHANNELENTRY = 15_u32
  CHANNEL_RC_NULL_DATA = 16_u32
  CHANNEL_RC_ZERO_LENGTH = 17_u32
  CHANNEL_RC_INVALID_INSTANCE = 18_u32
  CHANNEL_RC_UNSUPPORTED_VERSION = 19_u32
  CHANNEL_RC_INITIALIZATION_ERROR = 20_u32
  VIRTUAL_CHANNEL_VERSION_WIN2000 = 1_u32
  CHANNEL_CHUNK_LENGTH = 1600_u32
  CHANNEL_BUFFER_SIZE = 65535_u32
  CHANNEL_FLAG_FIRST = 1_u32
  CHANNEL_FLAG_LAST = 2_u32
  CHANNEL_FLAG_MIDDLE = 0_u32
  CHANNEL_FLAG_FAIL = 256_u32
  CHANNEL_OPTION_INITIALIZED = 2147483648_u32
  CHANNEL_OPTION_ENCRYPT_RDP = 1073741824_u32
  CHANNEL_OPTION_ENCRYPT_SC = 536870912_u32
  CHANNEL_OPTION_ENCRYPT_CS = 268435456_u32
  CHANNEL_OPTION_PRI_HIGH = 134217728_u32
  CHANNEL_OPTION_PRI_MED = 67108864_u32
  CHANNEL_OPTION_PRI_LOW = 33554432_u32
  CHANNEL_OPTION_COMPRESS_RDP = 8388608_u32
  CHANNEL_OPTION_COMPRESS = 4194304_u32
  CHANNEL_OPTION_SHOW_PROTOCOL = 2097152_u32
  CHANNEL_OPTION_REMOTE_CONTROL_PERSISTENT = 1048576_u32
  CHANNEL_MAX_COUNT = 30_u32
  CHANNEL_NAME_LEN = 7_u32
  MAX_POLICY_ATTRIBUTES = 20_u32
  WTS_CURRENT_SESSION = 4294967295_u32
  USERNAME_LENGTH = 20_u32
  CLIENTNAME_LENGTH = 20_u32
  CLIENTADDRESS_LENGTH = 30_u32
  WTS_WSD_LOGOFF = 1_u32
  WTS_WSD_SHUTDOWN = 2_u32
  WTS_WSD_REBOOT = 4_u32
  WTS_WSD_POWEROFF = 8_u32
  WTS_WSD_FASTREBOOT = 16_u32
  MAX_ELAPSED_TIME_LENGTH = 15_u32
  MAX_DATE_TIME_LENGTH = 56_u32
  WINSTATIONNAME_LENGTH = 32_u32
  DOMAIN_LENGTH = 17_u32
  WTS_DRIVE_LENGTH = 3_u32
  WTS_LISTENER_NAME_LENGTH = 32_u32
  WTS_COMMENT_LENGTH = 60_u32
  WTS_LISTENER_CREATE = 1_u32
  WTS_LISTENER_UPDATE = 16_u32
  WTS_PROTOCOL_TYPE_CONSOLE = 0_u32
  WTS_PROTOCOL_TYPE_ICA = 1_u32
  WTS_PROTOCOL_TYPE_RDP = 2_u32
  WTS_SESSIONSTATE_UNKNOWN = 4294967295_u32
  WTS_SESSIONSTATE_LOCK = 0_u32
  WTS_SESSIONSTATE_UNLOCK = 1_u32
  PRODUCTINFO_COMPANYNAME_LENGTH = 256_u32
  PRODUCTINFO_PRODUCTID_LENGTH = 4_u32
  VALIDATIONINFORMATION_LICENSE_LENGTH = 16384_u32
  VALIDATIONINFORMATION_HARDWAREID_LENGTH = 20_u32
  WTS_EVENT_NONE = 0_u32
  WTS_EVENT_CREATE = 1_u32
  WTS_EVENT_DELETE = 2_u32
  WTS_EVENT_RENAME = 4_u32
  WTS_EVENT_CONNECT = 8_u32
  WTS_EVENT_DISCONNECT = 16_u32
  WTS_EVENT_LOGON = 32_u32
  WTS_EVENT_LOGOFF = 64_u32
  WTS_EVENT_STATECHANGE = 128_u32
  WTS_EVENT_LICENSE = 256_u32
  WTS_EVENT_ALL = 2147483647_u32
  WTS_EVENT_FLUSH = 2147483648_u32
  REMOTECONTROL_KBDSHIFT_HOTKEY = 1_u32
  REMOTECONTROL_KBDCTRL_HOTKEY = 2_u32
  REMOTECONTROL_KBDALT_HOTKEY = 4_u32
  WTS_CHANNEL_OPTION_DYNAMIC = 1_u32
  WTS_CHANNEL_OPTION_DYNAMIC_PRI_LOW = 0_u32
  WTS_CHANNEL_OPTION_DYNAMIC_PRI_MED = 2_u32
  WTS_CHANNEL_OPTION_DYNAMIC_PRI_HIGH = 4_u32
  WTS_CHANNEL_OPTION_DYNAMIC_PRI_REAL = 6_u32
  WTS_CHANNEL_OPTION_DYNAMIC_NO_COMPRESS = 8_u32
  NOTIFY_FOR_ALL_SESSIONS = 1_u32
  NOTIFY_FOR_THIS_SESSION = 0_u32
  WTS_PROCESS_INFO_LEVEL_0 = 0_u32
  WTS_PROCESS_INFO_LEVEL_1 = 1_u32
  PLUGIN_CAPABILITY_EXTERNAL_REDIRECTION = 1_u32
  MaxFQDN_Len = 256_u32
  MaxNetBiosName_Len = 16_u32
  MaxNumOfExposed_IPs = 12_u32
  MaxUserName_Len = 104_u32
  MaxDomainName_Len = 256_u32
  MaxFarm_Len = 256_u32
  MaxAppName_Len = 256_u32
  WKS_FLAG_CLEAR_CREDS_ON_LAST_RESOURCE = 1_u32
  WKS_FLAG_PASSWORD_ENCRYPTED = 2_u32
  WKS_FLAG_CREDS_AUTHENTICATED = 4_u32
  SB_SYNCH_CONFLICT_MAX_WRITE_ATTEMPTS = 100_u32
  ACQUIRE_TARGET_LOCK_TIMEOUT = 300000_u32
  RENDER_HINT_CLEAR = 0_u32
  RENDER_HINT_VIDEO = 1_u32
  RENDER_HINT_MAPPEDWINDOW = 2_u32
  WTS_PROPERTY_DEFAULT_CONFIG = "DefaultConfig"
  TS_VC_LISTENER_STATIC_CHANNEL = 1_u32
  WRdsGraphicsChannels_LossyChannelMaxMessageSize = 988_u32
  RFX_RDP_MSG_PREFIX = 0_u32
  RFX_GFX_MSG_PREFIX = 48_u32
  RFX_GFX_MSG_PREFIX_MASK = 48_u32
  RFX_GFX_MAX_SUPPORTED_MONITORS = 16_u32
  RFX_CLIENT_ID_LENGTH = 32_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_CONNECT = 701_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_DISCONNECT = 702_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_RECONNECT = 703_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_DELETE_SAVED_CREDENTIALS = 704_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_UPDATE_SESSION_DISPLAYSETTINGS = 705_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_ATTACH_EVENT = 706_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_DETACH_EVENT = 707_u32
  DISPID_PROP_REMOTEDESKTOPCLIENT_SETTINGS = 710_u32
  DISPID_PROP_REMOTEDESKTOPCLIENT_ACTIONS = 711_u32
  DISPID_PROP_REMOTEDESKTOPCLIENT_TOUCH_POINTER = 712_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_SET_RDPPROPERTY = 720_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_GET_RDPPROPERTY = 721_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_APPLY_SETTINGS = 722_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_RETRIEVE_SETTINGS = 723_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_SUSPEND_SCREEN_UPDATES = 730_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_RESUME_SCREEN_UPDATES = 731_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_EXECUTE_REMOTE_ACTION = 732_u32
  DISPID_METHOD_REMOTEDESKTOPCLIENT_GET_SNAPSHOT = 733_u32
  DISPID_PROP_REMOTEDESKTOPCLIENT_TOUCHPOINTER_ENABLED = 740_u32
  DISPID_PROP_REMOTEDESKTOPCLIENT_TOUCHPOINTER_EVENTSENABLED = 741_u32
  DISPID_PROP_REMOTEDESKTOPCLIENT_TOUCHPOINTER_POINTERSPEED = 742_u32
  DISPID_AX_CONNECTING = 750_u32
  DISPID_AX_CONNECTED = 751_u32
  DISPID_AX_LOGINCOMPLETED = 752_u32
  DISPID_AX_DISCONNECTED = 753_u32
  DISPID_AX_STATUSCHANGED = 754_u32
  DISPID_AX_AUTORECONNECTING = 755_u32
  DISPID_AX_AUTORECONNECTED = 756_u32
  DISPID_AX_DIALOGDISPLAYING = 757_u32
  DISPID_AX_DIALOGDISMISSED = 758_u32
  DISPID_AX_NETWORKSTATUSCHANGED = 759_u32
  DISPID_AX_ADMINMESSAGERECEIVED = 760_u32
  DISPID_AX_KEYCOMBINATIONPRESSED = 761_u32
  DISPID_AX_REMOTEDESKTOPSIZECHANGED = 762_u32
  DISPID_AX_TOUCHPOINTERCURSORMOVED = 800_u32
  RDCLIENT_BITMAP_RENDER_SERVICE = LibC::GUID.new(0xe4cc08cb_u32, 0x942e_u16, 0x4b19_u16, StaticArray[0x85_u8, 0x4_u8, 0xbd_u8, 0x5a_u8, 0x89_u8, 0xa7_u8, 0x47_u8, 0xf5_u8])
  RDCLIENT_WINDOW_INFO_SERVICE = LibC::GUID.new(0xa9a17a6b_u32, 0xcdb3_u16, 0x4e81_u16, StaticArray[0xb5_u8, 0xc8_u8, 0xbd_u8, 0x63_u8, 0x82_u8, 0x2a_u8, 0x8d_u8, 0x6c_u8])
  WTS_QUERY_ALLOWED_INITIAL_APP = LibC::GUID.new(0xc77d1b30_u32, 0x5be1_u16, 0x4c6b_u16, StaticArray[0xa0_u8, 0xe1_u8, 0xbd_u8, 0x6d_u8, 0x2e_u8, 0x5c_u8, 0x9f_u8, 0xcc_u8])
  WTS_QUERY_LOGON_SCREEN_SIZE = LibC::GUID.new(0x8b8e0fe7_u32, 0x804_u16, 0x4a0e_u16, StaticArray[0xb2_u8, 0x79_u8, 0x86_u8, 0x60_u8, 0xb1_u8, 0xdf_u8, 0x0_u8, 0x49_u8])
  WTS_QUERY_AUDIOENUM_DLL = LibC::GUID.new(0x9bf4fa97_u32, 0xc883_u16, 0x4c2a_u16, StaticArray[0x80_u8, 0xab_u8, 0x5a_u8, 0x39_u8, 0xc9_u8, 0xaf_u8, 0x0_u8, 0xdb_u8])
  WTS_QUERY_MF_FORMAT_SUPPORT = LibC::GUID.new(0x41869ad0_u32, 0x6332_u16, 0x4dc8_u16, StaticArray[0x95_u8, 0xd5_u8, 0xdb_u8, 0x74_u8, 0x9e_u8, 0x2f_u8, 0x1d_u8, 0x94_u8])
  WRDS_SERVICE_ID_GRAPHICS_GUID = LibC::GUID.new(0xd2993f4d_u32, 0x2cf_u16, 0x4280_u16, StaticArray[0x8c_u8, 0x48_u8, 0x16_u8, 0x24_u8, 0xb4_u8, 0x4f_u8, 0x87_u8, 0x6_u8])
  PROPERTY_DYNAMIC_TIME_ZONE_INFORMATION = LibC::GUID.new(0xcdfd28e_u32, 0xd0b9_u16, 0x4c1f_u16, StaticArray[0xa5_u8, 0xeb_u8, 0x6d_u8, 0x1f_u8, 0x6c_u8, 0x65_u8, 0x35_u8, 0xb9_u8])
  PROPERTY_TYPE_GET_FAST_RECONNECT = LibC::GUID.new(0x6212d757_u32, 0x43_u16, 0x4862_u16, StaticArray[0x99_u8, 0xc3_u8, 0x9f_u8, 0x30_u8, 0x59_u8, 0xac_u8, 0x2a_u8, 0x3b_u8])
  PROPERTY_TYPE_GET_FAST_RECONNECT_USER_SID = LibC::GUID.new(0x197c427a_u32, 0x135_u16, 0x4b6d_u16, StaticArray[0x9c_u8, 0x5e_u8, 0xe6_u8, 0x57_u8, 0x9a_u8, 0xa_u8, 0xb6_u8, 0x25_u8])
  PROPERTY_TYPE_ENABLE_UNIVERSAL_APPS_FOR_CUSTOM_SHELL = LibC::GUID.new(0xed2c3fda_u32, 0x338d_u16, 0x4d3f_u16, StaticArray[0x81_u8, 0xa3_u8, 0xe7_u8, 0x67_u8, 0x31_u8, 0xd_u8, 0x90_u8, 0x8e_u8])
  CONNECTION_PROPERTY_IDLE_TIME_WARNING = LibC::GUID.new(0x693f7ff5_u32, 0xc4e_u16, 0x4d17_u16, StaticArray[0xb8_u8, 0xe0_u8, 0x1f_u8, 0x70_u8, 0x32_u8, 0x5e_u8, 0x5d_u8, 0x58_u8])
  CONNECTION_PROPERTY_CURSOR_BLINK_DISABLED = LibC::GUID.new(0x4b150580_u32, 0xfea4_u16, 0x4d3c_u16, StaticArray[0x9d_u8, 0xe4_u8, 0x74_u8, 0x33_u8, 0xa6_u8, 0x66_u8, 0x18_u8, 0xf7_u8])

  CLSID_TSUserExInterfaces = LibC::GUID.new(0x910dd01_u32, 0xdf8c_u16, 0x11d1_u16, StaticArray[0xae_u8, 0x27_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xa3_u8, 0x58_u8, 0x13_u8])

  CLSID_ADsTSUserEx = LibC::GUID.new(0xe2e9cae6_u32, 0x1e7b_u16, 0x4b8e_u16, StaticArray[0xba_u8, 0xbd_u8, 0xe9_u8, 0xbf_u8, 0x62_u8, 0x92_u8, 0xac_u8, 0x29_u8])

  CLSID_Workspace = LibC::GUID.new(0x4f1dfca6_u32, 0x3aad_u16, 0x48e1_u16, StaticArray[0x84_u8, 0x6_u8, 0x4b_u8, 0xc2_u8, 0x1a_u8, 0x50_u8, 0x1d_u8, 0x7c_u8])

  @[Flags]
  enum WTS_SECURITY_FLAGS : UInt32
    WTS_SECURITY_CURRENT_GUEST_ACCESS = 72_u32
    WTS_SECURITY_USER_ACCESS = 329_u32
    WTS_SECURITY_CURRENT_USER_ACCESS = 590_u32
    WTS_SECURITY_ALL_ACCESS = 983999_u32
    WTS_SECURITY_QUERY_INFORMATION = 1_u32
    WTS_SECURITY_SET_INFORMATION = 2_u32
    WTS_SECURITY_RESET = 4_u32
    WTS_SECURITY_VIRTUAL_CHANNELS = 8_u32
    WTS_SECURITY_REMOTE_CONTROL = 16_u32
    WTS_SECURITY_LOGON = 32_u32
    WTS_SECURITY_LOGOFF = 64_u32
    WTS_SECURITY_MESSAGE = 128_u32
    WTS_SECURITY_CONNECT = 256_u32
    WTS_SECURITY_DISCONNECT = 512_u32
    WTS_SECURITY_GUEST_ACCESS = 32_u32
  end
  enum AE_POSITION_FLAGS
    POSITION_INVALID = 0_i32
    POSITION_DISCONTINUOUS = 1_i32
    POSITION_CONTINUOUS = 2_i32
    POSITION_QPC_ERROR = 4_i32
  end
  enum AAAuthSchemes
    AA_AUTH_MIN = 0_i32
    AA_AUTH_BASIC = 1_i32
    AA_AUTH_NTLM = 2_i32
    AA_AUTH_SC = 3_i32
    AA_AUTH_LOGGEDONCREDENTIALS = 4_i32
    AA_AUTH_NEGOTIATE = 5_i32
    AA_AUTH_ANY = 6_i32
    AA_AUTH_COOKIE = 7_i32
    AA_AUTH_DIGEST = 8_i32
    AA_AUTH_ORGID = 9_i32
    AA_AUTH_CONID = 10_i32
    AA_AUTH_SSPI_NTLM = 11_i32
    AA_AUTH_MAX = 12_i32
  end
  enum AAAccountingDataType
    AA_MAIN_SESSION_CREATION = 0_i32
    AA_SUB_SESSION_CREATION = 1_i32
    AA_SUB_SESSION_CLOSED = 2_i32
    AA_MAIN_SESSION_CLOSED = 3_i32
  end
  enum SESSION_TIMEOUT_ACTION_TYPE
    SESSION_TIMEOUT_ACTION_DISCONNECT = 0_i32
    SESSION_TIMEOUT_ACTION_SILENT_REAUTH = 1_i32
  end
  enum PolicyAttributeType
    EnableAllRedirections = 0_i32
    DisableAllRedirections = 1_i32
    DriveRedirectionDisabled = 2_i32
    PrinterRedirectionDisabled = 3_i32
    PortRedirectionDisabled = 4_i32
    ClipboardRedirectionDisabled = 5_i32
    PnpRedirectionDisabled = 6_i32
    AllowOnlySDRServers = 7_i32
  end
  enum AATrustClassID
    AA_UNTRUSTED = 0_i32
    AA_TRUSTEDUSER_UNTRUSTEDCLIENT = 1_i32
    AA_TRUSTEDUSER_TRUSTEDCLIENT = 2_i32
  end
  enum WTS_CONNECTSTATE_CLASS
    WTSActive = 0_i32
    WTSConnected = 1_i32
    WTSConnectQuery = 2_i32
    WTSShadow = 3_i32
    WTSDisconnected = 4_i32
    WTSIdle = 5_i32
    WTSListen = 6_i32
    WTSReset = 7_i32
    WTSDown = 8_i32
    WTSInit = 9_i32
  end
  enum WTS_INFO_CLASS
    WTSInitialProgram = 0_i32
    WTSApplicationName = 1_i32
    WTSWorkingDirectory = 2_i32
    WTSOEMId = 3_i32
    WTSSessionId = 4_i32
    WTSUserName = 5_i32
    WTSWinStationName = 6_i32
    WTSDomainName = 7_i32
    WTSConnectState = 8_i32
    WTSClientBuildNumber = 9_i32
    WTSClientName = 10_i32
    WTSClientDirectory = 11_i32
    WTSClientProductId = 12_i32
    WTSClientHardwareId = 13_i32
    WTSClientAddress = 14_i32
    WTSClientDisplay = 15_i32
    WTSClientProtocolType = 16_i32
    WTSIdleTime = 17_i32
    WTSLogonTime = 18_i32
    WTSIncomingBytes = 19_i32
    WTSOutgoingBytes = 20_i32
    WTSIncomingFrames = 21_i32
    WTSOutgoingFrames = 22_i32
    WTSClientInfo = 23_i32
    WTSSessionInfo = 24_i32
    WTSSessionInfoEx = 25_i32
    WTSConfigInfo = 26_i32
    WTSValidationInfo = 27_i32
    WTSSessionAddressV4 = 28_i32
    WTSIsRemoteSession = 29_i32
    WTSSessionActivityId = 30_i32
    WTSCapabilityCheck = 31_i32
  end
  enum WTS_CONFIG_CLASS
    WTSUserConfigInitialProgram = 0_i32
    WTSUserConfigWorkingDirectory = 1_i32
    WTSUserConfigfInheritInitialProgram = 2_i32
    WTSUserConfigfAllowLogonTerminalServer = 3_i32
    WTSUserConfigTimeoutSettingsConnections = 4_i32
    WTSUserConfigTimeoutSettingsDisconnections = 5_i32
    WTSUserConfigTimeoutSettingsIdle = 6_i32
    WTSUserConfigfDeviceClientDrives = 7_i32
    WTSUserConfigfDeviceClientPrinters = 8_i32
    WTSUserConfigfDeviceClientDefaultPrinter = 9_i32
    WTSUserConfigBrokenTimeoutSettings = 10_i32
    WTSUserConfigReconnectSettings = 11_i32
    WTSUserConfigModemCallbackSettings = 12_i32
    WTSUserConfigModemCallbackPhoneNumber = 13_i32
    WTSUserConfigShadowingSettings = 14_i32
    WTSUserConfigTerminalServerProfilePath = 15_i32
    WTSUserConfigTerminalServerHomeDir = 16_i32
    WTSUserConfigTerminalServerHomeDirDrive = 17_i32
    WTSUserConfigfTerminalServerRemoteHomeDir = 18_i32
    WTSUserConfigUser = 19_i32
  end
  enum WTS_CONFIG_SOURCE
    WTSUserConfigSourceSAM = 0_i32
  end
  enum WTS_VIRTUAL_CLASS
    WTSVirtualClientData = 0_i32
    WTSVirtualFileHandle = 1_i32
  end
  enum WTS_TYPE_CLASS
    WTSTypeProcessInfoLevel0 = 0_i32
    WTSTypeProcessInfoLevel1 = 1_i32
    WTSTypeSessionInfoLevel1 = 2_i32
    WTSTypeCloudAuthServerNonce = 3_i32
    WTSTypeSerializedUserCredential = 4_i32
  end
  enum WTSSBX_MACHINE_DRAIN
    WTSSBX_MACHINE_DRAIN_UNSPEC = 0_i32
    WTSSBX_MACHINE_DRAIN_OFF = 1_i32
    WTSSBX_MACHINE_DRAIN_ON = 2_i32
  end
  enum WTSSBX_MACHINE_SESSION_MODE
    WTSSBX_MACHINE_SESSION_MODE_UNSPEC = 0_i32
    WTSSBX_MACHINE_SESSION_MODE_SINGLE = 1_i32
    WTSSBX_MACHINE_SESSION_MODE_MULTIPLE = 2_i32
  end
  enum WTSSBX_ADDRESS_FAMILY
    WTSSBX_ADDRESS_FAMILY_AF_UNSPEC = 0_i32
    WTSSBX_ADDRESS_FAMILY_AF_INET = 1_i32
    WTSSBX_ADDRESS_FAMILY_AF_INET6 = 2_i32
    WTSSBX_ADDRESS_FAMILY_AF_IPX = 3_i32
    WTSSBX_ADDRESS_FAMILY_AF_NETBIOS = 4_i32
  end
  enum WTSSBX_MACHINE_STATE
    WTSSBX_MACHINE_STATE_UNSPEC = 0_i32
    WTSSBX_MACHINE_STATE_READY = 1_i32
    WTSSBX_MACHINE_STATE_SYNCHRONIZING = 2_i32
  end
  enum WTSSBX_SESSION_STATE
    WTSSBX_SESSION_STATE_UNSPEC = 0_i32
    WTSSBX_SESSION_STATE_ACTIVE = 1_i32
    WTSSBX_SESSION_STATE_DISCONNECTED = 2_i32
  end
  enum WTSSBX_NOTIFICATION_TYPE
    WTSSBX_NOTIFICATION_REMOVED = 1_i32
    WTSSBX_NOTIFICATION_CHANGED = 2_i32
    WTSSBX_NOTIFICATION_ADDED = 4_i32
    WTSSBX_NOTIFICATION_RESYNC = 8_i32
  end
  enum TSSD_AddrV46Type
    TSSD_ADDR_UNDEFINED = 0_i32
    TSSD_ADDR_IPv4 = 4_i32
    TSSD_ADDR_IPv6 = 6_i32
  end
  enum TSSB_NOTIFICATION_TYPE
    TSSB_NOTIFY_INVALID = 0_i32
    TSSB_NOTIFY_TARGET_CHANGE = 1_i32
    TSSB_NOTIFY_SESSION_CHANGE = 2_i32
    TSSB_NOTIFY_CONNECTION_REQUEST_CHANGE = 4_i32
  end
  enum TARGET_STATE
    TARGET_UNKNOWN = 1_i32
    TARGET_INITIALIZING = 2_i32
    TARGET_RUNNING = 3_i32
    TARGET_DOWN = 4_i32
    TARGET_HIBERNATED = 5_i32
    TARGET_CHECKED_OUT = 6_i32
    TARGET_STOPPED = 7_i32
    TARGET_INVALID = 8_i32
    TARGET_STARTING = 9_i32
    TARGET_STOPPING = 10_i32
    TARGET_MAXSTATE = 11_i32
  end
  enum TARGET_CHANGE_TYPE
    TARGET_CHANGE_UNSPEC = 1_i32
    TARGET_EXTERNALIP_CHANGED = 2_i32
    TARGET_INTERNALIP_CHANGED = 4_i32
    TARGET_JOINED = 8_i32
    TARGET_REMOVED = 16_i32
    TARGET_STATE_CHANGED = 32_i32
    TARGET_IDLE = 64_i32
    TARGET_PENDING = 128_i32
    TARGET_INUSE = 256_i32
    TARGET_PATCH_STATE_CHANGED = 512_i32
    TARGET_FARM_MEMBERSHIP_CHANGED = 1024_i32
  end
  enum TARGET_TYPE
    UNKNOWN = 0_i32
    FARM = 1_i32
    NONFARM = 2_i32
  end
  enum TARGET_PATCH_STATE
    TARGET_PATCH_UNKNOWN = 0_i32
    TARGET_PATCH_NOT_STARTED = 1_i32
    TARGET_PATCH_IN_PROGRESS = 2_i32
    TARGET_PATCH_COMPLETED = 3_i32
    TARGET_PATCH_FAILED = 4_i32
  end
  enum CLIENT_MESSAGE_TYPE
    CLIENT_MESSAGE_CONNECTION_INVALID = 0_i32
    CLIENT_MESSAGE_CONNECTION_STATUS = 1_i32
    CLIENT_MESSAGE_CONNECTION_ERROR = 2_i32
  end
  enum CONNECTION_CHANGE_NOTIFICATION
    CONNECTION_REQUEST_INVALID = 0_i32
    CONNECTION_REQUEST_PENDING = 1_i32
    CONNECTION_REQUEST_FAILED = 2_i32
    CONNECTION_REQUEST_TIMEDOUT = 3_i32
    CONNECTION_REQUEST_SUCCEEDED = 4_i32
    CONNECTION_REQUEST_CANCELLED = 5_i32
    CONNECTION_REQUEST_LB_COMPLETED = 6_i32
    CONNECTION_REQUEST_QUERY_PL_COMPLETED = 7_i32
    CONNECTION_REQUEST_ORCH_COMPLETED = 8_i32
  end
  enum RD_FARM_TYPE
    RD_FARM_RDSH = 0_i32
    RD_FARM_TEMP_VM = 1_i32
    RD_FARM_MANUAL_PERSONAL_VM = 2_i32
    RD_FARM_AUTO_PERSONAL_VM = 3_i32
    RD_FARM_MANUAL_PERSONAL_RDSH = 4_i32
    RD_FARM_AUTO_PERSONAL_RDSH = 5_i32
    RD_FARM_TYPE_UNKNOWN = -1_i32
  end
  enum PLUGIN_TYPE
    UNKNOWN_PLUGIN = 0_i32
    POLICY_PLUGIN = 1_i32
    RESOURCE_PLUGIN = 2_i32
    LOAD_BALANCING_PLUGIN = 4_i32
    PLACEMENT_PLUGIN = 8_i32
    ORCHESTRATION_PLUGIN = 16_i32
    PROVISIONING_PLUGIN = 32_i32
    TASK_PLUGIN = 64_i32
  end
  enum TSSESSION_STATE
    STATE_INVALID = -1_i32
    STATE_ACTIVE = 0_i32
    STATE_CONNECTED = 1_i32
    STATE_CONNECTQUERY = 2_i32
    STATE_SHADOW = 3_i32
    STATE_DISCONNECTED = 4_i32
    STATE_IDLE = 5_i32
    STATE_LISTEN = 6_i32
    STATE_RESET = 7_i32
    STATE_DOWN = 8_i32
    STATE_INIT = 9_i32
    STATE_MAX = 10_i32
  end
  enum TARGET_OWNER
    OWNER_UNKNOWN = 0_i32
    OWNER_MS_TS_PLUGIN = 1_i32
    OWNER_MS_VM_PLUGIN = 2_i32
  end
  enum VM_NOTIFY_STATUS
    VM_NOTIFY_STATUS_PENDING = 0_i32
    VM_NOTIFY_STATUS_IN_PROGRESS = 1_i32
    VM_NOTIFY_STATUS_COMPLETE = 2_i32
    VM_NOTIFY_STATUS_FAILED = 3_i32
    VM_NOTIFY_STATUS_CANCELED = 4_i32
  end
  enum VM_HOST_NOTIFY_STATUS
    VM_HOST_STATUS_INIT_PENDING = 0_i32
    VM_HOST_STATUS_INIT_IN_PROGRESS = 1_i32
    VM_HOST_STATUS_INIT_COMPLETE = 2_i32
    VM_HOST_STATUS_INIT_FAILED = 3_i32
  end
  enum RDV_TASK_STATUS
    RDV_TASK_STATUS_UNKNOWN = 0_i32
    RDV_TASK_STATUS_SEARCHING = 1_i32
    RDV_TASK_STATUS_DOWNLOADING = 2_i32
    RDV_TASK_STATUS_APPLYING = 3_i32
    RDV_TASK_STATUS_REBOOTING = 4_i32
    RDV_TASK_STATUS_REBOOTED = 5_i32
    RDV_TASK_STATUS_SUCCESS = 6_i32
    RDV_TASK_STATUS_FAILED = 7_i32
    RDV_TASK_STATUS_TIMEOUT = 8_i32
  end
  enum TS_SB_SORT_BY
    TS_SB_SORT_BY_NONE = 0_i32
    TS_SB_SORT_BY_NAME = 1_i32
    TS_SB_SORT_BY_PROP = 2_i32
  end
  enum TSPUB_PLUGIN_PD_RESOLUTION_TYPE
    TSPUB_PLUGIN_PD_QUERY_OR_CREATE = 0_i32
    TSPUB_PLUGIN_PD_QUERY_EXISTING = 1_i32
  end
  enum TSPUB_PLUGIN_PD_ASSIGNMENT_TYPE
    TSPUB_PLUGIN_PD_ASSIGNMENT_NEW = 0_i32
    TSPUB_PLUGIN_PD_ASSIGNMENT_EXISTING = 1_i32
  end
  enum RdpSessionType
    Desktop = 0_i32
    RemoteApp = 1_i32
  end
  enum WRdsGraphicsChannelType
    WRdsGraphicsChannelType_GuaranteedDelivery = 0_i32
    WRdsGraphicsChannelType_BestEffortDelivery = 1_i32
  end
  enum WTS_RCM_SERVICE_STATE
    WTS_SERVICE_NONE = 0_i32
    WTS_SERVICE_START = 1_i32
    WTS_SERVICE_STOP = 2_i32
  end
  enum WTS_RCM_DRAIN_STATE
    WTS_DRAIN_STATE_NONE = 0_i32
    WTS_DRAIN_IN_DRAIN = 1_i32
    WTS_DRAIN_NOT_IN_DRAIN = 2_i32
  end
  enum WTS_LOGON_ERROR_REDIRECTOR_RESPONSE
    WTS_LOGON_ERR_INVALID = 0_i32
    WTS_LOGON_ERR_NOT_HANDLED = 1_i32
    WTS_LOGON_ERR_HANDLED_SHOW = 2_i32
    WTS_LOGON_ERR_HANDLED_DONT_SHOW = 3_i32
    WTS_LOGON_ERR_HANDLED_DONT_SHOW_START_OVER = 4_i32
  end
  enum WTS_CERT_TYPE
    WTS_CERT_TYPE_INVALID = 0_i32
    WTS_CERT_TYPE_PROPRIETORY = 1_i32
    WTS_CERT_TYPE_X509 = 2_i32
  end
  enum WRDS_CONNECTION_SETTING_LEVEL
    WRDS_CONNECTION_SETTING_LEVEL_INVALID = 0_i32
    WRDS_CONNECTION_SETTING_LEVEL_1 = 1_i32
  end
  enum WRDS_LISTENER_SETTING_LEVEL
    WRDS_LISTENER_SETTING_LEVEL_INVALID = 0_i32
    WRDS_LISTENER_SETTING_LEVEL_1 = 1_i32
  end
  enum WRDS_SETTING_TYPE
    WRDS_SETTING_TYPE_INVALID = 0_i32
    WRDS_SETTING_TYPE_MACHINE = 1_i32
    WRDS_SETTING_TYPE_USER = 2_i32
    WRDS_SETTING_TYPE_SAM = 3_i32
  end
  enum WRDS_SETTING_STATUS
    WRDS_SETTING_STATUS_NOTAPPLICABLE = -1_i32
    WRDS_SETTING_STATUS_DISABLED = 0_i32
    WRDS_SETTING_STATUS_ENABLED = 1_i32
    WRDS_SETTING_STATUS_NOTCONFIGURED = 2_i32
  end
  enum WRDS_SETTING_LEVEL
    WRDS_SETTING_LEVEL_INVALID = 0_i32
    WRDS_SETTING_LEVEL_1 = 1_i32
  end
  enum PasswordEncodingType
    PasswordEncodingUTF8 = 0_i32
    PasswordEncodingUTF16LE = 1_i32
    PasswordEncodingUTF16BE = 2_i32
  end
  enum RemoteActionType
    RemoteActionCharms = 0_i32
    RemoteActionAppbar = 1_i32
    RemoteActionSnap = 2_i32
    RemoteActionStartScreen = 3_i32
    RemoteActionAppSwitch = 4_i32
  end
  enum SnapshotEncodingType
    SnapshotEncodingDataUri = 0_i32
  end
  enum SnapshotFormatType
    SnapshotFormatPng = 0_i32
    SnapshotFormatJpeg = 1_i32
    SnapshotFormatBmp = 2_i32
  end
  enum KeyCombinationType
    KeyCombinationHome = 0_i32
    KeyCombinationLeft = 1_i32
    KeyCombinationUp = 2_i32
    KeyCombinationRight = 3_i32
    KeyCombinationDown = 4_i32
    KeyCombinationScroll = 5_i32
  end

  @[Extern]
  struct AE_CURRENT_POSITION
    property u64DevicePosition : UInt64
    property u64StreamPosition : UInt64
    property u64PaddingFrames : UInt64
    property hnsQPCPosition : Int64
    property f32FramesPerSecond : Float32
    property flag : Win32cr::System::RemoteDesktop::AE_POSITION_FLAGS
    def initialize(@u64DevicePosition : UInt64, @u64StreamPosition : UInt64, @u64PaddingFrames : UInt64, @hnsQPCPosition : Int64, @f32FramesPerSecond : Float32, @flag : Win32cr::System::RemoteDesktop::AE_POSITION_FLAGS)
    end
  end

  @[Extern]
  struct AAAccountingData
    property userName : Win32cr::Foundation::BSTR
    property clientName : Win32cr::Foundation::BSTR
    property authType : Win32cr::System::RemoteDesktop::AAAuthSchemes
    property resourceName : Win32cr::Foundation::BSTR
    property portNumber : Int32
    property protocolName : Win32cr::Foundation::BSTR
    property numberOfBytesReceived : Int32
    property numberOfBytesTransfered : Int32
    property reasonForDisconnect : Win32cr::Foundation::BSTR
    property mainSessionId : LibC::GUID
    property subSessionId : Int32
    def initialize(@userName : Win32cr::Foundation::BSTR, @clientName : Win32cr::Foundation::BSTR, @authType : Win32cr::System::RemoteDesktop::AAAuthSchemes, @resourceName : Win32cr::Foundation::BSTR, @portNumber : Int32, @protocolName : Win32cr::Foundation::BSTR, @numberOfBytesReceived : Int32, @numberOfBytesTransfered : Int32, @reasonForDisconnect : Win32cr::Foundation::BSTR, @mainSessionId : LibC::GUID, @subSessionId : Int32)
    end
  end

  @[Extern]
  struct WTS_SERVER_INFOW
    property pServerName : Win32cr::Foundation::PWSTR
    def initialize(@pServerName : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct WTS_SERVER_INFOA
    property pServerName : Win32cr::Foundation::PSTR
    def initialize(@pServerName : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct WTS_SESSION_INFOW
    property session_id : UInt32
    property pWinStationName : Win32cr::Foundation::PWSTR
    property state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS
    def initialize(@session_id : UInt32, @pWinStationName : Win32cr::Foundation::PWSTR, @state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS)
    end
  end

  @[Extern]
  struct WTS_SESSION_INFOA
    property session_id : UInt32
    property pWinStationName : Win32cr::Foundation::PSTR
    property state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS
    def initialize(@session_id : UInt32, @pWinStationName : Win32cr::Foundation::PSTR, @state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS)
    end
  end

  @[Extern]
  struct WTS_SESSION_INFO_1W
    property exec_env_id : UInt32
    property state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS
    property session_id : UInt32
    property pSessionName : Win32cr::Foundation::PWSTR
    property pHostName : Win32cr::Foundation::PWSTR
    property pUserName : Win32cr::Foundation::PWSTR
    property pDomainName : Win32cr::Foundation::PWSTR
    property pFarmName : Win32cr::Foundation::PWSTR
    def initialize(@exec_env_id : UInt32, @state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS, @session_id : UInt32, @pSessionName : Win32cr::Foundation::PWSTR, @pHostName : Win32cr::Foundation::PWSTR, @pUserName : Win32cr::Foundation::PWSTR, @pDomainName : Win32cr::Foundation::PWSTR, @pFarmName : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct WTS_SESSION_INFO_1A
    property exec_env_id : UInt32
    property state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS
    property session_id : UInt32
    property pSessionName : Win32cr::Foundation::PSTR
    property pHostName : Win32cr::Foundation::PSTR
    property pUserName : Win32cr::Foundation::PSTR
    property pDomainName : Win32cr::Foundation::PSTR
    property pFarmName : Win32cr::Foundation::PSTR
    def initialize(@exec_env_id : UInt32, @state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS, @session_id : UInt32, @pSessionName : Win32cr::Foundation::PSTR, @pHostName : Win32cr::Foundation::PSTR, @pUserName : Win32cr::Foundation::PSTR, @pDomainName : Win32cr::Foundation::PSTR, @pFarmName : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct WTS_PROCESS_INFOW
    property session_id : UInt32
    property process_id : UInt32
    property pProcessName : Win32cr::Foundation::PWSTR
    property pUserSid : Win32cr::Security::PSID
    def initialize(@session_id : UInt32, @process_id : UInt32, @pProcessName : Win32cr::Foundation::PWSTR, @pUserSid : Win32cr::Security::PSID)
    end
  end

  @[Extern]
  struct WTS_PROCESS_INFOA
    property session_id : UInt32
    property process_id : UInt32
    property pProcessName : Win32cr::Foundation::PSTR
    property pUserSid : Win32cr::Security::PSID
    def initialize(@session_id : UInt32, @process_id : UInt32, @pProcessName : Win32cr::Foundation::PSTR, @pUserSid : Win32cr::Security::PSID)
    end
  end

  @[Extern]
  struct WTSCONFIGINFOW
    property version : UInt32
    property fConnectClientDrivesAtLogon : UInt32
    property fConnectPrinterAtLogon : UInt32
    property fDisablePrinterRedirection : UInt32
    property fDisableDefaultMainClientPrinter : UInt32
    property shadow_settings : UInt32
    property logon_user_name : UInt16[21]
    property logon_domain : UInt16[18]
    property work_directory : UInt16[261]
    property initial_program : UInt16[261]
    property application_name : UInt16[261]
    def initialize(@version : UInt32, @fConnectClientDrivesAtLogon : UInt32, @fConnectPrinterAtLogon : UInt32, @fDisablePrinterRedirection : UInt32, @fDisableDefaultMainClientPrinter : UInt32, @shadow_settings : UInt32, @logon_user_name : UInt16[21], @logon_domain : UInt16[18], @work_directory : UInt16[261], @initial_program : UInt16[261], @application_name : UInt16[261])
    end
  end

  @[Extern]
  struct WTSCONFIGINFOA
    property version : UInt32
    property fConnectClientDrivesAtLogon : UInt32
    property fConnectPrinterAtLogon : UInt32
    property fDisablePrinterRedirection : UInt32
    property fDisableDefaultMainClientPrinter : UInt32
    property shadow_settings : UInt32
    property logon_user_name : Win32cr::Foundation::CHAR[21]
    property logon_domain : Win32cr::Foundation::CHAR[18]
    property work_directory : Win32cr::Foundation::CHAR[261]
    property initial_program : Win32cr::Foundation::CHAR[261]
    property application_name : Win32cr::Foundation::CHAR[261]
    def initialize(@version : UInt32, @fConnectClientDrivesAtLogon : UInt32, @fConnectPrinterAtLogon : UInt32, @fDisablePrinterRedirection : UInt32, @fDisableDefaultMainClientPrinter : UInt32, @shadow_settings : UInt32, @logon_user_name : Win32cr::Foundation::CHAR[21], @logon_domain : Win32cr::Foundation::CHAR[18], @work_directory : Win32cr::Foundation::CHAR[261], @initial_program : Win32cr::Foundation::CHAR[261], @application_name : Win32cr::Foundation::CHAR[261])
    end
  end

  @[Extern]
  struct WTSINFOW
    property state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS
    property session_id : UInt32
    property incoming_bytes : UInt32
    property outgoing_bytes : UInt32
    property incoming_frames : UInt32
    property outgoing_frames : UInt32
    property incoming_compressed_bytes : UInt32
    property outgoing_compressed_bytes : UInt32
    property win_station_name : UInt16[32]
    property domain : UInt16[17]
    property user_name : UInt16[21]
    property connect_time : Int64
    property disconnect_time : Int64
    property last_input_time : Int64
    property logon_time : Int64
    property current_time : Int64
    def initialize(@state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS, @session_id : UInt32, @incoming_bytes : UInt32, @outgoing_bytes : UInt32, @incoming_frames : UInt32, @outgoing_frames : UInt32, @incoming_compressed_bytes : UInt32, @outgoing_compressed_bytes : UInt32, @win_station_name : UInt16[32], @domain : UInt16[17], @user_name : UInt16[21], @connect_time : Int64, @disconnect_time : Int64, @last_input_time : Int64, @logon_time : Int64, @current_time : Int64)
    end
  end

  @[Extern]
  struct WTSINFOA
    property state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS
    property session_id : UInt32
    property incoming_bytes : UInt32
    property outgoing_bytes : UInt32
    property incoming_frames : UInt32
    property outgoing_frames : UInt32
    property incoming_compressed_bytes : UInt32
    property outgoing_compressed_by : UInt32
    property win_station_name : Win32cr::Foundation::CHAR[32]
    property domain : Win32cr::Foundation::CHAR[17]
    property user_name : Win32cr::Foundation::CHAR[21]
    property connect_time : Int64
    property disconnect_time : Int64
    property last_input_time : Int64
    property logon_time : Int64
    property current_time : Int64
    def initialize(@state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS, @session_id : UInt32, @incoming_bytes : UInt32, @outgoing_bytes : UInt32, @incoming_frames : UInt32, @outgoing_frames : UInt32, @incoming_compressed_bytes : UInt32, @outgoing_compressed_by : UInt32, @win_station_name : Win32cr::Foundation::CHAR[32], @domain : Win32cr::Foundation::CHAR[17], @user_name : Win32cr::Foundation::CHAR[21], @connect_time : Int64, @disconnect_time : Int64, @last_input_time : Int64, @logon_time : Int64, @current_time : Int64)
    end
  end

  @[Extern]
  struct WTSINFOEX_LEVEL1_W
    property session_id : UInt32
    property session_state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS
    property session_flags : Int32
    property win_station_name : UInt16[33]
    property user_name : UInt16[21]
    property domain_name : UInt16[18]
    property logon_time : Int64
    property connect_time : Int64
    property disconnect_time : Int64
    property last_input_time : Int64
    property current_time : Int64
    property incoming_bytes : UInt32
    property outgoing_bytes : UInt32
    property incoming_frames : UInt32
    property outgoing_frames : UInt32
    property incoming_compressed_bytes : UInt32
    property outgoing_compressed_bytes : UInt32
    def initialize(@session_id : UInt32, @session_state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS, @session_flags : Int32, @win_station_name : UInt16[33], @user_name : UInt16[21], @domain_name : UInt16[18], @logon_time : Int64, @connect_time : Int64, @disconnect_time : Int64, @last_input_time : Int64, @current_time : Int64, @incoming_bytes : UInt32, @outgoing_bytes : UInt32, @incoming_frames : UInt32, @outgoing_frames : UInt32, @incoming_compressed_bytes : UInt32, @outgoing_compressed_bytes : UInt32)
    end
  end

  @[Extern]
  struct WTSINFOEX_LEVEL1_A
    property session_id : UInt32
    property session_state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS
    property session_flags : Int32
    property win_station_name : Win32cr::Foundation::CHAR[33]
    property user_name : Win32cr::Foundation::CHAR[21]
    property domain_name : Win32cr::Foundation::CHAR[18]
    property logon_time : Int64
    property connect_time : Int64
    property disconnect_time : Int64
    property last_input_time : Int64
    property current_time : Int64
    property incoming_bytes : UInt32
    property outgoing_bytes : UInt32
    property incoming_frames : UInt32
    property outgoing_frames : UInt32
    property incoming_compressed_bytes : UInt32
    property outgoing_compressed_bytes : UInt32
    def initialize(@session_id : UInt32, @session_state : Win32cr::System::RemoteDesktop::WTS_CONNECTSTATE_CLASS, @session_flags : Int32, @win_station_name : Win32cr::Foundation::CHAR[33], @user_name : Win32cr::Foundation::CHAR[21], @domain_name : Win32cr::Foundation::CHAR[18], @logon_time : Int64, @connect_time : Int64, @disconnect_time : Int64, @last_input_time : Int64, @current_time : Int64, @incoming_bytes : UInt32, @outgoing_bytes : UInt32, @incoming_frames : UInt32, @outgoing_frames : UInt32, @incoming_compressed_bytes : UInt32, @outgoing_compressed_bytes : UInt32)
    end
  end

  @[Extern(union: true)]
  struct WTSINFOEX_LEVEL_W
    property wts_info_ex_level1 : Win32cr::System::RemoteDesktop::WTSINFOEX_LEVEL1_W
    def initialize(@wts_info_ex_level1 : Win32cr::System::RemoteDesktop::WTSINFOEX_LEVEL1_W)
    end
  end

  @[Extern(union: true)]
  struct WTSINFOEX_LEVEL_A
    property wts_info_ex_level1 : Win32cr::System::RemoteDesktop::WTSINFOEX_LEVEL1_A
    def initialize(@wts_info_ex_level1 : Win32cr::System::RemoteDesktop::WTSINFOEX_LEVEL1_A)
    end
  end

  @[Extern]
  struct WTSINFOEXW
    property level : UInt32
    property data : Win32cr::System::RemoteDesktop::WTSINFOEX_LEVEL_W
    def initialize(@level : UInt32, @data : Win32cr::System::RemoteDesktop::WTSINFOEX_LEVEL_W)
    end
  end

  @[Extern]
  struct WTSINFOEXA
    property level : UInt32
    property data : Win32cr::System::RemoteDesktop::WTSINFOEX_LEVEL_A
    def initialize(@level : UInt32, @data : Win32cr::System::RemoteDesktop::WTSINFOEX_LEVEL_A)
    end
  end

  @[Extern]
  struct WTSCLIENTW
    property client_name : UInt16[21]
    property domain : UInt16[18]
    property user_name : UInt16[21]
    property work_directory : UInt16[261]
    property initial_program : UInt16[261]
    property encryption_level : UInt8
    property client_address_family : UInt32
    property client_address : UInt16[31]
    property h_res : UInt16
    property v_res : UInt16
    property color_depth : UInt16
    property client_directory : UInt16[261]
    property client_build_number : UInt32
    property client_hardware_id : UInt32
    property client_product_id : UInt16
    property out_buf_count_host : UInt16
    property out_buf_count_client : UInt16
    property out_buf_length : UInt16
    property device_id : UInt16[261]
    def initialize(@client_name : UInt16[21], @domain : UInt16[18], @user_name : UInt16[21], @work_directory : UInt16[261], @initial_program : UInt16[261], @encryption_level : UInt8, @client_address_family : UInt32, @client_address : UInt16[31], @h_res : UInt16, @v_res : UInt16, @color_depth : UInt16, @client_directory : UInt16[261], @client_build_number : UInt32, @client_hardware_id : UInt32, @client_product_id : UInt16, @out_buf_count_host : UInt16, @out_buf_count_client : UInt16, @out_buf_length : UInt16, @device_id : UInt16[261])
    end
  end

  @[Extern]
  struct WTSCLIENTA
    property client_name : Win32cr::Foundation::CHAR[21]
    property domain : Win32cr::Foundation::CHAR[18]
    property user_name : Win32cr::Foundation::CHAR[21]
    property work_directory : Win32cr::Foundation::CHAR[261]
    property initial_program : Win32cr::Foundation::CHAR[261]
    property encryption_level : UInt8
    property client_address_family : UInt32
    property client_address : UInt16[31]
    property h_res : UInt16
    property v_res : UInt16
    property color_depth : UInt16
    property client_directory : Win32cr::Foundation::CHAR[261]
    property client_build_number : UInt32
    property client_hardware_id : UInt32
    property client_product_id : UInt16
    property out_buf_count_host : UInt16
    property out_buf_count_client : UInt16
    property out_buf_length : UInt16
    property device_id : Win32cr::Foundation::CHAR[261]
    def initialize(@client_name : Win32cr::Foundation::CHAR[21], @domain : Win32cr::Foundation::CHAR[18], @user_name : Win32cr::Foundation::CHAR[21], @work_directory : Win32cr::Foundation::CHAR[261], @initial_program : Win32cr::Foundation::CHAR[261], @encryption_level : UInt8, @client_address_family : UInt32, @client_address : UInt16[31], @h_res : UInt16, @v_res : UInt16, @color_depth : UInt16, @client_directory : Win32cr::Foundation::CHAR[261], @client_build_number : UInt32, @client_hardware_id : UInt32, @client_product_id : UInt16, @out_buf_count_host : UInt16, @out_buf_count_client : UInt16, @out_buf_length : UInt16, @device_id : Win32cr::Foundation::CHAR[261])
    end
  end

  @[Extern]
  struct PRODUCT_INFOA
    property company_name : Win32cr::Foundation::CHAR[256]
    property product_id : Win32cr::Foundation::CHAR[4]
    def initialize(@company_name : Win32cr::Foundation::CHAR[256], @product_id : Win32cr::Foundation::CHAR[4])
    end
  end

  @[Extern]
  struct PRODUCT_INFOW
    property company_name : UInt16[256]
    property product_id : UInt16[4]
    def initialize(@company_name : UInt16[256], @product_id : UInt16[4])
    end
  end

  @[Extern]
  struct WTS_VALIDATION_INFORMATIONA
    property product_info : Win32cr::System::RemoteDesktop::PRODUCT_INFOA
    property license : UInt8[16384]
    property license_length : UInt32
    property hardware_id : UInt8[20]
    property hardware_id_length : UInt32
    def initialize(@product_info : Win32cr::System::RemoteDesktop::PRODUCT_INFOA, @license : UInt8[16384], @license_length : UInt32, @hardware_id : UInt8[20], @hardware_id_length : UInt32)
    end
  end

  @[Extern]
  struct WTS_VALIDATION_INFORMATIONW
    property product_info : Win32cr::System::RemoteDesktop::PRODUCT_INFOW
    property license : UInt8[16384]
    property license_length : UInt32
    property hardware_id : UInt8[20]
    property hardware_id_length : UInt32
    def initialize(@product_info : Win32cr::System::RemoteDesktop::PRODUCT_INFOW, @license : UInt8[16384], @license_length : UInt32, @hardware_id : UInt8[20], @hardware_id_length : UInt32)
    end
  end

  @[Extern]
  struct WTS_CLIENT_ADDRESS
    property address_family : UInt32
    property address : UInt8[20]
    def initialize(@address_family : UInt32, @address : UInt8[20])
    end
  end

  @[Extern]
  struct WTS_CLIENT_DISPLAY
    property horizontal_resolution : UInt32
    property vertical_resolution : UInt32
    property color_depth : UInt32
    def initialize(@horizontal_resolution : UInt32, @vertical_resolution : UInt32, @color_depth : UInt32)
    end
  end

  @[Extern]
  struct WTSUSERCONFIGA
    property source : UInt32
    property inherit_initial_program : UInt32
    property allow_logon_terminal_server : UInt32
    property timeout_settings_connections : UInt32
    property timeout_settings_disconnections : UInt32
    property timeout_settings_idle : UInt32
    property device_client_drives : UInt32
    property device_client_printers : UInt32
    property client_default_printer : UInt32
    property broken_timeout_settings : UInt32
    property reconnect_settings : UInt32
    property shadowing_settings : UInt32
    property terminal_server_remote_home_dir : UInt32
    property initial_program : Win32cr::Foundation::CHAR[261]
    property work_directory : Win32cr::Foundation::CHAR[261]
    property terminal_server_profile_path : Win32cr::Foundation::CHAR[261]
    property terminal_server_home_dir : Win32cr::Foundation::CHAR[261]
    property terminal_server_home_dir_drive : Win32cr::Foundation::CHAR[4]
    def initialize(@source : UInt32, @inherit_initial_program : UInt32, @allow_logon_terminal_server : UInt32, @timeout_settings_connections : UInt32, @timeout_settings_disconnections : UInt32, @timeout_settings_idle : UInt32, @device_client_drives : UInt32, @device_client_printers : UInt32, @client_default_printer : UInt32, @broken_timeout_settings : UInt32, @reconnect_settings : UInt32, @shadowing_settings : UInt32, @terminal_server_remote_home_dir : UInt32, @initial_program : Win32cr::Foundation::CHAR[261], @work_directory : Win32cr::Foundation::CHAR[261], @terminal_server_profile_path : Win32cr::Foundation::CHAR[261], @terminal_server_home_dir : Win32cr::Foundation::CHAR[261], @terminal_server_home_dir_drive : Win32cr::Foundation::CHAR[4])
    end
  end

  @[Extern]
  struct WTSUSERCONFIGW
    property source : UInt32
    property inherit_initial_program : UInt32
    property allow_logon_terminal_server : UInt32
    property timeout_settings_connections : UInt32
    property timeout_settings_disconnections : UInt32
    property timeout_settings_idle : UInt32
    property device_client_drives : UInt32
    property device_client_printers : UInt32
    property client_default_printer : UInt32
    property broken_timeout_settings : UInt32
    property reconnect_settings : UInt32
    property shadowing_settings : UInt32
    property terminal_server_remote_home_dir : UInt32
    property initial_program : UInt16[261]
    property work_directory : UInt16[261]
    property terminal_server_profile_path : UInt16[261]
    property terminal_server_home_dir : UInt16[261]
    property terminal_server_home_dir_drive : UInt16[4]
    def initialize(@source : UInt32, @inherit_initial_program : UInt32, @allow_logon_terminal_server : UInt32, @timeout_settings_connections : UInt32, @timeout_settings_disconnections : UInt32, @timeout_settings_idle : UInt32, @device_client_drives : UInt32, @device_client_printers : UInt32, @client_default_printer : UInt32, @broken_timeout_settings : UInt32, @reconnect_settings : UInt32, @shadowing_settings : UInt32, @terminal_server_remote_home_dir : UInt32, @initial_program : UInt16[261], @work_directory : UInt16[261], @terminal_server_profile_path : UInt16[261], @terminal_server_home_dir : UInt16[261], @terminal_server_home_dir_drive : UInt16[4])
    end
  end

  @[Extern]
  struct WTS_SESSION_ADDRESS
    property address_family : UInt32
    property address : UInt8[20]
    def initialize(@address_family : UInt32, @address : UInt8[20])
    end
  end

  @[Extern]
  struct WTS_PROCESS_INFO_EXW
    property session_id : UInt32
    property process_id : UInt32
    property pProcessName : Win32cr::Foundation::PWSTR
    property pUserSid : Win32cr::Security::PSID
    property number_of_threads : UInt32
    property handle_count : UInt32
    property pagefile_usage : UInt32
    property peak_pagefile_usage : UInt32
    property working_set_size : UInt32
    property peak_working_set_size : UInt32
    property user_time : Int64
    property kernel_time : Int64
    def initialize(@session_id : UInt32, @process_id : UInt32, @pProcessName : Win32cr::Foundation::PWSTR, @pUserSid : Win32cr::Security::PSID, @number_of_threads : UInt32, @handle_count : UInt32, @pagefile_usage : UInt32, @peak_pagefile_usage : UInt32, @working_set_size : UInt32, @peak_working_set_size : UInt32, @user_time : Int64, @kernel_time : Int64)
    end
  end

  @[Extern]
  struct WTS_PROCESS_INFO_EXA
    property session_id : UInt32
    property process_id : UInt32
    property pProcessName : Win32cr::Foundation::PSTR
    property pUserSid : Win32cr::Security::PSID
    property number_of_threads : UInt32
    property handle_count : UInt32
    property pagefile_usage : UInt32
    property peak_pagefile_usage : UInt32
    property working_set_size : UInt32
    property peak_working_set_size : UInt32
    property user_time : Int64
    property kernel_time : Int64
    def initialize(@session_id : UInt32, @process_id : UInt32, @pProcessName : Win32cr::Foundation::PSTR, @pUserSid : Win32cr::Security::PSID, @number_of_threads : UInt32, @handle_count : UInt32, @pagefile_usage : UInt32, @peak_pagefile_usage : UInt32, @working_set_size : UInt32, @peak_working_set_size : UInt32, @user_time : Int64, @kernel_time : Int64)
    end
  end

  @[Extern]
  struct WTSLISTENERCONFIGW
    property version : UInt32
    property fEnableListener : UInt32
    property max_connection_count : UInt32
    property fPromptForPassword : UInt32
    property fInheritColorDepth : UInt32
    property color_depth : UInt32
    property fInheritBrokenTimeoutSettings : UInt32
    property broken_timeout_settings : UInt32
    property fDisablePrinterRedirection : UInt32
    property fDisableDriveRedirection : UInt32
    property fDisableComPortRedirection : UInt32
    property fDisableLPTPortRedirection : UInt32
    property fDisableClipboardRedirection : UInt32
    property fDisableAudioRedirection : UInt32
    property fDisablePNPRedirection : UInt32
    property fDisableDefaultMainClientPrinter : UInt32
    property lan_adapter : UInt32
    property port_number : UInt32
    property fInheritShadowSettings : UInt32
    property shadow_settings : UInt32
    property timeout_settings_connection : UInt32
    property timeout_settings_disconnection : UInt32
    property timeout_settings_idle : UInt32
    property security_layer : UInt32
    property min_encryption_level : UInt32
    property user_authentication : UInt32
    property comment : UInt16[61]
    property logon_user_name : UInt16[21]
    property logon_domain : UInt16[18]
    property work_directory : UInt16[261]
    property initial_program : UInt16[261]
    def initialize(@version : UInt32, @fEnableListener : UInt32, @max_connection_count : UInt32, @fPromptForPassword : UInt32, @fInheritColorDepth : UInt32, @color_depth : UInt32, @fInheritBrokenTimeoutSettings : UInt32, @broken_timeout_settings : UInt32, @fDisablePrinterRedirection : UInt32, @fDisableDriveRedirection : UInt32, @fDisableComPortRedirection : UInt32, @fDisableLPTPortRedirection : UInt32, @fDisableClipboardRedirection : UInt32, @fDisableAudioRedirection : UInt32, @fDisablePNPRedirection : UInt32, @fDisableDefaultMainClientPrinter : UInt32, @lan_adapter : UInt32, @port_number : UInt32, @fInheritShadowSettings : UInt32, @shadow_settings : UInt32, @timeout_settings_connection : UInt32, @timeout_settings_disconnection : UInt32, @timeout_settings_idle : UInt32, @security_layer : UInt32, @min_encryption_level : UInt32, @user_authentication : UInt32, @comment : UInt16[61], @logon_user_name : UInt16[21], @logon_domain : UInt16[18], @work_directory : UInt16[261], @initial_program : UInt16[261])
    end
  end

  @[Extern]
  struct WTSLISTENERCONFIGA
    property version : UInt32
    property fEnableListener : UInt32
    property max_connection_count : UInt32
    property fPromptForPassword : UInt32
    property fInheritColorDepth : UInt32
    property color_depth : UInt32
    property fInheritBrokenTimeoutSettings : UInt32
    property broken_timeout_settings : UInt32
    property fDisablePrinterRedirection : UInt32
    property fDisableDriveRedirection : UInt32
    property fDisableComPortRedirection : UInt32
    property fDisableLPTPortRedirection : UInt32
    property fDisableClipboardRedirection : UInt32
    property fDisableAudioRedirection : UInt32
    property fDisablePNPRedirection : UInt32
    property fDisableDefaultMainClientPrinter : UInt32
    property lan_adapter : UInt32
    property port_number : UInt32
    property fInheritShadowSettings : UInt32
    property shadow_settings : UInt32
    property timeout_settings_connection : UInt32
    property timeout_settings_disconnection : UInt32
    property timeout_settings_idle : UInt32
    property security_layer : UInt32
    property min_encryption_level : UInt32
    property user_authentication : UInt32
    property comment : Win32cr::Foundation::CHAR[61]
    property logon_user_name : Win32cr::Foundation::CHAR[21]
    property logon_domain : Win32cr::Foundation::CHAR[18]
    property work_directory : Win32cr::Foundation::CHAR[261]
    property initial_program : Win32cr::Foundation::CHAR[261]
    def initialize(@version : UInt32, @fEnableListener : UInt32, @max_connection_count : UInt32, @fPromptForPassword : UInt32, @fInheritColorDepth : UInt32, @color_depth : UInt32, @fInheritBrokenTimeoutSettings : UInt32, @broken_timeout_settings : UInt32, @fDisablePrinterRedirection : UInt32, @fDisableDriveRedirection : UInt32, @fDisableComPortRedirection : UInt32, @fDisableLPTPortRedirection : UInt32, @fDisableClipboardRedirection : UInt32, @fDisableAudioRedirection : UInt32, @fDisablePNPRedirection : UInt32, @fDisableDefaultMainClientPrinter : UInt32, @lan_adapter : UInt32, @port_number : UInt32, @fInheritShadowSettings : UInt32, @shadow_settings : UInt32, @timeout_settings_connection : UInt32, @timeout_settings_disconnection : UInt32, @timeout_settings_idle : UInt32, @security_layer : UInt32, @min_encryption_level : UInt32, @user_authentication : UInt32, @comment : Win32cr::Foundation::CHAR[61], @logon_user_name : Win32cr::Foundation::CHAR[21], @logon_domain : Win32cr::Foundation::CHAR[18], @work_directory : Win32cr::Foundation::CHAR[261], @initial_program : Win32cr::Foundation::CHAR[261])
    end
  end

  @[Extern]
  struct WTS_SERIALIZED_USER_CREDENTIAL
    property serialization_length : UInt32
    property serialization : UInt8*
    def initialize(@serialization_length : UInt32, @serialization : UInt8*)
    end
  end

  @[Extern]
  struct WTSSBX_IP_ADDRESS
    property address_family : Win32cr::System::RemoteDesktop::WTSSBX_ADDRESS_FAMILY
    property address : UInt8[16]
    property port_number : UInt16
    property dwScope : UInt32
    def initialize(@address_family : Win32cr::System::RemoteDesktop::WTSSBX_ADDRESS_FAMILY, @address : UInt8[16], @port_number : UInt16, @dwScope : UInt32)
    end
  end

  @[Extern]
  struct WTSSBX_MACHINE_CONNECT_INFO
    property wczMachineFQDN : UInt16[257]
    property wczMachineNetBiosName : UInt16[17]
    property dwNumOfIPAddr : UInt32
    property i_paddr : Win32cr::System::RemoteDesktop::WTSSBX_IP_ADDRESS[12]
    def initialize(@wczMachineFQDN : UInt16[257], @wczMachineNetBiosName : UInt16[17], @dwNumOfIPAddr : UInt32, @i_paddr : Win32cr::System::RemoteDesktop::WTSSBX_IP_ADDRESS[12])
    end
  end

  @[Extern]
  struct WTSSBX_MACHINE_INFO
    property client_connect_info : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_CONNECT_INFO
    property wczFarmName : UInt16[257]
    property internal_ip_address : Win32cr::System::RemoteDesktop::WTSSBX_IP_ADDRESS
    property dwMaxSessionsLimit : UInt32
    property server_weight : UInt32
    property single_session_mode : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_SESSION_MODE
    property in_drain : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_DRAIN
    property machine_state : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_STATE
    def initialize(@client_connect_info : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_CONNECT_INFO, @wczFarmName : UInt16[257], @internal_ip_address : Win32cr::System::RemoteDesktop::WTSSBX_IP_ADDRESS, @dwMaxSessionsLimit : UInt32, @server_weight : UInt32, @single_session_mode : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_SESSION_MODE, @in_drain : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_DRAIN, @machine_state : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_STATE)
    end
  end

  @[Extern]
  struct WTSSBX_SESSION_INFO
    property wszUserName : UInt16[105]
    property wszDomainName : UInt16[257]
    property application_type : UInt16[257]
    property dwSessionId : UInt32
    property create_time : Win32cr::Foundation::FILETIME
    property disconnect_time : Win32cr::Foundation::FILETIME
    property session_state : Win32cr::System::RemoteDesktop::WTSSBX_SESSION_STATE
    def initialize(@wszUserName : UInt16[105], @wszDomainName : UInt16[257], @application_type : UInt16[257], @dwSessionId : UInt32, @create_time : Win32cr::Foundation::FILETIME, @disconnect_time : Win32cr::Foundation::FILETIME, @session_state : Win32cr::System::RemoteDesktop::WTSSBX_SESSION_STATE)
    end
  end

  @[Extern]
  @[Packed]
  struct CHANNEL_DEF
    property name : Win32cr::Foundation::CHAR[8]
    property options : UInt32
    def initialize(@name : Win32cr::Foundation::CHAR[8], @options : UInt32)
    end
  end

  @[Extern]
  struct CHANNEL_PDU_HEADER
    property length : UInt32
    property flags : UInt32
    def initialize(@length : UInt32, @flags : UInt32)
    end
  end

  @[Extern]
  struct CHANNEL_ENTRY_POINTS
    property cbSize : UInt32
    property protocolVersion : UInt32
    property pVirtualChannelInit : Win32cr::System::RemoteDesktop::PVIRTUALCHANNELINIT
    property pVirtualChannelOpen : Win32cr::System::RemoteDesktop::PVIRTUALCHANNELOPEN
    property pVirtualChannelClose : Win32cr::System::RemoteDesktop::PVIRTUALCHANNELCLOSE
    property pVirtualChannelWrite : Win32cr::System::RemoteDesktop::PVIRTUALCHANNELWRITE
    def initialize(@cbSize : UInt32, @protocolVersion : UInt32, @pVirtualChannelInit : Win32cr::System::RemoteDesktop::PVIRTUALCHANNELINIT, @pVirtualChannelOpen : Win32cr::System::RemoteDesktop::PVIRTUALCHANNELOPEN, @pVirtualChannelClose : Win32cr::System::RemoteDesktop::PVIRTUALCHANNELCLOSE, @pVirtualChannelWrite : Win32cr::System::RemoteDesktop::PVIRTUALCHANNELWRITE)
    end
  end

  @[Extern]
  struct CLIENT_DISPLAY
    property horizontal_resolution : UInt32
    property vertical_resolution : UInt32
    property color_depth : UInt32
    def initialize(@horizontal_resolution : UInt32, @vertical_resolution : UInt32, @color_depth : UInt32)
    end
  end

  @[Extern]
  struct TSSD_ConnectionPoint
    property server_address_b : UInt8[16]
    property address_type : Win32cr::System::RemoteDesktop::TSSD_AddrV46Type
    property port_number : UInt16
    property address_scope : UInt32
    def initialize(@server_address_b : UInt8[16], @address_type : Win32cr::System::RemoteDesktop::TSSD_AddrV46Type, @port_number : UInt16, @address_scope : UInt32)
    end
  end

  @[Extern]
  struct VM_NOTIFY_ENTRY
    property vm_name : UInt16[128]
    property vm_host : UInt16[128]
    def initialize(@vm_name : UInt16[128], @vm_host : UInt16[128])
    end
  end

  @[Extern]
  struct VM_PATCH_INFO
    property dwNumEntries : UInt32
    property pVmNames : Win32cr::Foundation::PWSTR*
    def initialize(@dwNumEntries : UInt32, @pVmNames : Win32cr::Foundation::PWSTR*)
    end
  end

  @[Extern]
  struct VM_NOTIFY_INFO
    property dwNumEntries : UInt32
    property ppVmEntries : Win32cr::System::RemoteDesktop::VM_NOTIFY_ENTRY**
    def initialize(@dwNumEntries : UInt32, @ppVmEntries : Win32cr::System::RemoteDesktop::VM_NOTIFY_ENTRY**)
    end
  end

  @[Extern]
  struct Pluginresource
    property alias__ : UInt16[256]
    property name : UInt16[256]
    property resourceFileContents : Win32cr::Foundation::PWSTR
    property fileExtension : UInt16[256]
    property resourcePluginType : UInt16[256]
    property isDiscoverable : UInt8
    property resourceType : Int32
    property pceIconSize : UInt32
    property iconContents : UInt8*
    property pcePluginBlobSize : UInt32
    property blobContents : UInt8*
    def initialize(@alias__ : UInt16[256], @name : UInt16[256], @resourceFileContents : Win32cr::Foundation::PWSTR, @fileExtension : UInt16[256], @resourcePluginType : UInt16[256], @isDiscoverable : UInt8, @resourceType : Int32, @pceIconSize : UInt32, @iconContents : UInt8*, @pcePluginBlobSize : UInt32, @blobContents : UInt8*)
    end
  end

  @[Extern]
  struct Pluginresource2fileassociation
    property extName : UInt16[256]
    property primaryHandler : UInt8
    property pceIconSize : UInt32
    property iconContents : UInt8*
    def initialize(@extName : UInt16[256], @primaryHandler : UInt8, @pceIconSize : UInt32, @iconContents : UInt8*)
    end
  end

  @[Extern]
  struct Pluginresource2
    property resourceV1 : Win32cr::System::RemoteDesktop::Pluginresource
    property pceFileAssocListSize : UInt32
    property fileAssocList : Win32cr::System::RemoteDesktop::Pluginresource2fileassociation*
    property securityDescriptor : Win32cr::Foundation::PWSTR
    property pceFolderListSize : UInt32
    property folderList : UInt16**
    def initialize(@resourceV1 : Win32cr::System::RemoteDesktop::Pluginresource, @pceFileAssocListSize : UInt32, @fileAssocList : Win32cr::System::RemoteDesktop::Pluginresource2fileassociation*, @securityDescriptor : Win32cr::Foundation::PWSTR, @pceFolderListSize : UInt32, @folderList : UInt16**)
    end
  end

  @[Extern]
  struct BITMAP_RENDERER_STATISTICS
    property dwFramesDelivered : UInt32
    property dwFramesDropped : UInt32
    def initialize(@dwFramesDelivered : UInt32, @dwFramesDropped : UInt32)
    end
  end

  @[Extern]
  struct WTSWindowInfo
    property hwnd : Win32cr::Foundation::HWND
    property height : Int32
    property width : Int32
    property view_width : Int32
    property view_height : Int32
    property view_offset_x : Int32
    property view_offset_y : Int32
    property scale : Float32
    def initialize(@hwnd : Win32cr::Foundation::HWND, @height : Int32, @width : Int32, @view_width : Int32, @view_height : Int32, @view_offset_x : Int32, @view_offset_y : Int32, @scale : Float32)
    end
  end

  @[Extern]
  @[Packed]
  struct RFX_GFX_RECT
    property left : Int32
    property top : Int32
    property right : Int32
    property bottom : Int32
    def initialize(@left : Int32, @top : Int32, @right : Int32, @bottom : Int32)
    end
  end

  @[Extern]
  @[Packed]
  struct RFX_GFX_MSG_HEADER
    property uMSGType : UInt16
    property cbSize : UInt16
    def initialize(@uMSGType : UInt16, @cbSize : UInt16)
    end
  end

  @[Extern]
  @[Packed]
  struct RFX_GFX_MONITOR_INFO
    property left : Int32
    property top : Int32
    property right : Int32
    property bottom : Int32
    property physicalWidth : UInt32
    property physicalHeight : UInt32
    property orientation : UInt32
    property primary : Win32cr::Foundation::BOOL
    def initialize(@left : Int32, @top : Int32, @right : Int32, @bottom : Int32, @physicalWidth : UInt32, @physicalHeight : UInt32, @orientation : UInt32, @primary : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  struct RFX_GFX_MSG_CLIENT_DESKTOP_INFO_REQUEST
    property channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER
    def initialize(@channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER)
    end
  end

  @[Extern]
  @[Packed]
  struct RFX_GFX_MSG_CLIENT_DESKTOP_INFO_RESPONSE
    property channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER
    property reserved : UInt32
    property monitorCount : UInt32
    property monitor_data : Win32cr::System::RemoteDesktop::RFX_GFX_MONITOR_INFO[16]
    property clientUniqueId : UInt16[32]
    def initialize(@channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER, @reserved : UInt32, @monitorCount : UInt32, @monitor_data : Win32cr::System::RemoteDesktop::RFX_GFX_MONITOR_INFO[16], @clientUniqueId : UInt16[32])
    end
  end

  @[Extern]
  @[Packed]
  struct RFX_GFX_MSG_DESKTOP_CONFIG_CHANGE_NOTIFY
    property channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER
    property ulWidth : UInt32
    property ulHeight : UInt32
    property ulBpp : UInt32
    property reserved : UInt32
    def initialize(@channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER, @ulWidth : UInt32, @ulHeight : UInt32, @ulBpp : UInt32, @reserved : UInt32)
    end
  end

  @[Extern]
  struct RFX_GFX_MSG_DESKTOP_CONFIG_CHANGE_CONFIRM
    property channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER
    def initialize(@channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER)
    end
  end

  @[Extern]
  @[Packed]
  struct RFX_GFX_MSG_DESKTOP_INPUT_RESET
    property channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER
    property ulWidth : UInt32
    property ulHeight : UInt32
    def initialize(@channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER, @ulWidth : UInt32, @ulHeight : UInt32)
    end
  end

  @[Extern]
  @[Packed]
  struct RFX_GFX_MSG_DISCONNECT_NOTIFY
    property channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER
    property disconnect_reason : UInt32
    def initialize(@channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER, @disconnect_reason : UInt32)
    end
  end

  @[Extern]
  struct RFX_GFX_MSG_DESKTOP_RESEND_REQUEST
    property channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER
    property redraw_rect : Win32cr::System::RemoteDesktop::RFX_GFX_RECT
    def initialize(@channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER, @redraw_rect : Win32cr::System::RemoteDesktop::RFX_GFX_RECT)
    end
  end

  @[Extern]
  struct RFX_GFX_MSG_RDP_DATA
    property channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER
    property rdpData : UInt8[1]
    def initialize(@channelHdr : Win32cr::System::RemoteDesktop::RFX_GFX_MSG_HEADER, @rdpData : UInt8[1])
    end
  end

  @[Extern]
  struct WTS_SOCKADDR
    property sin_family : UInt16
    property u : U_e__union_

    # Nested Type U_e__union_
    @[Extern(union: true)]
    struct U_e__union_
    property ipv4 : Ipv4_e__struct_
    property ipv6 : Ipv6_e__struct_

      # Nested Type Ipv4_e__struct_
      @[Extern]
      struct Ipv4_e__struct_
    property sin_port : UInt16
    property in_addr : UInt32
    property sin_zero : UInt8[8]
    def initialize(@sin_port : UInt16, @in_addr : UInt32, @sin_zero : UInt8[8])
    end
      end


      # Nested Type Ipv6_e__struct_
      @[Extern]
      struct Ipv6_e__struct_
    property sin6_port : UInt16
    property sin6_flowinfo : UInt32
    property sin6_addr : UInt16[8]
    property sin6_scope_id : UInt32
    def initialize(@sin6_port : UInt16, @sin6_flowinfo : UInt32, @sin6_addr : UInt16[8], @sin6_scope_id : UInt32)
    end
      end

    def initialize(@ipv4 : Ipv4_e__struct_, @ipv6 : Ipv6_e__struct_)
    end
    end

    def initialize(@sin_family : UInt16, @u : U_e__union_)
    end
  end

  @[Extern]
  struct WTS_SMALL_RECT
    property left : Int16
    property top : Int16
    property right : Int16
    property bottom : Int16
    def initialize(@left : Int16, @top : Int16, @right : Int16, @bottom : Int16)
    end
  end

  @[Extern]
  struct WTS_SERVICE_STATE
    property rcm_service_state : Win32cr::System::RemoteDesktop::WTS_RCM_SERVICE_STATE
    property rcm_drain_state : Win32cr::System::RemoteDesktop::WTS_RCM_DRAIN_STATE
    def initialize(@rcm_service_state : Win32cr::System::RemoteDesktop::WTS_RCM_SERVICE_STATE, @rcm_drain_state : Win32cr::System::RemoteDesktop::WTS_RCM_DRAIN_STATE)
    end
  end

  @[Extern]
  struct WTS_SESSION_ID
    property session_unique_guid : LibC::GUID
    property session_id : UInt32
    def initialize(@session_unique_guid : LibC::GUID, @session_id : UInt32)
    end
  end

  @[Extern]
  struct WTS_USER_CREDENTIAL
    property user_name : UInt16[256]
    property password : UInt16[256]
    property domain : UInt16[256]
    def initialize(@user_name : UInt16[256], @password : UInt16[256], @domain : UInt16[256])
    end
  end

  @[Extern]
  struct WTS_SYSTEMTIME
    property wYear : UInt16
    property wMonth : UInt16
    property wDayOfWeek : UInt16
    property wDay : UInt16
    property wHour : UInt16
    property wMinute : UInt16
    property wSecond : UInt16
    property wMilliseconds : UInt16
    def initialize(@wYear : UInt16, @wMonth : UInt16, @wDayOfWeek : UInt16, @wDay : UInt16, @wHour : UInt16, @wMinute : UInt16, @wSecond : UInt16, @wMilliseconds : UInt16)
    end
  end

  @[Extern]
  struct WTS_TIME_ZONE_INFORMATION
    property bias : Int32
    property standard_name : UInt16[32]
    property standard_date : Win32cr::System::RemoteDesktop::WTS_SYSTEMTIME
    property standard_bias : Int32
    property daylight_name : UInt16[32]
    property daylight_date : Win32cr::System::RemoteDesktop::WTS_SYSTEMTIME
    property daylight_bias : Int32
    def initialize(@bias : Int32, @standard_name : UInt16[32], @standard_date : Win32cr::System::RemoteDesktop::WTS_SYSTEMTIME, @standard_bias : Int32, @daylight_name : UInt16[32], @daylight_date : Win32cr::System::RemoteDesktop::WTS_SYSTEMTIME, @daylight_bias : Int32)
    end
  end

  @[Extern]
  struct WRDS_DYNAMIC_TIME_ZONE_INFORMATION
    property bias : Int32
    property standard_name : UInt16[32]
    property standard_date : Win32cr::System::RemoteDesktop::WTS_SYSTEMTIME
    property standard_bias : Int32
    property daylight_name : UInt16[32]
    property daylight_date : Win32cr::System::RemoteDesktop::WTS_SYSTEMTIME
    property daylight_bias : Int32
    property time_zone_key_name : UInt16[128]
    property dynamic_daylight_time_disabled : UInt16
    def initialize(@bias : Int32, @standard_name : UInt16[32], @standard_date : Win32cr::System::RemoteDesktop::WTS_SYSTEMTIME, @standard_bias : Int32, @daylight_name : UInt16[32], @daylight_date : Win32cr::System::RemoteDesktop::WTS_SYSTEMTIME, @daylight_bias : Int32, @time_zone_key_name : UInt16[128], @dynamic_daylight_time_disabled : UInt16)
    end
  end

  @[Extern]
  struct WTS_CLIENT_DATA
    property fDisableCtrlAltDel : Win32cr::Foundation::BOOLEAN
    property fDoubleClickDetect : Win32cr::Foundation::BOOLEAN
    property fEnableWindowsKey : Win32cr::Foundation::BOOLEAN
    property fHideTitleBar : Win32cr::Foundation::BOOLEAN
    property fInheritAutoLogon : Win32cr::Foundation::BOOL
    property fPromptForPassword : Win32cr::Foundation::BOOLEAN
    property fUsingSavedCreds : Win32cr::Foundation::BOOLEAN
    property domain : UInt16[256]
    property user_name : UInt16[256]
    property password : UInt16[256]
    property fPasswordIsScPin : Win32cr::Foundation::BOOLEAN
    property fInheritInitialProgram : Win32cr::Foundation::BOOL
    property work_directory : UInt16[257]
    property initial_program : UInt16[257]
    property fMaximizeShell : Win32cr::Foundation::BOOLEAN
    property encryption_level : UInt8
    property performance_flags : UInt32
    property protocol_name : UInt16[9]
    property protocol_type : UInt16
    property fInheritColorDepth : Win32cr::Foundation::BOOL
    property h_res : UInt16
    property v_res : UInt16
    property color_depth : UInt16
    property display_driver_name : UInt16[9]
    property display_device_name : UInt16[20]
    property fMouse : Win32cr::Foundation::BOOLEAN
    property keyboard_layout : UInt32
    property keyboard_type : UInt32
    property keyboard_sub_type : UInt32
    property keyboard_function_key : UInt32
    property imeFileName : UInt16[33]
    property active_input_locale : UInt32
    property fNoAudioPlayback : Win32cr::Foundation::BOOLEAN
    property fRemoteConsoleAudio : Win32cr::Foundation::BOOLEAN
    property audio_driver_name : UInt16[9]
    property client_time_zone : Win32cr::System::RemoteDesktop::WTS_TIME_ZONE_INFORMATION
    property client_name : UInt16[21]
    property serial_number : UInt32
    property client_address_family : UInt32
    property client_address : UInt16[31]
    property client_sock_address : Win32cr::System::RemoteDesktop::WTS_SOCKADDR
    property client_directory : UInt16[257]
    property client_build_number : UInt32
    property client_product_id : UInt16
    property out_buf_count_host : UInt16
    property out_buf_count_client : UInt16
    property out_buf_length : UInt16
    property client_session_id : UInt32
    property client_dig_product_id : UInt16[33]
    property fDisableCpm : Win32cr::Foundation::BOOLEAN
    property fDisableCdm : Win32cr::Foundation::BOOLEAN
    property fDisableCcm : Win32cr::Foundation::BOOLEAN
    property fDisableLPT : Win32cr::Foundation::BOOLEAN
    property fDisableClip : Win32cr::Foundation::BOOLEAN
    property fDisablePNP : Win32cr::Foundation::BOOLEAN
    def initialize(@fDisableCtrlAltDel : Win32cr::Foundation::BOOLEAN, @fDoubleClickDetect : Win32cr::Foundation::BOOLEAN, @fEnableWindowsKey : Win32cr::Foundation::BOOLEAN, @fHideTitleBar : Win32cr::Foundation::BOOLEAN, @fInheritAutoLogon : Win32cr::Foundation::BOOL, @fPromptForPassword : Win32cr::Foundation::BOOLEAN, @fUsingSavedCreds : Win32cr::Foundation::BOOLEAN, @domain : UInt16[256], @user_name : UInt16[256], @password : UInt16[256], @fPasswordIsScPin : Win32cr::Foundation::BOOLEAN, @fInheritInitialProgram : Win32cr::Foundation::BOOL, @work_directory : UInt16[257], @initial_program : UInt16[257], @fMaximizeShell : Win32cr::Foundation::BOOLEAN, @encryption_level : UInt8, @performance_flags : UInt32, @protocol_name : UInt16[9], @protocol_type : UInt16, @fInheritColorDepth : Win32cr::Foundation::BOOL, @h_res : UInt16, @v_res : UInt16, @color_depth : UInt16, @display_driver_name : UInt16[9], @display_device_name : UInt16[20], @fMouse : Win32cr::Foundation::BOOLEAN, @keyboard_layout : UInt32, @keyboard_type : UInt32, @keyboard_sub_type : UInt32, @keyboard_function_key : UInt32, @imeFileName : UInt16[33], @active_input_locale : UInt32, @fNoAudioPlayback : Win32cr::Foundation::BOOLEAN, @fRemoteConsoleAudio : Win32cr::Foundation::BOOLEAN, @audio_driver_name : UInt16[9], @client_time_zone : Win32cr::System::RemoteDesktop::WTS_TIME_ZONE_INFORMATION, @client_name : UInt16[21], @serial_number : UInt32, @client_address_family : UInt32, @client_address : UInt16[31], @client_sock_address : Win32cr::System::RemoteDesktop::WTS_SOCKADDR, @client_directory : UInt16[257], @client_build_number : UInt32, @client_product_id : UInt16, @out_buf_count_host : UInt16, @out_buf_count_client : UInt16, @out_buf_length : UInt16, @client_session_id : UInt32, @client_dig_product_id : UInt16[33], @fDisableCpm : Win32cr::Foundation::BOOLEAN, @fDisableCdm : Win32cr::Foundation::BOOLEAN, @fDisableCcm : Win32cr::Foundation::BOOLEAN, @fDisableLPT : Win32cr::Foundation::BOOLEAN, @fDisableClip : Win32cr::Foundation::BOOLEAN, @fDisablePNP : Win32cr::Foundation::BOOLEAN)
    end
  end

  @[Extern]
  struct WTS_USER_DATA
    property work_directory : UInt16[257]
    property initial_program : UInt16[257]
    property user_time_zone : Win32cr::System::RemoteDesktop::WTS_TIME_ZONE_INFORMATION
    def initialize(@work_directory : UInt16[257], @initial_program : UInt16[257], @user_time_zone : Win32cr::System::RemoteDesktop::WTS_TIME_ZONE_INFORMATION)
    end
  end

  @[Extern]
  struct WTS_POLICY_DATA
    property fDisableEncryption : Win32cr::Foundation::BOOLEAN
    property fDisableAutoReconnect : Win32cr::Foundation::BOOLEAN
    property color_depth : UInt32
    property min_encryption_level : UInt8
    property fDisableCpm : Win32cr::Foundation::BOOLEAN
    property fDisableCdm : Win32cr::Foundation::BOOLEAN
    property fDisableCcm : Win32cr::Foundation::BOOLEAN
    property fDisableLPT : Win32cr::Foundation::BOOLEAN
    property fDisableClip : Win32cr::Foundation::BOOLEAN
    property fDisablePNPRedir : Win32cr::Foundation::BOOLEAN
    def initialize(@fDisableEncryption : Win32cr::Foundation::BOOLEAN, @fDisableAutoReconnect : Win32cr::Foundation::BOOLEAN, @color_depth : UInt32, @min_encryption_level : UInt8, @fDisableCpm : Win32cr::Foundation::BOOLEAN, @fDisableCdm : Win32cr::Foundation::BOOLEAN, @fDisableCcm : Win32cr::Foundation::BOOLEAN, @fDisableLPT : Win32cr::Foundation::BOOLEAN, @fDisableClip : Win32cr::Foundation::BOOLEAN, @fDisablePNPRedir : Win32cr::Foundation::BOOLEAN)
    end
  end

  @[Extern]
  struct WTS_PROTOCOL_CACHE
    property cache_reads : UInt32
    property cache_hits : UInt32
    def initialize(@cache_reads : UInt32, @cache_hits : UInt32)
    end
  end

  @[Extern(union: true)]
  struct WTS_CACHE_STATS_UN
    property protocol_cache : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_CACHE[4]
    property t_share_cache_stats : UInt32
    property reserved : UInt32[20]
    def initialize(@protocol_cache : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_CACHE[4], @t_share_cache_stats : UInt32, @reserved : UInt32[20])
    end
  end

  @[Extern]
  struct WTS_CACHE_STATS
    property specific : UInt32
    property data : Win32cr::System::RemoteDesktop::WTS_CACHE_STATS_UN
    property protocol_type : UInt16
    property length : UInt16
    def initialize(@specific : UInt32, @data : Win32cr::System::RemoteDesktop::WTS_CACHE_STATS_UN, @protocol_type : UInt16, @length : UInt16)
    end
  end

  @[Extern]
  struct WTS_PROTOCOL_COUNTERS
    property wd_bytes : UInt32
    property wd_frames : UInt32
    property wait_for_out_buf : UInt32
    property frames : UInt32
    property bytes : UInt32
    property compressed_bytes : UInt32
    property compress_flushes : UInt32
    property errors : UInt32
    property timeouts : UInt32
    property async_framing_error : UInt32
    property async_overrun_error : UInt32
    property async_overflow_error : UInt32
    property async_parity_error : UInt32
    property td_errors : UInt32
    property protocol_type : UInt16
    property length : UInt16
    property specific : UInt16
    property reserved : UInt32[100]
    def initialize(@wd_bytes : UInt32, @wd_frames : UInt32, @wait_for_out_buf : UInt32, @frames : UInt32, @bytes : UInt32, @compressed_bytes : UInt32, @compress_flushes : UInt32, @errors : UInt32, @timeouts : UInt32, @async_framing_error : UInt32, @async_overrun_error : UInt32, @async_overflow_error : UInt32, @async_parity_error : UInt32, @td_errors : UInt32, @protocol_type : UInt16, @length : UInt16, @specific : UInt16, @reserved : UInt32[100])
    end
  end

  @[Extern]
  struct WTS_PROTOCOL_STATUS
    property output : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_COUNTERS
    property input : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_COUNTERS
    property cache : Win32cr::System::RemoteDesktop::WTS_CACHE_STATS
    property async_signal : UInt32
    property async_signal_mask : UInt32
    property counters : Int64[100]
    def initialize(@output : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_COUNTERS, @input : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_COUNTERS, @cache : Win32cr::System::RemoteDesktop::WTS_CACHE_STATS, @async_signal : UInt32, @async_signal_mask : UInt32, @counters : Int64[100])
    end
  end

  @[Extern]
  struct WTS_DISPLAY_IOCTL
    property pDisplayIOCtlData : UInt8[256]
    property cbDisplayIOCtlData : UInt32
    def initialize(@pDisplayIOCtlData : UInt8[256], @cbDisplayIOCtlData : UInt32)
    end
  end

  @[Extern]
  struct WTS_PROPERTY_VALUE
    property type__ : UInt16
    property u : U_e__union_

    # Nested Type U_e__union_
    @[Extern(union: true)]
    struct U_e__union_
    property ulVal : UInt32
    property strVal : Strval_e__struct_
    property bVal : Bval_e__struct_
    property guidVal : LibC::GUID

      # Nested Type Strval_e__struct_
      @[Extern]
      struct Strval_e__struct_
    property size : UInt32
    property pstrVal : Win32cr::Foundation::PWSTR
    def initialize(@size : UInt32, @pstrVal : Win32cr::Foundation::PWSTR)
    end
      end


      # Nested Type Bval_e__struct_
      @[Extern]
      struct Bval_e__struct_
    property size : UInt32
    property pbVal : Win32cr::Foundation::PSTR
    def initialize(@size : UInt32, @pbVal : Win32cr::Foundation::PSTR)
    end
      end

    def initialize(@ulVal : UInt32, @strVal : Strval_e__struct_, @bVal : Bval_e__struct_, @guidVal : LibC::GUID)
    end
    end

    def initialize(@type__ : UInt16, @u : U_e__union_)
    end
  end

  @[Extern]
  struct WTS_LICENSE_CAPABILITIES
    property key_exchange_alg : UInt32
    property protocol_ver : UInt32
    property fAuthenticateServer : Win32cr::Foundation::BOOL
    property cert_type : Win32cr::System::RemoteDesktop::WTS_CERT_TYPE
    property cbClientName : UInt32
    property rgbClientName : UInt8[42]
    def initialize(@key_exchange_alg : UInt32, @protocol_ver : UInt32, @fAuthenticateServer : Win32cr::Foundation::BOOL, @cert_type : Win32cr::System::RemoteDesktop::WTS_CERT_TYPE, @cbClientName : UInt32, @rgbClientName : UInt8[42])
    end
  end

  @[Extern]
  struct WRDS_LISTENER_SETTINGS_1
    property max_protocol_listener_connection_count : UInt32
    property security_descriptor_size : UInt32
    property pSecurityDescriptor : UInt8*
    def initialize(@max_protocol_listener_connection_count : UInt32, @security_descriptor_size : UInt32, @pSecurityDescriptor : UInt8*)
    end
  end

  @[Extern(union: true)]
  struct WRDS_LISTENER_SETTING
    property w_rds_listener_settings1 : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTINGS_1
    def initialize(@w_rds_listener_settings1 : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTINGS_1)
    end
  end

  @[Extern]
  struct WRDS_LISTENER_SETTINGS
    property w_rds_listener_setting_level : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTING_LEVEL
    property w_rds_listener_setting : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTING
    def initialize(@w_rds_listener_setting_level : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTING_LEVEL, @w_rds_listener_setting : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTING)
    end
  end

  @[Extern]
  struct WRDS_CONNECTION_SETTINGS_1
    property fInheritInitialProgram : Win32cr::Foundation::BOOLEAN
    property fInheritColorDepth : Win32cr::Foundation::BOOLEAN
    property fHideTitleBar : Win32cr::Foundation::BOOLEAN
    property fInheritAutoLogon : Win32cr::Foundation::BOOLEAN
    property fMaximizeShell : Win32cr::Foundation::BOOLEAN
    property fDisablePNP : Win32cr::Foundation::BOOLEAN
    property fPasswordIsScPin : Win32cr::Foundation::BOOLEAN
    property fPromptForPassword : Win32cr::Foundation::BOOLEAN
    property fDisableCpm : Win32cr::Foundation::BOOLEAN
    property fDisableCdm : Win32cr::Foundation::BOOLEAN
    property fDisableCcm : Win32cr::Foundation::BOOLEAN
    property fDisableLPT : Win32cr::Foundation::BOOLEAN
    property fDisableClip : Win32cr::Foundation::BOOLEAN
    property fResetBroken : Win32cr::Foundation::BOOLEAN
    property fDisableEncryption : Win32cr::Foundation::BOOLEAN
    property fDisableAutoReconnect : Win32cr::Foundation::BOOLEAN
    property fDisableCtrlAltDel : Win32cr::Foundation::BOOLEAN
    property fDoubleClickDetect : Win32cr::Foundation::BOOLEAN
    property fEnableWindowsKey : Win32cr::Foundation::BOOLEAN
    property fUsingSavedCreds : Win32cr::Foundation::BOOLEAN
    property fMouse : Win32cr::Foundation::BOOLEAN
    property fNoAudioPlayback : Win32cr::Foundation::BOOLEAN
    property fRemoteConsoleAudio : Win32cr::Foundation::BOOLEAN
    property encryption_level : UInt8
    property color_depth : UInt16
    property protocol_type : UInt16
    property h_res : UInt16
    property v_res : UInt16
    property client_product_id : UInt16
    property out_buf_count_host : UInt16
    property out_buf_count_client : UInt16
    property out_buf_length : UInt16
    property keyboard_layout : UInt32
    property max_connection_time : UInt32
    property max_disconnection_time : UInt32
    property max_idle_time : UInt32
    property performance_flags : UInt32
    property keyboard_type : UInt32
    property keyboard_sub_type : UInt32
    property keyboard_function_key : UInt32
    property active_input_locale : UInt32
    property serial_number : UInt32
    property client_address_family : UInt32
    property client_build_number : UInt32
    property client_session_id : UInt32
    property work_directory : UInt16[257]
    property initial_program : UInt16[257]
    property user_name : UInt16[256]
    property domain : UInt16[256]
    property password : UInt16[256]
    property protocol_name : UInt16[9]
    property display_driver_name : UInt16[9]
    property display_device_name : UInt16[20]
    property imeFileName : UInt16[33]
    property audio_driver_name : UInt16[9]
    property client_name : UInt16[21]
    property client_address : UInt16[31]
    property client_directory : UInt16[257]
    property client_dig_product_id : UInt16[33]
    property client_sock_address : Win32cr::System::RemoteDesktop::WTS_SOCKADDR
    property client_time_zone : Win32cr::System::RemoteDesktop::WTS_TIME_ZONE_INFORMATION
    property w_rds_listener_settings : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTINGS
    property event_log_activity_id : LibC::GUID
    property context_size : UInt32
    property context_data : UInt8*
    def initialize(@fInheritInitialProgram : Win32cr::Foundation::BOOLEAN, @fInheritColorDepth : Win32cr::Foundation::BOOLEAN, @fHideTitleBar : Win32cr::Foundation::BOOLEAN, @fInheritAutoLogon : Win32cr::Foundation::BOOLEAN, @fMaximizeShell : Win32cr::Foundation::BOOLEAN, @fDisablePNP : Win32cr::Foundation::BOOLEAN, @fPasswordIsScPin : Win32cr::Foundation::BOOLEAN, @fPromptForPassword : Win32cr::Foundation::BOOLEAN, @fDisableCpm : Win32cr::Foundation::BOOLEAN, @fDisableCdm : Win32cr::Foundation::BOOLEAN, @fDisableCcm : Win32cr::Foundation::BOOLEAN, @fDisableLPT : Win32cr::Foundation::BOOLEAN, @fDisableClip : Win32cr::Foundation::BOOLEAN, @fResetBroken : Win32cr::Foundation::BOOLEAN, @fDisableEncryption : Win32cr::Foundation::BOOLEAN, @fDisableAutoReconnect : Win32cr::Foundation::BOOLEAN, @fDisableCtrlAltDel : Win32cr::Foundation::BOOLEAN, @fDoubleClickDetect : Win32cr::Foundation::BOOLEAN, @fEnableWindowsKey : Win32cr::Foundation::BOOLEAN, @fUsingSavedCreds : Win32cr::Foundation::BOOLEAN, @fMouse : Win32cr::Foundation::BOOLEAN, @fNoAudioPlayback : Win32cr::Foundation::BOOLEAN, @fRemoteConsoleAudio : Win32cr::Foundation::BOOLEAN, @encryption_level : UInt8, @color_depth : UInt16, @protocol_type : UInt16, @h_res : UInt16, @v_res : UInt16, @client_product_id : UInt16, @out_buf_count_host : UInt16, @out_buf_count_client : UInt16, @out_buf_length : UInt16, @keyboard_layout : UInt32, @max_connection_time : UInt32, @max_disconnection_time : UInt32, @max_idle_time : UInt32, @performance_flags : UInt32, @keyboard_type : UInt32, @keyboard_sub_type : UInt32, @keyboard_function_key : UInt32, @active_input_locale : UInt32, @serial_number : UInt32, @client_address_family : UInt32, @client_build_number : UInt32, @client_session_id : UInt32, @work_directory : UInt16[257], @initial_program : UInt16[257], @user_name : UInt16[256], @domain : UInt16[256], @password : UInt16[256], @protocol_name : UInt16[9], @display_driver_name : UInt16[9], @display_device_name : UInt16[20], @imeFileName : UInt16[33], @audio_driver_name : UInt16[9], @client_name : UInt16[21], @client_address : UInt16[31], @client_directory : UInt16[257], @client_dig_product_id : UInt16[33], @client_sock_address : Win32cr::System::RemoteDesktop::WTS_SOCKADDR, @client_time_zone : Win32cr::System::RemoteDesktop::WTS_TIME_ZONE_INFORMATION, @w_rds_listener_settings : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTINGS, @event_log_activity_id : LibC::GUID, @context_size : UInt32, @context_data : UInt8*)
    end
  end

  @[Extern]
  struct WRDS_SETTINGS_1
    property w_rds_disable_clip_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_disable_clip_value : UInt32
    property w_rds_disable_lpt_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_disable_lpt_value : UInt32
    property w_rds_disable_ccm_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_disable_ccm_value : UInt32
    property w_rds_disable_cdm_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_disable_cdm_value : UInt32
    property w_rds_disable_cpm_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_disable_cpm_value : UInt32
    property w_rds_disable_pnp_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_disable_pnp_value : UInt32
    property w_rds_encryption_level_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_encryption_value : UInt32
    property w_rds_color_depth_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_color_depth_value : UInt32
    property w_rds_disable_auto_reconnecet_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_disable_auto_reconnecet_value : UInt32
    property w_rds_disable_encryption_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_disable_encryption_value : UInt32
    property w_rds_reset_broken_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_reset_broken_value : UInt32
    property w_rds_max_idle_time_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_max_idle_time_value : UInt32
    property w_rds_max_disconnect_time_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_max_disconnect_time_value : UInt32
    property w_rds_max_connect_time_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_max_connect_time_value : UInt32
    property w_rds_keep_alive_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS
    property w_rds_keep_alive_start_value : Win32cr::Foundation::BOOLEAN
    property w_rds_keep_alive_interval_value : UInt32
    def initialize(@w_rds_disable_clip_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_disable_clip_value : UInt32, @w_rds_disable_lpt_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_disable_lpt_value : UInt32, @w_rds_disable_ccm_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_disable_ccm_value : UInt32, @w_rds_disable_cdm_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_disable_cdm_value : UInt32, @w_rds_disable_cpm_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_disable_cpm_value : UInt32, @w_rds_disable_pnp_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_disable_pnp_value : UInt32, @w_rds_encryption_level_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_encryption_value : UInt32, @w_rds_color_depth_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_color_depth_value : UInt32, @w_rds_disable_auto_reconnecet_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_disable_auto_reconnecet_value : UInt32, @w_rds_disable_encryption_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_disable_encryption_value : UInt32, @w_rds_reset_broken_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_reset_broken_value : UInt32, @w_rds_max_idle_time_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_max_idle_time_value : UInt32, @w_rds_max_disconnect_time_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_max_disconnect_time_value : UInt32, @w_rds_max_connect_time_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_max_connect_time_value : UInt32, @w_rds_keep_alive_status : Win32cr::System::RemoteDesktop::WRDS_SETTING_STATUS, @w_rds_keep_alive_start_value : Win32cr::Foundation::BOOLEAN, @w_rds_keep_alive_interval_value : UInt32)
    end
  end

  @[Extern(union: true)]
  struct WRDS_CONNECTION_SETTING
    property w_rds_connection_settings1 : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS_1
    def initialize(@w_rds_connection_settings1 : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS_1)
    end
  end

  @[Extern]
  struct WRDS_CONNECTION_SETTINGS
    property w_rds_connection_setting_level : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTING_LEVEL
    property w_rds_connection_setting : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTING
    def initialize(@w_rds_connection_setting_level : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTING_LEVEL, @w_rds_connection_setting : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTING)
    end
  end

  @[Extern(union: true)]
  struct WRDS_SETTING
    property w_rds_settings1 : Win32cr::System::RemoteDesktop::WRDS_SETTINGS_1
    def initialize(@w_rds_settings1 : Win32cr::System::RemoteDesktop::WRDS_SETTINGS_1)
    end
  end

  @[Extern]
  struct WRDS_SETTINGS
    property w_rds_setting_type : Win32cr::System::RemoteDesktop::WRDS_SETTING_TYPE
    property w_rds_setting_level : Win32cr::System::RemoteDesktop::WRDS_SETTING_LEVEL
    property w_rds_setting : Win32cr::System::RemoteDesktop::WRDS_SETTING
    def initialize(@w_rds_setting_type : Win32cr::System::RemoteDesktop::WRDS_SETTING_TYPE, @w_rds_setting_level : Win32cr::System::RemoteDesktop::WRDS_SETTING_LEVEL, @w_rds_setting : Win32cr::System::RemoteDesktop::WRDS_SETTING)
    end
  end

  @[Extern]
  struct WTSSESSION_NOTIFICATION
    property cbSize : UInt32
    property dwSessionId : UInt32
    def initialize(@cbSize : UInt32, @dwSessionId : UInt32)
    end
  end

  @[Extern]
  struct IAudioEndpointVtable
    getter query_interface : Proc(IAudioEndpoint*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioEndpoint*, UInt32)
    getter release : Proc(IAudioEndpoint*, UInt32)
    getter get_frame_format : Proc(IAudioEndpoint*, Win32cr::Media::Audio::WAVEFORMATEX**, Win32cr::Foundation::HRESULT)
    getter get_frames_per_packet : Proc(IAudioEndpoint*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_latency : Proc(IAudioEndpoint*, Int64*, Win32cr::Foundation::HRESULT)
    getter set_stream_flags : Proc(IAudioEndpoint*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_event_handle : Proc(IAudioEndpoint*, Win32cr::Foundation::HANDLE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_frame_format, @get_frames_per_packet, @get_latency, @set_stream_flags, @set_event_handle)
    end
  end

  @[Extern]
  struct IAudioEndpoint
    GUID = LibC::GUID.new(0x30a99515_u32, 0x1527_u16, 0x4451_u16, StaticArray[0xaf_u8, 0x9f_u8, 0x0_u8, 0xc5_u8, 0xf0_u8, 0x23_u8, 0x4d_u8, 0xaf_u8])
    getter lpVtbl : IAudioEndpointVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioEndpoint*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioEndpoint*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioEndpoint*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_frame_format(this : IAudioEndpoint*, ppFormat : Win32cr::Media::Audio::WAVEFORMATEX**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_frame_format.call(this, ppFormat)
    end
    def get_frames_per_packet(this : IAudioEndpoint*, pFramesPerPacket : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_frames_per_packet.call(this, pFramesPerPacket)
    end
    def get_latency(this : IAudioEndpoint*, pLatency : Int64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_latency.call(this, pLatency)
    end
    def set_stream_flags(this : IAudioEndpoint*, streamFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_stream_flags.call(this, streamFlags)
    end
    def set_event_handle(this : IAudioEndpoint*, eventHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_event_handle.call(this, eventHandle)
    end

  end

  @[Extern]
  struct IAudioEndpointRTVtable
    getter query_interface : Proc(IAudioEndpointRT*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioEndpointRT*, UInt32)
    getter release : Proc(IAudioEndpointRT*, UInt32)
    getter get_current_padding : Proc(IAudioEndpointRT*, Int64*, Win32cr::System::RemoteDesktop::AE_CURRENT_POSITION*, Void)
    getter processing_complete : Proc(IAudioEndpointRT*, Void)
    getter set_pin_inactive : Proc(IAudioEndpointRT*, Win32cr::Foundation::HRESULT)
    getter set_pin_active : Proc(IAudioEndpointRT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current_padding, @processing_complete, @set_pin_inactive, @set_pin_active)
    end
  end

  @[Extern]
  struct IAudioEndpointRT
    GUID = LibC::GUID.new(0xdfd2005f_u32, 0xa6e5_u16, 0x4d39_u16, StaticArray[0xa2_u8, 0x65_u8, 0x93_u8, 0x9a_u8, 0xda_u8, 0x9f_u8, 0xbb_u8, 0x4d_u8])
    getter lpVtbl : IAudioEndpointRTVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioEndpointRT*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioEndpointRT*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioEndpointRT*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current_padding(this : IAudioEndpointRT*, pPadding : Int64*, pAeCurrentPosition : Win32cr::System::RemoteDesktop::AE_CURRENT_POSITION*) : Void
      @lpVtbl.try &.value.get_current_padding.call(this, pPadding, pAeCurrentPosition)
    end
    def processing_complete(this : IAudioEndpointRT*) : Void
      @lpVtbl.try &.value.processing_complete.call(this)
    end
    def set_pin_inactive(this : IAudioEndpointRT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_pin_inactive.call(this)
    end
    def set_pin_active(this : IAudioEndpointRT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_pin_active.call(this)
    end

  end

  @[Extern]
  struct IAudioInputEndpointRTVtable
    getter query_interface : Proc(IAudioInputEndpointRT*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioInputEndpointRT*, UInt32)
    getter release : Proc(IAudioInputEndpointRT*, UInt32)
    getter get_input_data_pointer : Proc(IAudioInputEndpointRT*, Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY*, Win32cr::System::RemoteDesktop::AE_CURRENT_POSITION*, Void)
    getter release_input_data_pointer : Proc(IAudioInputEndpointRT*, UInt32, LibC::UIntPtrT, Void)
    getter pulse_endpoint : Proc(IAudioInputEndpointRT*, Void)
    def initialize(@query_interface, @add_ref, @release, @get_input_data_pointer, @release_input_data_pointer, @pulse_endpoint)
    end
  end

  @[Extern]
  struct IAudioInputEndpointRT
    GUID = LibC::GUID.new(0x8026ab61_u32, 0x92b2_u16, 0x43c1_u16, StaticArray[0xa1_u8, 0xdf_u8, 0x5c_u8, 0x37_u8, 0xeb_u8, 0xd0_u8, 0x8d_u8, 0x82_u8])
    getter lpVtbl : IAudioInputEndpointRTVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioInputEndpointRT*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioInputEndpointRT*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioInputEndpointRT*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_input_data_pointer(this : IAudioInputEndpointRT*, pConnectionProperty : Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY*, pAeTimeStamp : Win32cr::System::RemoteDesktop::AE_CURRENT_POSITION*) : Void
      @lpVtbl.try &.value.get_input_data_pointer.call(this, pConnectionProperty, pAeTimeStamp)
    end
    def release_input_data_pointer(this : IAudioInputEndpointRT*, u32FrameCount : UInt32, pDataPointer : LibC::UIntPtrT) : Void
      @lpVtbl.try &.value.release_input_data_pointer.call(this, u32FrameCount, pDataPointer)
    end
    def pulse_endpoint(this : IAudioInputEndpointRT*) : Void
      @lpVtbl.try &.value.pulse_endpoint.call(this)
    end

  end

  @[Extern]
  struct IAudioOutputEndpointRTVtable
    getter query_interface : Proc(IAudioOutputEndpointRT*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioOutputEndpointRT*, UInt32)
    getter release : Proc(IAudioOutputEndpointRT*, UInt32)
    getter get_output_data_pointer : Proc(IAudioOutputEndpointRT*, UInt32, Win32cr::System::RemoteDesktop::AE_CURRENT_POSITION*, LibC::UIntPtrT)
    getter release_output_data_pointer : Proc(IAudioOutputEndpointRT*, Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY*, Void)
    getter pulse_endpoint : Proc(IAudioOutputEndpointRT*, Void)
    def initialize(@query_interface, @add_ref, @release, @get_output_data_pointer, @release_output_data_pointer, @pulse_endpoint)
    end
  end

  @[Extern]
  struct IAudioOutputEndpointRT
    GUID = LibC::GUID.new(0x8fa906e4_u32, 0xc31c_u16, 0x4e31_u16, StaticArray[0x93_u8, 0x2e_u8, 0x19_u8, 0xa6_u8, 0x63_u8, 0x85_u8, 0xe9_u8, 0xaa_u8])
    getter lpVtbl : IAudioOutputEndpointRTVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioOutputEndpointRT*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioOutputEndpointRT*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioOutputEndpointRT*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_output_data_pointer(this : IAudioOutputEndpointRT*, u32FrameCount : UInt32, pAeTimeStamp : Win32cr::System::RemoteDesktop::AE_CURRENT_POSITION*) : LibC::UIntPtrT
      @lpVtbl.try &.value.get_output_data_pointer.call(this, u32FrameCount, pAeTimeStamp)
    end
    def release_output_data_pointer(this : IAudioOutputEndpointRT*, pConnectionProperty : Win32cr::Media::Audio::Apo::APO_CONNECTION_PROPERTY*) : Void
      @lpVtbl.try &.value.release_output_data_pointer.call(this, pConnectionProperty)
    end
    def pulse_endpoint(this : IAudioOutputEndpointRT*) : Void
      @lpVtbl.try &.value.pulse_endpoint.call(this)
    end

  end

  @[Extern]
  struct IAudioDeviceEndpointVtable
    getter query_interface : Proc(IAudioDeviceEndpoint*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioDeviceEndpoint*, UInt32)
    getter release : Proc(IAudioDeviceEndpoint*, UInt32)
    getter set_buffer : Proc(IAudioDeviceEndpoint*, Int64, UInt32, Win32cr::Foundation::HRESULT)
    getter get_rt_caps : Proc(IAudioDeviceEndpoint*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_event_driven_capable : Proc(IAudioDeviceEndpoint*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter write_exclusive_mode_parameters_to_shared_memory : Proc(IAudioDeviceEndpoint*, LibC::UIntPtrT, Int64, Int64, UInt32, UInt32*, LibC::UIntPtrT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_buffer, @get_rt_caps, @get_event_driven_capable, @write_exclusive_mode_parameters_to_shared_memory)
    end
  end

  @[Extern]
  struct IAudioDeviceEndpoint
    GUID = LibC::GUID.new(0xd4952f5a_u32, 0xa0b2_u16, 0x4cc4_u16, StaticArray[0x8b_u8, 0x82_u8, 0x93_u8, 0x58_u8, 0x48_u8, 0x8d_u8, 0xd8_u8, 0xac_u8])
    getter lpVtbl : IAudioDeviceEndpointVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioDeviceEndpoint*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioDeviceEndpoint*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioDeviceEndpoint*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_buffer(this : IAudioDeviceEndpoint*, max_period : Int64, u32LatencyCoefficient : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_buffer.call(this, max_period, u32LatencyCoefficient)
    end
    def get_rt_caps(this : IAudioDeviceEndpoint*, pbIsRTCapable : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rt_caps.call(this, pbIsRTCapable)
    end
    def get_event_driven_capable(this : IAudioDeviceEndpoint*, pbisEventCapable : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_event_driven_capable.call(this, pbisEventCapable)
    end
    def write_exclusive_mode_parameters_to_shared_memory(this : IAudioDeviceEndpoint*, hTargetProcess : LibC::UIntPtrT, hnsPeriod : Int64, hnsBufferDuration : Int64, u32LatencyCoefficient : UInt32, pu32SharedMemorySize : UInt32*, phSharedMemory : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write_exclusive_mode_parameters_to_shared_memory.call(this, hTargetProcess, hnsPeriod, hnsBufferDuration, u32LatencyCoefficient, pu32SharedMemorySize, phSharedMemory)
    end

  end

  @[Extern]
  struct IAudioEndpointControlVtable
    getter query_interface : Proc(IAudioEndpointControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAudioEndpointControl*, UInt32)
    getter release : Proc(IAudioEndpointControl*, UInt32)
    getter start : Proc(IAudioEndpointControl*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IAudioEndpointControl*, Win32cr::Foundation::HRESULT)
    getter stop : Proc(IAudioEndpointControl*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @start, @reset, @stop)
    end
  end

  @[Extern]
  struct IAudioEndpointControl
    GUID = LibC::GUID.new(0xc684b72a_u32, 0x6df4_u16, 0x4774_u16, StaticArray[0xbd_u8, 0xf9_u8, 0x76_u8, 0xb7_u8, 0x75_u8, 0x9_u8, 0xb6_u8, 0x53_u8])
    getter lpVtbl : IAudioEndpointControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAudioEndpointControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAudioEndpointControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAudioEndpointControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def start(this : IAudioEndpointControl*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start.call(this)
    end
    def reset(this : IAudioEndpointControl*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def stop(this : IAudioEndpointControl*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop.call(this)
    end

  end

  @[Extern]
  struct IADsTSUserExVtable
    getter query_interface : Proc(IADsTSUserEx*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IADsTSUserEx*, UInt32)
    getter release : Proc(IADsTSUserEx*, UInt32)
    getter get_type_info_count : Proc(IADsTSUserEx*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IADsTSUserEx*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IADsTSUserEx*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IADsTSUserEx*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_TerminalServicesProfilePath : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TerminalServicesProfilePath : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_TerminalServicesHomeDirectory : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TerminalServicesHomeDirectory : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_TerminalServicesHomeDrive : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TerminalServicesHomeDrive : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_AllowLogon : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_AllowLogon : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_EnableRemoteControl : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_EnableRemoteControl : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_MaxDisconnectionTime : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_MaxDisconnectionTime : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_MaxConnectionTime : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_MaxConnectionTime : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_MaxIdleTime : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_MaxIdleTime : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_ReconnectionAction : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_ReconnectionAction : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_BrokenConnectionAction : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_BrokenConnectionAction : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_ConnectClientDrivesAtLogon : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_ConnectClientDrivesAtLogon : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_ConnectClientPrintersAtLogon : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_ConnectClientPrintersAtLogon : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_DefaultToMainPrinter : Proc(IADsTSUserEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter put_DefaultToMainPrinter : Proc(IADsTSUserEx*, Int32, Win32cr::Foundation::HRESULT)
    getter get_TerminalServicesWorkDirectory : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TerminalServicesWorkDirectory : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_TerminalServicesInitialProgram : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TerminalServicesInitialProgram : Proc(IADsTSUserEx*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_TerminalServicesProfilePath, @put_TerminalServicesProfilePath, @get_TerminalServicesHomeDirectory, @put_TerminalServicesHomeDirectory, @get_TerminalServicesHomeDrive, @put_TerminalServicesHomeDrive, @get_AllowLogon, @put_AllowLogon, @get_EnableRemoteControl, @put_EnableRemoteControl, @get_MaxDisconnectionTime, @put_MaxDisconnectionTime, @get_MaxConnectionTime, @put_MaxConnectionTime, @get_MaxIdleTime, @put_MaxIdleTime, @get_ReconnectionAction, @put_ReconnectionAction, @get_BrokenConnectionAction, @put_BrokenConnectionAction, @get_ConnectClientDrivesAtLogon, @put_ConnectClientDrivesAtLogon, @get_ConnectClientPrintersAtLogon, @put_ConnectClientPrintersAtLogon, @get_DefaultToMainPrinter, @put_DefaultToMainPrinter, @get_TerminalServicesWorkDirectory, @put_TerminalServicesWorkDirectory, @get_TerminalServicesInitialProgram, @put_TerminalServicesInitialProgram)
    end
  end

  @[Extern]
  struct IADsTSUserEx
    GUID = LibC::GUID.new(0xc4930e79_u32, 0x2989_u16, 0x4462_u16, StaticArray[0x8a_u8, 0x60_u8, 0x2f_u8, 0xcf_u8, 0x2f_u8, 0x29_u8, 0x55_u8, 0xef_u8])
    getter lpVtbl : IADsTSUserExVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IADsTSUserEx*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IADsTSUserEx*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IADsTSUserEx*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IADsTSUserEx*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IADsTSUserEx*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IADsTSUserEx*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IADsTSUserEx*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_TerminalServicesProfilePath(this : IADsTSUserEx*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TerminalServicesProfilePath.call(this, pVal)
    end
    def put_TerminalServicesProfilePath(this : IADsTSUserEx*, pNewVal : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TerminalServicesProfilePath.call(this, pNewVal)
    end
    def get_TerminalServicesHomeDirectory(this : IADsTSUserEx*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TerminalServicesHomeDirectory.call(this, pVal)
    end
    def put_TerminalServicesHomeDirectory(this : IADsTSUserEx*, pNewVal : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TerminalServicesHomeDirectory.call(this, pNewVal)
    end
    def get_TerminalServicesHomeDrive(this : IADsTSUserEx*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TerminalServicesHomeDrive.call(this, pVal)
    end
    def put_TerminalServicesHomeDrive(this : IADsTSUserEx*, pNewVal : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TerminalServicesHomeDrive.call(this, pNewVal)
    end
    def get_AllowLogon(this : IADsTSUserEx*, pVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AllowLogon.call(this, pVal)
    end
    def put_AllowLogon(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AllowLogon.call(this, new_val)
    end
    def get_EnableRemoteControl(this : IADsTSUserEx*, pVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EnableRemoteControl.call(this, pVal)
    end
    def put_EnableRemoteControl(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EnableRemoteControl.call(this, new_val)
    end
    def get_MaxDisconnectionTime(this : IADsTSUserEx*, pVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_MaxDisconnectionTime.call(this, pVal)
    end
    def put_MaxDisconnectionTime(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_MaxDisconnectionTime.call(this, new_val)
    end
    def get_MaxConnectionTime(this : IADsTSUserEx*, pVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_MaxConnectionTime.call(this, pVal)
    end
    def put_MaxConnectionTime(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_MaxConnectionTime.call(this, new_val)
    end
    def get_MaxIdleTime(this : IADsTSUserEx*, pVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_MaxIdleTime.call(this, pVal)
    end
    def put_MaxIdleTime(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_MaxIdleTime.call(this, new_val)
    end
    def get_ReconnectionAction(this : IADsTSUserEx*, pNewVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ReconnectionAction.call(this, pNewVal)
    end
    def put_ReconnectionAction(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ReconnectionAction.call(this, new_val)
    end
    def get_BrokenConnectionAction(this : IADsTSUserEx*, pNewVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_BrokenConnectionAction.call(this, pNewVal)
    end
    def put_BrokenConnectionAction(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_BrokenConnectionAction.call(this, new_val)
    end
    def get_ConnectClientDrivesAtLogon(this : IADsTSUserEx*, pNewVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ConnectClientDrivesAtLogon.call(this, pNewVal)
    end
    def put_ConnectClientDrivesAtLogon(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ConnectClientDrivesAtLogon.call(this, new_val)
    end
    def get_ConnectClientPrintersAtLogon(this : IADsTSUserEx*, pVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ConnectClientPrintersAtLogon.call(this, pVal)
    end
    def put_ConnectClientPrintersAtLogon(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ConnectClientPrintersAtLogon.call(this, new_val)
    end
    def get_DefaultToMainPrinter(this : IADsTSUserEx*, pVal : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DefaultToMainPrinter.call(this, pVal)
    end
    def put_DefaultToMainPrinter(this : IADsTSUserEx*, new_val : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_DefaultToMainPrinter.call(this, new_val)
    end
    def get_TerminalServicesWorkDirectory(this : IADsTSUserEx*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TerminalServicesWorkDirectory.call(this, pVal)
    end
    def put_TerminalServicesWorkDirectory(this : IADsTSUserEx*, pNewVal : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TerminalServicesWorkDirectory.call(this, pNewVal)
    end
    def get_TerminalServicesInitialProgram(this : IADsTSUserEx*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TerminalServicesInitialProgram.call(this, pVal)
    end
    def put_TerminalServicesInitialProgram(this : IADsTSUserEx*, pNewVal : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TerminalServicesInitialProgram.call(this, pNewVal)
    end

  end

  @[Extern]
  struct ITSGAuthorizeConnectionSinkVtable
    getter query_interface : Proc(ITSGAuthorizeConnectionSink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITSGAuthorizeConnectionSink*, UInt32)
    getter release : Proc(ITSGAuthorizeConnectionSink*, UInt32)
    getter on_connection_authorized : Proc(ITSGAuthorizeConnectionSink*, Win32cr::Foundation::HRESULT, LibC::GUID, UInt32, UInt8*, UInt32, UInt32, Win32cr::System::RemoteDesktop::SESSION_TIMEOUT_ACTION_TYPE, Win32cr::System::RemoteDesktop::AATrustClassID, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_connection_authorized)
    end
  end

  @[Extern]
  struct ITSGAuthorizeConnectionSink
    GUID = LibC::GUID.new(0xc27ece33_u32, 0x7781_u16, 0x4318_u16, StaticArray[0x98_u8, 0xef_u8, 0x1c_u8, 0xf2_u8, 0xda_u8, 0x7b_u8, 0x70_u8, 0x5_u8])
    getter lpVtbl : ITSGAuthorizeConnectionSinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITSGAuthorizeConnectionSink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITSGAuthorizeConnectionSink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITSGAuthorizeConnectionSink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_connection_authorized(this : ITSGAuthorizeConnectionSink*, hrIn : Win32cr::Foundation::HRESULT, mainSessionId : LibC::GUID, cbSoHResponse : UInt32, pbSoHResponse : UInt8*, idleTimeout : UInt32, sessionTimeout : UInt32, sessionTimeoutAction : Win32cr::System::RemoteDesktop::SESSION_TIMEOUT_ACTION_TYPE, trustClass : Win32cr::System::RemoteDesktop::AATrustClassID, policyAttributes : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_connection_authorized.call(this, hrIn, mainSessionId, cbSoHResponse, pbSoHResponse, idleTimeout, sessionTimeout, sessionTimeoutAction, trustClass, policyAttributes)
    end

  end

  @[Extern]
  struct ITSGAuthorizeResourceSinkVtable
    getter query_interface : Proc(ITSGAuthorizeResourceSink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITSGAuthorizeResourceSink*, UInt32)
    getter release : Proc(ITSGAuthorizeResourceSink*, UInt32)
    getter on_channel_authorized : Proc(ITSGAuthorizeResourceSink*, Win32cr::Foundation::HRESULT, LibC::GUID, Int32, Win32cr::Foundation::BSTR*, UInt32, Win32cr::Foundation::BSTR*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_channel_authorized)
    end
  end

  @[Extern]
  struct ITSGAuthorizeResourceSink
    GUID = LibC::GUID.new(0xfeddfcd4_u32, 0xfa12_u16, 0x4435_u16, StaticArray[0xae_u8, 0x55_u8, 0x7a_u8, 0xd1_u8, 0xa9_u8, 0x77_u8, 0x9a_u8, 0xf7_u8])
    getter lpVtbl : ITSGAuthorizeResourceSinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITSGAuthorizeResourceSink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITSGAuthorizeResourceSink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITSGAuthorizeResourceSink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_channel_authorized(this : ITSGAuthorizeResourceSink*, hrIn : Win32cr::Foundation::HRESULT, mainSessionId : LibC::GUID, subSessionId : Int32, allowedResourceNames : Win32cr::Foundation::BSTR*, numAllowedResourceNames : UInt32, failedResourceNames : Win32cr::Foundation::BSTR*, numFailedResourceNames : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_channel_authorized.call(this, hrIn, mainSessionId, subSessionId, allowedResourceNames, numAllowedResourceNames, failedResourceNames, numFailedResourceNames)
    end

  end

  @[Extern]
  struct ITSGPolicyEngineVtable
    getter query_interface : Proc(ITSGPolicyEngine*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITSGPolicyEngine*, UInt32)
    getter release : Proc(ITSGPolicyEngine*, UInt32)
    getter authorize_connection : Proc(ITSGPolicyEngine*, LibC::GUID, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::AAAuthSchemes, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, UInt8*, UInt32, UInt8*, UInt32, Win32cr::Foundation::HANDLE_PTR, Void*, Win32cr::Foundation::HRESULT)
    getter authorize_resource : Proc(ITSGPolicyEngine*, LibC::GUID, Int32, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR*, UInt32, Win32cr::Foundation::BSTR*, UInt32, UInt32, Win32cr::Foundation::BSTR, UInt8*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter refresh : Proc(ITSGPolicyEngine*, Win32cr::Foundation::HRESULT)
    getter is_quarantine_enabled : Proc(ITSGPolicyEngine*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @authorize_connection, @authorize_resource, @refresh, @is_quarantine_enabled)
    end
  end

  @[Extern]
  struct ITSGPolicyEngine
    GUID = LibC::GUID.new(0x8bc24f08_u32, 0x6223_u16, 0x42f4_u16, StaticArray[0xa5_u8, 0xb4_u8, 0x8e_u8, 0x37_u8, 0xcd_u8, 0x13_u8, 0x5b_u8, 0xbd_u8])
    getter lpVtbl : ITSGPolicyEngineVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITSGPolicyEngine*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITSGPolicyEngine*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITSGPolicyEngine*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def authorize_connection(this : ITSGPolicyEngine*, mainSessionId : LibC::GUID, username : Win32cr::Foundation::BSTR, authType : Win32cr::System::RemoteDesktop::AAAuthSchemes, clientMachineIP : Win32cr::Foundation::BSTR, clientMachineName : Win32cr::Foundation::BSTR, sohData : UInt8*, numSOHBytes : UInt32, cookieData : UInt8*, numCookieBytes : UInt32, userToken : Win32cr::Foundation::HANDLE_PTR, pSink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authorize_connection.call(this, mainSessionId, username, authType, clientMachineIP, clientMachineName, sohData, numSOHBytes, cookieData, numCookieBytes, userToken, pSink)
    end
    def authorize_resource(this : ITSGPolicyEngine*, mainSessionId : LibC::GUID, subSessionId : Int32, username : Win32cr::Foundation::BSTR, resourceNames : Win32cr::Foundation::BSTR*, numResources : UInt32, alternateResourceNames : Win32cr::Foundation::BSTR*, numAlternateResourceName : UInt32, portNumber : UInt32, operation : Win32cr::Foundation::BSTR, cookie : UInt8*, numBytesInCookie : UInt32, pSink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authorize_resource.call(this, mainSessionId, subSessionId, username, resourceNames, numResources, alternateResourceNames, numAlternateResourceName, portNumber, operation, cookie, numBytesInCookie, pSink)
    end
    def refresh(this : ITSGPolicyEngine*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.refresh.call(this)
    end
    def is_quarantine_enabled(this : ITSGPolicyEngine*, quarantineEnabled : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_quarantine_enabled.call(this, quarantineEnabled)
    end

  end

  @[Extern]
  struct ITSGAccountingEngineVtable
    getter query_interface : Proc(ITSGAccountingEngine*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITSGAccountingEngine*, UInt32)
    getter release : Proc(ITSGAccountingEngine*, UInt32)
    getter do_accounting : Proc(ITSGAccountingEngine*, Win32cr::System::RemoteDesktop::AAAccountingDataType, Win32cr::System::RemoteDesktop::AAAccountingData, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @do_accounting)
    end
  end

  @[Extern]
  struct ITSGAccountingEngine
    GUID = LibC::GUID.new(0x4ce2a0c9_u32, 0xe874_u16, 0x4f1a_u16, StaticArray[0x86_u8, 0xf4_u8, 0x6_u8, 0xbb_u8, 0xb9_u8, 0x11_u8, 0x53_u8, 0x38_u8])
    getter lpVtbl : ITSGAccountingEngineVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITSGAccountingEngine*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITSGAccountingEngine*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITSGAccountingEngine*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def do_accounting(this : ITSGAccountingEngine*, accountingDataType : Win32cr::System::RemoteDesktop::AAAccountingDataType, accountingData : Win32cr::System::RemoteDesktop::AAAccountingData) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.do_accounting.call(this, accountingDataType, accountingData)
    end

  end

  @[Extern]
  struct ITSGAuthenticateUserSinkVtable
    getter query_interface : Proc(ITSGAuthenticateUserSink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITSGAuthenticateUserSink*, UInt32)
    getter release : Proc(ITSGAuthenticateUserSink*, UInt32)
    getter on_user_authenticated : Proc(ITSGAuthenticateUserSink*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, LibC::UIntPtrT, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::HRESULT)
    getter on_user_authentication_failed : Proc(ITSGAuthenticateUserSink*, LibC::UIntPtrT, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter reauthenticate_user : Proc(ITSGAuthenticateUserSink*, LibC::UIntPtrT, Win32cr::Foundation::HRESULT)
    getter disconnect_user : Proc(ITSGAuthenticateUserSink*, LibC::UIntPtrT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_user_authenticated, @on_user_authentication_failed, @reauthenticate_user, @disconnect_user)
    end
  end

  @[Extern]
  struct ITSGAuthenticateUserSink
    GUID = LibC::GUID.new(0x2c3e2e73_u32, 0xa782_u16, 0x47f9_u16, StaticArray[0x8d_u8, 0xfb_u8, 0x77_u8, 0xee_u8, 0x1e_u8, 0xd2_u8, 0x7a_u8, 0x3_u8])
    getter lpVtbl : ITSGAuthenticateUserSinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITSGAuthenticateUserSink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITSGAuthenticateUserSink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITSGAuthenticateUserSink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_user_authenticated(this : ITSGAuthenticateUserSink*, userName : Win32cr::Foundation::BSTR, userDomain : Win32cr::Foundation::BSTR, context : LibC::UIntPtrT, userToken : Win32cr::Foundation::HANDLE_PTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_user_authenticated.call(this, userName, userDomain, context, userToken)
    end
    def on_user_authentication_failed(this : ITSGAuthenticateUserSink*, context : LibC::UIntPtrT, genericErrorCode : Win32cr::Foundation::HRESULT, specificErrorCode : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_user_authentication_failed.call(this, context, genericErrorCode, specificErrorCode)
    end
    def reauthenticate_user(this : ITSGAuthenticateUserSink*, context : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reauthenticate_user.call(this, context)
    end
    def disconnect_user(this : ITSGAuthenticateUserSink*, context : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_user.call(this, context)
    end

  end

  @[Extern]
  struct ITSGAuthenticationEngineVtable
    getter query_interface : Proc(ITSGAuthenticationEngine*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITSGAuthenticationEngine*, UInt32)
    getter release : Proc(ITSGAuthenticationEngine*, UInt32)
    getter authenticate_user : Proc(ITSGAuthenticationEngine*, LibC::GUID, UInt8*, UInt32, LibC::UIntPtrT, Void*, Win32cr::Foundation::HRESULT)
    getter cancel_authentication : Proc(ITSGAuthenticationEngine*, LibC::GUID, LibC::UIntPtrT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @authenticate_user, @cancel_authentication)
    end
  end

  @[Extern]
  struct ITSGAuthenticationEngine
    GUID = LibC::GUID.new(0x9ee3e5bf_u32, 0x4ab_u16, 0x4691_u16, StaticArray[0x99_u8, 0x8c_u8, 0xd7_u8, 0xf6_u8, 0x22_u8, 0x32_u8, 0x1a_u8, 0x56_u8])
    getter lpVtbl : ITSGAuthenticationEngineVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITSGAuthenticationEngine*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITSGAuthenticationEngine*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITSGAuthenticationEngine*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def authenticate_user(this : ITSGAuthenticationEngine*, mainSessionId : LibC::GUID, cookieData : UInt8*, numCookieBytes : UInt32, context : LibC::UIntPtrT, pSink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authenticate_user.call(this, mainSessionId, cookieData, numCookieBytes, context, pSink)
    end
    def cancel_authentication(this : ITSGAuthenticationEngine*, mainSessionId : LibC::GUID, context : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cancel_authentication.call(this, mainSessionId, context)
    end

  end

  @[Extern]
  struct IWTSSBPluginVtable
    getter query_interface : Proc(IWTSSBPlugin*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSSBPlugin*, UInt32)
    getter release : Proc(IWTSSBPlugin*, UInt32)
    getter initialize__ : Proc(IWTSSBPlugin*, UInt32*, Win32cr::Foundation::HRESULT)
    getter wtssbx_machine_change_notification : Proc(IWTSSBPlugin*, Win32cr::System::RemoteDesktop::WTSSBX_NOTIFICATION_TYPE, Int32, Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_INFO*, Win32cr::Foundation::HRESULT)
    getter wtssbx_session_change_notification : Proc(IWTSSBPlugin*, Win32cr::System::RemoteDesktop::WTSSBX_NOTIFICATION_TYPE, Int32, UInt32, Win32cr::System::RemoteDesktop::WTSSBX_SESSION_INFO*, Win32cr::Foundation::HRESULT)
    getter wtssbx_get_most_suitable_server : Proc(IWTSSBPlugin*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Int32*, Win32cr::Foundation::HRESULT)
    getter terminated : Proc(IWTSSBPlugin*, Win32cr::Foundation::HRESULT)
    getter wtssbx_get_user_external_session : Proc(IWTSSBPlugin*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::WTSSBX_IP_ADDRESS*, UInt32*, Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_CONNECT_INFO*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @wtssbx_machine_change_notification, @wtssbx_session_change_notification, @wtssbx_get_most_suitable_server, @terminated, @wtssbx_get_user_external_session)
    end
  end

  @[Extern]
  struct IWTSSBPlugin
    GUID = LibC::GUID.new(0xdc44be78_u32, 0xb18d_u16, 0x4399_u16, StaticArray[0xb2_u8, 0x10_u8, 0x64_u8, 0x1b_u8, 0xf6_u8, 0x7a_u8, 0x0_u8, 0x2c_u8])
    getter lpVtbl : IWTSSBPluginVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSSBPlugin*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSSBPlugin*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSSBPlugin*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IWTSSBPlugin*, plugin_capabilities : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, plugin_capabilities)
    end
    def wtssbx_machine_change_notification(this : IWTSSBPlugin*, notification_type : Win32cr::System::RemoteDesktop::WTSSBX_NOTIFICATION_TYPE, machine_id : Int32, pMachineInfo : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wtssbx_machine_change_notification.call(this, notification_type, machine_id, pMachineInfo)
    end
    def wtssbx_session_change_notification(this : IWTSSBPlugin*, notification_type : Win32cr::System::RemoteDesktop::WTSSBX_NOTIFICATION_TYPE, machine_id : Int32, num_of_sessions : UInt32, session_info : Win32cr::System::RemoteDesktop::WTSSBX_SESSION_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wtssbx_session_change_notification.call(this, notification_type, machine_id, num_of_sessions, session_info)
    end
    def wtssbx_get_most_suitable_server(this : IWTSSBPlugin*, user_name : Win32cr::Foundation::PWSTR, domain_name : Win32cr::Foundation::PWSTR, application_type : Win32cr::Foundation::PWSTR, farm_name : Win32cr::Foundation::PWSTR, pMachineId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wtssbx_get_most_suitable_server.call(this, user_name, domain_name, application_type, farm_name, pMachineId)
    end
    def terminated(this : IWTSSBPlugin*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminated.call(this)
    end
    def wtssbx_get_user_external_session(this : IWTSSBPlugin*, user_name : Win32cr::Foundation::PWSTR, domain_name : Win32cr::Foundation::PWSTR, application_type : Win32cr::Foundation::PWSTR, redirector_internal_ip : Win32cr::System::RemoteDesktop::WTSSBX_IP_ADDRESS*, pSessionId : UInt32*, pMachineConnectInfo : Win32cr::System::RemoteDesktop::WTSSBX_MACHINE_CONNECT_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wtssbx_get_user_external_session.call(this, user_name, domain_name, application_type, redirector_internal_ip, pSessionId, pMachineConnectInfo)
    end

  end

  @[Extern]
  struct IWorkspaceClientExtVtable
    getter query_interface : Proc(IWorkspaceClientExt*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspaceClientExt*, UInt32)
    getter release : Proc(IWorkspaceClientExt*, UInt32)
    getter get_resource_id : Proc(IWorkspaceClientExt*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_resource_display_name : Proc(IWorkspaceClientExt*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter issue_disconnect : Proc(IWorkspaceClientExt*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_resource_id, @get_resource_display_name, @issue_disconnect)
    end
  end

  @[Extern]
  struct IWorkspaceClientExt
    GUID = LibC::GUID.new(0x12b952f4_u32, 0x41ca_u16, 0x4f21_u16, StaticArray[0xa8_u8, 0x29_u8, 0xa6_u8, 0xd0_u8, 0x7d_u8, 0x9a_u8, 0x16_u8, 0xe5_u8])
    getter lpVtbl : IWorkspaceClientExtVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspaceClientExt*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspaceClientExt*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspaceClientExt*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_resource_id(this : IWorkspaceClientExt*, bstrWorkspaceId : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_id.call(this, bstrWorkspaceId)
    end
    def get_resource_display_name(this : IWorkspaceClientExt*, bstrWorkspaceDisplayName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_display_name.call(this, bstrWorkspaceDisplayName)
    end
    def issue_disconnect(this : IWorkspaceClientExt*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.issue_disconnect.call(this)
    end

  end

  @[Extern]
  struct IWorkspaceVtable
    getter query_interface : Proc(IWorkspace*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspace*, UInt32)
    getter release : Proc(IWorkspace*, UInt32)
    getter get_workspace_names : Proc(IWorkspace*, Win32cr::System::Com::SAFEARRAY**, Win32cr::Foundation::HRESULT)
    getter start_remote_application : Proc(IWorkspace*, Win32cr::Foundation::BSTR, Win32cr::System::Com::SAFEARRAY*, Win32cr::Foundation::HRESULT)
    getter get_process_id : Proc(IWorkspace*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_workspace_names, @start_remote_application, @get_process_id)
    end
  end

  @[Extern]
  struct IWorkspace
    GUID = LibC::GUID.new(0xb922bbb8_u32, 0x4c55_u16, 0x4fea_u16, StaticArray[0x84_u8, 0x96_u8, 0xbe_u8, 0xb0_u8, 0xb4_u8, 0x42_u8, 0x85_u8, 0xe5_u8])
    getter lpVtbl : IWorkspaceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspace*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspace*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspace*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_workspace_names(this : IWorkspace*, psaWkspNames : Win32cr::System::Com::SAFEARRAY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_workspace_names.call(this, psaWkspNames)
    end
    def start_remote_application(this : IWorkspace*, bstrWorkspaceId : Win32cr::Foundation::BSTR, psaParams : Win32cr::System::Com::SAFEARRAY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_remote_application.call(this, bstrWorkspaceId, psaParams)
    end
    def get_process_id(this : IWorkspace*, pulProcessId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_process_id.call(this, pulProcessId)
    end

  end

  @[Extern]
  struct IWorkspace2Vtable
    getter query_interface : Proc(IWorkspace2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspace2*, UInt32)
    getter release : Proc(IWorkspace2*, UInt32)
    getter get_workspace_names : Proc(IWorkspace2*, Win32cr::System::Com::SAFEARRAY**, Win32cr::Foundation::HRESULT)
    getter start_remote_application : Proc(IWorkspace2*, Win32cr::Foundation::BSTR, Win32cr::System::Com::SAFEARRAY*, Win32cr::Foundation::HRESULT)
    getter get_process_id : Proc(IWorkspace2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter start_remote_application_ex : Proc(IWorkspace2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::BSTR, Win32cr::System::Com::SAFEARRAY*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_workspace_names, @start_remote_application, @get_process_id, @start_remote_application_ex)
    end
  end

  @[Extern]
  struct IWorkspace2
    GUID = LibC::GUID.new(0x96d8d7cf_u32, 0x783e_u16, 0x4286_u16, StaticArray[0x83_u8, 0x4c_u8, 0xeb_u8, 0xc0_u8, 0xe9_u8, 0x5f_u8, 0x78_u8, 0x3c_u8])
    getter lpVtbl : IWorkspace2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspace2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspace2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspace2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_workspace_names(this : IWorkspace2*, psaWkspNames : Win32cr::System::Com::SAFEARRAY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_workspace_names.call(this, psaWkspNames)
    end
    def start_remote_application(this : IWorkspace2*, bstrWorkspaceId : Win32cr::Foundation::BSTR, psaParams : Win32cr::System::Com::SAFEARRAY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_remote_application.call(this, bstrWorkspaceId, psaParams)
    end
    def get_process_id(this : IWorkspace2*, pulProcessId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_process_id.call(this, pulProcessId)
    end
    def start_remote_application_ex(this : IWorkspace2*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrRequestingAppId : Win32cr::Foundation::BSTR, bstrRequestingAppFamilyName : Win32cr::Foundation::BSTR, bLaunchIntoImmersiveClient : Win32cr::Foundation::VARIANT_BOOL, bstrImmersiveClientActivationContext : Win32cr::Foundation::BSTR, psaParams : Win32cr::System::Com::SAFEARRAY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_remote_application_ex.call(this, bstrWorkspaceId, bstrRequestingAppId, bstrRequestingAppFamilyName, bLaunchIntoImmersiveClient, bstrImmersiveClientActivationContext, psaParams)
    end

  end

  @[Extern]
  struct IWorkspace3Vtable
    getter query_interface : Proc(IWorkspace3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspace3*, UInt32)
    getter release : Proc(IWorkspace3*, UInt32)
    getter get_workspace_names : Proc(IWorkspace3*, Win32cr::System::Com::SAFEARRAY**, Win32cr::Foundation::HRESULT)
    getter start_remote_application : Proc(IWorkspace3*, Win32cr::Foundation::BSTR, Win32cr::System::Com::SAFEARRAY*, Win32cr::Foundation::HRESULT)
    getter get_process_id : Proc(IWorkspace3*, UInt32*, Win32cr::Foundation::HRESULT)
    getter start_remote_application_ex : Proc(IWorkspace3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::BSTR, Win32cr::System::Com::SAFEARRAY*, Win32cr::Foundation::HRESULT)
    getter get_claims_token2 : Proc(IWorkspace3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, UInt32, UInt32, Win32cr::Foundation::RECT, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter set_claims_token : Proc(IWorkspace3*, Win32cr::Foundation::BSTR, UInt64, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_workspace_names, @start_remote_application, @get_process_id, @start_remote_application_ex, @get_claims_token2, @set_claims_token)
    end
  end

  @[Extern]
  struct IWorkspace3
    GUID = LibC::GUID.new(0x1becbe4a_u32, 0xd654_u16, 0x423b_u16, StaticArray[0xaf_u8, 0xeb_u8, 0xbe_u8, 0x8d_u8, 0x53_u8, 0x2c_u8, 0x13_u8, 0xc6_u8])
    getter lpVtbl : IWorkspace3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspace3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspace3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspace3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_workspace_names(this : IWorkspace3*, psaWkspNames : Win32cr::System::Com::SAFEARRAY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_workspace_names.call(this, psaWkspNames)
    end
    def start_remote_application(this : IWorkspace3*, bstrWorkspaceId : Win32cr::Foundation::BSTR, psaParams : Win32cr::System::Com::SAFEARRAY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_remote_application.call(this, bstrWorkspaceId, psaParams)
    end
    def get_process_id(this : IWorkspace3*, pulProcessId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_process_id.call(this, pulProcessId)
    end
    def start_remote_application_ex(this : IWorkspace3*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrRequestingAppId : Win32cr::Foundation::BSTR, bstrRequestingAppFamilyName : Win32cr::Foundation::BSTR, bLaunchIntoImmersiveClient : Win32cr::Foundation::VARIANT_BOOL, bstrImmersiveClientActivationContext : Win32cr::Foundation::BSTR, psaParams : Win32cr::System::Com::SAFEARRAY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_remote_application_ex.call(this, bstrWorkspaceId, bstrRequestingAppId, bstrRequestingAppFamilyName, bLaunchIntoImmersiveClient, bstrImmersiveClientActivationContext, psaParams)
    end
    def get_claims_token2(this : IWorkspace3*, bstrClaimsHint : Win32cr::Foundation::BSTR, bstrUserHint : Win32cr::Foundation::BSTR, claimCookie : UInt32, hwndCredUiParent : UInt32, rectCredUiParent : Win32cr::Foundation::RECT, pbstrAccessToken : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_claims_token2.call(this, bstrClaimsHint, bstrUserHint, claimCookie, hwndCredUiParent, rectCredUiParent, pbstrAccessToken)
    end
    def set_claims_token(this : IWorkspace3*, bstrAccessToken : Win32cr::Foundation::BSTR, ullAccessTokenExpiration : UInt64, bstrRefreshToken : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_claims_token.call(this, bstrAccessToken, ullAccessTokenExpiration, bstrRefreshToken)
    end

  end

  @[Extern]
  struct IWorkspaceRegistrationVtable
    getter query_interface : Proc(IWorkspaceRegistration*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspaceRegistration*, UInt32)
    getter release : Proc(IWorkspaceRegistration*, UInt32)
    getter add_resource : Proc(IWorkspaceRegistration*, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter remove_resource : Proc(IWorkspaceRegistration*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_resource, @remove_resource)
    end
  end

  @[Extern]
  struct IWorkspaceRegistration
    GUID = LibC::GUID.new(0xb922bbb8_u32, 0x4c55_u16, 0x4fea_u16, StaticArray[0x84_u8, 0x96_u8, 0xbe_u8, 0xb0_u8, 0xb4_u8, 0x42_u8, 0x85_u8, 0xe6_u8])
    getter lpVtbl : IWorkspaceRegistrationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspaceRegistration*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspaceRegistration*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspaceRegistration*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_resource(this : IWorkspaceRegistration*, pUnk : Void*, pdwCookie : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_resource.call(this, pUnk, pdwCookie)
    end
    def remove_resource(this : IWorkspaceRegistration*, dwCookieConnection : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_resource.call(this, dwCookieConnection)
    end

  end

  @[Extern]
  struct IWorkspaceRegistration2Vtable
    getter query_interface : Proc(IWorkspaceRegistration2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspaceRegistration2*, UInt32)
    getter release : Proc(IWorkspaceRegistration2*, UInt32)
    getter add_resource : Proc(IWorkspaceRegistration2*, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter remove_resource : Proc(IWorkspaceRegistration2*, UInt32, Win32cr::Foundation::HRESULT)
    getter add_resource_ex : Proc(IWorkspaceRegistration2*, Void*, Win32cr::Foundation::BSTR, UInt32*, LibC::GUID, Win32cr::Foundation::HRESULT)
    getter remove_resource_ex : Proc(IWorkspaceRegistration2*, UInt32, LibC::GUID, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_resource, @remove_resource, @add_resource_ex, @remove_resource_ex)
    end
  end

  @[Extern]
  struct IWorkspaceRegistration2
    GUID = LibC::GUID.new(0xcf59f654_u32, 0x39bb_u16, 0x44d8_u16, StaticArray[0x94_u8, 0xd0_u8, 0x46_u8, 0x35_u8, 0x72_u8, 0x89_u8, 0x57_u8, 0xe9_u8])
    getter lpVtbl : IWorkspaceRegistration2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspaceRegistration2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspaceRegistration2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspaceRegistration2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_resource(this : IWorkspaceRegistration2*, pUnk : Void*, pdwCookie : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_resource.call(this, pUnk, pdwCookie)
    end
    def remove_resource(this : IWorkspaceRegistration2*, dwCookieConnection : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_resource.call(this, dwCookieConnection)
    end
    def add_resource_ex(this : IWorkspaceRegistration2*, pUnk : Void*, bstrEventLogUploadAddress : Win32cr::Foundation::BSTR, pdwCookie : UInt32*, correlationId : LibC::GUID) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_resource_ex.call(this, pUnk, bstrEventLogUploadAddress, pdwCookie, correlationId)
    end
    def remove_resource_ex(this : IWorkspaceRegistration2*, dwCookieConnection : UInt32, correlationId : LibC::GUID) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_resource_ex.call(this, dwCookieConnection, correlationId)
    end

  end

  @[Extern]
  struct IWorkspaceScriptableVtable
    getter query_interface : Proc(IWorkspaceScriptable*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspaceScriptable*, UInt32)
    getter release : Proc(IWorkspaceScriptable*, UInt32)
    getter get_type_info_count : Proc(IWorkspaceScriptable*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IWorkspaceScriptable*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IWorkspaceScriptable*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IWorkspaceScriptable*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter disconnect_workspace : Proc(IWorkspaceScriptable*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter start_workspace : Proc(IWorkspaceScriptable*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32, Int32, Win32cr::Foundation::HRESULT)
    getter is_workspace_credential_specified : Proc(IWorkspaceScriptable*, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter is_workspace_sso_enabled : Proc(IWorkspaceScriptable*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter clear_workspace_credential : Proc(IWorkspaceScriptable*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter on_authenticated : Proc(IWorkspaceScriptable*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter disconnect_workspace_by_friendly_name : Proc(IWorkspaceScriptable*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @disconnect_workspace, @start_workspace, @is_workspace_credential_specified, @is_workspace_sso_enabled, @clear_workspace_credential, @on_authenticated, @disconnect_workspace_by_friendly_name)
    end
  end

  @[Extern]
  struct IWorkspaceScriptable
    GUID = LibC::GUID.new(0xefea49a2_u32, 0xdda5_u16, 0x429d_u16, StaticArray[0x8f_u8, 0x42_u8, 0xb2_u8, 0x3b_u8, 0x92_u8, 0xc4_u8, 0xc3_u8, 0x47_u8])
    getter lpVtbl : IWorkspaceScriptableVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspaceScriptable*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspaceScriptable*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspaceScriptable*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IWorkspaceScriptable*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IWorkspaceScriptable*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IWorkspaceScriptable*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IWorkspaceScriptable*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def disconnect_workspace(this : IWorkspaceScriptable*, bstrWorkspaceId : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_workspace.call(this, bstrWorkspaceId)
    end
    def start_workspace(this : IWorkspaceScriptable*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR, bstrPassword : Win32cr::Foundation::BSTR, bstrWorkspaceParams : Win32cr::Foundation::BSTR, lTimeout : Int32, lFlags : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_workspace.call(this, bstrWorkspaceId, bstrUserName, bstrPassword, bstrWorkspaceParams, lTimeout, lFlags)
    end
    def is_workspace_credential_specified(this : IWorkspaceScriptable*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bCountUnauthenticatedCredentials : Win32cr::Foundation::VARIANT_BOOL, pbCredExist : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_workspace_credential_specified.call(this, bstrWorkspaceId, bCountUnauthenticatedCredentials, pbCredExist)
    end
    def is_workspace_sso_enabled(this : IWorkspaceScriptable*, pbSSOEnabled : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_workspace_sso_enabled.call(this, pbSSOEnabled)
    end
    def clear_workspace_credential(this : IWorkspaceScriptable*, bstrWorkspaceId : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear_workspace_credential.call(this, bstrWorkspaceId)
    end
    def on_authenticated(this : IWorkspaceScriptable*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_authenticated.call(this, bstrWorkspaceId, bstrUserName)
    end
    def disconnect_workspace_by_friendly_name(this : IWorkspaceScriptable*, bstrWorkspaceFriendlyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_workspace_by_friendly_name.call(this, bstrWorkspaceFriendlyName)
    end

  end

  @[Extern]
  struct IWorkspaceScriptable2Vtable
    getter query_interface : Proc(IWorkspaceScriptable2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspaceScriptable2*, UInt32)
    getter release : Proc(IWorkspaceScriptable2*, UInt32)
    getter get_type_info_count : Proc(IWorkspaceScriptable2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IWorkspaceScriptable2*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IWorkspaceScriptable2*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IWorkspaceScriptable2*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter disconnect_workspace : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter start_workspace : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32, Int32, Win32cr::Foundation::HRESULT)
    getter is_workspace_credential_specified : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter is_workspace_sso_enabled : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter clear_workspace_credential : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter on_authenticated : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter disconnect_workspace_by_friendly_name : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter start_workspace_ex : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32, Int32, Win32cr::Foundation::HRESULT)
    getter resource_dismissed : Proc(IWorkspaceScriptable2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @disconnect_workspace, @start_workspace, @is_workspace_credential_specified, @is_workspace_sso_enabled, @clear_workspace_credential, @on_authenticated, @disconnect_workspace_by_friendly_name, @start_workspace_ex, @resource_dismissed)
    end
  end

  @[Extern]
  struct IWorkspaceScriptable2
    GUID = LibC::GUID.new(0xefea49a2_u32, 0xdda5_u16, 0x429d_u16, StaticArray[0x8f_u8, 0x42_u8, 0xb3_u8, 0x3b_u8, 0xa2_u8, 0xc4_u8, 0xc3_u8, 0x48_u8])
    getter lpVtbl : IWorkspaceScriptable2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspaceScriptable2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspaceScriptable2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspaceScriptable2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IWorkspaceScriptable2*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IWorkspaceScriptable2*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IWorkspaceScriptable2*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IWorkspaceScriptable2*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def disconnect_workspace(this : IWorkspaceScriptable2*, bstrWorkspaceId : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_workspace.call(this, bstrWorkspaceId)
    end
    def start_workspace(this : IWorkspaceScriptable2*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR, bstrPassword : Win32cr::Foundation::BSTR, bstrWorkspaceParams : Win32cr::Foundation::BSTR, lTimeout : Int32, lFlags : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_workspace.call(this, bstrWorkspaceId, bstrUserName, bstrPassword, bstrWorkspaceParams, lTimeout, lFlags)
    end
    def is_workspace_credential_specified(this : IWorkspaceScriptable2*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bCountUnauthenticatedCredentials : Win32cr::Foundation::VARIANT_BOOL, pbCredExist : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_workspace_credential_specified.call(this, bstrWorkspaceId, bCountUnauthenticatedCredentials, pbCredExist)
    end
    def is_workspace_sso_enabled(this : IWorkspaceScriptable2*, pbSSOEnabled : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_workspace_sso_enabled.call(this, pbSSOEnabled)
    end
    def clear_workspace_credential(this : IWorkspaceScriptable2*, bstrWorkspaceId : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear_workspace_credential.call(this, bstrWorkspaceId)
    end
    def on_authenticated(this : IWorkspaceScriptable2*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_authenticated.call(this, bstrWorkspaceId, bstrUserName)
    end
    def disconnect_workspace_by_friendly_name(this : IWorkspaceScriptable2*, bstrWorkspaceFriendlyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_workspace_by_friendly_name.call(this, bstrWorkspaceFriendlyName)
    end
    def start_workspace_ex(this : IWorkspaceScriptable2*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrWorkspaceFriendlyName : Win32cr::Foundation::BSTR, bstrRedirectorName : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR, bstrPassword : Win32cr::Foundation::BSTR, bstrAppContainer : Win32cr::Foundation::BSTR, bstrWorkspaceParams : Win32cr::Foundation::BSTR, lTimeout : Int32, lFlags : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_workspace_ex.call(this, bstrWorkspaceId, bstrWorkspaceFriendlyName, bstrRedirectorName, bstrUserName, bstrPassword, bstrAppContainer, bstrWorkspaceParams, lTimeout, lFlags)
    end
    def resource_dismissed(this : IWorkspaceScriptable2*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrWorkspaceFriendlyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resource_dismissed.call(this, bstrWorkspaceId, bstrWorkspaceFriendlyName)
    end

  end

  @[Extern]
  struct IWorkspaceScriptable3Vtable
    getter query_interface : Proc(IWorkspaceScriptable3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspaceScriptable3*, UInt32)
    getter release : Proc(IWorkspaceScriptable3*, UInt32)
    getter get_type_info_count : Proc(IWorkspaceScriptable3*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IWorkspaceScriptable3*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IWorkspaceScriptable3*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IWorkspaceScriptable3*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter disconnect_workspace : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter start_workspace : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32, Int32, Win32cr::Foundation::HRESULT)
    getter is_workspace_credential_specified : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter is_workspace_sso_enabled : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter clear_workspace_credential : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter on_authenticated : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter disconnect_workspace_by_friendly_name : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter start_workspace_ex : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32, Int32, Win32cr::Foundation::HRESULT)
    getter resource_dismissed : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter start_workspace_ex2 : Proc(IWorkspaceScriptable3*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32, Int32, Win32cr::Foundation::BSTR, LibC::GUID, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @disconnect_workspace, @start_workspace, @is_workspace_credential_specified, @is_workspace_sso_enabled, @clear_workspace_credential, @on_authenticated, @disconnect_workspace_by_friendly_name, @start_workspace_ex, @resource_dismissed, @start_workspace_ex2)
    end
  end

  @[Extern]
  struct IWorkspaceScriptable3
    GUID = LibC::GUID.new(0x531e6512_u32, 0x2cbf_u16, 0x4bd2_u16, StaticArray[0x80_u8, 0xa5_u8, 0xd9_u8, 0xa_u8, 0x71_u8, 0x63_u8, 0x6a_u8, 0x9a_u8])
    getter lpVtbl : IWorkspaceScriptable3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspaceScriptable3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspaceScriptable3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspaceScriptable3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IWorkspaceScriptable3*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IWorkspaceScriptable3*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IWorkspaceScriptable3*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IWorkspaceScriptable3*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def disconnect_workspace(this : IWorkspaceScriptable3*, bstrWorkspaceId : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_workspace.call(this, bstrWorkspaceId)
    end
    def start_workspace(this : IWorkspaceScriptable3*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR, bstrPassword : Win32cr::Foundation::BSTR, bstrWorkspaceParams : Win32cr::Foundation::BSTR, lTimeout : Int32, lFlags : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_workspace.call(this, bstrWorkspaceId, bstrUserName, bstrPassword, bstrWorkspaceParams, lTimeout, lFlags)
    end
    def is_workspace_credential_specified(this : IWorkspaceScriptable3*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bCountUnauthenticatedCredentials : Win32cr::Foundation::VARIANT_BOOL, pbCredExist : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_workspace_credential_specified.call(this, bstrWorkspaceId, bCountUnauthenticatedCredentials, pbCredExist)
    end
    def is_workspace_sso_enabled(this : IWorkspaceScriptable3*, pbSSOEnabled : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_workspace_sso_enabled.call(this, pbSSOEnabled)
    end
    def clear_workspace_credential(this : IWorkspaceScriptable3*, bstrWorkspaceId : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear_workspace_credential.call(this, bstrWorkspaceId)
    end
    def on_authenticated(this : IWorkspaceScriptable3*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_authenticated.call(this, bstrWorkspaceId, bstrUserName)
    end
    def disconnect_workspace_by_friendly_name(this : IWorkspaceScriptable3*, bstrWorkspaceFriendlyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_workspace_by_friendly_name.call(this, bstrWorkspaceFriendlyName)
    end
    def start_workspace_ex(this : IWorkspaceScriptable3*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrWorkspaceFriendlyName : Win32cr::Foundation::BSTR, bstrRedirectorName : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR, bstrPassword : Win32cr::Foundation::BSTR, bstrAppContainer : Win32cr::Foundation::BSTR, bstrWorkspaceParams : Win32cr::Foundation::BSTR, lTimeout : Int32, lFlags : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_workspace_ex.call(this, bstrWorkspaceId, bstrWorkspaceFriendlyName, bstrRedirectorName, bstrUserName, bstrPassword, bstrAppContainer, bstrWorkspaceParams, lTimeout, lFlags)
    end
    def resource_dismissed(this : IWorkspaceScriptable3*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrWorkspaceFriendlyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resource_dismissed.call(this, bstrWorkspaceId, bstrWorkspaceFriendlyName)
    end
    def start_workspace_ex2(this : IWorkspaceScriptable3*, bstrWorkspaceId : Win32cr::Foundation::BSTR, bstrWorkspaceFriendlyName : Win32cr::Foundation::BSTR, bstrRedirectorName : Win32cr::Foundation::BSTR, bstrUserName : Win32cr::Foundation::BSTR, bstrPassword : Win32cr::Foundation::BSTR, bstrAppContainer : Win32cr::Foundation::BSTR, bstrWorkspaceParams : Win32cr::Foundation::BSTR, lTimeout : Int32, lFlags : Int32, bstrEventLogUploadAddress : Win32cr::Foundation::BSTR, correlationId : LibC::GUID) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_workspace_ex2.call(this, bstrWorkspaceId, bstrWorkspaceFriendlyName, bstrRedirectorName, bstrUserName, bstrPassword, bstrAppContainer, bstrWorkspaceParams, lTimeout, lFlags, bstrEventLogUploadAddress, correlationId)
    end

  end

  @[Extern]
  struct IWorkspaceReportMessageVtable
    getter query_interface : Proc(IWorkspaceReportMessage*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspaceReportMessage*, UInt32)
    getter release : Proc(IWorkspaceReportMessage*, UInt32)
    getter register_error_log_message : Proc(IWorkspaceReportMessage*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter is_error_message_registered : Proc(IWorkspaceReportMessage*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter register_error_event : Proc(IWorkspaceReportMessage*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register_error_log_message, @is_error_message_registered, @register_error_event)
    end
  end

  @[Extern]
  struct IWorkspaceReportMessage
    GUID = LibC::GUID.new(0xa7c06739_u32, 0x500f_u16, 0x4e8c_u16, StaticArray[0x99_u8, 0xa8_u8, 0x2b_u8, 0xd6_u8, 0x95_u8, 0x58_u8, 0x99_u8, 0xeb_u8])
    getter lpVtbl : IWorkspaceReportMessageVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspaceReportMessage*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspaceReportMessage*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspaceReportMessage*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register_error_log_message(this : IWorkspaceReportMessage*, bstrMessage : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_error_log_message.call(this, bstrMessage)
    end
    def is_error_message_registered(this : IWorkspaceReportMessage*, bstrWkspId : Win32cr::Foundation::BSTR, dwErrorType : UInt32, bstrErrorMessageType : Win32cr::Foundation::BSTR, dwErrorCode : UInt32, pfErrorExist : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_error_message_registered.call(this, bstrWkspId, dwErrorType, bstrErrorMessageType, dwErrorCode, pfErrorExist)
    end
    def register_error_event(this : IWorkspaceReportMessage*, bstrWkspId : Win32cr::Foundation::BSTR, dwErrorType : UInt32, bstrErrorMessageType : Win32cr::Foundation::BSTR, dwErrorCode : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_error_event.call(this, bstrWkspId, dwErrorType, bstrErrorMessageType, dwErrorCode)
    end

  end

  @[Extern]
  struct ITSWkspEvents_Vtable
    getter query_interface : Proc(ITSWkspEvents_*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITSWkspEvents_*, UInt32)
    getter release : Proc(ITSWkspEvents_*, UInt32)
    getter get_type_info_count : Proc(ITSWkspEvents_*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ITSWkspEvents_*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ITSWkspEvents_*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ITSWkspEvents_*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke)
    end
  end

  @[Extern]
  struct ITSWkspEvents_
    GUID = LibC::GUID.new(0xb922bbb8_u32, 0x4c55_u16, 0x4fea_u16, StaticArray[0x84_u8, 0x96_u8, 0xbe_u8, 0xb0_u8, 0xb4_u8, 0x42_u8, 0x85_u8, 0xe9_u8])
    getter lpVtbl : ITSWkspEvents_Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITSWkspEvents_*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITSWkspEvents_*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITSWkspEvents_*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ITSWkspEvents_*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ITSWkspEvents_*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ITSWkspEvents_*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ITSWkspEvents_*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end

  end

  @[Extern]
  struct ITsSbPluginVtable
    getter query_interface : Proc(ITsSbPlugin*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbPlugin*, UInt32)
    getter release : Proc(ITsSbPlugin*, UInt32)
    getter initialize__ : Proc(ITsSbPlugin*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter terminate : Proc(ITsSbPlugin*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @terminate)
    end
  end

  @[Extern]
  struct ITsSbPlugin
    GUID = LibC::GUID.new(0x48cd7406_u32, 0xcaab_u16, 0x465f_u16, StaticArray[0xa5_u8, 0xd6_u8, 0xba_u8, 0xa8_u8, 0x63_u8, 0xb9_u8, 0xea_u8, 0x4f_u8])
    getter lpVtbl : ITsSbPluginVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbPlugin*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbPlugin*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbPlugin*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : ITsSbPlugin*, pProvider : Void*, pNotifySink : Void*, pPropertySet : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pProvider, pNotifySink, pPropertySet)
    end
    def terminate(this : ITsSbPlugin*, hr : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate.call(this, hr)
    end

  end

  @[Extern]
  struct ITsSbResourcePluginVtable
    getter query_interface : Proc(ITsSbResourcePlugin*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbResourcePlugin*, UInt32)
    getter release : Proc(ITsSbResourcePlugin*, UInt32)
    getter initialize__ : Proc(ITsSbResourcePlugin*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter terminate : Proc(ITsSbResourcePlugin*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @terminate)
    end
  end

  @[Extern]
  struct ITsSbResourcePlugin
    GUID = LibC::GUID.new(0xea8db42c_u32, 0x98ed_u16, 0x4535_u16, StaticArray[0xa8_u8, 0x8b_u8, 0x2a_u8, 0x16_u8, 0x4f_u8, 0x35_u8, 0x49_u8, 0xf_u8])
    getter lpVtbl : ITsSbResourcePluginVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbResourcePlugin*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbResourcePlugin*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbResourcePlugin*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : ITsSbResourcePlugin*, pProvider : Void*, pNotifySink : Void*, pPropertySet : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pProvider, pNotifySink, pPropertySet)
    end
    def terminate(this : ITsSbResourcePlugin*, hr : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate.call(this, hr)
    end

  end

  @[Extern]
  struct ITsSbServiceNotificationVtable
    getter query_interface : Proc(ITsSbServiceNotification*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbServiceNotification*, UInt32)
    getter release : Proc(ITsSbServiceNotification*, UInt32)
    getter notify_service_failure : Proc(ITsSbServiceNotification*, Win32cr::Foundation::HRESULT)
    getter notify_service_success : Proc(ITsSbServiceNotification*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @notify_service_failure, @notify_service_success)
    end
  end

  @[Extern]
  struct ITsSbServiceNotification
    GUID = LibC::GUID.new(0x86cb68ae_u32, 0x86e0_u16, 0x4f57_u16, StaticArray[0x8a_u8, 0x64_u8, 0xbb_u8, 0x74_u8, 0x6_u8, 0xbc_u8, 0x55_u8, 0x50_u8])
    getter lpVtbl : ITsSbServiceNotificationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbServiceNotification*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbServiceNotification*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbServiceNotification*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def notify_service_failure(this : ITsSbServiceNotification*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_service_failure.call(this)
    end
    def notify_service_success(this : ITsSbServiceNotification*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_service_success.call(this)
    end

  end

  @[Extern]
  struct ITsSbLoadBalancingVtable
    getter query_interface : Proc(ITsSbLoadBalancing*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbLoadBalancing*, UInt32)
    getter release : Proc(ITsSbLoadBalancing*, UInt32)
    getter initialize__ : Proc(ITsSbLoadBalancing*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter terminate : Proc(ITsSbLoadBalancing*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter get_most_suitable_target : Proc(ITsSbLoadBalancing*, Void*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @terminate, @get_most_suitable_target)
    end
  end

  @[Extern]
  struct ITsSbLoadBalancing
    GUID = LibC::GUID.new(0x24329274_u32, 0x9eb7_u16, 0x11dc_u16, StaticArray[0xae_u8, 0x98_u8, 0xf2_u8, 0xb4_u8, 0x56_u8, 0xd8_u8, 0x95_u8, 0x93_u8])
    getter lpVtbl : ITsSbLoadBalancingVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbLoadBalancing*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbLoadBalancing*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbLoadBalancing*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : ITsSbLoadBalancing*, pProvider : Void*, pNotifySink : Void*, pPropertySet : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pProvider, pNotifySink, pPropertySet)
    end
    def terminate(this : ITsSbLoadBalancing*, hr : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate.call(this, hr)
    end
    def get_most_suitable_target(this : ITsSbLoadBalancing*, pConnection : Void*, pLBSink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_most_suitable_target.call(this, pConnection, pLBSink)
    end

  end

  @[Extern]
  struct ITsSbPlacementVtable
    getter query_interface : Proc(ITsSbPlacement*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbPlacement*, UInt32)
    getter release : Proc(ITsSbPlacement*, UInt32)
    getter initialize__ : Proc(ITsSbPlacement*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter terminate : Proc(ITsSbPlacement*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter query_environment_for_target : Proc(ITsSbPlacement*, Void*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @terminate, @query_environment_for_target)
    end
  end

  @[Extern]
  struct ITsSbPlacement
    GUID = LibC::GUID.new(0xdaadee5f_u32, 0x6d32_u16, 0x480e_u16, StaticArray[0x9e_u8, 0x36_u8, 0xdd_u8, 0xab_u8, 0x23_u8, 0x29_u8, 0xf0_u8, 0x6d_u8])
    getter lpVtbl : ITsSbPlacementVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbPlacement*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbPlacement*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbPlacement*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : ITsSbPlacement*, pProvider : Void*, pNotifySink : Void*, pPropertySet : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pProvider, pNotifySink, pPropertySet)
    end
    def terminate(this : ITsSbPlacement*, hr : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate.call(this, hr)
    end
    def query_environment_for_target(this : ITsSbPlacement*, pConnection : Void*, pPlacementSink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_environment_for_target.call(this, pConnection, pPlacementSink)
    end

  end

  @[Extern]
  struct ITsSbOrchestrationVtable
    getter query_interface : Proc(ITsSbOrchestration*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbOrchestration*, UInt32)
    getter release : Proc(ITsSbOrchestration*, UInt32)
    getter initialize__ : Proc(ITsSbOrchestration*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter terminate : Proc(ITsSbOrchestration*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter prepare_target_for_connect : Proc(ITsSbOrchestration*, Void*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @terminate, @prepare_target_for_connect)
    end
  end

  @[Extern]
  struct ITsSbOrchestration
    GUID = LibC::GUID.new(0x64fc1172_u32, 0x9eb7_u16, 0x11dc_u16, StaticArray[0x8b_u8, 0x0_u8, 0x3a_u8, 0xba_u8, 0x56_u8, 0xd8_u8, 0x95_u8, 0x93_u8])
    getter lpVtbl : ITsSbOrchestrationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbOrchestration*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbOrchestration*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbOrchestration*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : ITsSbOrchestration*, pProvider : Void*, pNotifySink : Void*, pPropertySet : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pProvider, pNotifySink, pPropertySet)
    end
    def terminate(this : ITsSbOrchestration*, hr : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate.call(this, hr)
    end
    def prepare_target_for_connect(this : ITsSbOrchestration*, pConnection : Void*, pOrchestrationNotifySink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.prepare_target_for_connect.call(this, pConnection, pOrchestrationNotifySink)
    end

  end

  @[Extern]
  struct ITsSbEnvironmentVtable
    getter query_interface : Proc(ITsSbEnvironment*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbEnvironment*, UInt32)
    getter release : Proc(ITsSbEnvironment*, UInt32)
    getter get_Name : Proc(ITsSbEnvironment*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_ServerWeight : Proc(ITsSbEnvironment*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_EnvironmentPropertySet : Proc(ITsSbEnvironment*, Void**, Win32cr::Foundation::HRESULT)
    getter put_EnvironmentPropertySet : Proc(ITsSbEnvironment*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_Name, @get_ServerWeight, @get_EnvironmentPropertySet, @put_EnvironmentPropertySet)
    end
  end

  @[Extern]
  struct ITsSbEnvironment
    GUID = LibC::GUID.new(0x8c87f7f7_u32, 0xbf51_u16, 0x4a5c_u16, StaticArray[0x87_u8, 0xbf_u8, 0x8e_u8, 0x94_u8, 0xfb_u8, 0x6e_u8, 0x22_u8, 0x56_u8])
    getter lpVtbl : ITsSbEnvironmentVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbEnvironment*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbEnvironment*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbEnvironment*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_Name(this : ITsSbEnvironment*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Name.call(this, pVal)
    end
    def get_ServerWeight(this : ITsSbEnvironment*, pVal : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ServerWeight.call(this, pVal)
    end
    def get_EnvironmentPropertySet(this : ITsSbEnvironment*, ppPropertySet : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EnvironmentPropertySet.call(this, ppPropertySet)
    end
    def put_EnvironmentPropertySet(this : ITsSbEnvironment*, pVal : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EnvironmentPropertySet.call(this, pVal)
    end

  end

  @[Extern]
  struct ITsSbLoadBalanceResultVtable
    getter query_interface : Proc(ITsSbLoadBalanceResult*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbLoadBalanceResult*, UInt32)
    getter release : Proc(ITsSbLoadBalanceResult*, UInt32)
    getter get_TargetName : Proc(ITsSbLoadBalanceResult*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_TargetName)
    end
  end

  @[Extern]
  struct ITsSbLoadBalanceResult
    GUID = LibC::GUID.new(0x24fdb7ac_u32, 0xfea6_u16, 0x11dc_u16, StaticArray[0x96_u8, 0x72_u8, 0x9a_u8, 0x89_u8, 0x56_u8, 0xd8_u8, 0x95_u8, 0x93_u8])
    getter lpVtbl : ITsSbLoadBalanceResultVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbLoadBalanceResult*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbLoadBalanceResult*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbLoadBalanceResult*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_TargetName(this : ITsSbLoadBalanceResult*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetName.call(this, pVal)
    end

  end

  @[Extern]
  struct ITsSbTargetVtable
    getter query_interface : Proc(ITsSbTarget*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbTarget*, UInt32)
    getter release : Proc(ITsSbTarget*, UInt32)
    getter get_TargetName : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TargetName : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_FarmName : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_FarmName : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_TargetFQDN : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TargetFQDN : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_TargetNetbios : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TargetNetbios : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_IpAddresses : Proc(ITsSbTarget*, Win32cr::System::RemoteDesktop::TSSD_ConnectionPoint*, UInt32*, Win32cr::Foundation::HRESULT)
    getter put_IpAddresses : Proc(ITsSbTarget*, Win32cr::System::RemoteDesktop::TSSD_ConnectionPoint*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_TargetState : Proc(ITsSbTarget*, Win32cr::System::RemoteDesktop::TARGET_STATE*, Win32cr::Foundation::HRESULT)
    getter put_TargetState : Proc(ITsSbTarget*, Win32cr::System::RemoteDesktop::TARGET_STATE, Win32cr::Foundation::HRESULT)
    getter get_TargetPropertySet : Proc(ITsSbTarget*, Void**, Win32cr::Foundation::HRESULT)
    getter put_TargetPropertySet : Proc(ITsSbTarget*, Void*, Win32cr::Foundation::HRESULT)
    getter get_EnvironmentName : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_EnvironmentName : Proc(ITsSbTarget*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_NumSessions : Proc(ITsSbTarget*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_NumPendingConnections : Proc(ITsSbTarget*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_TargetLoad : Proc(ITsSbTarget*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_TargetName, @put_TargetName, @get_FarmName, @put_FarmName, @get_TargetFQDN, @put_TargetFQDN, @get_TargetNetbios, @put_TargetNetbios, @get_IpAddresses, @put_IpAddresses, @get_TargetState, @put_TargetState, @get_TargetPropertySet, @put_TargetPropertySet, @get_EnvironmentName, @put_EnvironmentName, @get_NumSessions, @get_NumPendingConnections, @get_TargetLoad)
    end
  end

  @[Extern]
  struct ITsSbTarget
    GUID = LibC::GUID.new(0x16616ecc_u32, 0x272d_u16, 0x411d_u16, StaticArray[0xb3_u8, 0x24_u8, 0x12_u8, 0x68_u8, 0x93_u8, 0x3_u8, 0x38_u8, 0x56_u8])
    getter lpVtbl : ITsSbTargetVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbTarget*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbTarget*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbTarget*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_TargetName(this : ITsSbTarget*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetName.call(this, pVal)
    end
    def put_TargetName(this : ITsSbTarget*, val : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TargetName.call(this, val)
    end
    def get_FarmName(this : ITsSbTarget*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FarmName.call(this, pVal)
    end
    def put_FarmName(this : ITsSbTarget*, val : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_FarmName.call(this, val)
    end
    def get_TargetFQDN(this : ITsSbTarget*, target_fqdn_name : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetFQDN.call(this, target_fqdn_name)
    end
    def put_TargetFQDN(this : ITsSbTarget*, val : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TargetFQDN.call(this, val)
    end
    def get_TargetNetbios(this : ITsSbTarget*, target_netbios_name : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetNetbios.call(this, target_netbios_name)
    end
    def put_TargetNetbios(this : ITsSbTarget*, val : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TargetNetbios.call(this, val)
    end
    def get_IpAddresses(this : ITsSbTarget*, sockaddr : Win32cr::System::RemoteDesktop::TSSD_ConnectionPoint*, numAddresses : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_IpAddresses.call(this, sockaddr, numAddresses)
    end
    def put_IpAddresses(this : ITsSbTarget*, sockaddr : Win32cr::System::RemoteDesktop::TSSD_ConnectionPoint*, numAddresses : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_IpAddresses.call(this, sockaddr, numAddresses)
    end
    def get_TargetState(this : ITsSbTarget*, pState : Win32cr::System::RemoteDesktop::TARGET_STATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetState.call(this, pState)
    end
    def put_TargetState(this : ITsSbTarget*, state : Win32cr::System::RemoteDesktop::TARGET_STATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TargetState.call(this, state)
    end
    def get_TargetPropertySet(this : ITsSbTarget*, ppPropertySet : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetPropertySet.call(this, ppPropertySet)
    end
    def put_TargetPropertySet(this : ITsSbTarget*, pVal : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TargetPropertySet.call(this, pVal)
    end
    def get_EnvironmentName(this : ITsSbTarget*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EnvironmentName.call(this, pVal)
    end
    def put_EnvironmentName(this : ITsSbTarget*, val : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EnvironmentName.call(this, val)
    end
    def get_NumSessions(this : ITsSbTarget*, pNumSessions : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NumSessions.call(this, pNumSessions)
    end
    def get_NumPendingConnections(this : ITsSbTarget*, pNumPendingConnections : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NumPendingConnections.call(this, pNumPendingConnections)
    end
    def get_TargetLoad(this : ITsSbTarget*, pTargetLoad : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetLoad.call(this, pTargetLoad)
    end

  end

  @[Extern]
  struct ITsSbSessionVtable
    getter query_interface : Proc(ITsSbSession*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbSession*, UInt32)
    getter release : Proc(ITsSbSession*, UInt32)
    getter get_SessionId : Proc(ITsSbSession*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_TargetName : Proc(ITsSbSession*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TargetName : Proc(ITsSbSession*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_Username : Proc(ITsSbSession*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Domain : Proc(ITsSbSession*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_State : Proc(ITsSbSession*, Win32cr::System::RemoteDesktop::TSSESSION_STATE*, Win32cr::Foundation::HRESULT)
    getter put_State : Proc(ITsSbSession*, Win32cr::System::RemoteDesktop::TSSESSION_STATE, Win32cr::Foundation::HRESULT)
    getter get_CreateTime : Proc(ITsSbSession*, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    getter put_CreateTime : Proc(ITsSbSession*, Win32cr::Foundation::FILETIME, Win32cr::Foundation::HRESULT)
    getter get_DisconnectTime : Proc(ITsSbSession*, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    getter put_DisconnectTime : Proc(ITsSbSession*, Win32cr::Foundation::FILETIME, Win32cr::Foundation::HRESULT)
    getter get_InitialProgram : Proc(ITsSbSession*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_InitialProgram : Proc(ITsSbSession*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_ClientDisplay : Proc(ITsSbSession*, Win32cr::System::RemoteDesktop::CLIENT_DISPLAY*, Win32cr::Foundation::HRESULT)
    getter put_ClientDisplay : Proc(ITsSbSession*, Win32cr::System::RemoteDesktop::CLIENT_DISPLAY, Win32cr::Foundation::HRESULT)
    getter get_ProtocolType : Proc(ITsSbSession*, UInt32*, Win32cr::Foundation::HRESULT)
    getter put_ProtocolType : Proc(ITsSbSession*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_SessionId, @get_TargetName, @put_TargetName, @get_Username, @get_Domain, @get_State, @put_State, @get_CreateTime, @put_CreateTime, @get_DisconnectTime, @put_DisconnectTime, @get_InitialProgram, @put_InitialProgram, @get_ClientDisplay, @put_ClientDisplay, @get_ProtocolType, @put_ProtocolType)
    end
  end

  @[Extern]
  struct ITsSbSession
    GUID = LibC::GUID.new(0xd453aac7_u32, 0xb1d8_u16, 0x4c5e_u16, StaticArray[0xba_u8, 0x34_u8, 0x9a_u8, 0xfb_u8, 0x4c_u8, 0x8c_u8, 0x55_u8, 0x10_u8])
    getter lpVtbl : ITsSbSessionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbSession*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbSession*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbSession*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_SessionId(this : ITsSbSession*, pVal : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SessionId.call(this, pVal)
    end
    def get_TargetName(this : ITsSbSession*, targetName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetName.call(this, targetName)
    end
    def put_TargetName(this : ITsSbSession*, targetName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TargetName.call(this, targetName)
    end
    def get_Username(this : ITsSbSession*, userName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Username.call(this, userName)
    end
    def get_Domain(this : ITsSbSession*, domain : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Domain.call(this, domain)
    end
    def get_State(this : ITsSbSession*, pState : Win32cr::System::RemoteDesktop::TSSESSION_STATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_State.call(this, pState)
    end
    def put_State(this : ITsSbSession*, state : Win32cr::System::RemoteDesktop::TSSESSION_STATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_State.call(this, state)
    end
    def get_CreateTime(this : ITsSbSession*, pTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CreateTime.call(this, pTime)
    end
    def put_CreateTime(this : ITsSbSession*, time : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_CreateTime.call(this, time)
    end
    def get_DisconnectTime(this : ITsSbSession*, pTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DisconnectTime.call(this, pTime)
    end
    def put_DisconnectTime(this : ITsSbSession*, time : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_DisconnectTime.call(this, time)
    end
    def get_InitialProgram(this : ITsSbSession*, app : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_InitialProgram.call(this, app)
    end
    def put_InitialProgram(this : ITsSbSession*, application : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_InitialProgram.call(this, application)
    end
    def get_ClientDisplay(this : ITsSbSession*, pClientDisplay : Win32cr::System::RemoteDesktop::CLIENT_DISPLAY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ClientDisplay.call(this, pClientDisplay)
    end
    def put_ClientDisplay(this : ITsSbSession*, pClientDisplay : Win32cr::System::RemoteDesktop::CLIENT_DISPLAY) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ClientDisplay.call(this, pClientDisplay)
    end
    def get_ProtocolType(this : ITsSbSession*, pVal : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ProtocolType.call(this, pVal)
    end
    def put_ProtocolType(this : ITsSbSession*, val : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ProtocolType.call(this, val)
    end

  end

  @[Extern]
  struct ITsSbResourceNotificationVtable
    getter query_interface : Proc(ITsSbResourceNotification*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbResourceNotification*, UInt32)
    getter release : Proc(ITsSbResourceNotification*, UInt32)
    getter notify_session_change : Proc(ITsSbResourceNotification*, Win32cr::System::RemoteDesktop::TSSESSION_STATE, Void*, Win32cr::Foundation::HRESULT)
    getter notify_target_change : Proc(ITsSbResourceNotification*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter notify_client_connection_state_change : Proc(ITsSbResourceNotification*, Win32cr::System::RemoteDesktop::CONNECTION_CHANGE_NOTIFICATION, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @notify_session_change, @notify_target_change, @notify_client_connection_state_change)
    end
  end

  @[Extern]
  struct ITsSbResourceNotification
    GUID = LibC::GUID.new(0x65d3e85a_u32, 0xc39b_u16, 0x11dc_u16, StaticArray[0xb9_u8, 0x2d_u8, 0x3c_u8, 0xd2_u8, 0x55_u8, 0xd8_u8, 0x95_u8, 0x93_u8])
    getter lpVtbl : ITsSbResourceNotificationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbResourceNotification*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbResourceNotification*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbResourceNotification*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def notify_session_change(this : ITsSbResourceNotification*, changeType : Win32cr::System::RemoteDesktop::TSSESSION_STATE, pSession : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_change.call(this, changeType, pSession)
    end
    def notify_target_change(this : ITsSbResourceNotification*, target_change_type : UInt32, pTarget : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_target_change.call(this, target_change_type, pTarget)
    end
    def notify_client_connection_state_change(this : ITsSbResourceNotification*, change_type : Win32cr::System::RemoteDesktop::CONNECTION_CHANGE_NOTIFICATION, pConnection : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_client_connection_state_change.call(this, change_type, pConnection)
    end

  end

  @[Extern]
  struct ITsSbResourceNotificationExVtable
    getter query_interface : Proc(ITsSbResourceNotificationEx*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbResourceNotificationEx*, UInt32)
    getter release : Proc(ITsSbResourceNotificationEx*, UInt32)
    getter notify_session_change_ex : Proc(ITsSbResourceNotificationEx*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, UInt32, Win32cr::System::RemoteDesktop::TSSESSION_STATE, Win32cr::Foundation::HRESULT)
    getter notify_target_change_ex : Proc(ITsSbResourceNotificationEx*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter notify_client_connection_state_change_ex : Proc(ITsSbResourceNotificationEx*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::CONNECTION_CHANGE_NOTIFICATION, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @notify_session_change_ex, @notify_target_change_ex, @notify_client_connection_state_change_ex)
    end
  end

  @[Extern]
  struct ITsSbResourceNotificationEx
    GUID = LibC::GUID.new(0xa8a47fde_u32, 0xca91_u16, 0x44d2_u16, StaticArray[0xb8_u8, 0x97_u8, 0x3a_u8, 0xa2_u8, 0x8a_u8, 0x43_u8, 0xb2_u8, 0xb7_u8])
    getter lpVtbl : ITsSbResourceNotificationExVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbResourceNotificationEx*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbResourceNotificationEx*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbResourceNotificationEx*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def notify_session_change_ex(this : ITsSbResourceNotificationEx*, targetName : Win32cr::Foundation::BSTR, userName : Win32cr::Foundation::BSTR, domain : Win32cr::Foundation::BSTR, sessionId : UInt32, sessionState : Win32cr::System::RemoteDesktop::TSSESSION_STATE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_change_ex.call(this, targetName, userName, domain, sessionId, sessionState)
    end
    def notify_target_change_ex(this : ITsSbResourceNotificationEx*, targetName : Win32cr::Foundation::BSTR, targetChangeType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_target_change_ex.call(this, targetName, targetChangeType)
    end
    def notify_client_connection_state_change_ex(this : ITsSbResourceNotificationEx*, userName : Win32cr::Foundation::BSTR, domain : Win32cr::Foundation::BSTR, initialProgram : Win32cr::Foundation::BSTR, poolName : Win32cr::Foundation::BSTR, targetName : Win32cr::Foundation::BSTR, connectionChangeType : Win32cr::System::RemoteDesktop::CONNECTION_CHANGE_NOTIFICATION) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_client_connection_state_change_ex.call(this, userName, domain, initialProgram, poolName, targetName, connectionChangeType)
    end

  end

  @[Extern]
  struct ITsSbTaskInfoVtable
    getter query_interface : Proc(ITsSbTaskInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbTaskInfo*, UInt32)
    getter release : Proc(ITsSbTaskInfo*, UInt32)
    getter get_TargetId : Proc(ITsSbTaskInfo*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_StartTime : Proc(ITsSbTaskInfo*, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    getter get_EndTime : Proc(ITsSbTaskInfo*, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    getter get_Deadline : Proc(ITsSbTaskInfo*, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    getter get_Identifier : Proc(ITsSbTaskInfo*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Label : Proc(ITsSbTaskInfo*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Context : Proc(ITsSbTaskInfo*, Win32cr::System::Com::SAFEARRAY**, Win32cr::Foundation::HRESULT)
    getter get_Plugin : Proc(ITsSbTaskInfo*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Status : Proc(ITsSbTaskInfo*, Win32cr::System::RemoteDesktop::RDV_TASK_STATUS*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_TargetId, @get_StartTime, @get_EndTime, @get_Deadline, @get_Identifier, @get_Label, @get_Context, @get_Plugin, @get_Status)
    end
  end

  @[Extern]
  struct ITsSbTaskInfo
    GUID = LibC::GUID.new(0x523d1083_u32, 0x89be_u16, 0x48dd_u16, StaticArray[0x99_u8, 0xea_u8, 0x4_u8, 0xe8_u8, 0x2f_u8, 0xfa_u8, 0x72_u8, 0x65_u8])
    getter lpVtbl : ITsSbTaskInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbTaskInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbTaskInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbTaskInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_TargetId(this : ITsSbTaskInfo*, pName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TargetId.call(this, pName)
    end
    def get_StartTime(this : ITsSbTaskInfo*, pStartTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_StartTime.call(this, pStartTime)
    end
    def get_EndTime(this : ITsSbTaskInfo*, pEndTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EndTime.call(this, pEndTime)
    end
    def get_Deadline(this : ITsSbTaskInfo*, pDeadline : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Deadline.call(this, pDeadline)
    end
    def get_Identifier(this : ITsSbTaskInfo*, pIdentifier : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Identifier.call(this, pIdentifier)
    end
    def get_Label(this : ITsSbTaskInfo*, pLabel : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Label.call(this, pLabel)
    end
    def get_Context(this : ITsSbTaskInfo*, pContext : Win32cr::System::Com::SAFEARRAY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Context.call(this, pContext)
    end
    def get_Plugin(this : ITsSbTaskInfo*, pPlugin : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Plugin.call(this, pPlugin)
    end
    def get_Status(this : ITsSbTaskInfo*, pStatus : Win32cr::System::RemoteDesktop::RDV_TASK_STATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Status.call(this, pStatus)
    end

  end

  @[Extern]
  struct ITsSbTaskPluginVtable
    getter query_interface : Proc(ITsSbTaskPlugin*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbTaskPlugin*, UInt32)
    getter release : Proc(ITsSbTaskPlugin*, UInt32)
    getter initialize__ : Proc(ITsSbTaskPlugin*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter terminate : Proc(ITsSbTaskPlugin*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter initialize_task_plugin : Proc(ITsSbTaskPlugin*, Void*, Win32cr::Foundation::HRESULT)
    getter set_task_queue : Proc(ITsSbTaskPlugin*, Win32cr::Foundation::BSTR, UInt32, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @terminate, @initialize_task_plugin, @set_task_queue)
    end
  end

  @[Extern]
  struct ITsSbTaskPlugin
    GUID = LibC::GUID.new(0xfa22ef0f_u32, 0x8705_u16, 0x41be_u16, StaticArray[0x93_u8, 0xbc_u8, 0x44_u8, 0xbd_u8, 0xbc_u8, 0xf1_u8, 0xc9_u8, 0xc4_u8])
    getter lpVtbl : ITsSbTaskPluginVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbTaskPlugin*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbTaskPlugin*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbTaskPlugin*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : ITsSbTaskPlugin*, pProvider : Void*, pNotifySink : Void*, pPropertySet : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pProvider, pNotifySink, pPropertySet)
    end
    def terminate(this : ITsSbTaskPlugin*, hr : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate.call(this, hr)
    end
    def initialize_task_plugin(this : ITsSbTaskPlugin*, pITsSbTaskPluginNotifySink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize_task_plugin.call(this, pITsSbTaskPluginNotifySink)
    end
    def set_task_queue(this : ITsSbTaskPlugin*, pszHostName : Win32cr::Foundation::BSTR, sb_task_info_size : UInt32, pITsSbTaskInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_task_queue.call(this, pszHostName, sb_task_info_size, pITsSbTaskInfo)
    end

  end

  @[Extern]
  struct ITsSbPropertySetVtable
    getter query_interface : Proc(ITsSbPropertySet*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbPropertySet*, UInt32)
    getter release : Proc(ITsSbPropertySet*, UInt32)
    getter read : Proc(ITsSbPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Void*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ITsSbPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write)
    end
  end

  @[Extern]
  struct ITsSbPropertySet
    GUID = LibC::GUID.new(0x5c025171_u32, 0xbb1e_u16, 0x4baf_u16, StaticArray[0xa2_u8, 0x12_u8, 0x6d_u8, 0x5e_u8, 0x97_u8, 0x74_u8, 0xb3_u8, 0x3b_u8])
    getter lpVtbl : ITsSbPropertySetVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbPropertySet*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbPropertySet*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbPropertySet*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ITsSbPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*, pErrorLog : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pszPropName, pVar, pErrorLog)
    end
    def write(this : ITsSbPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pszPropName, pVar)
    end

  end

  @[Extern]
  struct ITsSbPluginPropertySetVtable
    getter query_interface : Proc(ITsSbPluginPropertySet*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbPluginPropertySet*, UInt32)
    getter release : Proc(ITsSbPluginPropertySet*, UInt32)
    getter read : Proc(ITsSbPluginPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Void*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ITsSbPluginPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write)
    end
  end

  @[Extern]
  struct ITsSbPluginPropertySet
    GUID = LibC::GUID.new(0x95006e34_u32, 0x7eff_u16, 0x4b6c_u16, StaticArray[0xbb_u8, 0x40_u8, 0x49_u8, 0xa4_u8, 0xfd_u8, 0xa7_u8, 0xce_u8, 0xa6_u8])
    getter lpVtbl : ITsSbPluginPropertySetVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbPluginPropertySet*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbPluginPropertySet*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbPluginPropertySet*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ITsSbPluginPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*, pErrorLog : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pszPropName, pVar, pErrorLog)
    end
    def write(this : ITsSbPluginPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pszPropName, pVar)
    end

  end

  @[Extern]
  struct ITsSbClientConnectionPropertySetVtable
    getter query_interface : Proc(ITsSbClientConnectionPropertySet*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbClientConnectionPropertySet*, UInt32)
    getter release : Proc(ITsSbClientConnectionPropertySet*, UInt32)
    getter read : Proc(ITsSbClientConnectionPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Void*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ITsSbClientConnectionPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write)
    end
  end

  @[Extern]
  struct ITsSbClientConnectionPropertySet
    GUID = LibC::GUID.new(0xe51995b0_u32, 0x46d6_u16, 0x11dd_u16, StaticArray[0xaa_u8, 0x21_u8, 0xce_u8, 0xdc_u8, 0x55_u8, 0xd8_u8, 0x95_u8, 0x93_u8])
    getter lpVtbl : ITsSbClientConnectionPropertySetVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbClientConnectionPropertySet*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbClientConnectionPropertySet*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbClientConnectionPropertySet*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ITsSbClientConnectionPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*, pErrorLog : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pszPropName, pVar, pErrorLog)
    end
    def write(this : ITsSbClientConnectionPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pszPropName, pVar)
    end

  end

  @[Extern]
  struct ITsSbTargetPropertySetVtable
    getter query_interface : Proc(ITsSbTargetPropertySet*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbTargetPropertySet*, UInt32)
    getter release : Proc(ITsSbTargetPropertySet*, UInt32)
    getter read : Proc(ITsSbTargetPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Void*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ITsSbTargetPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write)
    end
  end

  @[Extern]
  struct ITsSbTargetPropertySet
    GUID = LibC::GUID.new(0xf7bda5d6_u32, 0x994c_u16, 0x4e11_u16, StaticArray[0xa0_u8, 0x79_u8, 0x27_u8, 0x63_u8, 0xb6_u8, 0x18_u8, 0x30_u8, 0xac_u8])
    getter lpVtbl : ITsSbTargetPropertySetVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbTargetPropertySet*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbTargetPropertySet*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbTargetPropertySet*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ITsSbTargetPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*, pErrorLog : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pszPropName, pVar, pErrorLog)
    end
    def write(this : ITsSbTargetPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pszPropName, pVar)
    end

  end

  @[Extern]
  struct ITsSbEnvironmentPropertySetVtable
    getter query_interface : Proc(ITsSbEnvironmentPropertySet*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbEnvironmentPropertySet*, UInt32)
    getter release : Proc(ITsSbEnvironmentPropertySet*, UInt32)
    getter read : Proc(ITsSbEnvironmentPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Void*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ITsSbEnvironmentPropertySet*, Win32cr::Foundation::PWSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write)
    end
  end

  @[Extern]
  struct ITsSbEnvironmentPropertySet
    GUID = LibC::GUID.new(0xd0d1bf7e_u32, 0x7acf_u16, 0x11dd_u16, StaticArray[0xa2_u8, 0x43_u8, 0xe5_u8, 0x11_u8, 0x56_u8, 0xd8_u8, 0x95_u8, 0x93_u8])
    getter lpVtbl : ITsSbEnvironmentPropertySetVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbEnvironmentPropertySet*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbEnvironmentPropertySet*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbEnvironmentPropertySet*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ITsSbEnvironmentPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*, pErrorLog : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pszPropName, pVar, pErrorLog)
    end
    def write(this : ITsSbEnvironmentPropertySet*, pszPropName : Win32cr::Foundation::PWSTR, pVar : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pszPropName, pVar)
    end

  end

  @[Extern]
  struct ITsSbBaseNotifySinkVtable
    getter query_interface : Proc(ITsSbBaseNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbBaseNotifySink*, UInt32)
    getter release : Proc(ITsSbBaseNotifySink*, UInt32)
    getter on_error : Proc(ITsSbBaseNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter on_report_status : Proc(ITsSbBaseNotifySink*, Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_error, @on_report_status)
    end
  end

  @[Extern]
  struct ITsSbBaseNotifySink
    GUID = LibC::GUID.new(0x808a6537_u32, 0x1282_u16, 0x4989_u16, StaticArray[0x9e_u8, 0x9_u8, 0xf4_u8, 0x39_u8, 0x38_u8, 0xb7_u8, 0x17_u8, 0x22_u8])
    getter lpVtbl : ITsSbBaseNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbBaseNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbBaseNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbBaseNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_error(this : ITsSbBaseNotifySink*, hrError : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_error.call(this, hrError)
    end
    def on_report_status(this : ITsSbBaseNotifySink*, messageType : Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, messageID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_report_status.call(this, messageType, messageID)
    end

  end

  @[Extern]
  struct ITsSbPluginNotifySinkVtable
    getter query_interface : Proc(ITsSbPluginNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbPluginNotifySink*, UInt32)
    getter release : Proc(ITsSbPluginNotifySink*, UInt32)
    getter on_error : Proc(ITsSbPluginNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter on_report_status : Proc(ITsSbPluginNotifySink*, Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, UInt32, Win32cr::Foundation::HRESULT)
    getter on_initialized : Proc(ITsSbPluginNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter on_terminated : Proc(ITsSbPluginNotifySink*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_error, @on_report_status, @on_initialized, @on_terminated)
    end
  end

  @[Extern]
  struct ITsSbPluginNotifySink
    GUID = LibC::GUID.new(0x44dfe30b_u32, 0xc3be_u16, 0x40f5_u16, StaticArray[0xbf_u8, 0x82_u8, 0x7a_u8, 0x95_u8, 0xbb_u8, 0x79_u8, 0x5a_u8, 0xdf_u8])
    getter lpVtbl : ITsSbPluginNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbPluginNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbPluginNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbPluginNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_error(this : ITsSbPluginNotifySink*, hrError : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_error.call(this, hrError)
    end
    def on_report_status(this : ITsSbPluginNotifySink*, messageType : Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, messageID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_report_status.call(this, messageType, messageID)
    end
    def on_initialized(this : ITsSbPluginNotifySink*, hr : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_initialized.call(this, hr)
    end
    def on_terminated(this : ITsSbPluginNotifySink*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_terminated.call(this)
    end

  end

  @[Extern]
  struct ITsSbLoadBalancingNotifySinkVtable
    getter query_interface : Proc(ITsSbLoadBalancingNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbLoadBalancingNotifySink*, UInt32)
    getter release : Proc(ITsSbLoadBalancingNotifySink*, UInt32)
    getter on_error : Proc(ITsSbLoadBalancingNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter on_report_status : Proc(ITsSbLoadBalancingNotifySink*, Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, UInt32, Win32cr::Foundation::HRESULT)
    getter on_get_most_suitable_target : Proc(ITsSbLoadBalancingNotifySink*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_error, @on_report_status, @on_get_most_suitable_target)
    end
  end

  @[Extern]
  struct ITsSbLoadBalancingNotifySink
    GUID = LibC::GUID.new(0x5f8a8297_u32, 0x3244_u16, 0x4e6a_u16, StaticArray[0x95_u8, 0x8a_u8, 0x27_u8, 0xc8_u8, 0x22_u8, 0xc1_u8, 0xe1_u8, 0x41_u8])
    getter lpVtbl : ITsSbLoadBalancingNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbLoadBalancingNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbLoadBalancingNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbLoadBalancingNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_error(this : ITsSbLoadBalancingNotifySink*, hrError : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_error.call(this, hrError)
    end
    def on_report_status(this : ITsSbLoadBalancingNotifySink*, messageType : Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, messageID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_report_status.call(this, messageType, messageID)
    end
    def on_get_most_suitable_target(this : ITsSbLoadBalancingNotifySink*, pLBResult : Void*, fIsNewConnection : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_get_most_suitable_target.call(this, pLBResult, fIsNewConnection)
    end

  end

  @[Extern]
  struct ITsSbPlacementNotifySinkVtable
    getter query_interface : Proc(ITsSbPlacementNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbPlacementNotifySink*, UInt32)
    getter release : Proc(ITsSbPlacementNotifySink*, UInt32)
    getter on_error : Proc(ITsSbPlacementNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter on_report_status : Proc(ITsSbPlacementNotifySink*, Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, UInt32, Win32cr::Foundation::HRESULT)
    getter on_query_environment_completed : Proc(ITsSbPlacementNotifySink*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_error, @on_report_status, @on_query_environment_completed)
    end
  end

  @[Extern]
  struct ITsSbPlacementNotifySink
    GUID = LibC::GUID.new(0x68a0c487_u32, 0x2b4f_u16, 0x46c2_u16, StaticArray[0x94_u8, 0xa1_u8, 0x6c_u8, 0xe6_u8, 0x85_u8, 0x18_u8, 0x36_u8, 0x34_u8])
    getter lpVtbl : ITsSbPlacementNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbPlacementNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbPlacementNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbPlacementNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_error(this : ITsSbPlacementNotifySink*, hrError : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_error.call(this, hrError)
    end
    def on_report_status(this : ITsSbPlacementNotifySink*, messageType : Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, messageID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_report_status.call(this, messageType, messageID)
    end
    def on_query_environment_completed(this : ITsSbPlacementNotifySink*, pEnvironment : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_query_environment_completed.call(this, pEnvironment)
    end

  end

  @[Extern]
  struct ITsSbOrchestrationNotifySinkVtable
    getter query_interface : Proc(ITsSbOrchestrationNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbOrchestrationNotifySink*, UInt32)
    getter release : Proc(ITsSbOrchestrationNotifySink*, UInt32)
    getter on_error : Proc(ITsSbOrchestrationNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter on_report_status : Proc(ITsSbOrchestrationNotifySink*, Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, UInt32, Win32cr::Foundation::HRESULT)
    getter on_ready_to_connect : Proc(ITsSbOrchestrationNotifySink*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_error, @on_report_status, @on_ready_to_connect)
    end
  end

  @[Extern]
  struct ITsSbOrchestrationNotifySink
    GUID = LibC::GUID.new(0x36c37d61_u32, 0x926b_u16, 0x442f_u16, StaticArray[0xbc_u8, 0xa5_u8, 0x11_u8, 0x8c_u8, 0x6d_u8, 0x50_u8, 0xdc_u8, 0xf2_u8])
    getter lpVtbl : ITsSbOrchestrationNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbOrchestrationNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbOrchestrationNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbOrchestrationNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_error(this : ITsSbOrchestrationNotifySink*, hrError : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_error.call(this, hrError)
    end
    def on_report_status(this : ITsSbOrchestrationNotifySink*, messageType : Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, messageID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_report_status.call(this, messageType, messageID)
    end
    def on_ready_to_connect(this : ITsSbOrchestrationNotifySink*, pTarget : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_ready_to_connect.call(this, pTarget)
    end

  end

  @[Extern]
  struct ITsSbTaskPluginNotifySinkVtable
    getter query_interface : Proc(ITsSbTaskPluginNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbTaskPluginNotifySink*, UInt32)
    getter release : Proc(ITsSbTaskPluginNotifySink*, UInt32)
    getter on_error : Proc(ITsSbTaskPluginNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter on_report_status : Proc(ITsSbTaskPluginNotifySink*, Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, UInt32, Win32cr::Foundation::HRESULT)
    getter on_set_task_time : Proc(ITsSbTaskPluginNotifySink*, Win32cr::Foundation::BSTR, Win32cr::Foundation::FILETIME, Win32cr::Foundation::FILETIME, Win32cr::Foundation::FILETIME, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, UInt32, Win32cr::System::Com::SAFEARRAY*, Win32cr::Foundation::HRESULT)
    getter on_delete_task_time : Proc(ITsSbTaskPluginNotifySink*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter on_update_task_status : Proc(ITsSbTaskPluginNotifySink*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::RDV_TASK_STATUS, Win32cr::Foundation::HRESULT)
    getter on_report_tasks : Proc(ITsSbTaskPluginNotifySink*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_error, @on_report_status, @on_set_task_time, @on_delete_task_time, @on_update_task_status, @on_report_tasks)
    end
  end

  @[Extern]
  struct ITsSbTaskPluginNotifySink
    GUID = LibC::GUID.new(0x6aaf899e_u32, 0xc2ec_u16, 0x45ee_u16, StaticArray[0xaa_u8, 0x37_u8, 0x45_u8, 0xe6_u8, 0x8_u8, 0x95_u8, 0x26_u8, 0x1a_u8])
    getter lpVtbl : ITsSbTaskPluginNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbTaskPluginNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbTaskPluginNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbTaskPluginNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_error(this : ITsSbTaskPluginNotifySink*, hrError : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_error.call(this, hrError)
    end
    def on_report_status(this : ITsSbTaskPluginNotifySink*, messageType : Win32cr::System::RemoteDesktop::CLIENT_MESSAGE_TYPE, messageID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_report_status.call(this, messageType, messageID)
    end
    def on_set_task_time(this : ITsSbTaskPluginNotifySink*, szTargetName : Win32cr::Foundation::BSTR, task_start_time : Win32cr::Foundation::FILETIME, task_end_time : Win32cr::Foundation::FILETIME, task_deadline : Win32cr::Foundation::FILETIME, szTaskLabel : Win32cr::Foundation::BSTR, szTaskIdentifier : Win32cr::Foundation::BSTR, szTaskPlugin : Win32cr::Foundation::BSTR, dwTaskStatus : UInt32, saContext : Win32cr::System::Com::SAFEARRAY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_set_task_time.call(this, szTargetName, task_start_time, task_end_time, task_deadline, szTaskLabel, szTaskIdentifier, szTaskPlugin, dwTaskStatus, saContext)
    end
    def on_delete_task_time(this : ITsSbTaskPluginNotifySink*, szTargetName : Win32cr::Foundation::BSTR, szTaskIdentifier : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_delete_task_time.call(this, szTargetName, szTaskIdentifier)
    end
    def on_update_task_status(this : ITsSbTaskPluginNotifySink*, szTargetName : Win32cr::Foundation::BSTR, task_identifier : Win32cr::Foundation::BSTR, task_status : Win32cr::System::RemoteDesktop::RDV_TASK_STATUS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_update_task_status.call(this, szTargetName, task_identifier, task_status)
    end
    def on_report_tasks(this : ITsSbTaskPluginNotifySink*, szHostName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_report_tasks.call(this, szHostName)
    end

  end

  @[Extern]
  struct ITsSbClientConnectionVtable
    getter query_interface : Proc(ITsSbClientConnection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbClientConnection*, UInt32)
    getter release : Proc(ITsSbClientConnection*, UInt32)
    getter get_UserName : Proc(ITsSbClientConnection*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_Domain : Proc(ITsSbClientConnection*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_InitialProgram : Proc(ITsSbClientConnection*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_LoadBalanceResult : Proc(ITsSbClientConnection*, Void**, Win32cr::Foundation::HRESULT)
    getter get_FarmName : Proc(ITsSbClientConnection*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_context : Proc(ITsSbClientConnection*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_context : Proc(ITsSbClientConnection*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_Environment : Proc(ITsSbClientConnection*, Void**, Win32cr::Foundation::HRESULT)
    getter get_ConnectionError : Proc(ITsSbClientConnection*, Win32cr::Foundation::HRESULT)
    getter get_SamUserAccount : Proc(ITsSbClientConnection*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_ClientConnectionPropertySet : Proc(ITsSbClientConnection*, Void**, Win32cr::Foundation::HRESULT)
    getter get_IsFirstAssignment : Proc(ITsSbClientConnection*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_RdFarmType : Proc(ITsSbClientConnection*, Win32cr::System::RemoteDesktop::RD_FARM_TYPE*, Win32cr::Foundation::HRESULT)
    getter get_UserSidString : Proc(ITsSbClientConnection*, Int8**, Win32cr::Foundation::HRESULT)
    getter get_disconnected_session : Proc(ITsSbClientConnection*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_UserName, @get_Domain, @get_InitialProgram, @get_LoadBalanceResult, @get_FarmName, @put_context, @get_context, @get_Environment, @get_ConnectionError, @get_SamUserAccount, @get_ClientConnectionPropertySet, @get_IsFirstAssignment, @get_RdFarmType, @get_UserSidString, @get_disconnected_session)
    end
  end

  @[Extern]
  struct ITsSbClientConnection
    GUID = LibC::GUID.new(0x18857499_u32, 0xad61_u16, 0x4b1b_u16, StaticArray[0xb7_u8, 0xdf_u8, 0xcb_u8, 0xcd_u8, 0x41_u8, 0xfb_u8, 0x83_u8, 0x38_u8])
    getter lpVtbl : ITsSbClientConnectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbClientConnection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbClientConnection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbClientConnection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_UserName(this : ITsSbClientConnection*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_UserName.call(this, pVal)
    end
    def get_Domain(this : ITsSbClientConnection*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Domain.call(this, pVal)
    end
    def get_InitialProgram(this : ITsSbClientConnection*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_InitialProgram.call(this, pVal)
    end
    def get_LoadBalanceResult(this : ITsSbClientConnection*, ppVal : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_LoadBalanceResult.call(this, ppVal)
    end
    def get_FarmName(this : ITsSbClientConnection*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FarmName.call(this, pVal)
    end
    def put_context(this : ITsSbClientConnection*, contextId : Win32cr::Foundation::BSTR, context : Win32cr::System::Variant::VARIANT, existingContext : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_context.call(this, contextId, context, existingContext)
    end
    def get_context(this : ITsSbClientConnection*, contextId : Win32cr::Foundation::BSTR, context : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_context.call(this, contextId, context)
    end
    def get_Environment(this : ITsSbClientConnection*, ppEnvironment : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Environment.call(this, ppEnvironment)
    end
    def get_ConnectionError(this : ITsSbClientConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ConnectionError.call(this)
    end
    def get_SamUserAccount(this : ITsSbClientConnection*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SamUserAccount.call(this, pVal)
    end
    def get_ClientConnectionPropertySet(this : ITsSbClientConnection*, ppPropertySet : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ClientConnectionPropertySet.call(this, ppPropertySet)
    end
    def get_IsFirstAssignment(this : ITsSbClientConnection*, ppVal : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_IsFirstAssignment.call(this, ppVal)
    end
    def get_RdFarmType(this : ITsSbClientConnection*, pRdFarmType : Win32cr::System::RemoteDesktop::RD_FARM_TYPE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_RdFarmType.call(this, pRdFarmType)
    end
    def get_UserSidString(this : ITsSbClientConnection*, pszUserSidString : Int8**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_UserSidString.call(this, pszUserSidString)
    end
    def get_disconnected_session(this : ITsSbClientConnection*, ppSession : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_disconnected_session.call(this, ppSession)
    end

  end

  @[Extern]
  struct ITsSbProviderVtable
    getter query_interface : Proc(ITsSbProvider*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbProvider*, UInt32)
    getter release : Proc(ITsSbProvider*, UInt32)
    getter create_target_object : Proc(ITsSbProvider*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_load_balance_result_object : Proc(ITsSbProvider*, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_session_object : Proc(ITsSbProvider*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_plugin_property_set : Proc(ITsSbProvider*, Void**, Win32cr::Foundation::HRESULT)
    getter create_target_property_set_object : Proc(ITsSbProvider*, Void**, Win32cr::Foundation::HRESULT)
    getter create_environment_object : Proc(ITsSbProvider*, Win32cr::Foundation::BSTR, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_resource_plugin_store : Proc(ITsSbProvider*, Void**, Win32cr::Foundation::HRESULT)
    getter get_filter_plugin_store : Proc(ITsSbProvider*, Void**, Win32cr::Foundation::HRESULT)
    getter register_for_notification : Proc(ITsSbProvider*, UInt32, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    getter un_register_for_notification : Proc(ITsSbProvider*, UInt32, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_instance_of_global_store : Proc(ITsSbProvider*, Void**, Win32cr::Foundation::HRESULT)
    getter create_environment_property_set_object : Proc(ITsSbProvider*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_target_object, @create_load_balance_result_object, @create_session_object, @create_plugin_property_set, @create_target_property_set_object, @create_environment_object, @get_resource_plugin_store, @get_filter_plugin_store, @register_for_notification, @un_register_for_notification, @get_instance_of_global_store, @create_environment_property_set_object)
    end
  end

  @[Extern]
  struct ITsSbProvider
    GUID = LibC::GUID.new(0x87a4098f_u32, 0x6d7b_u16, 0x44dd_u16, StaticArray[0xbc_u8, 0x17_u8, 0x8c_u8, 0xe4_u8, 0x4e_u8, 0x37_u8, 0xd_u8, 0x52_u8])
    getter lpVtbl : ITsSbProviderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbProvider*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbProvider*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbProvider*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_target_object(this : ITsSbProvider*, target_name : Win32cr::Foundation::BSTR, environment_name : Win32cr::Foundation::BSTR, ppTarget : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_target_object.call(this, target_name, environment_name, ppTarget)
    end
    def create_load_balance_result_object(this : ITsSbProvider*, target_name : Win32cr::Foundation::BSTR, ppLBResult : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_load_balance_result_object.call(this, target_name, ppLBResult)
    end
    def create_session_object(this : ITsSbProvider*, target_name : Win32cr::Foundation::BSTR, user_name : Win32cr::Foundation::BSTR, domain : Win32cr::Foundation::BSTR, session_id : UInt32, ppSession : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_session_object.call(this, target_name, user_name, domain, session_id, ppSession)
    end
    def create_plugin_property_set(this : ITsSbProvider*, ppPropertySet : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_plugin_property_set.call(this, ppPropertySet)
    end
    def create_target_property_set_object(this : ITsSbProvider*, ppPropertySet : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_target_property_set_object.call(this, ppPropertySet)
    end
    def create_environment_object(this : ITsSbProvider*, name : Win32cr::Foundation::BSTR, server_weight : UInt32, ppEnvironment : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_environment_object.call(this, name, server_weight, ppEnvironment)
    end
    def get_resource_plugin_store(this : ITsSbProvider*, ppStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_plugin_store.call(this, ppStore)
    end
    def get_filter_plugin_store(this : ITsSbProvider*, ppStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_filter_plugin_store.call(this, ppStore)
    end
    def register_for_notification(this : ITsSbProvider*, notificationType : UInt32, resource_to_monitor : Win32cr::Foundation::BSTR, pPluginNotification : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_for_notification.call(this, notificationType, resource_to_monitor, pPluginNotification)
    end
    def un_register_for_notification(this : ITsSbProvider*, notificationType : UInt32, resource_to_monitor : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.un_register_for_notification.call(this, notificationType, resource_to_monitor)
    end
    def get_instance_of_global_store(this : ITsSbProvider*, ppGlobalStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_instance_of_global_store.call(this, ppGlobalStore)
    end
    def create_environment_property_set_object(this : ITsSbProvider*, ppPropertySet : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_environment_property_set_object.call(this, ppPropertySet)
    end

  end

  @[Extern]
  struct ITsSbResourcePluginStoreVtable
    getter query_interface : Proc(ITsSbResourcePluginStore*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbResourcePluginStore*, UInt32)
    getter release : Proc(ITsSbResourcePluginStore*, UInt32)
    getter query_target : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter query_session_by_session_id : Proc(ITsSbResourcePluginStore*, UInt32, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter add_target_to_store : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::HRESULT)
    getter add_session_to_store : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::HRESULT)
    getter add_environment_to_store : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::HRESULT)
    getter remove_environment_from_store : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter enumerate_farms : Proc(ITsSbResourcePluginStore*, UInt32*, Win32cr::System::Com::SAFEARRAY**, Win32cr::Foundation::HRESULT)
    getter query_environment : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter enumerate_environments : Proc(ITsSbResourcePluginStore*, UInt32*, Void***, Win32cr::Foundation::HRESULT)
    getter save_target : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter save_environment : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter save_session : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::HRESULT)
    getter set_target_property : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter set_environment_property : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter set_target_state : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::TARGET_STATE, Win32cr::System::RemoteDesktop::TARGET_STATE*, Win32cr::Foundation::HRESULT)
    getter set_session_state : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::HRESULT)
    getter enumerate_targets : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::TS_SB_SORT_BY, Win32cr::Foundation::BSTR, UInt32*, Void***, Win32cr::Foundation::HRESULT)
    getter enumerate_sessions : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::TSSESSION_STATE*, UInt32*, Void***, Win32cr::Foundation::HRESULT)
    getter get_farm_property : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter delete_target : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter set_target_property_with_version_check : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter set_environment_property_with_version_check : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter acquire_target_lock : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter release_target_lock : Proc(ITsSbResourcePluginStore*, Void*, Win32cr::Foundation::HRESULT)
    getter test_and_set_server_state : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::TARGET_STATE, Win32cr::System::RemoteDesktop::TARGET_STATE, Win32cr::System::RemoteDesktop::TARGET_STATE*, Win32cr::Foundation::HRESULT)
    getter set_server_waiting_to_start : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_server_state : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::TARGET_STATE*, Win32cr::Foundation::HRESULT)
    getter set_server_drain_mode : Proc(ITsSbResourcePluginStore*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_target, @query_session_by_session_id, @add_target_to_store, @add_session_to_store, @add_environment_to_store, @remove_environment_from_store, @enumerate_farms, @query_environment, @enumerate_environments, @save_target, @save_environment, @save_session, @set_target_property, @set_environment_property, @set_target_state, @set_session_state, @enumerate_targets, @enumerate_sessions, @get_farm_property, @delete_target, @set_target_property_with_version_check, @set_environment_property_with_version_check, @acquire_target_lock, @release_target_lock, @test_and_set_server_state, @set_server_waiting_to_start, @get_server_state, @set_server_drain_mode)
    end
  end

  @[Extern]
  struct ITsSbResourcePluginStore
    GUID = LibC::GUID.new(0x5c38f65f_u32, 0xbcf1_u16, 0x4036_u16, StaticArray[0xa6_u8, 0xbf_u8, 0x9e_u8, 0x3c_u8, 0xcc_u8, 0xae_u8, 0xb_u8, 0x63_u8])
    getter lpVtbl : ITsSbResourcePluginStoreVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbResourcePluginStore*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbResourcePluginStore*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbResourcePluginStore*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_target(this : ITsSbResourcePluginStore*, target_name : Win32cr::Foundation::BSTR, farm_name : Win32cr::Foundation::BSTR, ppTarget : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_target.call(this, target_name, farm_name, ppTarget)
    end
    def query_session_by_session_id(this : ITsSbResourcePluginStore*, dwSessionId : UInt32, target_name : Win32cr::Foundation::BSTR, ppSession : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_session_by_session_id.call(this, dwSessionId, target_name, ppSession)
    end
    def add_target_to_store(this : ITsSbResourcePluginStore*, pTarget : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_target_to_store.call(this, pTarget)
    end
    def add_session_to_store(this : ITsSbResourcePluginStore*, pSession : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_session_to_store.call(this, pSession)
    end
    def add_environment_to_store(this : ITsSbResourcePluginStore*, pEnvironment : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_environment_to_store.call(this, pEnvironment)
    end
    def remove_environment_from_store(this : ITsSbResourcePluginStore*, environment_name : Win32cr::Foundation::BSTR, bIgnoreOwner : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_environment_from_store.call(this, environment_name, bIgnoreOwner)
    end
    def enumerate_farms(this : ITsSbResourcePluginStore*, pdwCount : UInt32*, pVal : Win32cr::System::Com::SAFEARRAY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_farms.call(this, pdwCount, pVal)
    end
    def query_environment(this : ITsSbResourcePluginStore*, environment_name : Win32cr::Foundation::BSTR, ppEnvironment : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_environment.call(this, environment_name, ppEnvironment)
    end
    def enumerate_environments(this : ITsSbResourcePluginStore*, pdwCount : UInt32*, pVal : Void***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_environments.call(this, pdwCount, pVal)
    end
    def save_target(this : ITsSbResourcePluginStore*, pTarget : Void*, bForceWrite : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_target.call(this, pTarget, bForceWrite)
    end
    def save_environment(this : ITsSbResourcePluginStore*, pEnvironment : Void*, bForceWrite : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_environment.call(this, pEnvironment, bForceWrite)
    end
    def save_session(this : ITsSbResourcePluginStore*, pSession : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_session.call(this, pSession)
    end
    def set_target_property(this : ITsSbResourcePluginStore*, target_name : Win32cr::Foundation::BSTR, property_name : Win32cr::Foundation::BSTR, pProperty : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_target_property.call(this, target_name, property_name, pProperty)
    end
    def set_environment_property(this : ITsSbResourcePluginStore*, environment_name : Win32cr::Foundation::BSTR, property_name : Win32cr::Foundation::BSTR, pProperty : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_environment_property.call(this, environment_name, property_name, pProperty)
    end
    def set_target_state(this : ITsSbResourcePluginStore*, targetName : Win32cr::Foundation::BSTR, newState : Win32cr::System::RemoteDesktop::TARGET_STATE, pOldState : Win32cr::System::RemoteDesktop::TARGET_STATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_target_state.call(this, targetName, newState, pOldState)
    end
    def set_session_state(this : ITsSbResourcePluginStore*, sbSession : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_session_state.call(this, sbSession)
    end
    def enumerate_targets(this : ITsSbResourcePluginStore*, farm_name : Win32cr::Foundation::BSTR, env_name : Win32cr::Foundation::BSTR, sortByFieldId : Win32cr::System::RemoteDesktop::TS_SB_SORT_BY, sortyByPropName : Win32cr::Foundation::BSTR, pdwCount : UInt32*, pVal : Void***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_targets.call(this, farm_name, env_name, sortByFieldId, sortyByPropName, pdwCount, pVal)
    end
    def enumerate_sessions(this : ITsSbResourcePluginStore*, targetName : Win32cr::Foundation::BSTR, userName : Win32cr::Foundation::BSTR, userDomain : Win32cr::Foundation::BSTR, poolName : Win32cr::Foundation::BSTR, initialProgram : Win32cr::Foundation::BSTR, pSessionState : Win32cr::System::RemoteDesktop::TSSESSION_STATE*, pdwCount : UInt32*, ppVal : Void***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_sessions.call(this, targetName, userName, userDomain, poolName, initialProgram, pSessionState, pdwCount, ppVal)
    end
    def get_farm_property(this : ITsSbResourcePluginStore*, farmName : Win32cr::Foundation::BSTR, propertyName : Win32cr::Foundation::BSTR, pVarValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_farm_property.call(this, farmName, propertyName, pVarValue)
    end
    def delete_target(this : ITsSbResourcePluginStore*, targetName : Win32cr::Foundation::BSTR, hostName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_target.call(this, targetName, hostName)
    end
    def set_target_property_with_version_check(this : ITsSbResourcePluginStore*, pTarget : Void*, property_name : Win32cr::Foundation::BSTR, pProperty : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_target_property_with_version_check.call(this, pTarget, property_name, pProperty)
    end
    def set_environment_property_with_version_check(this : ITsSbResourcePluginStore*, pEnvironment : Void*, property_name : Win32cr::Foundation::BSTR, pProperty : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_environment_property_with_version_check.call(this, pEnvironment, property_name, pProperty)
    end
    def acquire_target_lock(this : ITsSbResourcePluginStore*, targetName : Win32cr::Foundation::BSTR, dwTimeout : UInt32, ppContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.acquire_target_lock.call(this, targetName, dwTimeout, ppContext)
    end
    def release_target_lock(this : ITsSbResourcePluginStore*, pContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_target_lock.call(this, pContext)
    end
    def test_and_set_server_state(this : ITsSbResourcePluginStore*, pool_name : Win32cr::Foundation::BSTR, server_fqdn : Win32cr::Foundation::BSTR, new_state : Win32cr::System::RemoteDesktop::TARGET_STATE, test_state : Win32cr::System::RemoteDesktop::TARGET_STATE, pInitState : Win32cr::System::RemoteDesktop::TARGET_STATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.test_and_set_server_state.call(this, pool_name, server_fqdn, new_state, test_state, pInitState)
    end
    def set_server_waiting_to_start(this : ITsSbResourcePluginStore*, pool_name : Win32cr::Foundation::BSTR, serverName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_server_waiting_to_start.call(this, pool_name, serverName)
    end
    def get_server_state(this : ITsSbResourcePluginStore*, pool_name : Win32cr::Foundation::BSTR, server_fqdn : Win32cr::Foundation::BSTR, pState : Win32cr::System::RemoteDesktop::TARGET_STATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_server_state.call(this, pool_name, server_fqdn, pState)
    end
    def set_server_drain_mode(this : ITsSbResourcePluginStore*, server_fqdn : Win32cr::Foundation::BSTR, drain_mode : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_server_drain_mode.call(this, server_fqdn, drain_mode)
    end

  end

  @[Extern]
  struct ITsSbFilterPluginStoreVtable
    getter query_interface : Proc(ITsSbFilterPluginStore*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbFilterPluginStore*, UInt32)
    getter release : Proc(ITsSbFilterPluginStore*, UInt32)
    getter save_properties : Proc(ITsSbFilterPluginStore*, Void*, Win32cr::Foundation::HRESULT)
    getter enumerate_properties : Proc(ITsSbFilterPluginStore*, Void**, Win32cr::Foundation::HRESULT)
    getter delete_properties : Proc(ITsSbFilterPluginStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @save_properties, @enumerate_properties, @delete_properties)
    end
  end

  @[Extern]
  struct ITsSbFilterPluginStore
    GUID = LibC::GUID.new(0x85b44b0f_u32, 0xed78_u16, 0x413f_u16, StaticArray[0x97_u8, 0x2_u8, 0xfa_u8, 0x6d_u8, 0x3b_u8, 0x5e_u8, 0xe7_u8, 0x55_u8])
    getter lpVtbl : ITsSbFilterPluginStoreVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbFilterPluginStore*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbFilterPluginStore*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbFilterPluginStore*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def save_properties(this : ITsSbFilterPluginStore*, pPropertySet : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_properties.call(this, pPropertySet)
    end
    def enumerate_properties(this : ITsSbFilterPluginStore*, ppPropertySet : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_properties.call(this, ppPropertySet)
    end
    def delete_properties(this : ITsSbFilterPluginStore*, propertyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_properties.call(this, propertyName)
    end

  end

  @[Extern]
  struct ITsSbGlobalStoreVtable
    getter query_interface : Proc(ITsSbGlobalStore*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbGlobalStore*, UInt32)
    getter release : Proc(ITsSbGlobalStore*, UInt32)
    getter query_target : Proc(ITsSbGlobalStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter query_session_by_session_id : Proc(ITsSbGlobalStore*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter enumerate_farms : Proc(ITsSbGlobalStore*, Win32cr::Foundation::BSTR, UInt32*, Win32cr::System::Com::SAFEARRAY**, Win32cr::Foundation::HRESULT)
    getter enumerate_targets : Proc(ITsSbGlobalStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, UInt32*, Void***, Win32cr::Foundation::HRESULT)
    getter enumerate_environments_by_provider : Proc(ITsSbGlobalStore*, Win32cr::Foundation::BSTR, UInt32*, Void***, Win32cr::Foundation::HRESULT)
    getter enumerate_sessions : Proc(ITsSbGlobalStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::TSSESSION_STATE*, UInt32*, Void***, Win32cr::Foundation::HRESULT)
    getter get_farm_property : Proc(ITsSbGlobalStore*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_target, @query_session_by_session_id, @enumerate_farms, @enumerate_targets, @enumerate_environments_by_provider, @enumerate_sessions, @get_farm_property)
    end
  end

  @[Extern]
  struct ITsSbGlobalStore
    GUID = LibC::GUID.new(0x9ab60f7b_u32, 0xbd72_u16, 0x4d9f_u16, StaticArray[0x8a_u8, 0x3a_u8, 0xa0_u8, 0xea_u8, 0x55_u8, 0x74_u8, 0xe6_u8, 0x35_u8])
    getter lpVtbl : ITsSbGlobalStoreVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbGlobalStore*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbGlobalStore*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbGlobalStore*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_target(this : ITsSbGlobalStore*, provider_name : Win32cr::Foundation::BSTR, target_name : Win32cr::Foundation::BSTR, farm_name : Win32cr::Foundation::BSTR, ppTarget : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_target.call(this, provider_name, target_name, farm_name, ppTarget)
    end
    def query_session_by_session_id(this : ITsSbGlobalStore*, provider_name : Win32cr::Foundation::BSTR, dwSessionId : UInt32, target_name : Win32cr::Foundation::BSTR, ppSession : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_session_by_session_id.call(this, provider_name, dwSessionId, target_name, ppSession)
    end
    def enumerate_farms(this : ITsSbGlobalStore*, provider_name : Win32cr::Foundation::BSTR, pdwCount : UInt32*, pVal : Win32cr::System::Com::SAFEARRAY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_farms.call(this, provider_name, pdwCount, pVal)
    end
    def enumerate_targets(this : ITsSbGlobalStore*, provider_name : Win32cr::Foundation::BSTR, farm_name : Win32cr::Foundation::BSTR, env_name : Win32cr::Foundation::BSTR, pdwCount : UInt32*, pVal : Void***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_targets.call(this, provider_name, farm_name, env_name, pdwCount, pVal)
    end
    def enumerate_environments_by_provider(this : ITsSbGlobalStore*, provider_name : Win32cr::Foundation::BSTR, pdwCount : UInt32*, ppVal : Void***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_environments_by_provider.call(this, provider_name, pdwCount, ppVal)
    end
    def enumerate_sessions(this : ITsSbGlobalStore*, provider_name : Win32cr::Foundation::BSTR, targetName : Win32cr::Foundation::BSTR, userName : Win32cr::Foundation::BSTR, userDomain : Win32cr::Foundation::BSTR, poolName : Win32cr::Foundation::BSTR, initialProgram : Win32cr::Foundation::BSTR, pSessionState : Win32cr::System::RemoteDesktop::TSSESSION_STATE*, pdwCount : UInt32*, ppVal : Void***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_sessions.call(this, provider_name, targetName, userName, userDomain, poolName, initialProgram, pSessionState, pdwCount, ppVal)
    end
    def get_farm_property(this : ITsSbGlobalStore*, farmName : Win32cr::Foundation::BSTR, propertyName : Win32cr::Foundation::BSTR, pVarValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_farm_property.call(this, farmName, propertyName, pVarValue)
    end

  end

  @[Extern]
  struct ITsSbProvisioningPluginNotifySinkVtable
    getter query_interface : Proc(ITsSbProvisioningPluginNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbProvisioningPluginNotifySink*, UInt32)
    getter release : Proc(ITsSbProvisioningPluginNotifySink*, UInt32)
    getter on_job_created : Proc(ITsSbProvisioningPluginNotifySink*, Win32cr::System::RemoteDesktop::VM_NOTIFY_INFO*, Win32cr::Foundation::HRESULT)
    getter on_virtual_machine_status_changed : Proc(ITsSbProvisioningPluginNotifySink*, Win32cr::System::RemoteDesktop::VM_NOTIFY_ENTRY*, Win32cr::System::RemoteDesktop::VM_NOTIFY_STATUS, Win32cr::Foundation::HRESULT, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter on_job_completed : Proc(ITsSbProvisioningPluginNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter on_job_cancelled : Proc(ITsSbProvisioningPluginNotifySink*, Win32cr::Foundation::HRESULT)
    getter lock_virtual_machine : Proc(ITsSbProvisioningPluginNotifySink*, Win32cr::System::RemoteDesktop::VM_NOTIFY_ENTRY*, Win32cr::Foundation::HRESULT)
    getter on_virtual_machine_host_status_changed : Proc(ITsSbProvisioningPluginNotifySink*, Win32cr::Foundation::BSTR, Win32cr::System::RemoteDesktop::VM_HOST_NOTIFY_STATUS, Win32cr::Foundation::HRESULT, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_job_created, @on_virtual_machine_status_changed, @on_job_completed, @on_job_cancelled, @lock_virtual_machine, @on_virtual_machine_host_status_changed)
    end
  end

  @[Extern]
  struct ITsSbProvisioningPluginNotifySink
    GUID = LibC::GUID.new(0xaca87a8e_u32, 0x818b_u16, 0x4581_u16, StaticArray[0xa0_u8, 0x32_u8, 0x49_u8, 0xc3_u8, 0xdf_u8, 0xb9_u8, 0xc7_u8, 0x1_u8])
    getter lpVtbl : ITsSbProvisioningPluginNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbProvisioningPluginNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbProvisioningPluginNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbProvisioningPluginNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_job_created(this : ITsSbProvisioningPluginNotifySink*, pVmNotifyInfo : Win32cr::System::RemoteDesktop::VM_NOTIFY_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_job_created.call(this, pVmNotifyInfo)
    end
    def on_virtual_machine_status_changed(this : ITsSbProvisioningPluginNotifySink*, pVmNotifyEntry : Win32cr::System::RemoteDesktop::VM_NOTIFY_ENTRY*, vm_notify_status : Win32cr::System::RemoteDesktop::VM_NOTIFY_STATUS, error_code : Win32cr::Foundation::HRESULT, error_descr : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_virtual_machine_status_changed.call(this, pVmNotifyEntry, vm_notify_status, error_code, error_descr)
    end
    def on_job_completed(this : ITsSbProvisioningPluginNotifySink*, result_code : Win32cr::Foundation::HRESULT, result_description : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_job_completed.call(this, result_code, result_description)
    end
    def on_job_cancelled(this : ITsSbProvisioningPluginNotifySink*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_job_cancelled.call(this)
    end
    def lock_virtual_machine(this : ITsSbProvisioningPluginNotifySink*, pVmNotifyEntry : Win32cr::System::RemoteDesktop::VM_NOTIFY_ENTRY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_virtual_machine.call(this, pVmNotifyEntry)
    end
    def on_virtual_machine_host_status_changed(this : ITsSbProvisioningPluginNotifySink*, vm_host : Win32cr::Foundation::BSTR, vm_host_notify_status : Win32cr::System::RemoteDesktop::VM_HOST_NOTIFY_STATUS, error_code : Win32cr::Foundation::HRESULT, error_descr : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_virtual_machine_host_status_changed.call(this, vm_host, vm_host_notify_status, error_code, error_descr)
    end

  end

  @[Extern]
  struct ITsSbProvisioningVtable
    getter query_interface : Proc(ITsSbProvisioning*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbProvisioning*, UInt32)
    getter release : Proc(ITsSbProvisioning*, UInt32)
    getter initialize__ : Proc(ITsSbProvisioning*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter terminate : Proc(ITsSbProvisioning*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter create_virtual_machines : Proc(ITsSbProvisioning*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    getter patch_virtual_machines : Proc(ITsSbProvisioning*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void*, Win32cr::System::RemoteDesktop::VM_PATCH_INFO*, Win32cr::Foundation::HRESULT)
    getter delete_virtual_machines : Proc(ITsSbProvisioning*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    getter cancel_job : Proc(ITsSbProvisioning*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @terminate, @create_virtual_machines, @patch_virtual_machines, @delete_virtual_machines, @cancel_job)
    end
  end

  @[Extern]
  struct ITsSbProvisioning
    GUID = LibC::GUID.new(0x2f6f0dbb_u32, 0x9e4f_u16, 0x462b_u16, StaticArray[0x9c_u8, 0x3f_u8, 0xfc_u8, 0xcc_u8, 0x3d_u8, 0xcb_u8, 0x62_u8, 0x32_u8])
    getter lpVtbl : ITsSbProvisioningVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbProvisioning*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbProvisioning*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbProvisioning*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : ITsSbProvisioning*, pProvider : Void*, pNotifySink : Void*, pPropertySet : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pProvider, pNotifySink, pPropertySet)
    end
    def terminate(this : ITsSbProvisioning*, hr : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate.call(this, hr)
    end
    def create_virtual_machines(this : ITsSbProvisioning*, job_xml_string : Win32cr::Foundation::BSTR, job_guid : Win32cr::Foundation::BSTR, pSink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_machines.call(this, job_xml_string, job_guid, pSink)
    end
    def patch_virtual_machines(this : ITsSbProvisioning*, job_xml_string : Win32cr::Foundation::BSTR, job_guid : Win32cr::Foundation::BSTR, pSink : Void*, pVMPatchInfo : Win32cr::System::RemoteDesktop::VM_PATCH_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.patch_virtual_machines.call(this, job_xml_string, job_guid, pSink, pVMPatchInfo)
    end
    def delete_virtual_machines(this : ITsSbProvisioning*, job_xml_string : Win32cr::Foundation::BSTR, job_guid : Win32cr::Foundation::BSTR, pSink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_virtual_machines.call(this, job_xml_string, job_guid, pSink)
    end
    def cancel_job(this : ITsSbProvisioning*, job_guid : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cancel_job.call(this, job_guid)
    end

  end

  @[Extern]
  struct ITsSbGenericNotifySinkVtable
    getter query_interface : Proc(ITsSbGenericNotifySink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITsSbGenericNotifySink*, UInt32)
    getter release : Proc(ITsSbGenericNotifySink*, UInt32)
    getter on_completed : Proc(ITsSbGenericNotifySink*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter get_wait_timeout : Proc(ITsSbGenericNotifySink*, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_completed, @get_wait_timeout)
    end
  end

  @[Extern]
  struct ITsSbGenericNotifySink
    GUID = LibC::GUID.new(0x4c4c8c4f_u32, 0x300b_u16, 0x46ad_u16, StaticArray[0x91_u8, 0x64_u8, 0x84_u8, 0x68_u8, 0xa7_u8, 0xe7_u8, 0x56_u8, 0x8c_u8])
    getter lpVtbl : ITsSbGenericNotifySinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITsSbGenericNotifySink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITsSbGenericNotifySink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITsSbGenericNotifySink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_completed(this : ITsSbGenericNotifySink*, status : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_completed.call(this, status)
    end
    def get_wait_timeout(this : ITsSbGenericNotifySink*, pftTimeout : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_wait_timeout.call(this, pftTimeout)
    end

  end

  @[Extern]
  struct ItsPubPluginVtable
    getter query_interface : Proc(ItsPubPlugin*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ItsPubPlugin*, UInt32)
    getter release : Proc(ItsPubPlugin*, UInt32)
    getter get_resource_list : Proc(ItsPubPlugin*, Win32cr::Foundation::PWSTR, Int32*, Win32cr::System::RemoteDesktop::Pluginresource**, Win32cr::Foundation::HRESULT)
    getter get_resource : Proc(ItsPubPlugin*, Win32cr::Foundation::PWSTR, Int32, Win32cr::System::RemoteDesktop::Pluginresource*, Win32cr::Foundation::HRESULT)
    getter get_cache_last_update_time : Proc(ItsPubPlugin*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_pluginName : Proc(ItsPubPlugin*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_pluginVersion : Proc(ItsPubPlugin*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter resolve_resource : Proc(ItsPubPlugin*, UInt32*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_resource_list, @get_resource, @get_cache_last_update_time, @get_pluginName, @get_pluginVersion, @resolve_resource)
    end
  end

  @[Extern]
  struct ItsPubPlugin
    GUID = LibC::GUID.new(0x70c04b05_u32, 0xf347_u16, 0x412b_u16, StaticArray[0x82_u8, 0x2f_u8, 0x36_u8, 0xc9_u8, 0x9c_u8, 0x54_u8, 0xca_u8, 0x45_u8])
    getter lpVtbl : ItsPubPluginVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ItsPubPlugin*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ItsPubPlugin*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ItsPubPlugin*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_resource_list(this : ItsPubPlugin*, userID : Win32cr::Foundation::PWSTR, pceAppListSize : Int32*, resourceList : Win32cr::System::RemoteDesktop::Pluginresource**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_list.call(this, userID, pceAppListSize, resourceList)
    end
    def get_resource(this : ItsPubPlugin*, alias__ : Win32cr::Foundation::PWSTR, flags : Int32, resource : Win32cr::System::RemoteDesktop::Pluginresource*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource.call(this, alias__, flags, resource)
    end
    def get_cache_last_update_time(this : ItsPubPlugin*, lastUpdateTime : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_cache_last_update_time.call(this, lastUpdateTime)
    end
    def get_pluginName(this : ItsPubPlugin*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pluginName.call(this, pVal)
    end
    def get_pluginVersion(this : ItsPubPlugin*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pluginVersion.call(this, pVal)
    end
    def resolve_resource(this : ItsPubPlugin*, resourceType : UInt32*, resourceLocation : Win32cr::Foundation::PWSTR, endPointName : Win32cr::Foundation::PWSTR, userID : Win32cr::Foundation::PWSTR, alias__ : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resolve_resource.call(this, resourceType, resourceLocation, endPointName, userID, alias__)
    end

  end

  @[Extern]
  struct ItsPubPlugin2Vtable
    getter query_interface : Proc(ItsPubPlugin2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ItsPubPlugin2*, UInt32)
    getter release : Proc(ItsPubPlugin2*, UInt32)
    getter get_resource_list : Proc(ItsPubPlugin2*, Win32cr::Foundation::PWSTR, Int32*, Win32cr::System::RemoteDesktop::Pluginresource**, Win32cr::Foundation::HRESULT)
    getter get_resource : Proc(ItsPubPlugin2*, Win32cr::Foundation::PWSTR, Int32, Win32cr::System::RemoteDesktop::Pluginresource*, Win32cr::Foundation::HRESULT)
    getter get_cache_last_update_time : Proc(ItsPubPlugin2*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_pluginName : Proc(ItsPubPlugin2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_pluginVersion : Proc(ItsPubPlugin2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter resolve_resource : Proc(ItsPubPlugin2*, UInt32*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_resource2_list : Proc(ItsPubPlugin2*, Win32cr::Foundation::PWSTR, Int32*, Win32cr::System::RemoteDesktop::Pluginresource2**, Win32cr::Foundation::HRESULT)
    getter get_resource2 : Proc(ItsPubPlugin2*, Win32cr::Foundation::PWSTR, Int32, Win32cr::System::RemoteDesktop::Pluginresource2*, Win32cr::Foundation::HRESULT)
    getter resolve_personal_desktop : Proc(ItsPubPlugin2*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::TSPUB_PLUGIN_PD_RESOLUTION_TYPE, Win32cr::System::RemoteDesktop::TSPUB_PLUGIN_PD_ASSIGNMENT_TYPE*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter delete_personal_desktop_assignment : Proc(ItsPubPlugin2*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_resource_list, @get_resource, @get_cache_last_update_time, @get_pluginName, @get_pluginVersion, @resolve_resource, @get_resource2_list, @get_resource2, @resolve_personal_desktop, @delete_personal_desktop_assignment)
    end
  end

  @[Extern]
  struct ItsPubPlugin2
    GUID = LibC::GUID.new(0xfa4ce418_u32, 0xaad7_u16, 0x4ec6_u16, StaticArray[0xba_u8, 0xd1_u8, 0xa_u8, 0x32_u8, 0x1b_u8, 0xa4_u8, 0x65_u8, 0xd5_u8])
    getter lpVtbl : ItsPubPlugin2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ItsPubPlugin2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ItsPubPlugin2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ItsPubPlugin2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_resource_list(this : ItsPubPlugin2*, userID : Win32cr::Foundation::PWSTR, pceAppListSize : Int32*, resourceList : Win32cr::System::RemoteDesktop::Pluginresource**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_list.call(this, userID, pceAppListSize, resourceList)
    end
    def get_resource(this : ItsPubPlugin2*, alias__ : Win32cr::Foundation::PWSTR, flags : Int32, resource : Win32cr::System::RemoteDesktop::Pluginresource*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource.call(this, alias__, flags, resource)
    end
    def get_cache_last_update_time(this : ItsPubPlugin2*, lastUpdateTime : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_cache_last_update_time.call(this, lastUpdateTime)
    end
    def get_pluginName(this : ItsPubPlugin2*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pluginName.call(this, pVal)
    end
    def get_pluginVersion(this : ItsPubPlugin2*, pVal : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pluginVersion.call(this, pVal)
    end
    def resolve_resource(this : ItsPubPlugin2*, resourceType : UInt32*, resourceLocation : Win32cr::Foundation::PWSTR, endPointName : Win32cr::Foundation::PWSTR, userID : Win32cr::Foundation::PWSTR, alias__ : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resolve_resource.call(this, resourceType, resourceLocation, endPointName, userID, alias__)
    end
    def get_resource2_list(this : ItsPubPlugin2*, userID : Win32cr::Foundation::PWSTR, pceAppListSize : Int32*, resourceList : Win32cr::System::RemoteDesktop::Pluginresource2**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource2_list.call(this, userID, pceAppListSize, resourceList)
    end
    def get_resource2(this : ItsPubPlugin2*, alias__ : Win32cr::Foundation::PWSTR, flags : Int32, resource : Win32cr::System::RemoteDesktop::Pluginresource2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource2.call(this, alias__, flags, resource)
    end
    def resolve_personal_desktop(this : ItsPubPlugin2*, userId : Win32cr::Foundation::PWSTR, poolId : Win32cr::Foundation::PWSTR, ePdResolutionType : Win32cr::System::RemoteDesktop::TSPUB_PLUGIN_PD_RESOLUTION_TYPE, pPdAssignmentType : Win32cr::System::RemoteDesktop::TSPUB_PLUGIN_PD_ASSIGNMENT_TYPE*, endPointName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resolve_personal_desktop.call(this, userId, poolId, ePdResolutionType, pPdAssignmentType, endPointName)
    end
    def delete_personal_desktop_assignment(this : ItsPubPlugin2*, userId : Win32cr::Foundation::PWSTR, poolId : Win32cr::Foundation::PWSTR, endpointName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_personal_desktop_assignment.call(this, userId, poolId, endpointName)
    end

  end

  @[Extern]
  struct IWorkspaceResTypeRegistryVtable
    getter query_interface : Proc(IWorkspaceResTypeRegistry*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWorkspaceResTypeRegistry*, UInt32)
    getter release : Proc(IWorkspaceResTypeRegistry*, UInt32)
    getter get_type_info_count : Proc(IWorkspaceResTypeRegistry*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IWorkspaceResTypeRegistry*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IWorkspaceResTypeRegistry*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IWorkspaceResTypeRegistry*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter add_resource_type : Proc(IWorkspaceResTypeRegistry*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter delete_resource_type : Proc(IWorkspaceResTypeRegistry*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_registered_file_extensions : Proc(IWorkspaceResTypeRegistry*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::System::Com::SAFEARRAY**, Win32cr::Foundation::HRESULT)
    getter get_resource_type_info : Proc(IWorkspaceResTypeRegistry*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter modify_resource_type : Proc(IWorkspaceResTypeRegistry*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @add_resource_type, @delete_resource_type, @get_registered_file_extensions, @get_resource_type_info, @modify_resource_type)
    end
  end

  @[Extern]
  struct IWorkspaceResTypeRegistry
    GUID = LibC::GUID.new(0x1d428c79_u32, 0x6e2e_u16, 0x4351_u16, StaticArray[0xa3_u8, 0x61_u8, 0xc0_u8, 0x40_u8, 0x1a_u8, 0x3_u8, 0xa0_u8, 0xba_u8])
    getter lpVtbl : IWorkspaceResTypeRegistryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWorkspaceResTypeRegistry*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWorkspaceResTypeRegistry*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWorkspaceResTypeRegistry*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IWorkspaceResTypeRegistry*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IWorkspaceResTypeRegistry*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IWorkspaceResTypeRegistry*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IWorkspaceResTypeRegistry*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def add_resource_type(this : IWorkspaceResTypeRegistry*, fMachineWide : Win32cr::Foundation::VARIANT_BOOL, bstrFileExtension : Win32cr::Foundation::BSTR, bstrLauncher : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_resource_type.call(this, fMachineWide, bstrFileExtension, bstrLauncher)
    end
    def delete_resource_type(this : IWorkspaceResTypeRegistry*, fMachineWide : Win32cr::Foundation::VARIANT_BOOL, bstrFileExtension : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_resource_type.call(this, fMachineWide, bstrFileExtension)
    end
    def get_registered_file_extensions(this : IWorkspaceResTypeRegistry*, fMachineWide : Win32cr::Foundation::VARIANT_BOOL, psaFileExtensions : Win32cr::System::Com::SAFEARRAY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_registered_file_extensions.call(this, fMachineWide, psaFileExtensions)
    end
    def get_resource_type_info(this : IWorkspaceResTypeRegistry*, fMachineWide : Win32cr::Foundation::VARIANT_BOOL, bstrFileExtension : Win32cr::Foundation::BSTR, pbstrLauncher : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_type_info.call(this, fMachineWide, bstrFileExtension, pbstrLauncher)
    end
    def modify_resource_type(this : IWorkspaceResTypeRegistry*, fMachineWide : Win32cr::Foundation::VARIANT_BOOL, bstrFileExtension : Win32cr::Foundation::BSTR, bstrLauncher : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.modify_resource_type.call(this, fMachineWide, bstrFileExtension, bstrLauncher)
    end

  end

  @[Extern]
  struct IWTSPluginVtable
    getter query_interface : Proc(IWTSPlugin*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSPlugin*, UInt32)
    getter release : Proc(IWTSPlugin*, UInt32)
    getter initialize__ : Proc(IWTSPlugin*, Void*, Win32cr::Foundation::HRESULT)
    getter connected : Proc(IWTSPlugin*, Win32cr::Foundation::HRESULT)
    getter disconnected : Proc(IWTSPlugin*, UInt32, Win32cr::Foundation::HRESULT)
    getter terminated : Proc(IWTSPlugin*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @connected, @disconnected, @terminated)
    end
  end

  @[Extern]
  struct IWTSPlugin
    GUID = LibC::GUID.new(0xa1230201_u32, 0x1439_u16, 0x4e62_u16, StaticArray[0xa4_u8, 0x14_u8, 0x19_u8, 0xd_u8, 0xa_u8, 0xc3_u8, 0xd4_u8, 0xe_u8])
    getter lpVtbl : IWTSPluginVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSPlugin*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSPlugin*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSPlugin*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IWTSPlugin*, pChannelMgr : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pChannelMgr)
    end
    def connected(this : IWTSPlugin*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connected.call(this)
    end
    def disconnected(this : IWTSPlugin*, dwDisconnectCode : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnected.call(this, dwDisconnectCode)
    end
    def terminated(this : IWTSPlugin*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminated.call(this)
    end

  end

  @[Extern]
  struct IWTSListenerVtable
    getter query_interface : Proc(IWTSListener*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSListener*, UInt32)
    getter release : Proc(IWTSListener*, UInt32)
    getter get_configuration : Proc(IWTSListener*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_configuration)
    end
  end

  @[Extern]
  struct IWTSListener
    GUID = LibC::GUID.new(0xa1230206_u32, 0x9a39_u16, 0x4d58_u16, StaticArray[0x86_u8, 0x74_u8, 0xcd_u8, 0xb4_u8, 0xdf_u8, 0xf4_u8, 0xe7_u8, 0x3b_u8])
    getter lpVtbl : IWTSListenerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSListener*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSListener*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSListener*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_configuration(this : IWTSListener*, ppPropertyBag : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_configuration.call(this, ppPropertyBag)
    end

  end

  @[Extern]
  struct IWTSListenerCallbackVtable
    getter query_interface : Proc(IWTSListenerCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSListenerCallback*, UInt32)
    getter release : Proc(IWTSListenerCallback*, UInt32)
    getter on_new_channel_connection : Proc(IWTSListenerCallback*, Void*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BOOL*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_new_channel_connection)
    end
  end

  @[Extern]
  struct IWTSListenerCallback
    GUID = LibC::GUID.new(0xa1230203_u32, 0xd6a7_u16, 0x11d8_u16, StaticArray[0xb9_u8, 0xfd_u8, 0x0_u8, 0xb_u8, 0xdb_u8, 0xd1_u8, 0xf1_u8, 0x98_u8])
    getter lpVtbl : IWTSListenerCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSListenerCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSListenerCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSListenerCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_new_channel_connection(this : IWTSListenerCallback*, pChannel : Void*, data : Win32cr::Foundation::BSTR, pbAccept : Win32cr::Foundation::BOOL*, ppCallback : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_new_channel_connection.call(this, pChannel, data, pbAccept, ppCallback)
    end

  end

  @[Extern]
  struct IWTSVirtualChannelCallbackVtable
    getter query_interface : Proc(IWTSVirtualChannelCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSVirtualChannelCallback*, UInt32)
    getter release : Proc(IWTSVirtualChannelCallback*, UInt32)
    getter on_data_received : Proc(IWTSVirtualChannelCallback*, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter on_close : Proc(IWTSVirtualChannelCallback*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_data_received, @on_close)
    end
  end

  @[Extern]
  struct IWTSVirtualChannelCallback
    GUID = LibC::GUID.new(0xa1230204_u32, 0xd6a7_u16, 0x11d8_u16, StaticArray[0xb9_u8, 0xfd_u8, 0x0_u8, 0xb_u8, 0xdb_u8, 0xd1_u8, 0xf1_u8, 0x98_u8])
    getter lpVtbl : IWTSVirtualChannelCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSVirtualChannelCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSVirtualChannelCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSVirtualChannelCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_data_received(this : IWTSVirtualChannelCallback*, cbSize : UInt32, pBuffer : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_data_received.call(this, cbSize, pBuffer)
    end
    def on_close(this : IWTSVirtualChannelCallback*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_close.call(this)
    end

  end

  @[Extern]
  struct IWTSVirtualChannelManagerVtable
    getter query_interface : Proc(IWTSVirtualChannelManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSVirtualChannelManager*, UInt32)
    getter release : Proc(IWTSVirtualChannelManager*, UInt32)
    getter create_listener : Proc(IWTSVirtualChannelManager*, Win32cr::Foundation::PSTR, UInt32, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_listener)
    end
  end

  @[Extern]
  struct IWTSVirtualChannelManager
    GUID = LibC::GUID.new(0xa1230205_u32, 0xd6a7_u16, 0x11d8_u16, StaticArray[0xb9_u8, 0xfd_u8, 0x0_u8, 0xb_u8, 0xdb_u8, 0xd1_u8, 0xf1_u8, 0x98_u8])
    getter lpVtbl : IWTSVirtualChannelManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSVirtualChannelManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSVirtualChannelManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSVirtualChannelManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_listener(this : IWTSVirtualChannelManager*, pszChannelName : Win32cr::Foundation::PSTR, uFlags : UInt32, pListenerCallback : Void*, ppListener : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_listener.call(this, pszChannelName, uFlags, pListenerCallback, ppListener)
    end

  end

  @[Extern]
  struct IWTSVirtualChannelVtable
    getter query_interface : Proc(IWTSVirtualChannel*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSVirtualChannel*, UInt32)
    getter release : Proc(IWTSVirtualChannel*, UInt32)
    getter write : Proc(IWTSVirtualChannel*, UInt32, UInt8*, Void*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IWTSVirtualChannel*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @write, @close)
    end
  end

  @[Extern]
  struct IWTSVirtualChannel
    GUID = LibC::GUID.new(0xa1230207_u32, 0xd6a7_u16, 0x11d8_u16, StaticArray[0xb9_u8, 0xfd_u8, 0x0_u8, 0xb_u8, 0xdb_u8, 0xd1_u8, 0xf1_u8, 0x98_u8])
    getter lpVtbl : IWTSVirtualChannelVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSVirtualChannel*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSVirtualChannel*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSVirtualChannel*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def write(this : IWTSVirtualChannel*, cbSize : UInt32, pBuffer : UInt8*, pReserved : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, cbSize, pBuffer, pReserved)
    end
    def close(this : IWTSVirtualChannel*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end

  end

  @[Extern]
  struct IWTSPluginServiceProviderVtable
    getter query_interface : Proc(IWTSPluginServiceProvider*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSPluginServiceProvider*, UInt32)
    getter release : Proc(IWTSPluginServiceProvider*, UInt32)
    getter get_service : Proc(IWTSPluginServiceProvider*, LibC::GUID, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_service)
    end
  end

  @[Extern]
  struct IWTSPluginServiceProvider
    GUID = LibC::GUID.new(0xd3e07363_u32, 0x87c_u16, 0x476c_u16, StaticArray[0x86_u8, 0xa7_u8, 0xdb_u8, 0xb1_u8, 0x5f_u8, 0x46_u8, 0xdd_u8, 0xb4_u8])
    getter lpVtbl : IWTSPluginServiceProviderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSPluginServiceProvider*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSPluginServiceProvider*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSPluginServiceProvider*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_service(this : IWTSPluginServiceProvider*, service_id : LibC::GUID, ppunkObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_service.call(this, service_id, ppunkObject)
    end

  end

  @[Extern]
  struct IWTSBitmapRendererVtable
    getter query_interface : Proc(IWTSBitmapRenderer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSBitmapRenderer*, UInt32)
    getter release : Proc(IWTSBitmapRenderer*, UInt32)
    getter render : Proc(IWTSBitmapRenderer*, LibC::GUID, UInt32, UInt32, Int32, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter get_renderer_statistics : Proc(IWTSBitmapRenderer*, Win32cr::System::RemoteDesktop::BITMAP_RENDERER_STATISTICS*, Win32cr::Foundation::HRESULT)
    getter remove_mapping : Proc(IWTSBitmapRenderer*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @render, @get_renderer_statistics, @remove_mapping)
    end
  end

  @[Extern]
  struct IWTSBitmapRenderer
    GUID = LibC::GUID.new(0x5b7acc97_u32, 0xf3c9_u16, 0x46f7_u16, StaticArray[0x8c_u8, 0x5b_u8, 0xfa_u8, 0x68_u8, 0x5d_u8, 0x34_u8, 0x41_u8, 0xb1_u8])
    getter lpVtbl : IWTSBitmapRendererVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSBitmapRenderer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSBitmapRenderer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSBitmapRenderer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def render(this : IWTSBitmapRenderer*, imageFormat : LibC::GUID, dwWidth : UInt32, dwHeight : UInt32, cbStride : Int32, cbImageBuffer : UInt32, pImageBuffer : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.render.call(this, imageFormat, dwWidth, dwHeight, cbStride, cbImageBuffer, pImageBuffer)
    end
    def get_renderer_statistics(this : IWTSBitmapRenderer*, pStatistics : Win32cr::System::RemoteDesktop::BITMAP_RENDERER_STATISTICS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_renderer_statistics.call(this, pStatistics)
    end
    def remove_mapping(this : IWTSBitmapRenderer*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_mapping.call(this)
    end

  end

  @[Extern]
  struct IWTSBitmapRendererCallbackVtable
    getter query_interface : Proc(IWTSBitmapRendererCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSBitmapRendererCallback*, UInt32)
    getter release : Proc(IWTSBitmapRendererCallback*, UInt32)
    getter on_target_size_changed : Proc(IWTSBitmapRendererCallback*, Win32cr::Foundation::RECT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_target_size_changed)
    end
  end

  @[Extern]
  struct IWTSBitmapRendererCallback
    GUID = LibC::GUID.new(0xd782928e_u32, 0xfe4e_u16, 0x4e77_u16, StaticArray[0xae_u8, 0x90_u8, 0x9c_u8, 0xd0_u8, 0xb3_u8, 0xe3_u8, 0xb3_u8, 0x53_u8])
    getter lpVtbl : IWTSBitmapRendererCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSBitmapRendererCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSBitmapRendererCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSBitmapRendererCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_target_size_changed(this : IWTSBitmapRendererCallback*, rcNewSize : Win32cr::Foundation::RECT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_target_size_changed.call(this, rcNewSize)
    end

  end

  @[Extern]
  struct IWTSBitmapRenderServiceVtable
    getter query_interface : Proc(IWTSBitmapRenderService*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSBitmapRenderService*, UInt32)
    getter release : Proc(IWTSBitmapRenderService*, UInt32)
    getter get_mapped_renderer : Proc(IWTSBitmapRenderService*, UInt64, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_mapped_renderer)
    end
  end

  @[Extern]
  struct IWTSBitmapRenderService
    GUID = LibC::GUID.new(0xea326091_u32, 0x5fe_u16, 0x40c1_u16, StaticArray[0xb4_u8, 0x9c_u8, 0x3d_u8, 0x2e_u8, 0xf4_u8, 0x62_u8, 0x6a_u8, 0xe_u8])
    getter lpVtbl : IWTSBitmapRenderServiceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSBitmapRenderService*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSBitmapRenderService*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSBitmapRenderService*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_mapped_renderer(this : IWTSBitmapRenderService*, mappingId : UInt64, pMappedRendererCallback : Void*, ppMappedRenderer : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_mapped_renderer.call(this, mappingId, pMappedRendererCallback, ppMappedRenderer)
    end

  end

  @[Extern]
  struct IWTSWindowChangedCallbackVtable
    getter query_interface : Proc(IWTSWindowChangedCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSWindowChangedCallback*, UInt32)
    getter release : Proc(IWTSWindowChangedCallback*, UInt32)
    getter window_changed : Proc(IWTSWindowChangedCallback*, Win32cr::System::RemoteDesktop::WTSWindowInfo*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @window_changed)
    end
  end

  @[Extern]
  struct IWTSWindowChangedCallback
    GUID = LibC::GUID.new(0xe8a47fd3_u32, 0x1af6_u16, 0x4d7f_u16, StaticArray[0x8e_u8, 0x15_u8, 0x51_u8, 0x5c_u8, 0xca_u8, 0xe1_u8, 0xc0_u8, 0xc_u8])
    getter lpVtbl : IWTSWindowChangedCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSWindowChangedCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSWindowChangedCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSWindowChangedCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def window_changed(this : IWTSWindowChangedCallback*, windowInfo : Win32cr::System::RemoteDesktop::WTSWindowInfo*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.window_changed.call(this, windowInfo)
    end

  end

  @[Extern]
  struct IWTSWindowInfoServiceVtable
    getter query_interface : Proc(IWTSWindowInfoService*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSWindowInfoService*, UInt32)
    getter release : Proc(IWTSWindowInfoService*, UInt32)
    getter get_window_info : Proc(IWTSWindowInfoService*, Win32cr::Foundation::HWND, Win32cr::System::RemoteDesktop::WTSWindowInfo*, Win32cr::Foundation::HRESULT)
    getter get_rdp_client_process_id : Proc(IWTSWindowInfoService*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_rdp_session_type : Proc(IWTSWindowInfoService*, Win32cr::System::RemoteDesktop::RdpSessionType*, Win32cr::Foundation::HRESULT)
    getter subscribe_window_changed : Proc(IWTSWindowInfoService*, Win32cr::Foundation::HWND, Void*, Win32cr::Foundation::HRESULT)
    getter unsubscribe_window_changed : Proc(IWTSWindowInfoService*, Win32cr::Foundation::HWND, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_window_info, @get_rdp_client_process_id, @get_rdp_session_type, @subscribe_window_changed, @unsubscribe_window_changed)
    end
  end

  @[Extern]
  struct IWTSWindowInfoService
    GUID = LibC::GUID.new(0x2a002c7b_u32, 0x120_u16, 0x4d04_u16, StaticArray[0xbf_u8, 0xb1_u8, 0x3c_u8, 0x73_u8, 0x11_u8, 0xc_u8, 0x85_u8, 0x81_u8])
    getter lpVtbl : IWTSWindowInfoServiceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSWindowInfoService*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSWindowInfoService*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSWindowInfoService*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_window_info(this : IWTSWindowInfoService*, remoteHwnd : Win32cr::Foundation::HWND, windowInfo : Win32cr::System::RemoteDesktop::WTSWindowInfo*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_window_info.call(this, remoteHwnd, windowInfo)
    end
    def get_rdp_client_process_id(this : IWTSWindowInfoService*, processId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rdp_client_process_id.call(this, processId)
    end
    def get_rdp_session_type(this : IWTSWindowInfoService*, sessionType : Win32cr::System::RemoteDesktop::RdpSessionType*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rdp_session_type.call(this, sessionType)
    end
    def subscribe_window_changed(this : IWTSWindowInfoService*, remoteHwnd : Win32cr::Foundation::HWND, windowChanged : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.subscribe_window_changed.call(this, remoteHwnd, windowChanged)
    end
    def unsubscribe_window_changed(this : IWTSWindowInfoService*, remoteHwnd : Win32cr::Foundation::HWND, windowChanged : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unsubscribe_window_changed.call(this, remoteHwnd, windowChanged)
    end

  end

  @[Extern]
  struct IWRdsGraphicsChannelEventsVtable
    getter query_interface : Proc(IWRdsGraphicsChannelEvents*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsGraphicsChannelEvents*, UInt32)
    getter release : Proc(IWRdsGraphicsChannelEvents*, UInt32)
    getter on_data_received : Proc(IWRdsGraphicsChannelEvents*, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter on_close : Proc(IWRdsGraphicsChannelEvents*, Win32cr::Foundation::HRESULT)
    getter on_channel_opened : Proc(IWRdsGraphicsChannelEvents*, Win32cr::Foundation::HRESULT, Void*, Win32cr::Foundation::HRESULT)
    getter on_data_sent : Proc(IWRdsGraphicsChannelEvents*, Void*, Win32cr::Foundation::BOOL, UInt8*, UInt32, Win32cr::Foundation::HRESULT)
    getter on_metrics_update : Proc(IWRdsGraphicsChannelEvents*, UInt32, UInt32, UInt64, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_data_received, @on_close, @on_channel_opened, @on_data_sent, @on_metrics_update)
    end
  end

  @[Extern]
  struct IWRdsGraphicsChannelEvents
    GUID = LibC::GUID.new(0x67f2368c_u32, 0xd674_u16, 0x4fae_u16, StaticArray[0x66_u8, 0xa5_u8, 0xd2_u8, 0x6_u8, 0x28_u8, 0xa6_u8, 0x40_u8, 0xd2_u8])
    getter lpVtbl : IWRdsGraphicsChannelEventsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsGraphicsChannelEvents*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsGraphicsChannelEvents*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsGraphicsChannelEvents*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_data_received(this : IWRdsGraphicsChannelEvents*, cbSize : UInt32, pBuffer : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_data_received.call(this, cbSize, pBuffer)
    end
    def on_close(this : IWRdsGraphicsChannelEvents*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_close.call(this)
    end
    def on_channel_opened(this : IWRdsGraphicsChannelEvents*, open_result : Win32cr::Foundation::HRESULT, pOpenContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_channel_opened.call(this, open_result, pOpenContext)
    end
    def on_data_sent(this : IWRdsGraphicsChannelEvents*, pWriteContext : Void*, bCancelled : Win32cr::Foundation::BOOL, pBuffer : UInt8*, cbBuffer : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_data_sent.call(this, pWriteContext, bCancelled, pBuffer, cbBuffer)
    end
    def on_metrics_update(this : IWRdsGraphicsChannelEvents*, bandwidth : UInt32, rtt : UInt32, lastSentByteIndex : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_metrics_update.call(this, bandwidth, rtt, lastSentByteIndex)
    end

  end

  @[Extern]
  struct IWRdsGraphicsChannelVtable
    getter query_interface : Proc(IWRdsGraphicsChannel*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsGraphicsChannel*, UInt32)
    getter release : Proc(IWRdsGraphicsChannel*, UInt32)
    getter write : Proc(IWRdsGraphicsChannel*, UInt32, UInt8*, Void*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IWRdsGraphicsChannel*, Win32cr::Foundation::HRESULT)
    getter open : Proc(IWRdsGraphicsChannel*, Void*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @write, @close, @open)
    end
  end

  @[Extern]
  struct IWRdsGraphicsChannel
    GUID = LibC::GUID.new(0x684b7a0b_u32, 0xedff_u16, 0x43ad_u16, StaticArray[0xd5_u8, 0xa2_u8, 0x4a_u8, 0x8d_u8, 0x53_u8, 0x88_u8, 0xf4_u8, 0x1_u8])
    getter lpVtbl : IWRdsGraphicsChannelVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsGraphicsChannel*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsGraphicsChannel*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsGraphicsChannel*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def write(this : IWRdsGraphicsChannel*, cbSize : UInt32, pBuffer : UInt8*, pContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, cbSize, pBuffer, pContext)
    end
    def close(this : IWRdsGraphicsChannel*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end
    def open(this : IWRdsGraphicsChannel*, pChannelEvents : Void*, pOpenContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open.call(this, pChannelEvents, pOpenContext)
    end

  end

  @[Extern]
  struct IWRdsGraphicsChannelManagerVtable
    getter query_interface : Proc(IWRdsGraphicsChannelManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsGraphicsChannelManager*, UInt32)
    getter release : Proc(IWRdsGraphicsChannelManager*, UInt32)
    getter create_channel : Proc(IWRdsGraphicsChannelManager*, UInt8*, Win32cr::System::RemoteDesktop::WRdsGraphicsChannelType, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_channel)
    end
  end

  @[Extern]
  struct IWRdsGraphicsChannelManager
    GUID = LibC::GUID.new(0xfd57159_u32, 0xe83e_u16, 0x476a_u16, StaticArray[0xa8_u8, 0xb9_u8, 0x4a_u8, 0x79_u8, 0x76_u8, 0xe7_u8, 0x1e_u8, 0x18_u8])
    getter lpVtbl : IWRdsGraphicsChannelManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsGraphicsChannelManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsGraphicsChannelManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsGraphicsChannelManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_channel(this : IWRdsGraphicsChannelManager*, pszChannelName : UInt8*, channelType : Win32cr::System::RemoteDesktop::WRdsGraphicsChannelType, ppVirtualChannel : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_channel.call(this, pszChannelName, channelType, ppVirtualChannel)
    end

  end

  @[Extern]
  struct IWTSProtocolManagerVtable
    getter query_interface : Proc(IWTSProtocolManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolManager*, UInt32)
    getter release : Proc(IWTSProtocolManager*, UInt32)
    getter create_listener : Proc(IWTSProtocolManager*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter notify_service_state_change : Proc(IWTSProtocolManager*, Win32cr::System::RemoteDesktop::WTS_SERVICE_STATE*, Win32cr::Foundation::HRESULT)
    getter notify_session_of_service_start : Proc(IWTSProtocolManager*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter notify_session_of_service_stop : Proc(IWTSProtocolManager*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter notify_session_state_change : Proc(IWTSProtocolManager*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_listener, @notify_service_state_change, @notify_session_of_service_start, @notify_session_of_service_stop, @notify_session_state_change)
    end
  end

  @[Extern]
  struct IWTSProtocolManager
    GUID = LibC::GUID.new(0xf9eaf6cc_u32, 0xed79_u16, 0x4f01_u16, StaticArray[0x82_u8, 0x1d_u8, 0x1f_u8, 0x88_u8, 0x1b_u8, 0x9f_u8, 0x66_u8, 0xcc_u8])
    getter lpVtbl : IWTSProtocolManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_listener(this : IWTSProtocolManager*, wszListenerName : Win32cr::Foundation::PWSTR, pProtocolListener : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_listener.call(this, wszListenerName, pProtocolListener)
    end
    def notify_service_state_change(this : IWTSProtocolManager*, pTSServiceStateChange : Win32cr::System::RemoteDesktop::WTS_SERVICE_STATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_service_state_change.call(this, pTSServiceStateChange)
    end
    def notify_session_of_service_start(this : IWTSProtocolManager*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_of_service_start.call(this, session_id)
    end
    def notify_session_of_service_stop(this : IWTSProtocolManager*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_of_service_stop.call(this, session_id)
    end
    def notify_session_state_change(this : IWTSProtocolManager*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, event_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_state_change.call(this, session_id, event_id)
    end

  end

  @[Extern]
  struct IWTSProtocolListenerVtable
    getter query_interface : Proc(IWTSProtocolListener*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolListener*, UInt32)
    getter release : Proc(IWTSProtocolListener*, UInt32)
    getter start_listen : Proc(IWTSProtocolListener*, Void*, Win32cr::Foundation::HRESULT)
    getter stop_listen : Proc(IWTSProtocolListener*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @start_listen, @stop_listen)
    end
  end

  @[Extern]
  struct IWTSProtocolListener
    GUID = LibC::GUID.new(0x23083765_u32, 0x45f0_u16, 0x4394_u16, StaticArray[0x8f_u8, 0x69_u8, 0x32_u8, 0xb2_u8, 0xbc_u8, 0xe_u8, 0xf4_u8, 0xca_u8])
    getter lpVtbl : IWTSProtocolListenerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolListener*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolListener*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolListener*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def start_listen(this : IWTSProtocolListener*, pCallback : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_listen.call(this, pCallback)
    end
    def stop_listen(this : IWTSProtocolListener*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop_listen.call(this)
    end

  end

  @[Extern]
  struct IWTSProtocolListenerCallbackVtable
    getter query_interface : Proc(IWTSProtocolListenerCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolListenerCallback*, UInt32)
    getter release : Proc(IWTSProtocolListenerCallback*, UInt32)
    getter on_connected : Proc(IWTSProtocolListenerCallback*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_connected)
    end
  end

  @[Extern]
  struct IWTSProtocolListenerCallback
    GUID = LibC::GUID.new(0x23083765_u32, 0x1a2d_u16, 0x4de2_u16, StaticArray[0x97_u8, 0xde_u8, 0x4a_u8, 0x35_u8, 0xf2_u8, 0x60_u8, 0xf0_u8, 0xb3_u8])
    getter lpVtbl : IWTSProtocolListenerCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolListenerCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolListenerCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolListenerCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_connected(this : IWTSProtocolListenerCallback*, pConnection : Void*, pCallback : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_connected.call(this, pConnection, pCallback)
    end

  end

  @[Extern]
  struct IWTSProtocolConnectionVtable
    getter query_interface : Proc(IWTSProtocolConnection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolConnection*, UInt32)
    getter release : Proc(IWTSProtocolConnection*, UInt32)
    getter get_logon_error_redirector : Proc(IWTSProtocolConnection*, Void**, Win32cr::Foundation::HRESULT)
    getter send_policy_data : Proc(IWTSProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_POLICY_DATA*, Win32cr::Foundation::HRESULT)
    getter accept_connection : Proc(IWTSProtocolConnection*, Win32cr::Foundation::HRESULT)
    getter get_client_data : Proc(IWTSProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_CLIENT_DATA*, Win32cr::Foundation::HRESULT)
    getter get_user_credentials : Proc(IWTSProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_USER_CREDENTIAL*, Win32cr::Foundation::HRESULT)
    getter get_license_connection : Proc(IWTSProtocolConnection*, Void**, Win32cr::Foundation::HRESULT)
    getter authenticate_client_to_session : Proc(IWTSProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter notify_session_id : Proc(IWTSProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter get_protocol_handles : Proc(IWTSProtocolConnection*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HRESULT)
    getter connect_notify : Proc(IWTSProtocolConnection*, UInt32, Win32cr::Foundation::HRESULT)
    getter is_user_allowed_to_logon : Proc(IWTSProtocolConnection*, UInt32, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter session_arbitration_enumeration : Proc(IWTSProtocolConnection*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::BOOL, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter logon_notify : Proc(IWTSProtocolConnection*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter get_user_data : Proc(IWTSProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_POLICY_DATA*, Win32cr::System::RemoteDesktop::WTS_USER_DATA*, Win32cr::Foundation::HRESULT)
    getter disconnect_notify : Proc(IWTSProtocolConnection*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IWTSProtocolConnection*, Win32cr::Foundation::HRESULT)
    getter get_protocol_status : Proc(IWTSProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_PROTOCOL_STATUS*, Win32cr::Foundation::HRESULT)
    getter get_last_input_time : Proc(IWTSProtocolConnection*, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_error_info : Proc(IWTSProtocolConnection*, UInt32, Win32cr::Foundation::HRESULT)
    getter send_beep : Proc(IWTSProtocolConnection*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter create_virtual_channel : Proc(IWTSProtocolConnection*, Win32cr::Foundation::PSTR, Win32cr::Foundation::BOOL, UInt32, LibC::UIntPtrT*, Win32cr::Foundation::HRESULT)
    getter query_property : Proc(IWTSProtocolConnection*, LibC::GUID, UInt32, UInt32, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::Foundation::HRESULT)
    getter get_shadow_connection : Proc(IWTSProtocolConnection*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_logon_error_redirector, @send_policy_data, @accept_connection, @get_client_data, @get_user_credentials, @get_license_connection, @authenticate_client_to_session, @notify_session_id, @get_protocol_handles, @connect_notify, @is_user_allowed_to_logon, @session_arbitration_enumeration, @logon_notify, @get_user_data, @disconnect_notify, @close, @get_protocol_status, @get_last_input_time, @set_error_info, @send_beep, @create_virtual_channel, @query_property, @get_shadow_connection)
    end
  end

  @[Extern]
  struct IWTSProtocolConnection
    GUID = LibC::GUID.new(0x23083765_u32, 0x9095_u16, 0x4648_u16, StaticArray[0x98_u8, 0xbf_u8, 0xef_u8, 0x81_u8, 0xc9_u8, 0x14_u8, 0x3_u8, 0x2d_u8])
    getter lpVtbl : IWTSProtocolConnectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolConnection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolConnection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolConnection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_logon_error_redirector(this : IWTSProtocolConnection*, ppLogonErrorRedir : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_logon_error_redirector.call(this, ppLogonErrorRedir)
    end
    def send_policy_data(this : IWTSProtocolConnection*, pPolicyData : Win32cr::System::RemoteDesktop::WTS_POLICY_DATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_policy_data.call(this, pPolicyData)
    end
    def accept_connection(this : IWTSProtocolConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.accept_connection.call(this)
    end
    def get_client_data(this : IWTSProtocolConnection*, pClientData : Win32cr::System::RemoteDesktop::WTS_CLIENT_DATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_client_data.call(this, pClientData)
    end
    def get_user_credentials(this : IWTSProtocolConnection*, pUserCreds : Win32cr::System::RemoteDesktop::WTS_USER_CREDENTIAL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_user_credentials.call(this, pUserCreds)
    end
    def get_license_connection(this : IWTSProtocolConnection*, ppLicenseConnection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_license_connection.call(this, ppLicenseConnection)
    end
    def authenticate_client_to_session(this : IWTSProtocolConnection*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authenticate_client_to_session.call(this, session_id)
    end
    def notify_session_id(this : IWTSProtocolConnection*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_id.call(this, session_id)
    end
    def get_protocol_handles(this : IWTSProtocolConnection*, pKeyboardHandle : Win32cr::Foundation::HANDLE_PTR*, pMouseHandle : Win32cr::Foundation::HANDLE_PTR*, pBeepHandle : Win32cr::Foundation::HANDLE_PTR*, pVideoHandle : Win32cr::Foundation::HANDLE_PTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_protocol_handles.call(this, pKeyboardHandle, pMouseHandle, pBeepHandle, pVideoHandle)
    end
    def connect_notify(this : IWTSProtocolConnection*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connect_notify.call(this, session_id)
    end
    def is_user_allowed_to_logon(this : IWTSProtocolConnection*, session_id : UInt32, user_token : Win32cr::Foundation::HANDLE_PTR, pDomainName : Win32cr::Foundation::PWSTR, pUserName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_user_allowed_to_logon.call(this, session_id, user_token, pDomainName, pUserName)
    end
    def session_arbitration_enumeration(this : IWTSProtocolConnection*, hUserToken : Win32cr::Foundation::HANDLE_PTR, bSingleSessionPerUserEnabled : Win32cr::Foundation::BOOL, pSessionIdArray : UInt32*, pdwSessionIdentifierCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.session_arbitration_enumeration.call(this, hUserToken, bSingleSessionPerUserEnabled, pSessionIdArray, pdwSessionIdentifierCount)
    end
    def logon_notify(this : IWTSProtocolConnection*, hClientToken : Win32cr::Foundation::HANDLE_PTR, wszUserName : Win32cr::Foundation::PWSTR, wszDomainName : Win32cr::Foundation::PWSTR, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.logon_notify.call(this, hClientToken, wszUserName, wszDomainName, session_id)
    end
    def get_user_data(this : IWTSProtocolConnection*, pPolicyData : Win32cr::System::RemoteDesktop::WTS_POLICY_DATA*, pClientData : Win32cr::System::RemoteDesktop::WTS_USER_DATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_user_data.call(this, pPolicyData, pClientData)
    end
    def disconnect_notify(this : IWTSProtocolConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_notify.call(this)
    end
    def close(this : IWTSProtocolConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end
    def get_protocol_status(this : IWTSProtocolConnection*, pProtocolStatus : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_STATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_protocol_status.call(this, pProtocolStatus)
    end
    def get_last_input_time(this : IWTSProtocolConnection*, pLastInputTime : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_input_time.call(this, pLastInputTime)
    end
    def set_error_info(this : IWTSProtocolConnection*, ulError : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_error_info.call(this, ulError)
    end
    def send_beep(this : IWTSProtocolConnection*, frequency : UInt32, duration : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_beep.call(this, frequency, duration)
    end
    def create_virtual_channel(this : IWTSProtocolConnection*, szEndpointName : Win32cr::Foundation::PSTR, bStatic : Win32cr::Foundation::BOOL, requested_priority : UInt32, phChannel : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_channel.call(this, szEndpointName, bStatic, requested_priority, phChannel)
    end
    def query_property(this : IWTSProtocolConnection*, query_type : LibC::GUID, ulNumEntriesIn : UInt32, ulNumEntriesOut : UInt32, pPropertyEntriesIn : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, pPropertyEntriesOut : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_property.call(this, query_type, ulNumEntriesIn, ulNumEntriesOut, pPropertyEntriesIn, pPropertyEntriesOut)
    end
    def get_shadow_connection(this : IWTSProtocolConnection*, ppShadowConnection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_shadow_connection.call(this, ppShadowConnection)
    end

  end

  @[Extern]
  struct IWTSProtocolConnectionCallbackVtable
    getter query_interface : Proc(IWTSProtocolConnectionCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolConnectionCallback*, UInt32)
    getter release : Proc(IWTSProtocolConnectionCallback*, UInt32)
    getter on_ready : Proc(IWTSProtocolConnectionCallback*, Win32cr::Foundation::HRESULT)
    getter broken_connection : Proc(IWTSProtocolConnectionCallback*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter stop_screen_updates : Proc(IWTSProtocolConnectionCallback*, Win32cr::Foundation::HRESULT)
    getter redraw_window : Proc(IWTSProtocolConnectionCallback*, Win32cr::System::RemoteDesktop::WTS_SMALL_RECT*, Win32cr::Foundation::HRESULT)
    getter display_io_ctl : Proc(IWTSProtocolConnectionCallback*, Win32cr::System::RemoteDesktop::WTS_DISPLAY_IOCTL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_ready, @broken_connection, @stop_screen_updates, @redraw_window, @display_io_ctl)
    end
  end

  @[Extern]
  struct IWTSProtocolConnectionCallback
    GUID = LibC::GUID.new(0x23083765_u32, 0x75eb_u16, 0x41fe_u16, StaticArray[0xb4_u8, 0xfb_u8, 0xe0_u8, 0x86_u8, 0x24_u8, 0x2a_u8, 0xfa_u8, 0xf_u8])
    getter lpVtbl : IWTSProtocolConnectionCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolConnectionCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolConnectionCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolConnectionCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_ready(this : IWTSProtocolConnectionCallback*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_ready.call(this)
    end
    def broken_connection(this : IWTSProtocolConnectionCallback*, reason : UInt32, source : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.broken_connection.call(this, reason, source)
    end
    def stop_screen_updates(this : IWTSProtocolConnectionCallback*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop_screen_updates.call(this)
    end
    def redraw_window(this : IWTSProtocolConnectionCallback*, rect : Win32cr::System::RemoteDesktop::WTS_SMALL_RECT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.redraw_window.call(this, rect)
    end
    def display_io_ctl(this : IWTSProtocolConnectionCallback*, display_io_ctl : Win32cr::System::RemoteDesktop::WTS_DISPLAY_IOCTL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_io_ctl.call(this, display_io_ctl)
    end

  end

  @[Extern]
  struct IWTSProtocolShadowConnectionVtable
    getter query_interface : Proc(IWTSProtocolShadowConnection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolShadowConnection*, UInt32)
    getter release : Proc(IWTSProtocolShadowConnection*, UInt32)
    getter start : Proc(IWTSProtocolShadowConnection*, Win32cr::Foundation::PWSTR, UInt32, UInt8, UInt16, Void*, Win32cr::Foundation::HRESULT)
    getter stop : Proc(IWTSProtocolShadowConnection*, Win32cr::Foundation::HRESULT)
    getter do_target : Proc(IWTSProtocolShadowConnection*, UInt8*, UInt32, UInt8*, UInt32, UInt8*, UInt32, UInt8*, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @start, @stop, @do_target)
    end
  end

  @[Extern]
  struct IWTSProtocolShadowConnection
    GUID = LibC::GUID.new(0xee3b0c14_u32, 0x37fb_u16, 0x456b_u16, StaticArray[0xba_u8, 0xb3_u8, 0x6d_u8, 0x6c_u8, 0xd5_u8, 0x1e_u8, 0x13_u8, 0xbf_u8])
    getter lpVtbl : IWTSProtocolShadowConnectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolShadowConnection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolShadowConnection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolShadowConnection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def start(this : IWTSProtocolShadowConnection*, pTargetServerName : Win32cr::Foundation::PWSTR, target_session_id : UInt32, hot_key_vk : UInt8, hotkey_modifiers : UInt16, pShadowCallback : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start.call(this, pTargetServerName, target_session_id, hot_key_vk, hotkey_modifiers, pShadowCallback)
    end
    def stop(this : IWTSProtocolShadowConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop.call(this)
    end
    def do_target(this : IWTSProtocolShadowConnection*, pParam1 : UInt8*, param1_size : UInt32, pParam2 : UInt8*, param2_size : UInt32, pParam3 : UInt8*, param3_size : UInt32, pParam4 : UInt8*, param4_size : UInt32, pClientName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.do_target.call(this, pParam1, param1_size, pParam2, param2_size, pParam3, param3_size, pParam4, param4_size, pClientName)
    end

  end

  @[Extern]
  struct IWTSProtocolShadowCallbackVtable
    getter query_interface : Proc(IWTSProtocolShadowCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolShadowCallback*, UInt32)
    getter release : Proc(IWTSProtocolShadowCallback*, UInt32)
    getter stop_shadow : Proc(IWTSProtocolShadowCallback*, Win32cr::Foundation::HRESULT)
    getter invoke_target_shadow : Proc(IWTSProtocolShadowCallback*, Win32cr::Foundation::PWSTR, UInt32, UInt8*, UInt32, UInt8*, UInt32, UInt8*, UInt32, UInt8*, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @stop_shadow, @invoke_target_shadow)
    end
  end

  @[Extern]
  struct IWTSProtocolShadowCallback
    GUID = LibC::GUID.new(0x503a2504_u32, 0xaae5_u16, 0x4ab1_u16, StaticArray[0x93_u8, 0xe0_u8, 0x6d_u8, 0x1c_u8, 0x4b_u8, 0xc6_u8, 0xf7_u8, 0x1a_u8])
    getter lpVtbl : IWTSProtocolShadowCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolShadowCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolShadowCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolShadowCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def stop_shadow(this : IWTSProtocolShadowCallback*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop_shadow.call(this)
    end
    def invoke_target_shadow(this : IWTSProtocolShadowCallback*, pTargetServerName : Win32cr::Foundation::PWSTR, target_session_id : UInt32, pParam1 : UInt8*, param1_size : UInt32, pParam2 : UInt8*, param2_size : UInt32, pParam3 : UInt8*, param3_size : UInt32, pParam4 : UInt8*, param4_size : UInt32, pClientName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke_target_shadow.call(this, pTargetServerName, target_session_id, pParam1, param1_size, pParam2, param2_size, pParam3, param3_size, pParam4, param4_size, pClientName)
    end

  end

  @[Extern]
  struct IWTSProtocolLicenseConnectionVtable
    getter query_interface : Proc(IWTSProtocolLicenseConnection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolLicenseConnection*, UInt32)
    getter release : Proc(IWTSProtocolLicenseConnection*, UInt32)
    getter request_licensing_capabilities : Proc(IWTSProtocolLicenseConnection*, Win32cr::System::RemoteDesktop::WTS_LICENSE_CAPABILITIES*, UInt32*, Win32cr::Foundation::HRESULT)
    getter send_client_license : Proc(IWTSProtocolLicenseConnection*, UInt8*, UInt32, Win32cr::Foundation::HRESULT)
    getter request_client_license : Proc(IWTSProtocolLicenseConnection*, UInt8*, UInt32, UInt8*, UInt32*, Win32cr::Foundation::HRESULT)
    getter protocol_complete : Proc(IWTSProtocolLicenseConnection*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @request_licensing_capabilities, @send_client_license, @request_client_license, @protocol_complete)
    end
  end

  @[Extern]
  struct IWTSProtocolLicenseConnection
    GUID = LibC::GUID.new(0x23083765_u32, 0x178c_u16, 0x4079_u16, StaticArray[0x8e_u8, 0x4a_u8, 0xfe_u8, 0xa6_u8, 0x49_u8, 0x6a_u8, 0x4d_u8, 0x70_u8])
    getter lpVtbl : IWTSProtocolLicenseConnectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolLicenseConnection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolLicenseConnection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolLicenseConnection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def request_licensing_capabilities(this : IWTSProtocolLicenseConnection*, ppLicenseCapabilities : Win32cr::System::RemoteDesktop::WTS_LICENSE_CAPABILITIES*, pcbLicenseCapabilities : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.request_licensing_capabilities.call(this, ppLicenseCapabilities, pcbLicenseCapabilities)
    end
    def send_client_license(this : IWTSProtocolLicenseConnection*, pClientLicense : UInt8*, cbClientLicense : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_client_license.call(this, pClientLicense, cbClientLicense)
    end
    def request_client_license(this : IWTSProtocolLicenseConnection*, reserve1 : UInt8*, reserve2 : UInt32, ppClientLicense : UInt8*, pcbClientLicense : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.request_client_license.call(this, reserve1, reserve2, ppClientLicense, pcbClientLicense)
    end
    def protocol_complete(this : IWTSProtocolLicenseConnection*, ulComplete : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.protocol_complete.call(this, ulComplete)
    end

  end

  @[Extern]
  struct IWTSProtocolLogonErrorRedirectorVtable
    getter query_interface : Proc(IWTSProtocolLogonErrorRedirector*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWTSProtocolLogonErrorRedirector*, UInt32)
    getter release : Proc(IWTSProtocolLogonErrorRedirector*, UInt32)
    getter on_begin_painting : Proc(IWTSProtocolLogonErrorRedirector*, Win32cr::Foundation::HRESULT)
    getter redirect_status : Proc(IWTSProtocolLogonErrorRedirector*, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*, Win32cr::Foundation::HRESULT)
    getter redirect_message : Proc(IWTSProtocolLogonErrorRedirector*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*, Win32cr::Foundation::HRESULT)
    getter redirect_logon_error : Proc(IWTSProtocolLogonErrorRedirector*, Int32, Int32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_begin_painting, @redirect_status, @redirect_message, @redirect_logon_error)
    end
  end

  @[Extern]
  struct IWTSProtocolLogonErrorRedirector
    GUID = LibC::GUID.new(0xfd9b61a7_u32, 0x2916_u16, 0x4627_u16, StaticArray[0x8d_u8, 0xee_u8, 0x43_u8, 0x28_u8, 0x71_u8, 0x1a_u8, 0xd6_u8, 0xcb_u8])
    getter lpVtbl : IWTSProtocolLogonErrorRedirectorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWTSProtocolLogonErrorRedirector*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWTSProtocolLogonErrorRedirector*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWTSProtocolLogonErrorRedirector*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_begin_painting(this : IWTSProtocolLogonErrorRedirector*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_begin_painting.call(this)
    end
    def redirect_status(this : IWTSProtocolLogonErrorRedirector*, pszMessage : Win32cr::Foundation::PWSTR, pResponse : Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.redirect_status.call(this, pszMessage, pResponse)
    end
    def redirect_message(this : IWTSProtocolLogonErrorRedirector*, pszCaption : Win32cr::Foundation::PWSTR, pszMessage : Win32cr::Foundation::PWSTR, uType : UInt32, pResponse : Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.redirect_message.call(this, pszCaption, pszMessage, uType, pResponse)
    end
    def redirect_logon_error(this : IWTSProtocolLogonErrorRedirector*, ntsStatus : Int32, ntsSubstatus : Int32, pszCaption : Win32cr::Foundation::PWSTR, pszMessage : Win32cr::Foundation::PWSTR, uType : UInt32, pResponse : Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.redirect_logon_error.call(this, ntsStatus, ntsSubstatus, pszCaption, pszMessage, uType, pResponse)
    end

  end

  @[Extern]
  struct IWRdsProtocolSettingsVtable
    getter query_interface : Proc(IWRdsProtocolSettings*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolSettings*, UInt32)
    getter release : Proc(IWRdsProtocolSettings*, UInt32)
    getter get_settings : Proc(IWRdsProtocolSettings*, Win32cr::System::RemoteDesktop::WRDS_SETTING_TYPE, Win32cr::System::RemoteDesktop::WRDS_SETTING_LEVEL, Win32cr::System::RemoteDesktop::WRDS_SETTINGS*, Win32cr::Foundation::HRESULT)
    getter merge_settings : Proc(IWRdsProtocolSettings*, Win32cr::System::RemoteDesktop::WRDS_SETTINGS*, Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTING_LEVEL, Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_settings, @merge_settings)
    end
  end

  @[Extern]
  struct IWRdsProtocolSettings
    GUID = LibC::GUID.new(0x654a5a6a_u32, 0x2550_u16, 0x47eb_u16, StaticArray[0xb6_u8, 0xf7_u8, 0xeb_u8, 0xd6_u8, 0x37_u8, 0x47_u8, 0x52_u8, 0x65_u8])
    getter lpVtbl : IWRdsProtocolSettingsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolSettings*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolSettings*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolSettings*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_settings(this : IWRdsProtocolSettings*, w_rds_setting_type : Win32cr::System::RemoteDesktop::WRDS_SETTING_TYPE, w_rds_setting_level : Win32cr::System::RemoteDesktop::WRDS_SETTING_LEVEL, pWRdsSettings : Win32cr::System::RemoteDesktop::WRDS_SETTINGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_settings.call(this, w_rds_setting_type, w_rds_setting_level, pWRdsSettings)
    end
    def merge_settings(this : IWRdsProtocolSettings*, pWRdsSettings : Win32cr::System::RemoteDesktop::WRDS_SETTINGS*, w_rds_connection_setting_level : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTING_LEVEL, pWRdsConnectionSettings : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.merge_settings.call(this, pWRdsSettings, w_rds_connection_setting_level, pWRdsConnectionSettings)
    end

  end

  @[Extern]
  struct IWRdsProtocolManagerVtable
    getter query_interface : Proc(IWRdsProtocolManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolManager*, UInt32)
    getter release : Proc(IWRdsProtocolManager*, UInt32)
    getter initialize__ : Proc(IWRdsProtocolManager*, Void*, Win32cr::System::RemoteDesktop::WRDS_SETTINGS*, Win32cr::Foundation::HRESULT)
    getter create_listener : Proc(IWRdsProtocolManager*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter notify_service_state_change : Proc(IWRdsProtocolManager*, Win32cr::System::RemoteDesktop::WTS_SERVICE_STATE*, Win32cr::Foundation::HRESULT)
    getter notify_session_of_service_start : Proc(IWRdsProtocolManager*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter notify_session_of_service_stop : Proc(IWRdsProtocolManager*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter notify_session_state_change : Proc(IWRdsProtocolManager*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, UInt32, Win32cr::Foundation::HRESULT)
    getter notify_settings_change : Proc(IWRdsProtocolManager*, Win32cr::System::RemoteDesktop::WRDS_SETTINGS*, Win32cr::Foundation::HRESULT)
    getter uninitialize : Proc(IWRdsProtocolManager*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @create_listener, @notify_service_state_change, @notify_session_of_service_start, @notify_session_of_service_stop, @notify_session_state_change, @notify_settings_change, @uninitialize)
    end
  end

  @[Extern]
  struct IWRdsProtocolManager
    GUID = LibC::GUID.new(0xdc796967_u32, 0x3abb_u16, 0x40cd_u16, StaticArray[0xa4_u8, 0x46_u8, 0x10_u8, 0x52_u8, 0x76_u8, 0xb5_u8, 0x89_u8, 0x50_u8])
    getter lpVtbl : IWRdsProtocolManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IWRdsProtocolManager*, pIWRdsSettings : Void*, pWRdsSettings : Win32cr::System::RemoteDesktop::WRDS_SETTINGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pIWRdsSettings, pWRdsSettings)
    end
    def create_listener(this : IWRdsProtocolManager*, wszListenerName : Win32cr::Foundation::PWSTR, pProtocolListener : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_listener.call(this, wszListenerName, pProtocolListener)
    end
    def notify_service_state_change(this : IWRdsProtocolManager*, pTSServiceStateChange : Win32cr::System::RemoteDesktop::WTS_SERVICE_STATE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_service_state_change.call(this, pTSServiceStateChange)
    end
    def notify_session_of_service_start(this : IWRdsProtocolManager*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_of_service_start.call(this, session_id)
    end
    def notify_session_of_service_stop(this : IWRdsProtocolManager*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_of_service_stop.call(this, session_id)
    end
    def notify_session_state_change(this : IWRdsProtocolManager*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, event_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_state_change.call(this, session_id, event_id)
    end
    def notify_settings_change(this : IWRdsProtocolManager*, pWRdsSettings : Win32cr::System::RemoteDesktop::WRDS_SETTINGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_settings_change.call(this, pWRdsSettings)
    end
    def uninitialize(this : IWRdsProtocolManager*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.uninitialize.call(this)
    end

  end

  @[Extern]
  struct IWRdsProtocolListenerVtable
    getter query_interface : Proc(IWRdsProtocolListener*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolListener*, UInt32)
    getter release : Proc(IWRdsProtocolListener*, UInt32)
    getter get_settings : Proc(IWRdsProtocolListener*, Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTING_LEVEL, Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTINGS*, Win32cr::Foundation::HRESULT)
    getter start_listen : Proc(IWRdsProtocolListener*, Void*, Win32cr::Foundation::HRESULT)
    getter stop_listen : Proc(IWRdsProtocolListener*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_settings, @start_listen, @stop_listen)
    end
  end

  @[Extern]
  struct IWRdsProtocolListener
    GUID = LibC::GUID.new(0xfcbc131b_u32, 0xc686_u16, 0x451d_u16, StaticArray[0xa7_u8, 0x73_u8, 0xe2_u8, 0x79_u8, 0xe2_u8, 0x30_u8, 0xf5_u8, 0x40_u8])
    getter lpVtbl : IWRdsProtocolListenerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolListener*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolListener*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolListener*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_settings(this : IWRdsProtocolListener*, w_rds_listener_setting_level : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTING_LEVEL, pWRdsListenerSettings : Win32cr::System::RemoteDesktop::WRDS_LISTENER_SETTINGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_settings.call(this, w_rds_listener_setting_level, pWRdsListenerSettings)
    end
    def start_listen(this : IWRdsProtocolListener*, pCallback : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_listen.call(this, pCallback)
    end
    def stop_listen(this : IWRdsProtocolListener*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop_listen.call(this)
    end

  end

  @[Extern]
  struct IWRdsProtocolListenerCallbackVtable
    getter query_interface : Proc(IWRdsProtocolListenerCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolListenerCallback*, UInt32)
    getter release : Proc(IWRdsProtocolListenerCallback*, UInt32)
    getter on_connected : Proc(IWRdsProtocolListenerCallback*, Void*, Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_connected)
    end
  end

  @[Extern]
  struct IWRdsProtocolListenerCallback
    GUID = LibC::GUID.new(0x3ab27e5b_u32, 0x4449_u16, 0x4dc1_u16, StaticArray[0xb7_u8, 0x4a_u8, 0x91_u8, 0x62_u8, 0x1d_u8, 0x4f_u8, 0xe9_u8, 0x84_u8])
    getter lpVtbl : IWRdsProtocolListenerCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolListenerCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolListenerCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolListenerCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_connected(this : IWRdsProtocolListenerCallback*, pConnection : Void*, pWRdsConnectionSettings : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*, pCallback : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_connected.call(this, pConnection, pWRdsConnectionSettings, pCallback)
    end

  end

  @[Extern]
  struct IWRdsProtocolConnectionVtable
    getter query_interface : Proc(IWRdsProtocolConnection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolConnection*, UInt32)
    getter release : Proc(IWRdsProtocolConnection*, UInt32)
    getter get_logon_error_redirector : Proc(IWRdsProtocolConnection*, Void**, Win32cr::Foundation::HRESULT)
    getter accept_connection : Proc(IWRdsProtocolConnection*, Win32cr::Foundation::HRESULT)
    getter get_client_data : Proc(IWRdsProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_CLIENT_DATA*, Win32cr::Foundation::HRESULT)
    getter get_client_monitor_data : Proc(IWRdsProtocolConnection*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_user_credentials : Proc(IWRdsProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_USER_CREDENTIAL*, Win32cr::Foundation::HRESULT)
    getter get_license_connection : Proc(IWRdsProtocolConnection*, Void**, Win32cr::Foundation::HRESULT)
    getter authenticate_client_to_session : Proc(IWRdsProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter notify_session_id : Proc(IWRdsProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::HRESULT)
    getter get_input_handles : Proc(IWRdsProtocolConnection*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HRESULT)
    getter get_video_handle : Proc(IWRdsProtocolConnection*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HRESULT)
    getter connect_notify : Proc(IWRdsProtocolConnection*, UInt32, Win32cr::Foundation::HRESULT)
    getter is_user_allowed_to_logon : Proc(IWRdsProtocolConnection*, UInt32, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter session_arbitration_enumeration : Proc(IWRdsProtocolConnection*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::BOOL, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter logon_notify : Proc(IWRdsProtocolConnection*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*, Win32cr::Foundation::HRESULT)
    getter pre_disconnect : Proc(IWRdsProtocolConnection*, UInt32, Win32cr::Foundation::HRESULT)
    getter disconnect_notify : Proc(IWRdsProtocolConnection*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IWRdsProtocolConnection*, Win32cr::Foundation::HRESULT)
    getter get_protocol_status : Proc(IWRdsProtocolConnection*, Win32cr::System::RemoteDesktop::WTS_PROTOCOL_STATUS*, Win32cr::Foundation::HRESULT)
    getter get_last_input_time : Proc(IWRdsProtocolConnection*, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_error_info : Proc(IWRdsProtocolConnection*, UInt32, Win32cr::Foundation::HRESULT)
    getter create_virtual_channel : Proc(IWRdsProtocolConnection*, Win32cr::Foundation::PSTR, Win32cr::Foundation::BOOL, UInt32, LibC::UIntPtrT*, Win32cr::Foundation::HRESULT)
    getter query_property : Proc(IWRdsProtocolConnection*, LibC::GUID, UInt32, UInt32, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::Foundation::HRESULT)
    getter get_shadow_connection : Proc(IWRdsProtocolConnection*, Void**, Win32cr::Foundation::HRESULT)
    getter notify_command_process_created : Proc(IWRdsProtocolConnection*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_logon_error_redirector, @accept_connection, @get_client_data, @get_client_monitor_data, @get_user_credentials, @get_license_connection, @authenticate_client_to_session, @notify_session_id, @get_input_handles, @get_video_handle, @connect_notify, @is_user_allowed_to_logon, @session_arbitration_enumeration, @logon_notify, @pre_disconnect, @disconnect_notify, @close, @get_protocol_status, @get_last_input_time, @set_error_info, @create_virtual_channel, @query_property, @get_shadow_connection, @notify_command_process_created)
    end
  end

  @[Extern]
  struct IWRdsProtocolConnection
    GUID = LibC::GUID.new(0x324ed94f_u32, 0xfdaf_u16, 0x4ff6_u16, StaticArray[0x81_u8, 0xa8_u8, 0x42_u8, 0xab_u8, 0xe7_u8, 0x55_u8, 0x83_u8, 0xb_u8])
    getter lpVtbl : IWRdsProtocolConnectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolConnection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolConnection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolConnection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_logon_error_redirector(this : IWRdsProtocolConnection*, ppLogonErrorRedir : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_logon_error_redirector.call(this, ppLogonErrorRedir)
    end
    def accept_connection(this : IWRdsProtocolConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.accept_connection.call(this)
    end
    def get_client_data(this : IWRdsProtocolConnection*, pClientData : Win32cr::System::RemoteDesktop::WTS_CLIENT_DATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_client_data.call(this, pClientData)
    end
    def get_client_monitor_data(this : IWRdsProtocolConnection*, pNumMonitors : UInt32*, pPrimaryMonitor : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_client_monitor_data.call(this, pNumMonitors, pPrimaryMonitor)
    end
    def get_user_credentials(this : IWRdsProtocolConnection*, pUserCreds : Win32cr::System::RemoteDesktop::WTS_USER_CREDENTIAL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_user_credentials.call(this, pUserCreds)
    end
    def get_license_connection(this : IWRdsProtocolConnection*, ppLicenseConnection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_license_connection.call(this, ppLicenseConnection)
    end
    def authenticate_client_to_session(this : IWRdsProtocolConnection*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authenticate_client_to_session.call(this, session_id)
    end
    def notify_session_id(this : IWRdsProtocolConnection*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, session_handle : Win32cr::Foundation::HANDLE_PTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_id.call(this, session_id, session_handle)
    end
    def get_input_handles(this : IWRdsProtocolConnection*, pKeyboardHandle : Win32cr::Foundation::HANDLE_PTR*, pMouseHandle : Win32cr::Foundation::HANDLE_PTR*, pBeepHandle : Win32cr::Foundation::HANDLE_PTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_handles.call(this, pKeyboardHandle, pMouseHandle, pBeepHandle)
    end
    def get_video_handle(this : IWRdsProtocolConnection*, pVideoHandle : Win32cr::Foundation::HANDLE_PTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_video_handle.call(this, pVideoHandle)
    end
    def connect_notify(this : IWRdsProtocolConnection*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connect_notify.call(this, session_id)
    end
    def is_user_allowed_to_logon(this : IWRdsProtocolConnection*, session_id : UInt32, user_token : Win32cr::Foundation::HANDLE_PTR, pDomainName : Win32cr::Foundation::PWSTR, pUserName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_user_allowed_to_logon.call(this, session_id, user_token, pDomainName, pUserName)
    end
    def session_arbitration_enumeration(this : IWRdsProtocolConnection*, hUserToken : Win32cr::Foundation::HANDLE_PTR, bSingleSessionPerUserEnabled : Win32cr::Foundation::BOOL, pSessionIdArray : UInt32*, pdwSessionIdentifierCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.session_arbitration_enumeration.call(this, hUserToken, bSingleSessionPerUserEnabled, pSessionIdArray, pdwSessionIdentifierCount)
    end
    def logon_notify(this : IWRdsProtocolConnection*, hClientToken : Win32cr::Foundation::HANDLE_PTR, wszUserName : Win32cr::Foundation::PWSTR, wszDomainName : Win32cr::Foundation::PWSTR, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, pWRdsConnectionSettings : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.logon_notify.call(this, hClientToken, wszUserName, wszDomainName, session_id, pWRdsConnectionSettings)
    end
    def pre_disconnect(this : IWRdsProtocolConnection*, disconnect_reason : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pre_disconnect.call(this, disconnect_reason)
    end
    def disconnect_notify(this : IWRdsProtocolConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_notify.call(this)
    end
    def close(this : IWRdsProtocolConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end
    def get_protocol_status(this : IWRdsProtocolConnection*, pProtocolStatus : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_STATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_protocol_status.call(this, pProtocolStatus)
    end
    def get_last_input_time(this : IWRdsProtocolConnection*, pLastInputTime : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_input_time.call(this, pLastInputTime)
    end
    def set_error_info(this : IWRdsProtocolConnection*, ulError : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_error_info.call(this, ulError)
    end
    def create_virtual_channel(this : IWRdsProtocolConnection*, szEndpointName : Win32cr::Foundation::PSTR, bStatic : Win32cr::Foundation::BOOL, requested_priority : UInt32, phChannel : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_channel.call(this, szEndpointName, bStatic, requested_priority, phChannel)
    end
    def query_property(this : IWRdsProtocolConnection*, query_type : LibC::GUID, ulNumEntriesIn : UInt32, ulNumEntriesOut : UInt32, pPropertyEntriesIn : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, pPropertyEntriesOut : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_property.call(this, query_type, ulNumEntriesIn, ulNumEntriesOut, pPropertyEntriesIn, pPropertyEntriesOut)
    end
    def get_shadow_connection(this : IWRdsProtocolConnection*, ppShadowConnection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_shadow_connection.call(this, ppShadowConnection)
    end
    def notify_command_process_created(this : IWRdsProtocolConnection*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_command_process_created.call(this, session_id)
    end

  end

  @[Extern]
  struct IWRdsProtocolConnectionCallbackVtable
    getter query_interface : Proc(IWRdsProtocolConnectionCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolConnectionCallback*, UInt32)
    getter release : Proc(IWRdsProtocolConnectionCallback*, UInt32)
    getter on_ready : Proc(IWRdsProtocolConnectionCallback*, Win32cr::Foundation::HRESULT)
    getter broken_connection : Proc(IWRdsProtocolConnectionCallback*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter stop_screen_updates : Proc(IWRdsProtocolConnectionCallback*, Win32cr::Foundation::HRESULT)
    getter redraw_window : Proc(IWRdsProtocolConnectionCallback*, Win32cr::System::RemoteDesktop::WTS_SMALL_RECT*, Win32cr::Foundation::HRESULT)
    getter get_connection_id : Proc(IWRdsProtocolConnectionCallback*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_ready, @broken_connection, @stop_screen_updates, @redraw_window, @get_connection_id)
    end
  end

  @[Extern]
  struct IWRdsProtocolConnectionCallback
    GUID = LibC::GUID.new(0xf1d70332_u32, 0xd070_u16, 0x4ef1_u16, StaticArray[0xa0_u8, 0x88_u8, 0x78_u8, 0x31_u8, 0x35_u8, 0x36_u8, 0xc2_u8, 0xd6_u8])
    getter lpVtbl : IWRdsProtocolConnectionCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolConnectionCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolConnectionCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolConnectionCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_ready(this : IWRdsProtocolConnectionCallback*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_ready.call(this)
    end
    def broken_connection(this : IWRdsProtocolConnectionCallback*, reason : UInt32, source : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.broken_connection.call(this, reason, source)
    end
    def stop_screen_updates(this : IWRdsProtocolConnectionCallback*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop_screen_updates.call(this)
    end
    def redraw_window(this : IWRdsProtocolConnectionCallback*, rect : Win32cr::System::RemoteDesktop::WTS_SMALL_RECT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.redraw_window.call(this, rect)
    end
    def get_connection_id(this : IWRdsProtocolConnectionCallback*, pConnectionId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_connection_id.call(this, pConnectionId)
    end

  end

  @[Extern]
  struct IWRdsProtocolShadowConnectionVtable
    getter query_interface : Proc(IWRdsProtocolShadowConnection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolShadowConnection*, UInt32)
    getter release : Proc(IWRdsProtocolShadowConnection*, UInt32)
    getter start : Proc(IWRdsProtocolShadowConnection*, Win32cr::Foundation::PWSTR, UInt32, UInt8, UInt16, Void*, Win32cr::Foundation::HRESULT)
    getter stop : Proc(IWRdsProtocolShadowConnection*, Win32cr::Foundation::HRESULT)
    getter do_target : Proc(IWRdsProtocolShadowConnection*, UInt8*, UInt32, UInt8*, UInt32, UInt8*, UInt32, UInt8*, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @start, @stop, @do_target)
    end
  end

  @[Extern]
  struct IWRdsProtocolShadowConnection
    GUID = LibC::GUID.new(0x9ae85ce6_u32, 0xcade_u16, 0x4548_u16, StaticArray[0x8f_u8, 0xeb_u8, 0x99_u8, 0x1_u8, 0x65_u8, 0x97_u8, 0xf6_u8, 0xa_u8])
    getter lpVtbl : IWRdsProtocolShadowConnectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolShadowConnection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolShadowConnection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolShadowConnection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def start(this : IWRdsProtocolShadowConnection*, pTargetServerName : Win32cr::Foundation::PWSTR, target_session_id : UInt32, hot_key_vk : UInt8, hotkey_modifiers : UInt16, pShadowCallback : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start.call(this, pTargetServerName, target_session_id, hot_key_vk, hotkey_modifiers, pShadowCallback)
    end
    def stop(this : IWRdsProtocolShadowConnection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop.call(this)
    end
    def do_target(this : IWRdsProtocolShadowConnection*, pParam1 : UInt8*, param1_size : UInt32, pParam2 : UInt8*, param2_size : UInt32, pParam3 : UInt8*, param3_size : UInt32, pParam4 : UInt8*, param4_size : UInt32, pClientName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.do_target.call(this, pParam1, param1_size, pParam2, param2_size, pParam3, param3_size, pParam4, param4_size, pClientName)
    end

  end

  @[Extern]
  struct IWRdsProtocolShadowCallbackVtable
    getter query_interface : Proc(IWRdsProtocolShadowCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolShadowCallback*, UInt32)
    getter release : Proc(IWRdsProtocolShadowCallback*, UInt32)
    getter stop_shadow : Proc(IWRdsProtocolShadowCallback*, Win32cr::Foundation::HRESULT)
    getter invoke_target_shadow : Proc(IWRdsProtocolShadowCallback*, Win32cr::Foundation::PWSTR, UInt32, UInt8*, UInt32, UInt8*, UInt32, UInt8*, UInt32, UInt8*, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @stop_shadow, @invoke_target_shadow)
    end
  end

  @[Extern]
  struct IWRdsProtocolShadowCallback
    GUID = LibC::GUID.new(0xe0667ce0_u32, 0x372_u16, 0x40d6_u16, StaticArray[0xad_u8, 0xb2_u8, 0xa0_u8, 0xf3_u8, 0x32_u8, 0x26_u8, 0x74_u8, 0xd6_u8])
    getter lpVtbl : IWRdsProtocolShadowCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolShadowCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolShadowCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolShadowCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def stop_shadow(this : IWRdsProtocolShadowCallback*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop_shadow.call(this)
    end
    def invoke_target_shadow(this : IWRdsProtocolShadowCallback*, pTargetServerName : Win32cr::Foundation::PWSTR, target_session_id : UInt32, pParam1 : UInt8*, param1_size : UInt32, pParam2 : UInt8*, param2_size : UInt32, pParam3 : UInt8*, param3_size : UInt32, pParam4 : UInt8*, param4_size : UInt32, pClientName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke_target_shadow.call(this, pTargetServerName, target_session_id, pParam1, param1_size, pParam2, param2_size, pParam3, param3_size, pParam4, param4_size, pClientName)
    end

  end

  @[Extern]
  struct IWRdsProtocolLicenseConnectionVtable
    getter query_interface : Proc(IWRdsProtocolLicenseConnection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolLicenseConnection*, UInt32)
    getter release : Proc(IWRdsProtocolLicenseConnection*, UInt32)
    getter request_licensing_capabilities : Proc(IWRdsProtocolLicenseConnection*, Win32cr::System::RemoteDesktop::WTS_LICENSE_CAPABILITIES*, UInt32*, Win32cr::Foundation::HRESULT)
    getter send_client_license : Proc(IWRdsProtocolLicenseConnection*, UInt8*, UInt32, Win32cr::Foundation::HRESULT)
    getter request_client_license : Proc(IWRdsProtocolLicenseConnection*, UInt8*, UInt32, UInt8*, UInt32*, Win32cr::Foundation::HRESULT)
    getter protocol_complete : Proc(IWRdsProtocolLicenseConnection*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @request_licensing_capabilities, @send_client_license, @request_client_license, @protocol_complete)
    end
  end

  @[Extern]
  struct IWRdsProtocolLicenseConnection
    GUID = LibC::GUID.new(0x1d6a145f_u32, 0xd095_u16, 0x4424_u16, StaticArray[0x95_u8, 0x7a_u8, 0x40_u8, 0x7f_u8, 0xae_u8, 0x82_u8, 0x2d_u8, 0x84_u8])
    getter lpVtbl : IWRdsProtocolLicenseConnectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolLicenseConnection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolLicenseConnection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolLicenseConnection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def request_licensing_capabilities(this : IWRdsProtocolLicenseConnection*, ppLicenseCapabilities : Win32cr::System::RemoteDesktop::WTS_LICENSE_CAPABILITIES*, pcbLicenseCapabilities : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.request_licensing_capabilities.call(this, ppLicenseCapabilities, pcbLicenseCapabilities)
    end
    def send_client_license(this : IWRdsProtocolLicenseConnection*, pClientLicense : UInt8*, cbClientLicense : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_client_license.call(this, pClientLicense, cbClientLicense)
    end
    def request_client_license(this : IWRdsProtocolLicenseConnection*, reserve1 : UInt8*, reserve2 : UInt32, ppClientLicense : UInt8*, pcbClientLicense : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.request_client_license.call(this, reserve1, reserve2, ppClientLicense, pcbClientLicense)
    end
    def protocol_complete(this : IWRdsProtocolLicenseConnection*, ulComplete : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.protocol_complete.call(this, ulComplete)
    end

  end

  @[Extern]
  struct IWRdsProtocolLogonErrorRedirectorVtable
    getter query_interface : Proc(IWRdsProtocolLogonErrorRedirector*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolLogonErrorRedirector*, UInt32)
    getter release : Proc(IWRdsProtocolLogonErrorRedirector*, UInt32)
    getter on_begin_painting : Proc(IWRdsProtocolLogonErrorRedirector*, Win32cr::Foundation::HRESULT)
    getter redirect_status : Proc(IWRdsProtocolLogonErrorRedirector*, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*, Win32cr::Foundation::HRESULT)
    getter redirect_message : Proc(IWRdsProtocolLogonErrorRedirector*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*, Win32cr::Foundation::HRESULT)
    getter redirect_logon_error : Proc(IWRdsProtocolLogonErrorRedirector*, Int32, Int32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_begin_painting, @redirect_status, @redirect_message, @redirect_logon_error)
    end
  end

  @[Extern]
  struct IWRdsProtocolLogonErrorRedirector
    GUID = LibC::GUID.new(0x519fe83b_u32, 0x142a_u16, 0x4120_u16, StaticArray[0xa3_u8, 0xd5_u8, 0xa4_u8, 0x5_u8, 0xd3_u8, 0x15_u8, 0x28_u8, 0x1a_u8])
    getter lpVtbl : IWRdsProtocolLogonErrorRedirectorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolLogonErrorRedirector*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolLogonErrorRedirector*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolLogonErrorRedirector*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_begin_painting(this : IWRdsProtocolLogonErrorRedirector*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_begin_painting.call(this)
    end
    def redirect_status(this : IWRdsProtocolLogonErrorRedirector*, pszMessage : Win32cr::Foundation::PWSTR, pResponse : Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.redirect_status.call(this, pszMessage, pResponse)
    end
    def redirect_message(this : IWRdsProtocolLogonErrorRedirector*, pszCaption : Win32cr::Foundation::PWSTR, pszMessage : Win32cr::Foundation::PWSTR, uType : UInt32, pResponse : Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.redirect_message.call(this, pszCaption, pszMessage, uType, pResponse)
    end
    def redirect_logon_error(this : IWRdsProtocolLogonErrorRedirector*, ntsStatus : Int32, ntsSubstatus : Int32, pszCaption : Win32cr::Foundation::PWSTR, pszMessage : Win32cr::Foundation::PWSTR, uType : UInt32, pResponse : Win32cr::System::RemoteDesktop::WTS_LOGON_ERROR_REDIRECTOR_RESPONSE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.redirect_logon_error.call(this, ntsStatus, ntsSubstatus, pszCaption, pszMessage, uType, pResponse)
    end

  end

  @[Extern]
  struct IWRdsWddmIddPropsVtable
    getter query_interface : Proc(IWRdsWddmIddProps*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsWddmIddProps*, UInt32)
    getter release : Proc(IWRdsWddmIddProps*, UInt32)
    getter get_hardware_id : Proc(IWRdsWddmIddProps*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter on_driver_load : Proc(IWRdsWddmIddProps*, UInt32, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::HRESULT)
    getter on_driver_unload : Proc(IWRdsWddmIddProps*, UInt32, Win32cr::Foundation::HRESULT)
    getter enable_wddm_idd : Proc(IWRdsWddmIddProps*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_hardware_id, @on_driver_load, @on_driver_unload, @enable_wddm_idd)
    end
  end

  @[Extern]
  struct IWRdsWddmIddProps
    GUID = LibC::GUID.new(0x1382df4d_u32, 0xa289_u16, 0x43d1_u16, StaticArray[0xa1_u8, 0x84_u8, 0x14_u8, 0x47_u8, 0x26_u8, 0xf9_u8, 0xaf_u8, 0x90_u8])
    getter lpVtbl : IWRdsWddmIddPropsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsWddmIddProps*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsWddmIddProps*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsWddmIddProps*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_hardware_id(this : IWRdsWddmIddProps*, pDisplayDriverHardwareId : Win32cr::Foundation::PWSTR, count : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hardware_id.call(this, pDisplayDriverHardwareId, count)
    end
    def on_driver_load(this : IWRdsWddmIddProps*, session_id : UInt32, driver_handle : Win32cr::Foundation::HANDLE_PTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_driver_load.call(this, session_id, driver_handle)
    end
    def on_driver_unload(this : IWRdsWddmIddProps*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_driver_unload.call(this, session_id)
    end
    def enable_wddm_idd(this : IWRdsWddmIddProps*, enabled : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enable_wddm_idd.call(this, enabled)
    end

  end

  @[Extern]
  struct IWRdsWddmIddProps1Vtable
    getter query_interface : Proc(IWRdsWddmIddProps1*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsWddmIddProps1*, UInt32)
    getter release : Proc(IWRdsWddmIddProps1*, UInt32)
    getter get_hardware_id : Proc(IWRdsWddmIddProps1*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter on_driver_load : Proc(IWRdsWddmIddProps1*, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter on_driver_unload : Proc(IWRdsWddmIddProps1*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_hardware_id, @on_driver_load, @on_driver_unload)
    end
  end

  @[Extern]
  struct IWRdsWddmIddProps1
    GUID = LibC::GUID.new(0x60f71b1a_u32, 0x3682_u16, 0x4bc7_u16, StaticArray[0x99_u8, 0x7e_u8, 0x4e_u8, 0x4f_u8, 0x2_u8, 0xa0_u8, 0x81_u8, 0x48_u8])
    getter lpVtbl : IWRdsWddmIddProps1Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsWddmIddProps1*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsWddmIddProps1*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsWddmIddProps1*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_hardware_id(this : IWRdsWddmIddProps1*, pDisplayDriverHardwareId : Win32cr::Foundation::PWSTR, count : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hardware_id.call(this, pDisplayDriverHardwareId, count)
    end
    def on_driver_load(this : IWRdsWddmIddProps1*, session_id : UInt32, device_instance : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_driver_load.call(this, session_id, device_instance)
    end
    def on_driver_unload(this : IWRdsWddmIddProps1*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_driver_unload.call(this, session_id)
    end

  end

  @[Extern]
  struct IWRdsProtocolConnectionSettingsVtable
    getter query_interface : Proc(IWRdsProtocolConnectionSettings*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolConnectionSettings*, UInt32)
    getter release : Proc(IWRdsProtocolConnectionSettings*, UInt32)
    getter set_connection_setting : Proc(IWRdsProtocolConnectionSettings*, LibC::GUID, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::Foundation::HRESULT)
    getter get_connection_setting : Proc(IWRdsProtocolConnectionSettings*, LibC::GUID, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_connection_setting, @get_connection_setting)
    end
  end

  @[Extern]
  struct IWRdsProtocolConnectionSettings
    GUID = LibC::GUID.new(0x83fcf5d3_u32, 0xf6f4_u16, 0xea94_u16, StaticArray[0x9c_u8, 0xd2_u8, 0x32_u8, 0xf2_u8, 0x80_u8, 0xe1_u8, 0xe5_u8, 0x10_u8])
    getter lpVtbl : IWRdsProtocolConnectionSettingsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolConnectionSettings*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolConnectionSettings*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolConnectionSettings*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_connection_setting(this : IWRdsProtocolConnectionSettings*, property_id : LibC::GUID, pPropertyEntriesIn : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_connection_setting.call(this, property_id, pPropertyEntriesIn)
    end
    def get_connection_setting(this : IWRdsProtocolConnectionSettings*, property_id : LibC::GUID, pPropertyEntriesOut : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_connection_setting.call(this, property_id, pPropertyEntriesOut)
    end

  end

  @[Extern]
  struct IWRdsEnhancedFastReconnectArbitratorVtable
    getter query_interface : Proc(IWRdsEnhancedFastReconnectArbitrator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsEnhancedFastReconnectArbitrator*, UInt32)
    getter release : Proc(IWRdsEnhancedFastReconnectArbitrator*, UInt32)
    getter get_session_for_enhanced_fast_reconnect : Proc(IWRdsEnhancedFastReconnectArbitrator*, Int32*, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_session_for_enhanced_fast_reconnect)
    end
  end

  @[Extern]
  struct IWRdsEnhancedFastReconnectArbitrator
    GUID = LibC::GUID.new(0x5718ae9b_u32, 0x47f2_u16, 0x499f_u16, StaticArray[0xb6_u8, 0x34_u8, 0xd8_u8, 0x17_u8, 0x5b_u8, 0xd5_u8, 0x11_u8, 0x31_u8])
    getter lpVtbl : IWRdsEnhancedFastReconnectArbitratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsEnhancedFastReconnectArbitrator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsEnhancedFastReconnectArbitrator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsEnhancedFastReconnectArbitrator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_session_for_enhanced_fast_reconnect(this : IWRdsEnhancedFastReconnectArbitrator*, pSessionIdArray : Int32*, dwSessionCount : UInt32, pResultSessionId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_session_for_enhanced_fast_reconnect.call(this, pSessionIdArray, dwSessionCount, pResultSessionId)
    end

  end

  @[Extern]
  struct IWRdsProtocolConnection2Vtable
    getter query_interface : Proc(IWRdsProtocolConnection2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolConnection2*, UInt32)
    getter release : Proc(IWRdsProtocolConnection2*, UInt32)
    getter get_logon_error_redirector : Proc(IWRdsProtocolConnection2*, Void**, Win32cr::Foundation::HRESULT)
    getter accept_connection : Proc(IWRdsProtocolConnection2*, Win32cr::Foundation::HRESULT)
    getter get_client_data : Proc(IWRdsProtocolConnection2*, Win32cr::System::RemoteDesktop::WTS_CLIENT_DATA*, Win32cr::Foundation::HRESULT)
    getter get_client_monitor_data : Proc(IWRdsProtocolConnection2*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_user_credentials : Proc(IWRdsProtocolConnection2*, Win32cr::System::RemoteDesktop::WTS_USER_CREDENTIAL*, Win32cr::Foundation::HRESULT)
    getter get_license_connection : Proc(IWRdsProtocolConnection2*, Void**, Win32cr::Foundation::HRESULT)
    getter authenticate_client_to_session : Proc(IWRdsProtocolConnection2*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter notify_session_id : Proc(IWRdsProtocolConnection2*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::HRESULT)
    getter get_input_handles : Proc(IWRdsProtocolConnection2*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HRESULT)
    getter get_video_handle : Proc(IWRdsProtocolConnection2*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HRESULT)
    getter connect_notify : Proc(IWRdsProtocolConnection2*, UInt32, Win32cr::Foundation::HRESULT)
    getter is_user_allowed_to_logon : Proc(IWRdsProtocolConnection2*, UInt32, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter session_arbitration_enumeration : Proc(IWRdsProtocolConnection2*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::BOOL, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter logon_notify : Proc(IWRdsProtocolConnection2*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*, Win32cr::Foundation::HRESULT)
    getter pre_disconnect : Proc(IWRdsProtocolConnection2*, UInt32, Win32cr::Foundation::HRESULT)
    getter disconnect_notify : Proc(IWRdsProtocolConnection2*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IWRdsProtocolConnection2*, Win32cr::Foundation::HRESULT)
    getter get_protocol_status : Proc(IWRdsProtocolConnection2*, Win32cr::System::RemoteDesktop::WTS_PROTOCOL_STATUS*, Win32cr::Foundation::HRESULT)
    getter get_last_input_time : Proc(IWRdsProtocolConnection2*, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_error_info : Proc(IWRdsProtocolConnection2*, UInt32, Win32cr::Foundation::HRESULT)
    getter create_virtual_channel : Proc(IWRdsProtocolConnection2*, Win32cr::Foundation::PSTR, Win32cr::Foundation::BOOL, UInt32, LibC::UIntPtrT*, Win32cr::Foundation::HRESULT)
    getter query_property : Proc(IWRdsProtocolConnection2*, LibC::GUID, UInt32, UInt32, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::Foundation::HRESULT)
    getter get_shadow_connection : Proc(IWRdsProtocolConnection2*, Void**, Win32cr::Foundation::HRESULT)
    getter notify_command_process_created : Proc(IWRdsProtocolConnection2*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_serialized_user_credential : Proc(IWRdsProtocolConnection2*, Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_logon_error_redirector, @accept_connection, @get_client_data, @get_client_monitor_data, @get_user_credentials, @get_license_connection, @authenticate_client_to_session, @notify_session_id, @get_input_handles, @get_video_handle, @connect_notify, @is_user_allowed_to_logon, @session_arbitration_enumeration, @logon_notify, @pre_disconnect, @disconnect_notify, @close, @get_protocol_status, @get_last_input_time, @set_error_info, @create_virtual_channel, @query_property, @get_shadow_connection, @notify_command_process_created, @get_serialized_user_credential)
    end
  end

  @[Extern]
  struct IWRdsProtocolConnection2
    GUID = LibC::GUID.new(0xc2bd9b66_u32, 0x4a76_u16, 0x4701_u16, StaticArray[0xb6_u8, 0xa3_u8, 0xbf_u8, 0xaf_u8, 0xc1_u8, 0x48_u8, 0x21_u8, 0x69_u8])
    getter lpVtbl : IWRdsProtocolConnection2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolConnection2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolConnection2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolConnection2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_logon_error_redirector(this : IWRdsProtocolConnection2*, ppLogonErrorRedir : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_logon_error_redirector.call(this, ppLogonErrorRedir)
    end
    def accept_connection(this : IWRdsProtocolConnection2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.accept_connection.call(this)
    end
    def get_client_data(this : IWRdsProtocolConnection2*, pClientData : Win32cr::System::RemoteDesktop::WTS_CLIENT_DATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_client_data.call(this, pClientData)
    end
    def get_client_monitor_data(this : IWRdsProtocolConnection2*, pNumMonitors : UInt32*, pPrimaryMonitor : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_client_monitor_data.call(this, pNumMonitors, pPrimaryMonitor)
    end
    def get_user_credentials(this : IWRdsProtocolConnection2*, pUserCreds : Win32cr::System::RemoteDesktop::WTS_USER_CREDENTIAL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_user_credentials.call(this, pUserCreds)
    end
    def get_license_connection(this : IWRdsProtocolConnection2*, ppLicenseConnection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_license_connection.call(this, ppLicenseConnection)
    end
    def authenticate_client_to_session(this : IWRdsProtocolConnection2*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authenticate_client_to_session.call(this, session_id)
    end
    def notify_session_id(this : IWRdsProtocolConnection2*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, session_handle : Win32cr::Foundation::HANDLE_PTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_id.call(this, session_id, session_handle)
    end
    def get_input_handles(this : IWRdsProtocolConnection2*, pKeyboardHandle : Win32cr::Foundation::HANDLE_PTR*, pMouseHandle : Win32cr::Foundation::HANDLE_PTR*, pBeepHandle : Win32cr::Foundation::HANDLE_PTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_handles.call(this, pKeyboardHandle, pMouseHandle, pBeepHandle)
    end
    def get_video_handle(this : IWRdsProtocolConnection2*, pVideoHandle : Win32cr::Foundation::HANDLE_PTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_video_handle.call(this, pVideoHandle)
    end
    def connect_notify(this : IWRdsProtocolConnection2*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connect_notify.call(this, session_id)
    end
    def is_user_allowed_to_logon(this : IWRdsProtocolConnection2*, session_id : UInt32, user_token : Win32cr::Foundation::HANDLE_PTR, pDomainName : Win32cr::Foundation::PWSTR, pUserName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_user_allowed_to_logon.call(this, session_id, user_token, pDomainName, pUserName)
    end
    def session_arbitration_enumeration(this : IWRdsProtocolConnection2*, hUserToken : Win32cr::Foundation::HANDLE_PTR, bSingleSessionPerUserEnabled : Win32cr::Foundation::BOOL, pSessionIdArray : UInt32*, pdwSessionIdentifierCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.session_arbitration_enumeration.call(this, hUserToken, bSingleSessionPerUserEnabled, pSessionIdArray, pdwSessionIdentifierCount)
    end
    def logon_notify(this : IWRdsProtocolConnection2*, hClientToken : Win32cr::Foundation::HANDLE_PTR, wszUserName : Win32cr::Foundation::PWSTR, wszDomainName : Win32cr::Foundation::PWSTR, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, pWRdsConnectionSettings : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.logon_notify.call(this, hClientToken, wszUserName, wszDomainName, session_id, pWRdsConnectionSettings)
    end
    def pre_disconnect(this : IWRdsProtocolConnection2*, disconnect_reason : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pre_disconnect.call(this, disconnect_reason)
    end
    def disconnect_notify(this : IWRdsProtocolConnection2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_notify.call(this)
    end
    def close(this : IWRdsProtocolConnection2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end
    def get_protocol_status(this : IWRdsProtocolConnection2*, pProtocolStatus : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_STATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_protocol_status.call(this, pProtocolStatus)
    end
    def get_last_input_time(this : IWRdsProtocolConnection2*, pLastInputTime : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_input_time.call(this, pLastInputTime)
    end
    def set_error_info(this : IWRdsProtocolConnection2*, ulError : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_error_info.call(this, ulError)
    end
    def create_virtual_channel(this : IWRdsProtocolConnection2*, szEndpointName : Win32cr::Foundation::PSTR, bStatic : Win32cr::Foundation::BOOL, requested_priority : UInt32, phChannel : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_channel.call(this, szEndpointName, bStatic, requested_priority, phChannel)
    end
    def query_property(this : IWRdsProtocolConnection2*, query_type : LibC::GUID, ulNumEntriesIn : UInt32, ulNumEntriesOut : UInt32, pPropertyEntriesIn : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, pPropertyEntriesOut : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_property.call(this, query_type, ulNumEntriesIn, ulNumEntriesOut, pPropertyEntriesIn, pPropertyEntriesOut)
    end
    def get_shadow_connection(this : IWRdsProtocolConnection2*, ppShadowConnection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_shadow_connection.call(this, ppShadowConnection)
    end
    def notify_command_process_created(this : IWRdsProtocolConnection2*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_command_process_created.call(this, session_id)
    end
    def get_serialized_user_credential(this : IWRdsProtocolConnection2*, userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_user_credential.call(this, userCredential)
    end

  end

  @[Extern]
  struct IWRdsProtocolConnection3_ExperimentalVtable
    getter query_interface : Proc(IWRdsProtocolConnection3_Experimental*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWRdsProtocolConnection3_Experimental*, UInt32)
    getter release : Proc(IWRdsProtocolConnection3_Experimental*, UInt32)
    getter get_logon_error_redirector : Proc(IWRdsProtocolConnection3_Experimental*, Void**, Win32cr::Foundation::HRESULT)
    getter accept_connection : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::Foundation::HRESULT)
    getter get_client_data : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::System::RemoteDesktop::WTS_CLIENT_DATA*, Win32cr::Foundation::HRESULT)
    getter get_client_monitor_data : Proc(IWRdsProtocolConnection3_Experimental*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_user_credentials : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::System::RemoteDesktop::WTS_USER_CREDENTIAL*, Win32cr::Foundation::HRESULT)
    getter get_license_connection : Proc(IWRdsProtocolConnection3_Experimental*, Void**, Win32cr::Foundation::HRESULT)
    getter authenticate_client_to_session : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HRESULT)
    getter notify_session_id : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::HRESULT)
    getter get_input_handles : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HRESULT)
    getter get_video_handle : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::Foundation::HANDLE_PTR*, Win32cr::Foundation::HRESULT)
    getter connect_notify : Proc(IWRdsProtocolConnection3_Experimental*, UInt32, Win32cr::Foundation::HRESULT)
    getter is_user_allowed_to_logon : Proc(IWRdsProtocolConnection3_Experimental*, UInt32, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter session_arbitration_enumeration : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::BOOL, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter logon_notify : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::Foundation::HANDLE_PTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*, Win32cr::Foundation::HRESULT)
    getter pre_disconnect : Proc(IWRdsProtocolConnection3_Experimental*, UInt32, Win32cr::Foundation::HRESULT)
    getter disconnect_notify : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::Foundation::HRESULT)
    getter get_protocol_status : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::System::RemoteDesktop::WTS_PROTOCOL_STATUS*, Win32cr::Foundation::HRESULT)
    getter get_last_input_time : Proc(IWRdsProtocolConnection3_Experimental*, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_error_info : Proc(IWRdsProtocolConnection3_Experimental*, UInt32, Win32cr::Foundation::HRESULT)
    getter create_virtual_channel : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::Foundation::PSTR, Win32cr::Foundation::BOOL, UInt32, LibC::UIntPtrT*, Win32cr::Foundation::HRESULT)
    getter query_property : Proc(IWRdsProtocolConnection3_Experimental*, LibC::GUID, UInt32, UInt32, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, Win32cr::Foundation::HRESULT)
    getter get_shadow_connection : Proc(IWRdsProtocolConnection3_Experimental*, Void**, Win32cr::Foundation::HRESULT)
    getter notify_command_process_created : Proc(IWRdsProtocolConnection3_Experimental*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_serialized_user_credential : Proc(IWRdsProtocolConnection3_Experimental*, Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**, Win32cr::Foundation::HRESULT)
    getter get_serialized_user_credential_interactively : Proc(IWRdsProtocolConnection3_Experimental*, LibC::GUID*, Win32cr::Foundation::PWSTR, Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_logon_error_redirector, @accept_connection, @get_client_data, @get_client_monitor_data, @get_user_credentials, @get_license_connection, @authenticate_client_to_session, @notify_session_id, @get_input_handles, @get_video_handle, @connect_notify, @is_user_allowed_to_logon, @session_arbitration_enumeration, @logon_notify, @pre_disconnect, @disconnect_notify, @close, @get_protocol_status, @get_last_input_time, @set_error_info, @create_virtual_channel, @query_property, @get_shadow_connection, @notify_command_process_created, @get_serialized_user_credential, @get_serialized_user_credential_interactively)
    end
  end

  @[Extern]
  struct IWRdsProtocolConnection3_Experimental
    GUID = LibC::GUID.new(0x3aa87da3_u32, 0xf60b_u16, 0x4280_u16, StaticArray[0xb3_u8, 0x85_u8, 0xf1_u8, 0xcc_u8, 0x22_u8, 0xad_u8, 0x5d_u8, 0x9f_u8])
    getter lpVtbl : IWRdsProtocolConnection3_ExperimentalVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWRdsProtocolConnection3_Experimental*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWRdsProtocolConnection3_Experimental*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWRdsProtocolConnection3_Experimental*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_logon_error_redirector(this : IWRdsProtocolConnection3_Experimental*, ppLogonErrorRedir : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_logon_error_redirector.call(this, ppLogonErrorRedir)
    end
    def accept_connection(this : IWRdsProtocolConnection3_Experimental*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.accept_connection.call(this)
    end
    def get_client_data(this : IWRdsProtocolConnection3_Experimental*, pClientData : Win32cr::System::RemoteDesktop::WTS_CLIENT_DATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_client_data.call(this, pClientData)
    end
    def get_client_monitor_data(this : IWRdsProtocolConnection3_Experimental*, pNumMonitors : UInt32*, pPrimaryMonitor : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_client_monitor_data.call(this, pNumMonitors, pPrimaryMonitor)
    end
    def get_user_credentials(this : IWRdsProtocolConnection3_Experimental*, pUserCreds : Win32cr::System::RemoteDesktop::WTS_USER_CREDENTIAL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_user_credentials.call(this, pUserCreds)
    end
    def get_license_connection(this : IWRdsProtocolConnection3_Experimental*, ppLicenseConnection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_license_connection.call(this, ppLicenseConnection)
    end
    def authenticate_client_to_session(this : IWRdsProtocolConnection3_Experimental*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authenticate_client_to_session.call(this, session_id)
    end
    def notify_session_id(this : IWRdsProtocolConnection3_Experimental*, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, session_handle : Win32cr::Foundation::HANDLE_PTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_session_id.call(this, session_id, session_handle)
    end
    def get_input_handles(this : IWRdsProtocolConnection3_Experimental*, pKeyboardHandle : Win32cr::Foundation::HANDLE_PTR*, pMouseHandle : Win32cr::Foundation::HANDLE_PTR*, pBeepHandle : Win32cr::Foundation::HANDLE_PTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_handles.call(this, pKeyboardHandle, pMouseHandle, pBeepHandle)
    end
    def get_video_handle(this : IWRdsProtocolConnection3_Experimental*, pVideoHandle : Win32cr::Foundation::HANDLE_PTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_video_handle.call(this, pVideoHandle)
    end
    def connect_notify(this : IWRdsProtocolConnection3_Experimental*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connect_notify.call(this, session_id)
    end
    def is_user_allowed_to_logon(this : IWRdsProtocolConnection3_Experimental*, session_id : UInt32, user_token : Win32cr::Foundation::HANDLE_PTR, pDomainName : Win32cr::Foundation::PWSTR, pUserName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_user_allowed_to_logon.call(this, session_id, user_token, pDomainName, pUserName)
    end
    def session_arbitration_enumeration(this : IWRdsProtocolConnection3_Experimental*, hUserToken : Win32cr::Foundation::HANDLE_PTR, bSingleSessionPerUserEnabled : Win32cr::Foundation::BOOL, pSessionIdArray : UInt32*, pdwSessionIdentifierCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.session_arbitration_enumeration.call(this, hUserToken, bSingleSessionPerUserEnabled, pSessionIdArray, pdwSessionIdentifierCount)
    end
    def logon_notify(this : IWRdsProtocolConnection3_Experimental*, hClientToken : Win32cr::Foundation::HANDLE_PTR, wszUserName : Win32cr::Foundation::PWSTR, wszDomainName : Win32cr::Foundation::PWSTR, session_id : Win32cr::System::RemoteDesktop::WTS_SESSION_ID*, pWRdsConnectionSettings : Win32cr::System::RemoteDesktop::WRDS_CONNECTION_SETTINGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.logon_notify.call(this, hClientToken, wszUserName, wszDomainName, session_id, pWRdsConnectionSettings)
    end
    def pre_disconnect(this : IWRdsProtocolConnection3_Experimental*, disconnect_reason : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pre_disconnect.call(this, disconnect_reason)
    end
    def disconnect_notify(this : IWRdsProtocolConnection3_Experimental*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect_notify.call(this)
    end
    def close(this : IWRdsProtocolConnection3_Experimental*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end
    def get_protocol_status(this : IWRdsProtocolConnection3_Experimental*, pProtocolStatus : Win32cr::System::RemoteDesktop::WTS_PROTOCOL_STATUS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_protocol_status.call(this, pProtocolStatus)
    end
    def get_last_input_time(this : IWRdsProtocolConnection3_Experimental*, pLastInputTime : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_input_time.call(this, pLastInputTime)
    end
    def set_error_info(this : IWRdsProtocolConnection3_Experimental*, ulError : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_error_info.call(this, ulError)
    end
    def create_virtual_channel(this : IWRdsProtocolConnection3_Experimental*, szEndpointName : Win32cr::Foundation::PSTR, bStatic : Win32cr::Foundation::BOOL, requested_priority : UInt32, phChannel : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_channel.call(this, szEndpointName, bStatic, requested_priority, phChannel)
    end
    def query_property(this : IWRdsProtocolConnection3_Experimental*, query_type : LibC::GUID, ulNumEntriesIn : UInt32, ulNumEntriesOut : UInt32, pPropertyEntriesIn : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*, pPropertyEntriesOut : Win32cr::System::RemoteDesktop::WTS_PROPERTY_VALUE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_property.call(this, query_type, ulNumEntriesIn, ulNumEntriesOut, pPropertyEntriesIn, pPropertyEntriesOut)
    end
    def get_shadow_connection(this : IWRdsProtocolConnection3_Experimental*, ppShadowConnection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_shadow_connection.call(this, ppShadowConnection)
    end
    def notify_command_process_created(this : IWRdsProtocolConnection3_Experimental*, session_id : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_command_process_created.call(this, session_id)
    end
    def get_serialized_user_credential(this : IWRdsProtocolConnection3_Experimental*, userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_user_credential.call(this, userCredential)
    end
    def get_serialized_user_credential_interactively(this : IWRdsProtocolConnection3_Experimental*, scenarioId : LibC::GUID*, usernameHint : Win32cr::Foundation::PWSTR, userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_serialized_user_credential_interactively.call(this, scenarioId, usernameHint, userCredential)
    end

  end

  @[Extern]
  struct IRemoteDesktopClientSettingsVtable
    getter query_interface : Proc(IRemoteDesktopClientSettings*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRemoteDesktopClientSettings*, UInt32)
    getter release : Proc(IRemoteDesktopClientSettings*, UInt32)
    getter get_type_info_count : Proc(IRemoteDesktopClientSettings*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IRemoteDesktopClientSettings*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IRemoteDesktopClientSettings*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IRemoteDesktopClientSettings*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter apply_settings : Proc(IRemoteDesktopClientSettings*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter retrieve_settings : Proc(IRemoteDesktopClientSettings*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_rdp_property : Proc(IRemoteDesktopClientSettings*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter set_rdp_property : Proc(IRemoteDesktopClientSettings*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @apply_settings, @retrieve_settings, @get_rdp_property, @set_rdp_property)
    end
  end

  @[Extern]
  struct IRemoteDesktopClientSettings
    GUID = LibC::GUID.new(0x48a0f2a7_u32, 0x2713_u16, 0x431f_u16, StaticArray[0xbb_u8, 0xac_u8, 0x6f_u8, 0x45_u8, 0x58_u8, 0xe7_u8, 0xd6_u8, 0x4d_u8])
    getter lpVtbl : IRemoteDesktopClientSettingsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRemoteDesktopClientSettings*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRemoteDesktopClientSettings*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRemoteDesktopClientSettings*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IRemoteDesktopClientSettings*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IRemoteDesktopClientSettings*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IRemoteDesktopClientSettings*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IRemoteDesktopClientSettings*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def apply_settings(this : IRemoteDesktopClientSettings*, rdpFileContents : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.apply_settings.call(this, rdpFileContents)
    end
    def retrieve_settings(this : IRemoteDesktopClientSettings*, rdpFileContents : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.retrieve_settings.call(this, rdpFileContents)
    end
    def get_rdp_property(this : IRemoteDesktopClientSettings*, propertyName : Win32cr::Foundation::BSTR, value : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_rdp_property.call(this, propertyName, value)
    end
    def set_rdp_property(this : IRemoteDesktopClientSettings*, propertyName : Win32cr::Foundation::BSTR, value : Win32cr::System::Variant::VARIANT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_rdp_property.call(this, propertyName, value)
    end

  end

  @[Extern]
  struct IRemoteDesktopClientActionsVtable
    getter query_interface : Proc(IRemoteDesktopClientActions*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRemoteDesktopClientActions*, UInt32)
    getter release : Proc(IRemoteDesktopClientActions*, UInt32)
    getter get_type_info_count : Proc(IRemoteDesktopClientActions*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IRemoteDesktopClientActions*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IRemoteDesktopClientActions*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IRemoteDesktopClientActions*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter suspend_screen_updates : Proc(IRemoteDesktopClientActions*, Win32cr::Foundation::HRESULT)
    getter resume_screen_updates : Proc(IRemoteDesktopClientActions*, Win32cr::Foundation::HRESULT)
    getter execute_remote_action : Proc(IRemoteDesktopClientActions*, Win32cr::System::RemoteDesktop::RemoteActionType, Win32cr::Foundation::HRESULT)
    getter get_snapshot : Proc(IRemoteDesktopClientActions*, Win32cr::System::RemoteDesktop::SnapshotEncodingType, Win32cr::System::RemoteDesktop::SnapshotFormatType, UInt32, UInt32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @suspend_screen_updates, @resume_screen_updates, @execute_remote_action, @get_snapshot)
    end
  end

  @[Extern]
  struct IRemoteDesktopClientActions
    GUID = LibC::GUID.new(0x7d54bc4e_u32, 0x1028_u16, 0x45d4_u16, StaticArray[0x8b_u8, 0xa_u8, 0xb9_u8, 0xb6_u8, 0xbf_u8, 0xfb_u8, 0xa1_u8, 0x76_u8])
    getter lpVtbl : IRemoteDesktopClientActionsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRemoteDesktopClientActions*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRemoteDesktopClientActions*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRemoteDesktopClientActions*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IRemoteDesktopClientActions*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IRemoteDesktopClientActions*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IRemoteDesktopClientActions*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IRemoteDesktopClientActions*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def suspend_screen_updates(this : IRemoteDesktopClientActions*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.suspend_screen_updates.call(this)
    end
    def resume_screen_updates(this : IRemoteDesktopClientActions*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume_screen_updates.call(this)
    end
    def execute_remote_action(this : IRemoteDesktopClientActions*, remoteAction : Win32cr::System::RemoteDesktop::RemoteActionType) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.execute_remote_action.call(this, remoteAction)
    end
    def get_snapshot(this : IRemoteDesktopClientActions*, snapshotEncoding : Win32cr::System::RemoteDesktop::SnapshotEncodingType, snapshotFormat : Win32cr::System::RemoteDesktop::SnapshotFormatType, snapshotWidth : UInt32, snapshotHeight : UInt32, snapshotData : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_snapshot.call(this, snapshotEncoding, snapshotFormat, snapshotWidth, snapshotHeight, snapshotData)
    end

  end

  @[Extern]
  struct IRemoteDesktopClientTouchPointerVtable
    getter query_interface : Proc(IRemoteDesktopClientTouchPointer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRemoteDesktopClientTouchPointer*, UInt32)
    getter release : Proc(IRemoteDesktopClientTouchPointer*, UInt32)
    getter get_type_info_count : Proc(IRemoteDesktopClientTouchPointer*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IRemoteDesktopClientTouchPointer*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IRemoteDesktopClientTouchPointer*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IRemoteDesktopClientTouchPointer*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter put_Enabled : Proc(IRemoteDesktopClientTouchPointer*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter get_Enabled : Proc(IRemoteDesktopClientTouchPointer*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter put_EventsEnabled : Proc(IRemoteDesktopClientTouchPointer*, Win32cr::Foundation::VARIANT_BOOL, Win32cr::Foundation::HRESULT)
    getter get_EventsEnabled : Proc(IRemoteDesktopClientTouchPointer*, Win32cr::Foundation::VARIANT_BOOL*, Win32cr::Foundation::HRESULT)
    getter put_PointerSpeed : Proc(IRemoteDesktopClientTouchPointer*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_PointerSpeed : Proc(IRemoteDesktopClientTouchPointer*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @put_Enabled, @get_Enabled, @put_EventsEnabled, @get_EventsEnabled, @put_PointerSpeed, @get_PointerSpeed)
    end
  end

  @[Extern]
  struct IRemoteDesktopClientTouchPointer
    GUID = LibC::GUID.new(0x260ec22d_u32, 0x8cbc_u16, 0x44b5_u16, StaticArray[0x9e_u8, 0x88_u8, 0x2a_u8, 0x37_u8, 0xf6_u8, 0xc9_u8, 0x3a_u8, 0xe9_u8])
    getter lpVtbl : IRemoteDesktopClientTouchPointerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRemoteDesktopClientTouchPointer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRemoteDesktopClientTouchPointer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRemoteDesktopClientTouchPointer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IRemoteDesktopClientTouchPointer*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IRemoteDesktopClientTouchPointer*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IRemoteDesktopClientTouchPointer*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IRemoteDesktopClientTouchPointer*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def put_Enabled(this : IRemoteDesktopClientTouchPointer*, enabled : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Enabled.call(this, enabled)
    end
    def get_Enabled(this : IRemoteDesktopClientTouchPointer*, enabled : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Enabled.call(this, enabled)
    end
    def put_EventsEnabled(this : IRemoteDesktopClientTouchPointer*, eventsEnabled : Win32cr::Foundation::VARIANT_BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventsEnabled.call(this, eventsEnabled)
    end
    def get_EventsEnabled(this : IRemoteDesktopClientTouchPointer*, eventsEnabled : Win32cr::Foundation::VARIANT_BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventsEnabled.call(this, eventsEnabled)
    end
    def put_PointerSpeed(this : IRemoteDesktopClientTouchPointer*, pointerSpeed : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_PointerSpeed.call(this, pointerSpeed)
    end
    def get_PointerSpeed(this : IRemoteDesktopClientTouchPointer*, pointerSpeed : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PointerSpeed.call(this, pointerSpeed)
    end

  end

  @[Extern]
  struct IRemoteDesktopClientVtable
    getter query_interface : Proc(IRemoteDesktopClient*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRemoteDesktopClient*, UInt32)
    getter release : Proc(IRemoteDesktopClient*, UInt32)
    getter get_type_info_count : Proc(IRemoteDesktopClient*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IRemoteDesktopClient*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IRemoteDesktopClient*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IRemoteDesktopClient*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter connect : Proc(IRemoteDesktopClient*, Win32cr::Foundation::HRESULT)
    getter disconnect : Proc(IRemoteDesktopClient*, Win32cr::Foundation::HRESULT)
    getter reconnect : Proc(IRemoteDesktopClient*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter get_Settings : Proc(IRemoteDesktopClient*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Actions : Proc(IRemoteDesktopClient*, Void**, Win32cr::Foundation::HRESULT)
    getter get_TouchPointer : Proc(IRemoteDesktopClient*, Void**, Win32cr::Foundation::HRESULT)
    getter delete_saved_credentials : Proc(IRemoteDesktopClient*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter update_session_display_settings : Proc(IRemoteDesktopClient*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter attachEvent : Proc(IRemoteDesktopClient*, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    getter detachEvent : Proc(IRemoteDesktopClient*, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @connect, @disconnect, @reconnect, @get_Settings, @get_Actions, @get_TouchPointer, @delete_saved_credentials, @update_session_display_settings, @attachEvent, @detachEvent)
    end
  end

  @[Extern]
  struct IRemoteDesktopClient
    GUID = LibC::GUID.new(0x57d25668_u32, 0x625a_u16, 0x4905_u16, StaticArray[0xbe_u8, 0x4e_u8, 0x30_u8, 0x4c_u8, 0xaa_u8, 0x13_u8, 0xf8_u8, 0x9c_u8])
    getter lpVtbl : IRemoteDesktopClientVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRemoteDesktopClient*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRemoteDesktopClient*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRemoteDesktopClient*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IRemoteDesktopClient*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IRemoteDesktopClient*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IRemoteDesktopClient*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IRemoteDesktopClient*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def connect(this : IRemoteDesktopClient*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connect.call(this)
    end
    def disconnect(this : IRemoteDesktopClient*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disconnect.call(this)
    end
    def reconnect(this : IRemoteDesktopClient*, width : UInt32, height : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reconnect.call(this, width, height)
    end
    def get_Settings(this : IRemoteDesktopClient*, settings : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Settings.call(this, settings)
    end
    def get_Actions(this : IRemoteDesktopClient*, actions : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Actions.call(this, actions)
    end
    def get_TouchPointer(this : IRemoteDesktopClient*, touchPointer : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TouchPointer.call(this, touchPointer)
    end
    def delete_saved_credentials(this : IRemoteDesktopClient*, serverName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_saved_credentials.call(this, serverName)
    end
    def update_session_display_settings(this : IRemoteDesktopClient*, width : UInt32, height : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_session_display_settings.call(this, width, height)
    end
    def attachEvent(this : IRemoteDesktopClient*, eventName : Win32cr::Foundation::BSTR, callback : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.attachEvent.call(this, eventName, callback)
    end
    def detachEvent(this : IRemoteDesktopClient*, eventName : Win32cr::Foundation::BSTR, callback : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.detachEvent.call(this, eventName, callback)
    end

  end

  @[Extern]
  struct IRemoteSystemAdditionalInfoProviderVtable
    getter query_interface : Proc(IRemoteSystemAdditionalInfoProvider*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRemoteSystemAdditionalInfoProvider*, UInt32)
    getter release : Proc(IRemoteSystemAdditionalInfoProvider*, UInt32)
    getter get_additional_info : Proc(IRemoteSystemAdditionalInfoProvider*, Win32cr::System::WinRT::HSTRING*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_additional_info)
    end
  end

  @[Extern]
  struct IRemoteSystemAdditionalInfoProvider
    GUID = LibC::GUID.new(0xeeaa3d5f_u32, 0xec63_u16, 0x4d27_u16, StaticArray[0xaf_u8, 0x38_u8, 0xe8_u8, 0x6b_u8, 0x1d_u8, 0x72_u8, 0x92_u8, 0xcb_u8])
    getter lpVtbl : IRemoteSystemAdditionalInfoProviderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRemoteSystemAdditionalInfoProvider*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRemoteSystemAdditionalInfoProvider*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRemoteSystemAdditionalInfoProvider*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_additional_info(this : IRemoteSystemAdditionalInfoProvider*, deduplicationId : Win32cr::System::WinRT::HSTRING*, riid : LibC::GUID*, mapView : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_additional_info.call(this, deduplicationId, riid, mapView)
    end

  end

  def wTSStopRemoteControlSession(logon_id : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSStopRemoteControlSession(logon_id), "wtsapi32.dll"
    {% end %}
  end

  def wTSStartRemoteControlSessionW(pTargetServerName : Win32cr::Foundation::PWSTR, target_logon_id : UInt32, hotkey_vk : UInt8, hotkey_modifiers : UInt16) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSStartRemoteControlSessionW(pTargetServerName, target_logon_id, hotkey_vk, hotkey_modifiers), "wtsapi32.dll"
    {% end %}
  end

  def wTSStartRemoteControlSessionA(pTargetServerName : Win32cr::Foundation::PSTR, target_logon_id : UInt32, hotkey_vk : UInt8, hotkey_modifiers : UInt16) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSStartRemoteControlSessionA(pTargetServerName, target_logon_id, hotkey_vk, hotkey_modifiers), "wtsapi32.dll"
    {% end %}
  end

  def wTSConnectSessionA(logon_id : UInt32, target_logon_id : UInt32, pPassword : Win32cr::Foundation::PSTR, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSConnectSessionA(logon_id, target_logon_id, pPassword, bWait), "wtsapi32.dll"
    {% end %}
  end

  def wTSConnectSessionW(logon_id : UInt32, target_logon_id : UInt32, pPassword : Win32cr::Foundation::PWSTR, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSConnectSessionW(logon_id, target_logon_id, pPassword, bWait), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateServersW(pDomainName : Win32cr::Foundation::PWSTR, reserved : UInt32, version : UInt32, ppServerInfo : Win32cr::System::RemoteDesktop::WTS_SERVER_INFOW**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateServersW(pDomainName, reserved, version, ppServerInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateServersA(pDomainName : Win32cr::Foundation::PSTR, reserved : UInt32, version : UInt32, ppServerInfo : Win32cr::System::RemoteDesktop::WTS_SERVER_INFOA**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateServersA(pDomainName, reserved, version, ppServerInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSOpenServerW(pServerName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSOpenServerW(pServerName), "wtsapi32.dll"
    {% end %}
  end

  def wTSOpenServerA(pServerName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSOpenServerA(pServerName), "wtsapi32.dll"
    {% end %}
  end

  def wTSOpenServerExW(pServerName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSOpenServerExW(pServerName), "wtsapi32.dll"
    {% end %}
  end

  def wTSOpenServerExA(pServerName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSOpenServerExA(pServerName), "wtsapi32.dll"
    {% end %}
  end

  def wTSCloseServer(hServer : Win32cr::Foundation::HANDLE) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCloseServer(hServer), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateSessionsW(hServer : Win32cr::Foundation::HANDLE, reserved : UInt32, version : UInt32, ppSessionInfo : Win32cr::System::RemoteDesktop::WTS_SESSION_INFOW**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateSessionsW(hServer, reserved, version, ppSessionInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateSessionsA(hServer : Win32cr::Foundation::HANDLE, reserved : UInt32, version : UInt32, ppSessionInfo : Win32cr::System::RemoteDesktop::WTS_SESSION_INFOA**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateSessionsA(hServer, reserved, version, ppSessionInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateSessionsExW(hServer : Win32cr::Foundation::HANDLE, pLevel : UInt32*, filter : UInt32, ppSessionInfo : Win32cr::System::RemoteDesktop::WTS_SESSION_INFO_1W**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateSessionsExW(hServer, pLevel, filter, ppSessionInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateSessionsExA(hServer : Win32cr::Foundation::HANDLE, pLevel : UInt32*, filter : UInt32, ppSessionInfo : Win32cr::System::RemoteDesktop::WTS_SESSION_INFO_1A**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateSessionsExA(hServer, pLevel, filter, ppSessionInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateProcessesW(hServer : Win32cr::Foundation::HANDLE, reserved : UInt32, version : UInt32, ppProcessInfo : Win32cr::System::RemoteDesktop::WTS_PROCESS_INFOW**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateProcessesW(hServer, reserved, version, ppProcessInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateProcessesA(hServer : Win32cr::Foundation::HANDLE, reserved : UInt32, version : UInt32, ppProcessInfo : Win32cr::System::RemoteDesktop::WTS_PROCESS_INFOA**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateProcessesA(hServer, reserved, version, ppProcessInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSTerminateProcess(hServer : Win32cr::Foundation::HANDLE, process_id : UInt32, exit_code : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSTerminateProcess(hServer, process_id, exit_code), "wtsapi32.dll"
    {% end %}
  end

  def wTSQuerySessionInformationW(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, wts_info_class : Win32cr::System::RemoteDesktop::WTS_INFO_CLASS, ppBuffer : Win32cr::Foundation::PWSTR*, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSQuerySessionInformationW(hServer, session_id, wts_info_class, ppBuffer, pBytesReturned), "wtsapi32.dll"
    {% end %}
  end

  def wTSQuerySessionInformationA(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, wts_info_class : Win32cr::System::RemoteDesktop::WTS_INFO_CLASS, ppBuffer : Win32cr::Foundation::PSTR*, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSQuerySessionInformationA(hServer, session_id, wts_info_class, ppBuffer, pBytesReturned), "wtsapi32.dll"
    {% end %}
  end

  def wTSQueryUserConfigW(pServerName : Win32cr::Foundation::PWSTR, pUserName : Win32cr::Foundation::PWSTR, wts_config_class : Win32cr::System::RemoteDesktop::WTS_CONFIG_CLASS, ppBuffer : Win32cr::Foundation::PWSTR*, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSQueryUserConfigW(pServerName, pUserName, wts_config_class, ppBuffer, pBytesReturned), "wtsapi32.dll"
    {% end %}
  end

  def wTSQueryUserConfigA(pServerName : Win32cr::Foundation::PSTR, pUserName : Win32cr::Foundation::PSTR, wts_config_class : Win32cr::System::RemoteDesktop::WTS_CONFIG_CLASS, ppBuffer : Win32cr::Foundation::PSTR*, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSQueryUserConfigA(pServerName, pUserName, wts_config_class, ppBuffer, pBytesReturned), "wtsapi32.dll"
    {% end %}
  end

  def wTSSetUserConfigW(pServerName : Win32cr::Foundation::PWSTR, pUserName : Win32cr::Foundation::PWSTR, wts_config_class : Win32cr::System::RemoteDesktop::WTS_CONFIG_CLASS, pBuffer : Win32cr::Foundation::PWSTR, data_length : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSSetUserConfigW(pServerName, pUserName, wts_config_class, pBuffer, data_length), "wtsapi32.dll"
    {% end %}
  end

  def wTSSetUserConfigA(pServerName : Win32cr::Foundation::PSTR, pUserName : Win32cr::Foundation::PSTR, wts_config_class : Win32cr::System::RemoteDesktop::WTS_CONFIG_CLASS, pBuffer : Win32cr::Foundation::PSTR, data_length : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSSetUserConfigA(pServerName, pUserName, wts_config_class, pBuffer, data_length), "wtsapi32.dll"
    {% end %}
  end

  def wTSSendMessageW(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, pTitle : Win32cr::Foundation::PWSTR, title_length : UInt32, pMessage : Win32cr::Foundation::PWSTR, message_length : UInt32, style : Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_STYLE, timeout : UInt32, pResponse : Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_RESULT*, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSSendMessageW(hServer, session_id, pTitle, title_length, pMessage, message_length, style, timeout, pResponse, bWait), "wtsapi32.dll"
    {% end %}
  end

  def wTSSendMessageA(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, pTitle : Win32cr::Foundation::PSTR, title_length : UInt32, pMessage : Win32cr::Foundation::PSTR, message_length : UInt32, style : Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_STYLE, timeout : UInt32, pResponse : Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_RESULT*, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSSendMessageA(hServer, session_id, pTitle, title_length, pMessage, message_length, style, timeout, pResponse, bWait), "wtsapi32.dll"
    {% end %}
  end

  def wTSDisconnectSession(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSDisconnectSession(hServer, session_id, bWait), "wtsapi32.dll"
    {% end %}
  end

  def wTSLogoffSession(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSLogoffSession(hServer, session_id, bWait), "wtsapi32.dll"
    {% end %}
  end

  def wTSShutdownSystem(hServer : Win32cr::Foundation::HANDLE, shutdown_flag : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSShutdownSystem(hServer, shutdown_flag), "wtsapi32.dll"
    {% end %}
  end

  def wTSWaitSystemEvent(hServer : Win32cr::Foundation::HANDLE, event_mask : UInt32, pEventFlags : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSWaitSystemEvent(hServer, event_mask, pEventFlags), "wtsapi32.dll"
    {% end %}
  end

  def wTSVirtualChannelOpen(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, pVirtualName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSVirtualChannelOpen(hServer, session_id, pVirtualName), "wtsapi32.dll"
    {% end %}
  end

  def wTSVirtualChannelOpenEx(session_id : UInt32, pVirtualName : Win32cr::Foundation::PSTR, flags : UInt32) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSVirtualChannelOpenEx(session_id, pVirtualName, flags), "wtsapi32.dll"
    {% end %}
  end

  def wTSVirtualChannelClose(hChannelHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSVirtualChannelClose(hChannelHandle), "wtsapi32.dll"
    {% end %}
  end

  def wTSVirtualChannelRead(hChannelHandle : Win32cr::Foundation::HANDLE, time_out : UInt32, buffer : Win32cr::Foundation::PSTR, buffer_size : UInt32, pBytesRead : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSVirtualChannelRead(hChannelHandle, time_out, buffer, buffer_size, pBytesRead), "wtsapi32.dll"
    {% end %}
  end

  def wTSVirtualChannelWrite(hChannelHandle : Win32cr::Foundation::HANDLE, buffer : Win32cr::Foundation::PSTR, length : UInt32, pBytesWritten : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSVirtualChannelWrite(hChannelHandle, buffer, length, pBytesWritten), "wtsapi32.dll"
    {% end %}
  end

  def wTSVirtualChannelPurgeInput(hChannelHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSVirtualChannelPurgeInput(hChannelHandle), "wtsapi32.dll"
    {% end %}
  end

  def wTSVirtualChannelPurgeOutput(hChannelHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSVirtualChannelPurgeOutput(hChannelHandle), "wtsapi32.dll"
    {% end %}
  end

  def wTSVirtualChannelQuery(hChannelHandle : Win32cr::Foundation::HANDLE, param1 : Win32cr::System::RemoteDesktop::WTS_VIRTUAL_CLASS, ppBuffer : Void**, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSVirtualChannelQuery(hChannelHandle, param1, ppBuffer, pBytesReturned), "wtsapi32.dll"
    {% end %}
  end

  def wTSFreeMemory(pMemory : Void*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSFreeMemory(pMemory), "wtsapi32.dll"
    {% end %}
  end

  def wTSRegisterSessionNotification(hWnd : Win32cr::Foundation::HWND, dwFlags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSRegisterSessionNotification(hWnd, dwFlags), "wtsapi32.dll"
    {% end %}
  end

  def wTSUnRegisterSessionNotification(hWnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSUnRegisterSessionNotification(hWnd), "wtsapi32.dll"
    {% end %}
  end

  def wTSRegisterSessionNotificationEx(hServer : Win32cr::Foundation::HANDLE, hWnd : Win32cr::Foundation::HWND, dwFlags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSRegisterSessionNotificationEx(hServer, hWnd, dwFlags), "wtsapi32.dll"
    {% end %}
  end

  def wTSUnRegisterSessionNotificationEx(hServer : Win32cr::Foundation::HANDLE, hWnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSUnRegisterSessionNotificationEx(hServer, hWnd), "wtsapi32.dll"
    {% end %}
  end

  def wTSQueryUserToken(session_id : UInt32, phToken : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSQueryUserToken(session_id, phToken), "wtsapi32.dll"
    {% end %}
  end

  def wTSFreeMemoryExW(wts_type_class : Win32cr::System::RemoteDesktop::WTS_TYPE_CLASS, pMemory : Void*, number_of_entries : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSFreeMemoryExW(wts_type_class, pMemory, number_of_entries), "wtsapi32.dll"
    {% end %}
  end

  def wTSFreeMemoryExA(wts_type_class : Win32cr::System::RemoteDesktop::WTS_TYPE_CLASS, pMemory : Void*, number_of_entries : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSFreeMemoryExA(wts_type_class, pMemory, number_of_entries), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateProcessesExW(hServer : Win32cr::Foundation::HANDLE, pLevel : UInt32*, session_id : UInt32, ppProcessInfo : Win32cr::Foundation::PWSTR*, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateProcessesExW(hServer, pLevel, session_id, ppProcessInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateProcessesExA(hServer : Win32cr::Foundation::HANDLE, pLevel : UInt32*, session_id : UInt32, ppProcessInfo : Win32cr::Foundation::PSTR*, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateProcessesExA(hServer, pLevel, session_id, ppProcessInfo, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateListenersW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListeners : UInt16**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateListenersW(hServer, pReserved, reserved, pListeners, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnumerateListenersA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListeners : Int8**, pCount : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnumerateListenersA(hServer, pReserved, reserved, pListeners, pCount), "wtsapi32.dll"
    {% end %}
  end

  def wTSQueryListenerConfigW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PWSTR, pBuffer : Win32cr::System::RemoteDesktop::WTSLISTENERCONFIGW*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSQueryListenerConfigW(hServer, pReserved, reserved, pListenerName, pBuffer), "wtsapi32.dll"
    {% end %}
  end

  def wTSQueryListenerConfigA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PSTR, pBuffer : Win32cr::System::RemoteDesktop::WTSLISTENERCONFIGA*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSQueryListenerConfigA(hServer, pReserved, reserved, pListenerName, pBuffer), "wtsapi32.dll"
    {% end %}
  end

  def wTSCreateListenerW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PWSTR, pBuffer : Win32cr::System::RemoteDesktop::WTSLISTENERCONFIGW*, flag : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCreateListenerW(hServer, pReserved, reserved, pListenerName, pBuffer, flag), "wtsapi32.dll"
    {% end %}
  end

  def wTSCreateListenerA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PSTR, pBuffer : Win32cr::System::RemoteDesktop::WTSLISTENERCONFIGA*, flag : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCreateListenerA(hServer, pReserved, reserved, pListenerName, pBuffer, flag), "wtsapi32.dll"
    {% end %}
  end

  def wTSSetListenerSecurityW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PWSTR, security_information : Win32cr::Security::OBJECT_SECURITY_INFORMATION, pSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSSetListenerSecurityW(hServer, pReserved, reserved, pListenerName, security_information, pSecurityDescriptor), "wtsapi32.dll"
    {% end %}
  end

  def wTSSetListenerSecurityA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PSTR, security_information : Win32cr::Security::OBJECT_SECURITY_INFORMATION, pSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSSetListenerSecurityA(hServer, pReserved, reserved, pListenerName, security_information, pSecurityDescriptor), "wtsapi32.dll"
    {% end %}
  end

  def wTSGetListenerSecurityW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PWSTR, security_information : Win32cr::Security::OBJECT_SECURITY_INFORMATION, pSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR, nLength : UInt32, lpnLengthNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSGetListenerSecurityW(hServer, pReserved, reserved, pListenerName, security_information, pSecurityDescriptor, nLength, lpnLengthNeeded), "wtsapi32.dll"
    {% end %}
  end

  def wTSGetListenerSecurityA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PSTR, security_information : Win32cr::Security::OBJECT_SECURITY_INFORMATION, pSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR, nLength : UInt32, lpnLengthNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSGetListenerSecurityA(hServer, pReserved, reserved, pListenerName, security_information, pSecurityDescriptor, nLength, lpnLengthNeeded), "wtsapi32.dll"
    {% end %}
  end

  def wTSCloudAuthOpen(activityId : LibC::GUID*) : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCloudAuthOpen(activityId), "wtsapi32.dll"
    {% end %}
  end

  def wTSCloudAuthClose(cloudAuthHandle : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCloudAuthClose(cloudAuthHandle), "wtsapi32.dll"
    {% end %}
  end

  def wTSCloudAuthGetServerNonce(cloudAuthHandle : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE, serverNonce : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCloudAuthGetServerNonce(cloudAuthHandle, serverNonce), "wtsapi32.dll"
    {% end %}
  end

  def wTSCloudAuthConvertAssertionToSerializedUserCredential(cloudAuthHandle : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE, assertion : Win32cr::Foundation::PSTR, assertionLength : UInt32, resourceId : Win32cr::Foundation::PWSTR, userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCloudAuthConvertAssertionToSerializedUserCredential(cloudAuthHandle, assertion, assertionLength, resourceId, userCredential), "wtsapi32.dll"
    {% end %}
  end

  def wTSCloudAuthNetworkLogonWithSerializedCredential(cloudAuthHandle : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE, userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL*, token : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCloudAuthNetworkLogonWithSerializedCredential(cloudAuthHandle, userCredential, token), "wtsapi32.dll"
    {% end %}
  end

  def wTSCloudAuthDuplicateSerializedUserCredential(userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL*, duplicatedUserCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSCloudAuthDuplicateSerializedUserCredential(userCredential, duplicatedUserCredential), "wtsapi32.dll"
    {% end %}
  end

  def wTSEnableChildSessions(bEnable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSEnableChildSessions(bEnable), "wtsapi32.dll"
    {% end %}
  end

  def wTSIsChildSessionsEnabled(pbEnabled : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSIsChildSessionsEnabled(pbEnabled), "wtsapi32.dll"
    {% end %}
  end

  def wTSGetChildSessionId(pSessionId : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSGetChildSessionId(pSessionId), "wtsapi32.dll"
    {% end %}
  end

  def wTSActiveSessionExists(pbActiveSessionExists : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSActiveSessionExists(pbActiveSessionExists), "wtsapi32.dll"
    {% end %}
  end

  def wTSSetRenderHint(pRenderHintID : UInt64*, hwndOwner : Win32cr::Foundation::HWND, renderHintType : UInt32, cbHintDataLength : UInt32, pHintData : UInt8*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSSetRenderHint(pRenderHintID, hwndOwner, renderHintType, cbHintDataLength, pHintData), "wtsapi32.dll"
    {% end %}
  end

  def processIdToSessionId(dwProcessId : UInt32, pSessionId : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ProcessIdToSessionId(dwProcessId, pSessionId), "kernel32.dll"
    {% end %}
  end

  def wTSGetActiveConsoleSessionId : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTSGetActiveConsoleSessionId, "kernel32.dll"
    {% end %}
  end

  @[Link("wtsapi32")]
  @[Link("kernel32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun WTSStopRemoteControlSession(logon_id : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSStartRemoteControlSessionW(pTargetServerName : Win32cr::Foundation::PWSTR, target_logon_id : UInt32, hotkey_vk : UInt8, hotkey_modifiers : UInt16) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSStartRemoteControlSessionA(pTargetServerName : Win32cr::Foundation::PSTR, target_logon_id : UInt32, hotkey_vk : UInt8, hotkey_modifiers : UInt16) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSConnectSessionA(logon_id : UInt32, target_logon_id : UInt32, pPassword : Win32cr::Foundation::PSTR, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSConnectSessionW(logon_id : UInt32, target_logon_id : UInt32, pPassword : Win32cr::Foundation::PWSTR, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateServersW(pDomainName : Win32cr::Foundation::PWSTR, reserved : UInt32, version : UInt32, ppServerInfo : Win32cr::System::RemoteDesktop::WTS_SERVER_INFOW**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateServersA(pDomainName : Win32cr::Foundation::PSTR, reserved : UInt32, version : UInt32, ppServerInfo : Win32cr::System::RemoteDesktop::WTS_SERVER_INFOA**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSOpenServerW(pServerName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun WTSOpenServerA(pServerName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun WTSOpenServerExW(pServerName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun WTSOpenServerExA(pServerName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun WTSCloseServer(hServer : Win32cr::Foundation::HANDLE) : Void

    # :nodoc:
    fun WTSEnumerateSessionsW(hServer : Win32cr::Foundation::HANDLE, reserved : UInt32, version : UInt32, ppSessionInfo : Win32cr::System::RemoteDesktop::WTS_SESSION_INFOW**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateSessionsA(hServer : Win32cr::Foundation::HANDLE, reserved : UInt32, version : UInt32, ppSessionInfo : Win32cr::System::RemoteDesktop::WTS_SESSION_INFOA**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateSessionsExW(hServer : Win32cr::Foundation::HANDLE, pLevel : UInt32*, filter : UInt32, ppSessionInfo : Win32cr::System::RemoteDesktop::WTS_SESSION_INFO_1W**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateSessionsExA(hServer : Win32cr::Foundation::HANDLE, pLevel : UInt32*, filter : UInt32, ppSessionInfo : Win32cr::System::RemoteDesktop::WTS_SESSION_INFO_1A**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateProcessesW(hServer : Win32cr::Foundation::HANDLE, reserved : UInt32, version : UInt32, ppProcessInfo : Win32cr::System::RemoteDesktop::WTS_PROCESS_INFOW**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateProcessesA(hServer : Win32cr::Foundation::HANDLE, reserved : UInt32, version : UInt32, ppProcessInfo : Win32cr::System::RemoteDesktop::WTS_PROCESS_INFOA**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSTerminateProcess(hServer : Win32cr::Foundation::HANDLE, process_id : UInt32, exit_code : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSQuerySessionInformationW(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, wts_info_class : Win32cr::System::RemoteDesktop::WTS_INFO_CLASS, ppBuffer : Win32cr::Foundation::PWSTR*, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSQuerySessionInformationA(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, wts_info_class : Win32cr::System::RemoteDesktop::WTS_INFO_CLASS, ppBuffer : Win32cr::Foundation::PSTR*, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSQueryUserConfigW(pServerName : Win32cr::Foundation::PWSTR, pUserName : Win32cr::Foundation::PWSTR, wts_config_class : Win32cr::System::RemoteDesktop::WTS_CONFIG_CLASS, ppBuffer : Win32cr::Foundation::PWSTR*, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSQueryUserConfigA(pServerName : Win32cr::Foundation::PSTR, pUserName : Win32cr::Foundation::PSTR, wts_config_class : Win32cr::System::RemoteDesktop::WTS_CONFIG_CLASS, ppBuffer : Win32cr::Foundation::PSTR*, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSSetUserConfigW(pServerName : Win32cr::Foundation::PWSTR, pUserName : Win32cr::Foundation::PWSTR, wts_config_class : Win32cr::System::RemoteDesktop::WTS_CONFIG_CLASS, pBuffer : Win32cr::Foundation::PWSTR, data_length : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSSetUserConfigA(pServerName : Win32cr::Foundation::PSTR, pUserName : Win32cr::Foundation::PSTR, wts_config_class : Win32cr::System::RemoteDesktop::WTS_CONFIG_CLASS, pBuffer : Win32cr::Foundation::PSTR, data_length : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSSendMessageW(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, pTitle : Win32cr::Foundation::PWSTR, title_length : UInt32, pMessage : Win32cr::Foundation::PWSTR, message_length : UInt32, style : Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_STYLE, timeout : UInt32, pResponse : Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_RESULT*, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSSendMessageA(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, pTitle : Win32cr::Foundation::PSTR, title_length : UInt32, pMessage : Win32cr::Foundation::PSTR, message_length : UInt32, style : Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_STYLE, timeout : UInt32, pResponse : Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_RESULT*, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSDisconnectSession(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSLogoffSession(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, bWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSShutdownSystem(hServer : Win32cr::Foundation::HANDLE, shutdown_flag : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSWaitSystemEvent(hServer : Win32cr::Foundation::HANDLE, event_mask : UInt32, pEventFlags : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSVirtualChannelOpen(hServer : Win32cr::Foundation::HANDLE, session_id : UInt32, pVirtualName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun WTSVirtualChannelOpenEx(session_id : UInt32, pVirtualName : Win32cr::Foundation::PSTR, flags : UInt32) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun WTSVirtualChannelClose(hChannelHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSVirtualChannelRead(hChannelHandle : Win32cr::Foundation::HANDLE, time_out : UInt32, buffer : Win32cr::Foundation::PSTR, buffer_size : UInt32, pBytesRead : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSVirtualChannelWrite(hChannelHandle : Win32cr::Foundation::HANDLE, buffer : Win32cr::Foundation::PSTR, length : UInt32, pBytesWritten : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSVirtualChannelPurgeInput(hChannelHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSVirtualChannelPurgeOutput(hChannelHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSVirtualChannelQuery(hChannelHandle : Win32cr::Foundation::HANDLE, param1 : Win32cr::System::RemoteDesktop::WTS_VIRTUAL_CLASS, ppBuffer : Void**, pBytesReturned : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSFreeMemory(pMemory : Void*) : Void

    # :nodoc:
    fun WTSRegisterSessionNotification(hWnd : Win32cr::Foundation::HWND, dwFlags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSUnRegisterSessionNotification(hWnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSRegisterSessionNotificationEx(hServer : Win32cr::Foundation::HANDLE, hWnd : Win32cr::Foundation::HWND, dwFlags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSUnRegisterSessionNotificationEx(hServer : Win32cr::Foundation::HANDLE, hWnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSQueryUserToken(session_id : UInt32, phToken : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSFreeMemoryExW(wts_type_class : Win32cr::System::RemoteDesktop::WTS_TYPE_CLASS, pMemory : Void*, number_of_entries : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSFreeMemoryExA(wts_type_class : Win32cr::System::RemoteDesktop::WTS_TYPE_CLASS, pMemory : Void*, number_of_entries : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateProcessesExW(hServer : Win32cr::Foundation::HANDLE, pLevel : UInt32*, session_id : UInt32, ppProcessInfo : Win32cr::Foundation::PWSTR*, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateProcessesExA(hServer : Win32cr::Foundation::HANDLE, pLevel : UInt32*, session_id : UInt32, ppProcessInfo : Win32cr::Foundation::PSTR*, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateListenersW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListeners : UInt16**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnumerateListenersA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListeners : Int8**, pCount : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSQueryListenerConfigW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PWSTR, pBuffer : Win32cr::System::RemoteDesktop::WTSLISTENERCONFIGW*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSQueryListenerConfigA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PSTR, pBuffer : Win32cr::System::RemoteDesktop::WTSLISTENERCONFIGA*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSCreateListenerW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PWSTR, pBuffer : Win32cr::System::RemoteDesktop::WTSLISTENERCONFIGW*, flag : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSCreateListenerA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PSTR, pBuffer : Win32cr::System::RemoteDesktop::WTSLISTENERCONFIGA*, flag : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSSetListenerSecurityW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PWSTR, security_information : Win32cr::Security::OBJECT_SECURITY_INFORMATION, pSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSSetListenerSecurityA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PSTR, security_information : Win32cr::Security::OBJECT_SECURITY_INFORMATION, pSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSGetListenerSecurityW(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PWSTR, security_information : Win32cr::Security::OBJECT_SECURITY_INFORMATION, pSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR, nLength : UInt32, lpnLengthNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSGetListenerSecurityA(hServer : Win32cr::Foundation::HANDLE, pReserved : Void*, reserved : UInt32, pListenerName : Win32cr::Foundation::PSTR, security_information : Win32cr::Security::OBJECT_SECURITY_INFORMATION, pSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR, nLength : UInt32, lpnLengthNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSCloudAuthOpen(activityId : LibC::GUID*) : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE

    # :nodoc:
    fun WTSCloudAuthClose(cloudAuthHandle : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE) : Void

    # :nodoc:
    fun WTSCloudAuthGetServerNonce(cloudAuthHandle : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE, serverNonce : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSCloudAuthConvertAssertionToSerializedUserCredential(cloudAuthHandle : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE, assertion : Win32cr::Foundation::PSTR, assertionLength : UInt32, resourceId : Win32cr::Foundation::PWSTR, userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSCloudAuthNetworkLogonWithSerializedCredential(cloudAuthHandle : Win32cr::System::RemoteDesktop::WTS_CLOUD_AUTH_HANDLE, userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL*, token : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSCloudAuthDuplicateSerializedUserCredential(userCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL*, duplicatedUserCredential : Win32cr::System::RemoteDesktop::WTS_SERIALIZED_USER_CREDENTIAL**) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSEnableChildSessions(bEnable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSIsChildSessionsEnabled(pbEnabled : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSGetChildSessionId(pSessionId : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSActiveSessionExists(pbActiveSessionExists : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSSetRenderHint(pRenderHintID : UInt64*, hwndOwner : Win32cr::Foundation::HWND, renderHintType : UInt32, cbHintDataLength : UInt32, pHintData : UInt8*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun ProcessIdToSessionId(dwProcessId : UInt32, pSessionId : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTSGetActiveConsoleSessionId : UInt32

  end
  {% end %}
end