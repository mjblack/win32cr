require "./../foundation.cr"
require "./../graphics/gdi.cr"
require "./com/structured_storage.cr"
require "./system_services.cr"
require "./../security.cr"
require "./variant.cr"
require "./ole.cr"
require "c/combaseapi"
require "./../libc_bridge.cr"

module Win32cr::System::Com
  extend self
  alias CO_MTA_USAGE_COOKIE = Void*
  alias CO_DEVICE_CATALOG_COOKIE = Void*
  alias MachineGlobalObjectTableRegistrationToken = Void*
  alias LPEXCEPFINO_DEFERRED_FILLIN = Proc(Win32cr::System::Com::EXCEPINFO*, Win32cr::Foundation::HRESULT)

  alias LPFNGETCLASSOBJECT = Proc(LibC::GUID*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)

  alias LPFNCANUNLOADNOW = Proc(Win32cr::Foundation::HRESULT)

  alias PFNCONTEXTCALL = Proc(Win32cr::System::Com::ComCallData*, Win32cr::Foundation::HRESULT)

  COLE_DEFAULT_PRINCIPAL = Win32cr::Foundation::PWSTR.new(0xffffffffffffffff_u64)
  COLE_DEFAULT_AUTHINFO = -1_i32
  CLSID_GlobalOptions = LibC::GUID.new(0x34b_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
  MARSHALINTERFACE_MIN = 500_u32
  ASYNC_MODE_COMPATIBILITY = 1_i32
  ASYNC_MODE_DEFAULT = 0_i32
  STGTY_REPEAT = 256_i32
  STG_TOEND = -1_i32
  STG_LAYOUT_SEQUENTIAL = 0_i32
  STG_LAYOUT_INTERLEAVED = 1_i32
  COM_RIGHTS_EXECUTE = 1_u32
  COM_RIGHTS_EXECUTE_LOCAL = 2_u32
  COM_RIGHTS_EXECUTE_REMOTE = 4_u32
  COM_RIGHTS_ACTIVATE_LOCAL = 8_u32
  COM_RIGHTS_ACTIVATE_REMOTE = 16_u32
  COM_RIGHTS_RESERVED1 = 32_u32
  COM_RIGHTS_RESERVED2 = 64_u32
  CWMO_MAX_HANDLES = 56_u32
  ROTREGFLAGS_ALLOWANYCLIENT = 1_u32
  APPIDREGFLAGS_ACTIVATE_IUSERVER_INDESKTOP = 1_u32
  APPIDREGFLAGS_SECURE_SERVER_PROCESS_SD_AND_BIND = 2_u32
  APPIDREGFLAGS_ISSUE_ACTIVATION_RPC_AT_IDENTIFY = 4_u32
  APPIDREGFLAGS_IUSERVER_UNMODIFIED_LOGON_TOKEN = 8_u32
  APPIDREGFLAGS_IUSERVER_SELF_SID_IN_LAUNCH_PERMISSION = 16_u32
  APPIDREGFLAGS_IUSERVER_ACTIVATE_IN_CLIENT_SESSION_ONLY = 32_u32
  APPIDREGFLAGS_RESERVED1 = 64_u32
  APPIDREGFLAGS_RESERVED2 = 128_u32
  APPIDREGFLAGS_RESERVED3 = 256_u32
  APPIDREGFLAGS_RESERVED4 = 512_u32
  APPIDREGFLAGS_RESERVED5 = 1024_u32
  APPIDREGFLAGS_AAA_NO_IMPLICIT_ACTIVATE_AS_IU = 2048_u32
  APPIDREGFLAGS_RESERVED7 = 4096_u32
  APPIDREGFLAGS_RESERVED8 = 8192_u32
  APPIDREGFLAGS_RESERVED9 = 16384_u32
  APPIDREGFLAGS_RESERVED10 = 32768_u32
  DCOMSCM_ACTIVATION_USE_ALL_AUTHNSERVICES = 1_u32
  DCOMSCM_ACTIVATION_DISALLOW_UNSECURE_CALL = 2_u32
  DCOMSCM_RESOLVE_USE_ALL_AUTHNSERVICES = 4_u32
  DCOMSCM_RESOLVE_DISALLOW_UNSECURE_CALL = 8_u32
  DCOMSCM_PING_USE_MID_AUTHNSERVICE = 16_u32
  DCOMSCM_PING_DISALLOW_UNSECURE_CALL = 32_u32
  MAXLSN = 9223372036854775807_u64
  DMUS_ERRBASE = 4096_u32

  @[Flags]
  enum URI_CREATE_FLAGS : UInt32
    Uri_CREATE_ALLOW_RELATIVE = 1_u32
    Uri_CREATE_ALLOW_IMPLICIT_WILDCARD_SCHEME = 2_u32
    Uri_CREATE_ALLOW_IMPLICIT_FILE_SCHEME = 4_u32
    Uri_CREATE_NOFRAG = 8_u32
    Uri_CREATE_NO_CANONICALIZE = 16_u32
    Uri_CREATE_CANONICALIZE = 256_u32
    Uri_CREATE_FILE_USE_DOS_PATH = 32_u32
    Uri_CREATE_DECODE_EXTRA_INFO = 64_u32
    Uri_CREATE_NO_DECODE_EXTRA_INFO = 128_u32
    Uri_CREATE_CRACK_UNKNOWN_SCHEMES = 512_u32
    Uri_CREATE_NO_CRACK_UNKNOWN_SCHEMES = 1024_u32
    Uri_CREATE_PRE_PROCESS_HTML_URI = 2048_u32
    Uri_CREATE_NO_PRE_PROCESS_HTML_URI = 4096_u32
    Uri_CREATE_IE_SETTINGS = 8192_u32
    Uri_CREATE_NO_IE_SETTINGS = 16384_u32
    Uri_CREATE_NO_ENCODE_FORBIDDEN_CHARACTERS = 32768_u32
    Uri_CREATE_NORMALIZE_INTL_CHARACTERS = 65536_u32
    Uri_CREATE_CANONICALIZE_ABSOLUTE = 131072_u32
  end
  enum RPC_C_AUTHN_LEVEL : UInt32
    RPC_C_AUTHN_LEVEL_DEFAULT = 0_u32
    RPC_C_AUTHN_LEVEL_NONE = 1_u32
    RPC_C_AUTHN_LEVEL_CONNECT = 2_u32
    RPC_C_AUTHN_LEVEL_CALL = 3_u32
    RPC_C_AUTHN_LEVEL_PKT = 4_u32
    RPC_C_AUTHN_LEVEL_PKT_INTEGRITY = 5_u32
    RPC_C_AUTHN_LEVEL_PKT_PRIVACY = 6_u32
  end
  enum RPC_C_IMP_LEVEL : UInt32
    RPC_C_IMP_LEVEL_DEFAULT = 0_u32
    RPC_C_IMP_LEVEL_ANONYMOUS = 1_u32
    RPC_C_IMP_LEVEL_IDENTIFY = 2_u32
    RPC_C_IMP_LEVEL_IMPERSONATE = 3_u32
    RPC_C_IMP_LEVEL_DELEGATE = 4_u32
  end
  @[Flags]
  enum ROT_FLAGS : UInt32
    ROTFLAGS_REGISTRATIONKEEPSALIVE = 1_u32
    ROTFLAGS_ALLOWANYCLIENT = 2_u32
  end
  @[Flags]
  enum ADVANCED_FEATURE_FLAGS : UInt16
    FADF_AUTO = 1_u16
    FADF_STATIC = 2_u16
    FADF_EMBEDDED = 4_u16
    FADF_FIXEDSIZE = 16_u16
    FADF_RECORD = 32_u16
    FADF_HAVEIID = 64_u16
    FADF_HAVEVARTYPE = 128_u16
    FADF_BSTR = 256_u16
    FADF_UNKNOWN = 512_u16
    FADF_DISPATCH = 1024_u16
    FADF_VARIANT = 2048_u16
    FADF_RESERVED = 61448_u16
  end
  @[Flags]
  enum IMPLTYPEFLAGS
    IMPLTYPEFLAG_FDEFAULT = 1_i32
    IMPLTYPEFLAG_FSOURCE = 2_i32
    IMPLTYPEFLAG_FRESTRICTED = 4_i32
    IMPLTYPEFLAG_FDEFAULTVTABLE = 8_i32
  end
  @[Flags]
  enum IDLFLAGS : UInt16
    IDLFLAG_NONE = 0_u16
    IDLFLAG_FIN = 1_u16
    IDLFLAG_FOUT = 2_u16
    IDLFLAG_FLCID = 4_u16
    IDLFLAG_FRETVAL = 8_u16
  end
  @[Flags]
  enum DISPATCH_FLAGS : UInt16
    DISPATCH_METHOD = 1_u16
    DISPATCH_PROPERTYGET = 2_u16
    DISPATCH_PROPERTYPUT = 4_u16
    DISPATCH_PROPERTYPUTREF = 8_u16
  end
  @[Flags]
  enum STGM : UInt32
    STGM_DIRECT = 0_u32
    STGM_TRANSACTED = 65536_u32
    STGM_SIMPLE = 134217728_u32
    STGM_READ = 0_u32
    STGM_WRITE = 1_u32
    STGM_READWRITE = 2_u32
    STGM_SHARE_DENY_NONE = 64_u32
    STGM_SHARE_DENY_READ = 48_u32
    STGM_SHARE_DENY_WRITE = 32_u32
    STGM_SHARE_EXCLUSIVE = 16_u32
    STGM_PRIORITY = 262144_u32
    STGM_DELETEONRELEASE = 67108864_u32
    STGM_NOSCRATCH = 1048576_u32
    STGM_CREATE = 4096_u32
    STGM_CONVERT = 131072_u32
    STGM_FAILIFTHERE = 0_u32
    STGM_NOSNAPSHOT = 2097152_u32
    STGM_DIRECT_SWMR = 4194304_u32
  end
  enum DVASPECT : UInt32
    DVASPECT_CONTENT = 1_u32
    DVASPECT_THUMBNAIL = 2_u32
    DVASPECT_ICON = 4_u32
    DVASPECT_DOCPRINT = 8_u32
    DVASPECT_OPAQUE = 16_u32
    DVASPECT_TRANSPARENT = 32_u32
  end
  @[Flags]
  enum STGC
    STGC_DEFAULT = 0_i32
    STGC_OVERWRITE = 1_i32
    STGC_ONLYIFCURRENT = 2_i32
    STGC_DANGEROUSLYCOMMITMERELYTODISKCACHE = 4_i32
    STGC_CONSOLIDATE = 8_i32
  end
  enum STATFLAG
    STATFLAG_DEFAULT = 0_i32
    STATFLAG_NONAME = 1_i32
    STATFLAG_NOOPEN = 2_i32
  end
  enum TYSPEC
    TYSPEC_CLSID = 0_i32
    TYSPEC_FILEEXT = 1_i32
    TYSPEC_MIMETYPE = 2_i32
    TYSPEC_FILENAME = 3_i32
    TYSPEC_PROGID = 4_i32
    TYSPEC_PACKAGENAME = 5_i32
    TYSPEC_OBJECTID = 6_i32
  end
  @[Flags]
  enum REGCLS
    REGCLS_SINGLEUSE = 0_i32
    REGCLS_MULTIPLEUSE = 1_i32
    REGCLS_MULTI_SEPARATE = 2_i32
    REGCLS_SUSPENDED = 4_i32
    REGCLS_SURROGATE = 8_i32
    REGCLS_AGILE = 16_i32
  end
  enum COINITBASE
    COINITBASE_MULTITHREADED = 0_i32
  end
  enum MEMCTX
    MEMCTX_TASK = 1_i32
    MEMCTX_SHARED = 2_i32
    MEMCTX_MACSYSTEM = 3_i32
    MEMCTX_UNKNOWN = -1_i32
    MEMCTX_SAME = -2_i32
  end
  @[Flags]
  enum CLSCTX : UInt32
    CLSCTX_INPROC_SERVER = 1_u32
    CLSCTX_INPROC_HANDLER = 2_u32
    CLSCTX_LOCAL_SERVER = 4_u32
    CLSCTX_INPROC_SERVER16 = 8_u32
    CLSCTX_REMOTE_SERVER = 16_u32
    CLSCTX_INPROC_HANDLER16 = 32_u32
    CLSCTX_RESERVED1 = 64_u32
    CLSCTX_RESERVED2 = 128_u32
    CLSCTX_RESERVED3 = 256_u32
    CLSCTX_RESERVED4 = 512_u32
    CLSCTX_NO_CODE_DOWNLOAD = 1024_u32
    CLSCTX_RESERVED5 = 2048_u32
    CLSCTX_NO_CUSTOM_MARSHAL = 4096_u32
    CLSCTX_ENABLE_CODE_DOWNLOAD = 8192_u32
    CLSCTX_NO_FAILURE_LOG = 16384_u32
    CLSCTX_DISABLE_AAA = 32768_u32
    CLSCTX_ENABLE_AAA = 65536_u32
    CLSCTX_FROM_DEFAULT_CONTEXT = 131072_u32
    CLSCTX_ACTIVATE_X86_SERVER = 262144_u32
    CLSCTX_ACTIVATE_32_BIT_SERVER = 262144_u32
    CLSCTX_ACTIVATE_64_BIT_SERVER = 524288_u32
    CLSCTX_ENABLE_CLOAKING = 1048576_u32
    CLSCTX_APPCONTAINER = 4194304_u32
    CLSCTX_ACTIVATE_AAA_AS_IU = 8388608_u32
    CLSCTX_RESERVED6 = 16777216_u32
    CLSCTX_ACTIVATE_ARM32_SERVER = 33554432_u32
    CLSCTX_ALLOW_LOWER_TRUST_REGISTRATION = 67108864_u32
    CLSCTX_SERVER_MUST_BE_EQUAL_OR_GREATER_PRIVILEGE = 134217728_u32
    CLSCTX_DO_NOT_ELEVATE_SERVER = 268435456_u32
    CLSCTX_PS_DLL = 2147483648_u32
    CLSCTX_ALL = 23_u32
    CLSCTX_SERVER = 21_u32
  end
  enum MSHLFLAGS
    MSHLFLAGS_NORMAL = 0_i32
    MSHLFLAGS_TABLESTRONG = 1_i32
    MSHLFLAGS_TABLEWEAK = 2_i32
    MSHLFLAGS_NOPING = 4_i32
    MSHLFLAGS_RESERVED1 = 8_i32
    MSHLFLAGS_RESERVED2 = 16_i32
    MSHLFLAGS_RESERVED3 = 32_i32
    MSHLFLAGS_RESERVED4 = 64_i32
  end
  enum MSHCTX
    MSHCTX_LOCAL = 0_i32
    MSHCTX_NOSHAREDMEM = 1_i32
    MSHCTX_DIFFERENTMACHINE = 2_i32
    MSHCTX_INPROC = 3_i32
    MSHCTX_CROSSCTX = 4_i32
    MSHCTX_CONTAINER = 5_i32
  end
  enum EXTCONN
    EXTCONN_STRONG = 1_i32
    EXTCONN_WEAK = 2_i32
    EXTCONN_CALLABLE = 4_i32
  end
  enum STGTY
    STGTY_STORAGE = 1_i32
    STGTY_STREAM = 2_i32
    STGTY_LOCKBYTES = 3_i32
    STGTY_PROPERTY = 4_i32
  end
  enum STREAM_SEEK : UInt32
    STREAM_SEEK_SET = 0_u32
    STREAM_SEEK_CUR = 1_u32
    STREAM_SEEK_END = 2_u32
  end
  enum LOCKTYPE
    LOCK_WRITE = 1_i32
    LOCK_EXCLUSIVE = 2_i32
    LOCK_ONLYONCE = 4_i32
  end
  enum EOLE_AUTHENTICATION_CAPABILITIES
    EOAC_NONE = 0_i32
    EOAC_MUTUAL_AUTH = 1_i32
    EOAC_STATIC_CLOAKING = 32_i32
    EOAC_DYNAMIC_CLOAKING = 64_i32
    EOAC_ANY_AUTHORITY = 128_i32
    EOAC_MAKE_FULLSIC = 256_i32
    EOAC_DEFAULT = 2048_i32
    EOAC_SECURE_REFS = 2_i32
    EOAC_ACCESS_CONTROL = 4_i32
    EOAC_APPID = 8_i32
    EOAC_DYNAMIC = 16_i32
    EOAC_REQUIRE_FULLSIC = 512_i32
    EOAC_AUTO_IMPERSONATE = 1024_i32
    EOAC_DISABLE_AAA = 4096_i32
    EOAC_NO_CUSTOM_MARSHAL = 8192_i32
    EOAC_RESERVED1 = 16384_i32
  end
  enum RPCOPT_PROPERTIES
    COMBND_RPCTIMEOUT = 1_i32
    COMBND_SERVER_LOCALITY = 2_i32
    COMBND_RESERVED1 = 4_i32
    COMBND_RESERVED2 = 5_i32
    COMBND_RESERVED3 = 8_i32
    COMBND_RESERVED4 = 16_i32
  end
  enum RPCOPT_SERVER_LOCALITY_VALUES
    SERVER_LOCALITY_PROCESS_LOCAL = 0_i32
    SERVER_LOCALITY_MACHINE_LOCAL = 1_i32
    SERVER_LOCALITY_REMOTE = 2_i32
  end
  enum GLOBALOPT_PROPERTIES
    COMGLB_EXCEPTION_HANDLING = 1_i32
    COMGLB_APPID = 2_i32
    COMGLB_RPC_THREADPOOL_SETTING = 3_i32
    COMGLB_RO_SETTINGS = 4_i32
    COMGLB_UNMARSHALING_POLICY = 5_i32
    COMGLB_PROPERTIES_RESERVED1 = 6_i32
    COMGLB_PROPERTIES_RESERVED2 = 7_i32
    COMGLB_PROPERTIES_RESERVED3 = 8_i32
  end
  enum GLOBALOPT_EH_VALUES
    COMGLB_EXCEPTION_HANDLE = 0_i32
    COMGLB_EXCEPTION_DONOT_HANDLE_FATAL = 1_i32
    COMGLB_EXCEPTION_DONOT_HANDLE = 1_i32
    COMGLB_EXCEPTION_DONOT_HANDLE_ANY = 2_i32
  end
  enum GLOBALOPT_RPCTP_VALUES
    COMGLB_RPC_THREADPOOL_SETTING_DEFAULT_POOL = 0_i32
    COMGLB_RPC_THREADPOOL_SETTING_PRIVATE_POOL = 1_i32
  end
  enum GLOBALOPT_RO_FLAGS
    COMGLB_STA_MODALLOOP_REMOVE_TOUCH_MESSAGES = 1_i32
    COMGLB_STA_MODALLOOP_SHARED_QUEUE_REMOVE_INPUT_MESSAGES = 2_i32
    COMGLB_STA_MODALLOOP_SHARED_QUEUE_DONOT_REMOVE_INPUT_MESSAGES = 4_i32
    COMGLB_FAST_RUNDOWN = 8_i32
    COMGLB_RESERVED1 = 16_i32
    COMGLB_RESERVED2 = 32_i32
    COMGLB_RESERVED3 = 64_i32
    COMGLB_STA_MODALLOOP_SHARED_QUEUE_REORDER_POINTER_MESSAGES = 128_i32
    COMGLB_RESERVED4 = 256_i32
    COMGLB_RESERVED5 = 512_i32
    COMGLB_RESERVED6 = 1024_i32
  end
  enum GLOBALOPT_UNMARSHALING_POLICY_VALUES
    COMGLB_UNMARSHALING_POLICY_NORMAL = 0_i32
    COMGLB_UNMARSHALING_POLICY_STRONG = 1_i32
    COMGLB_UNMARSHALING_POLICY_HYBRID = 2_i32
  end
  enum DCOM_CALL_STATE
    DCOM_NONE = 0_i32
    DCOM_CALL_COMPLETE = 1_i32
    DCOM_CALL_CANCELED = 2_i32
  end
  enum APTTYPEQUALIFIER
    APTTYPEQUALIFIER_NONE = 0_i32
    APTTYPEQUALIFIER_IMPLICIT_MTA = 1_i32
    APTTYPEQUALIFIER_NA_ON_MTA = 2_i32
    APTTYPEQUALIFIER_NA_ON_STA = 3_i32
    APTTYPEQUALIFIER_NA_ON_IMPLICIT_MTA = 4_i32
    APTTYPEQUALIFIER_NA_ON_MAINSTA = 5_i32
    APTTYPEQUALIFIER_APPLICATION_STA = 6_i32
    APTTYPEQUALIFIER_RESERVED_1 = 7_i32
  end
  enum APTTYPE
    APTTYPE_CURRENT = -1_i32
    APTTYPE_STA = 0_i32
    APTTYPE_MTA = 1_i32
    APTTYPE_NA = 2_i32
    APTTYPE_MAINSTA = 3_i32
  end
  enum THDTYPE
    THDTYPE_BLOCKMESSAGES = 0_i32
    THDTYPE_PROCESSMESSAGES = 1_i32
  end
  enum CO_MARSHALING_CONTEXT_ATTRIBUTES
    CO_MARSHALING_SOURCE_IS_APP_CONTAINER = 0_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_1 = -2147483648_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_2 = -2147483647_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_3 = -2147483646_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_4 = -2147483645_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_5 = -2147483644_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_6 = -2147483643_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_7 = -2147483642_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_8 = -2147483641_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_9 = -2147483640_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_10 = -2147483639_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_11 = -2147483638_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_12 = -2147483637_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_13 = -2147483636_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_14 = -2147483635_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_15 = -2147483634_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_16 = -2147483633_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_17 = -2147483632_i32
    CO_MARSHALING_CONTEXT_ATTRIBUTE_RESERVED_18 = -2147483631_i32
  end
  enum BIND_FLAGS
    BIND_MAYBOTHERUSER = 1_i32
    BIND_JUSTTESTEXISTENCE = 2_i32
  end
  enum MKSYS
    MKSYS_NONE = 0_i32
    MKSYS_GENERICCOMPOSITE = 1_i32
    MKSYS_FILEMONIKER = 2_i32
    MKSYS_ANTIMONIKER = 3_i32
    MKSYS_ITEMMONIKER = 4_i32
    MKSYS_POINTERMONIKER = 5_i32
    MKSYS_CLASSMONIKER = 7_i32
    MKSYS_OBJREFMONIKER = 8_i32
    MKSYS_SESSIONMONIKER = 9_i32
    MKSYS_LUAMONIKER = 10_i32
  end
  enum MKRREDUCE
    MKRREDUCE_ONE = 196608_i32
    MKRREDUCE_TOUSER = 131072_i32
    MKRREDUCE_THROUGHUSER = 65536_i32
    MKRREDUCE_ALL = 0_i32
  end
  enum ADVF
    ADVF_NODATA = 1_i32
    ADVF_PRIMEFIRST = 2_i32
    ADVF_ONLYONCE = 4_i32
    ADVF_DATAONSTOP = 64_i32
    ADVFCACHE_NOHANDLER = 8_i32
    ADVFCACHE_FORCEBUILTIN = 16_i32
    ADVFCACHE_ONSAVE = 32_i32
  end
  enum TYMED
    TYMED_HGLOBAL = 1_i32
    TYMED_FILE = 2_i32
    TYMED_ISTREAM = 4_i32
    TYMED_ISTORAGE = 8_i32
    TYMED_GDI = 16_i32
    TYMED_MFPICT = 32_i32
    TYMED_ENHMF = 64_i32
    TYMED_NULL = 0_i32
  end
  enum DATADIR
    DATADIR_GET = 1_i32
    DATADIR_SET = 2_i32
  end
  enum CALLTYPE
    CALLTYPE_TOPLEVEL = 1_i32
    CALLTYPE_NESTED = 2_i32
    CALLTYPE_ASYNC = 3_i32
    CALLTYPE_TOPLEVEL_CALLPENDING = 4_i32
    CALLTYPE_ASYNC_CALLPENDING = 5_i32
  end
  enum SERVERCALL
    SERVERCALL_ISHANDLED = 0_i32
    SERVERCALL_REJECTED = 1_i32
    SERVERCALL_RETRYLATER = 2_i32
  end
  enum PENDINGTYPE
    PENDINGTYPE_TOPLEVEL = 1_i32
    PENDINGTYPE_NESTED = 2_i32
  end
  enum PENDINGMSG
    PENDINGMSG_CANCELCALL = 0_i32
    PENDINGMSG_WAITNOPROCESS = 1_i32
    PENDINGMSG_WAITDEFPROCESS = 2_i32
  end
  enum ApplicationType
    ServerApplication = 0_i32
    LibraryApplication = 1_i32
  end
  enum ShutdownType
    IdleShutdown = 0_i32
    ForcedShutdown = 1_i32
  end
  @[Flags]
  enum COINIT
    COINIT_APARTMENTTHREADED = 2_i32
    COINIT_MULTITHREADED = 0_i32
    COINIT_DISABLE_OLE1DDE = 4_i32
    COINIT_SPEED_OVER_MEMORY = 8_i32
  end
  enum COMSD
    SD_LAUNCHPERMISSIONS = 0_i32
    SD_ACCESSPERMISSIONS = 1_i32
    SD_LAUNCHRESTRICTIONS = 2_i32
    SD_ACCESSRESTRICTIONS = 3_i32
  end
  @[Flags]
  enum COWAIT_FLAGS
    COWAIT_DEFAULT = 0_i32
    COWAIT_WAITALL = 1_i32
    COWAIT_ALERTABLE = 2_i32
    COWAIT_INPUTAVAILABLE = 4_i32
    COWAIT_DISPATCH_CALLS = 8_i32
    COWAIT_DISPATCH_WINDOW_MESSAGES = 16_i32
  end
  @[Flags]
  enum CWMO_FLAGS
    CWMO_DEFAULT = 0_i32
    CWMO_DISPATCH_CALLS = 1_i32
    CWMO_DISPATCH_WINDOW_MESSAGES = 2_i32
  end
  enum BINDINFOF
    BINDINFOF_URLENCODESTGMEDDATA = 1_i32
    BINDINFOF_URLENCODEDEXTRAINFO = 2_i32
  end
  enum Uri_PROPERTY
    Uri_PROPERTY_ABSOLUTE_URI = 0_i32
    Uri_PROPERTY_STRING_START = 0_i32
    Uri_PROPERTY_AUTHORITY = 1_i32
    Uri_PROPERTY_DISPLAY_URI = 2_i32
    Uri_PROPERTY_DOMAIN = 3_i32
    Uri_PROPERTY_EXTENSION = 4_i32
    Uri_PROPERTY_FRAGMENT = 5_i32
    Uri_PROPERTY_HOST = 6_i32
    Uri_PROPERTY_PASSWORD = 7_i32
    Uri_PROPERTY_PATH = 8_i32
    Uri_PROPERTY_PATH_AND_QUERY = 9_i32
    Uri_PROPERTY_QUERY = 10_i32
    Uri_PROPERTY_RAW_URI = 11_i32
    Uri_PROPERTY_SCHEME_NAME = 12_i32
    Uri_PROPERTY_USER_INFO = 13_i32
    Uri_PROPERTY_USER_NAME = 14_i32
    Uri_PROPERTY_STRING_LAST = 14_i32
    Uri_PROPERTY_HOST_TYPE = 15_i32
    Uri_PROPERTY_DWORD_START = 15_i32
    Uri_PROPERTY_PORT = 16_i32
    Uri_PROPERTY_SCHEME = 17_i32
    Uri_PROPERTY_ZONE = 18_i32
    Uri_PROPERTY_DWORD_LAST = 18_i32
  end
  enum TYPEKIND
    TKIND_ENUM = 0_i32
    TKIND_RECORD = 1_i32
    TKIND_MODULE = 2_i32
    TKIND_INTERFACE = 3_i32
    TKIND_DISPATCH = 4_i32
    TKIND_COCLASS = 5_i32
    TKIND_ALIAS = 6_i32
    TKIND_UNION = 7_i32
    TKIND_MAX = 8_i32
  end
  enum CALLCONV
    CC_FASTCALL = 0_i32
    CC_CDECL = 1_i32
    CC_MSCPASCAL = 2_i32
    CC_PASCAL = 2_i32
    CC_MACPASCAL = 3_i32
    CC_STDCALL = 4_i32
    CC_FPFASTCALL = 5_i32
    CC_SYSCALL = 6_i32
    CC_MPWCDECL = 7_i32
    CC_MPWPASCAL = 8_i32
    CC_MAX = 9_i32
  end
  enum FUNCKIND
    FUNC_VIRTUAL = 0_i32
    FUNC_PUREVIRTUAL = 1_i32
    FUNC_NONVIRTUAL = 2_i32
    FUNC_STATIC = 3_i32
    FUNC_DISPATCH = 4_i32
  end
  enum INVOKEKIND
    INVOKE_FUNC = 1_i32
    INVOKE_PROPERTYGET = 2_i32
    INVOKE_PROPERTYPUT = 4_i32
    INVOKE_PROPERTYPUTREF = 8_i32
  end
  enum VARKIND
    VAR_PERINSTANCE = 0_i32
    VAR_STATIC = 1_i32
    VAR_CONST = 2_i32
    VAR_DISPATCH = 3_i32
  end
  enum FUNCFLAGS : UInt16
    FUNCFLAG_FRESTRICTED = 1_u16
    FUNCFLAG_FSOURCE = 2_u16
    FUNCFLAG_FBINDABLE = 4_u16
    FUNCFLAG_FREQUESTEDIT = 8_u16
    FUNCFLAG_FDISPLAYBIND = 16_u16
    FUNCFLAG_FDEFAULTBIND = 32_u16
    FUNCFLAG_FHIDDEN = 64_u16
    FUNCFLAG_FUSESGETLASTERROR = 128_u16
    FUNCFLAG_FDEFAULTCOLLELEM = 256_u16
    FUNCFLAG_FUIDEFAULT = 512_u16
    FUNCFLAG_FNONBROWSABLE = 1024_u16
    FUNCFLAG_FREPLACEABLE = 2048_u16
    FUNCFLAG_FIMMEDIATEBIND = 4096_u16
  end
  enum VARFLAGS : UInt16
    VARFLAG_FREADONLY = 1_u16
    VARFLAG_FSOURCE = 2_u16
    VARFLAG_FBINDABLE = 4_u16
    VARFLAG_FREQUESTEDIT = 8_u16
    VARFLAG_FDISPLAYBIND = 16_u16
    VARFLAG_FDEFAULTBIND = 32_u16
    VARFLAG_FHIDDEN = 64_u16
    VARFLAG_FRESTRICTED = 128_u16
    VARFLAG_FDEFAULTCOLLELEM = 256_u16
    VARFLAG_FUIDEFAULT = 512_u16
    VARFLAG_FNONBROWSABLE = 1024_u16
    VARFLAG_FREPLACEABLE = 2048_u16
    VARFLAG_FIMMEDIATEBIND = 4096_u16
  end
  enum DESCKIND
    DESCKIND_NONE = 0_i32
    DESCKIND_FUNCDESC = 1_i32
    DESCKIND_VARDESC = 2_i32
    DESCKIND_TYPECOMP = 3_i32
    DESCKIND_IMPLICITAPPOBJ = 4_i32
    DESCKIND_MAX = 5_i32
  end
  enum SYSKIND
    SYS_WIN16 = 0_i32
    SYS_WIN32 = 1_i32
    SYS_MAC = 2_i32
    SYS_WIN64 = 3_i32
  end

  @[Extern(union: true)]
  struct CY
    property anonymous : Anonymous_e__Struct_
    property int64 : Int64

    # Nested Type Anonymous_e__Struct_
    @[Extern]
    struct Anonymous_e__Struct_
    property lo : UInt32
    property hi : Int32
    def initialize(@lo : UInt32, @hi : Int32)
    end
    end

    def initialize(@anonymous : Anonymous_e__Struct_, @int64 : Int64)
    end
  end

  @[Extern]
  struct CSPLATFORM
    property dwPlatformId : UInt32
    property dwVersionHi : UInt32
    property dwVersionLo : UInt32
    property dwProcessorArch : UInt32
    def initialize(@dwPlatformId : UInt32, @dwVersionHi : UInt32, @dwVersionLo : UInt32, @dwProcessorArch : UInt32)
    end
  end

  @[Extern]
  struct QUERYCONTEXT
    property dwContext : UInt32
    property platform : Win32cr::System::Com::CSPLATFORM
    property locale : UInt32
    property dwVersionHi : UInt32
    property dwVersionLo : UInt32
    def initialize(@dwContext : UInt32, @platform : Win32cr::System::Com::CSPLATFORM, @locale : UInt32, @dwVersionHi : UInt32, @dwVersionLo : UInt32)
    end
  end

  @[Extern]
  struct Uclsspec
    property tyspec : UInt32
    property tagged_union : Tagged_union_e__struct_

    # Nested Type Tagged_union_e__struct_
    @[Extern(union: true)]
    struct Tagged_union_e__struct_
    property clsid : LibC::GUID
    property pFileExt : Win32cr::Foundation::PWSTR
    property pMimeType : Win32cr::Foundation::PWSTR
    property pProgId : Win32cr::Foundation::PWSTR
    property pFileName : Win32cr::Foundation::PWSTR
    property by_name : ByName_e__Struct_
    property by_object_id : ByObjectId_e__Struct_

      # Nested Type ByName_e__Struct_
      @[Extern]
      struct ByName_e__Struct_
    property pPackageName : Win32cr::Foundation::PWSTR
    property policy_id : LibC::GUID
    def initialize(@pPackageName : Win32cr::Foundation::PWSTR, @policy_id : LibC::GUID)
    end
      end


      # Nested Type ByObjectId_e__Struct_
      @[Extern]
      struct ByObjectId_e__Struct_
    property object_id : LibC::GUID
    property policy_id : LibC::GUID
    def initialize(@object_id : LibC::GUID, @policy_id : LibC::GUID)
    end
      end

    def initialize(@clsid : LibC::GUID, @pFileExt : Win32cr::Foundation::PWSTR, @pMimeType : Win32cr::Foundation::PWSTR, @pProgId : Win32cr::Foundation::PWSTR, @pFileName : Win32cr::Foundation::PWSTR, @by_name : ByName_e__Struct_, @by_object_id : ByObjectId_e__Struct_)
    end
    end

    def initialize(@tyspec : UInt32, @tagged_union : Tagged_union_e__struct_)
    end
  end

  @[Extern]
  struct COAUTHIDENTITY
    property user : UInt16*
    property user_length : UInt32
    property domain : UInt16*
    property domain_length : UInt32
    property password : UInt16*
    property password_length : UInt32
    property flags : UInt32
    def initialize(@user : UInt16*, @user_length : UInt32, @domain : UInt16*, @domain_length : UInt32, @password : UInt16*, @password_length : UInt32, @flags : UInt32)
    end
  end

  @[Extern]
  struct COAUTHINFO
    property dwAuthnSvc : UInt32
    property dwAuthzSvc : UInt32
    property pwszServerPrincName : Win32cr::Foundation::PWSTR
    property dwAuthnLevel : UInt32
    property dwImpersonationLevel : UInt32
    property pAuthIdentityData : Win32cr::System::Com::COAUTHIDENTITY*
    property dwCapabilities : UInt32
    def initialize(@dwAuthnSvc : UInt32, @dwAuthzSvc : UInt32, @pwszServerPrincName : Win32cr::Foundation::PWSTR, @dwAuthnLevel : UInt32, @dwImpersonationLevel : UInt32, @pAuthIdentityData : Win32cr::System::Com::COAUTHIDENTITY*, @dwCapabilities : UInt32)
    end
  end

  @[Extern]
  struct BYTE_BLOB
    property clSize : UInt32
    property abData : UInt8[1]
    def initialize(@clSize : UInt32, @abData : UInt8[1])
    end
  end

  @[Extern]
  struct WORD_BLOB
    property clSize : UInt32
    property asData : UInt16[1]
    def initialize(@clSize : UInt32, @asData : UInt16[1])
    end
  end

  @[Extern]
  struct DWORD_BLOB
    property clSize : UInt32
    property alData : UInt32[1]
    def initialize(@clSize : UInt32, @alData : UInt32[1])
    end
  end

  @[Extern]
  struct FLAGGED_BYTE_BLOB
    property fFlags : UInt32
    property clSize : UInt32
    property abData : UInt8[1]
    def initialize(@fFlags : UInt32, @clSize : UInt32, @abData : UInt8[1])
    end
  end

  @[Extern]
  struct FLAGGED_WORD_BLOB
    property fFlags : UInt32
    property clSize : UInt32
    property asData : UInt16[1]
    def initialize(@fFlags : UInt32, @clSize : UInt32, @asData : UInt16[1])
    end
  end

  @[Extern]
  struct BYTE_SIZEDARR
    property clSize : UInt32
    property pData : UInt8*
    def initialize(@clSize : UInt32, @pData : UInt8*)
    end
  end

  @[Extern]
  struct WORD_SIZEDARR
    property clSize : UInt32
    property pData : UInt16*
    def initialize(@clSize : UInt32, @pData : UInt16*)
    end
  end

  @[Extern]
  struct DWORD_SIZEDARR
    property clSize : UInt32
    property pData : UInt32*
    def initialize(@clSize : UInt32, @pData : UInt32*)
    end
  end

  @[Extern]
  struct HYPER_SIZEDARR
    property clSize : UInt32
    property pData : Int64*
    def initialize(@clSize : UInt32, @pData : Int64*)
    end
  end

  @[Extern]
  struct BLOB
    property cbSize : UInt32
    property pBlobData : UInt8*
    def initialize(@cbSize : UInt32, @pBlobData : UInt8*)
    end
  end

  @[Extern]
  struct COSERVERINFO
    property dwReserved1 : UInt32
    property pwszName : Win32cr::Foundation::PWSTR
    property pAuthInfo : Win32cr::System::Com::COAUTHINFO*
    property dwReserved2 : UInt32
    def initialize(@dwReserved1 : UInt32, @pwszName : Win32cr::Foundation::PWSTR, @pAuthInfo : Win32cr::System::Com::COAUTHINFO*, @dwReserved2 : UInt32)
    end
  end

  @[Extern]
  struct MULTI_QI
    property pIID : LibC::GUID*
    property pItf : Void*
    property hr : Win32cr::Foundation::HRESULT
    def initialize(@pIID : LibC::GUID*, @pItf : Void*, @hr : Win32cr::Foundation::HRESULT)
    end
  end

  @[Extern]
  struct STATSTG
    property pwcsName : Win32cr::Foundation::PWSTR
    property type__ : UInt32
    property cbSize : UInt64
    property mtime : Win32cr::Foundation::FILETIME
    property ctime : Win32cr::Foundation::FILETIME
    property atime : Win32cr::Foundation::FILETIME
    property grfMode : Win32cr::System::Com::STGM
    property grfLocksSupported : Win32cr::System::Com::LOCKTYPE
    property clsid : LibC::GUID
    property grfStateBits : UInt32
    property reserved : UInt32
    def initialize(@pwcsName : Win32cr::Foundation::PWSTR, @type__ : UInt32, @cbSize : UInt64, @mtime : Win32cr::Foundation::FILETIME, @ctime : Win32cr::Foundation::FILETIME, @atime : Win32cr::Foundation::FILETIME, @grfMode : Win32cr::System::Com::STGM, @grfLocksSupported : Win32cr::System::Com::LOCKTYPE, @clsid : LibC::GUID, @grfStateBits : UInt32, @reserved : UInt32)
    end
  end

  @[Extern]
  struct RPCOLEMESSAGE
    property reserved1 : Void*
    property dataRepresentation : UInt32
    property buffer : Void*
    property cbBuffer : UInt32
    property iMethod : UInt32
    property reserved2 : Void*[5]
    property rpcFlags : UInt32
    def initialize(@reserved1 : Void*, @dataRepresentation : UInt32, @buffer : Void*, @cbBuffer : UInt32, @iMethod : UInt32, @reserved2 : Void*[5], @rpcFlags : UInt32)
    end
  end

  @[Extern]
  struct SChannelHookCallInfo
    property iid : LibC::GUID
    property cbSize : UInt32
    property uCausality : LibC::GUID
    property dwServerPid : UInt32
    property iMethod : UInt32
    property pObject : Void*
    def initialize(@iid : LibC::GUID, @cbSize : UInt32, @uCausality : LibC::GUID, @dwServerPid : UInt32, @iMethod : UInt32, @pObject : Void*)
    end
  end

  @[Extern]
  struct SOLE_AUTHENTICATION_SERVICE
    property dwAuthnSvc : UInt32
    property dwAuthzSvc : UInt32
    property pPrincipalName : Win32cr::Foundation::PWSTR
    property hr : Win32cr::Foundation::HRESULT
    def initialize(@dwAuthnSvc : UInt32, @dwAuthzSvc : UInt32, @pPrincipalName : Win32cr::Foundation::PWSTR, @hr : Win32cr::Foundation::HRESULT)
    end
  end

  @[Extern]
  struct SOLE_AUTHENTICATION_INFO
    property dwAuthnSvc : UInt32
    property dwAuthzSvc : UInt32
    property pAuthInfo : Void*
    def initialize(@dwAuthnSvc : UInt32, @dwAuthzSvc : UInt32, @pAuthInfo : Void*)
    end
  end

  @[Extern]
  struct SOLE_AUTHENTICATION_LIST
    property cAuthInfo : UInt32
    property aAuthInfo : Win32cr::System::Com::SOLE_AUTHENTICATION_INFO*
    def initialize(@cAuthInfo : UInt32, @aAuthInfo : Win32cr::System::Com::SOLE_AUTHENTICATION_INFO*)
    end
  end

  @[Extern]
  struct ContextProperty
    property policyId : LibC::GUID
    property flags : UInt32
    property pUnk : Void*
    def initialize(@policyId : LibC::GUID, @flags : UInt32, @pUnk : Void*)
    end
  end

  @[Extern]
  struct BIND_OPTS
    property cbStruct : UInt32
    property grfFlags : UInt32
    property grfMode : UInt32
    property dwTickCountDeadline : UInt32
    def initialize(@cbStruct : UInt32, @grfFlags : UInt32, @grfMode : UInt32, @dwTickCountDeadline : UInt32)
    end
  end

  @[Extern]
  struct BIND_OPTS2
    property base : Win32cr::System::Com::BIND_OPTS
    property dwTrackFlags : UInt32
    property dwClassContext : UInt32
    property locale : UInt32
    property pServerInfo : Win32cr::System::Com::COSERVERINFO*
    def initialize(@base : Win32cr::System::Com::BIND_OPTS, @dwTrackFlags : UInt32, @dwClassContext : UInt32, @locale : UInt32, @pServerInfo : Win32cr::System::Com::COSERVERINFO*)
    end
  end

  @[Extern]
  struct BIND_OPTS3
    property base : Win32cr::System::Com::BIND_OPTS2
    property hwnd : Win32cr::Foundation::HWND
    def initialize(@base : Win32cr::System::Com::BIND_OPTS2, @hwnd : Win32cr::Foundation::HWND)
    end
  end

  @[Extern]
  struct DVTARGETDEVICE
    property tdSize : UInt32
    property tdDriverNameOffset : UInt16
    property tdDeviceNameOffset : UInt16
    property tdPortNameOffset : UInt16
    property tdExtDevmodeOffset : UInt16
    property tdData : UInt8[1]
    def initialize(@tdSize : UInt32, @tdDriverNameOffset : UInt16, @tdDeviceNameOffset : UInt16, @tdPortNameOffset : UInt16, @tdExtDevmodeOffset : UInt16, @tdData : UInt8[1])
    end
  end

  @[Extern]
  struct FORMATETC
    property cfFormat : UInt16
    property ptd : Win32cr::System::Com::DVTARGETDEVICE*
    property dwAspect : UInt32
    property lindex : Int32
    property tymed : UInt32
    def initialize(@cfFormat : UInt16, @ptd : Win32cr::System::Com::DVTARGETDEVICE*, @dwAspect : UInt32, @lindex : Int32, @tymed : UInt32)
    end
  end

  @[Extern]
  struct STATDATA
    property formatetc : Win32cr::System::Com::FORMATETC
    property advf : UInt32
    property pAdvSink : Void*
    property dwConnection : UInt32
    def initialize(@formatetc : Win32cr::System::Com::FORMATETC, @advf : UInt32, @pAdvSink : Void*, @dwConnection : UInt32)
    end
  end

  @[Extern]
  struct RemSTGMEDIUM
    property tymed : Win32cr::System::Com::TYMED
    property dwHandleType : UInt32
    property pData : UInt32
    property pUnkForRelease : UInt32
    property cbData : UInt32
    property data : UInt8[1]
    def initialize(@tymed : Win32cr::System::Com::TYMED, @dwHandleType : UInt32, @pData : UInt32, @pUnkForRelease : UInt32, @cbData : UInt32, @data : UInt8[1])
    end
  end

  @[Extern]
  struct STGMEDIUM
    property tymed : Win32cr::System::Com::TYMED
    property u : U_e__union_
    property pUnkForRelease : Void*

    # Nested Type U_e__union_
    @[Extern(union: true)]
    struct U_e__union_
    property hBitmap : Win32cr::Graphics::Gdi::HBITMAP
    property hMetaFilePict : Void*
    property hEnhMetaFile : Win32cr::Graphics::Gdi::HENHMETAFILE
    property hGlobal : Win32cr::Foundation::HGLOBAL
    property lpszFileName : Win32cr::Foundation::PWSTR
    property pstm : Void*
    property pstg : Void*
    def initialize(@hBitmap : Win32cr::Graphics::Gdi::HBITMAP, @hMetaFilePict : Void*, @hEnhMetaFile : Win32cr::Graphics::Gdi::HENHMETAFILE, @hGlobal : Win32cr::Foundation::HGLOBAL, @lpszFileName : Win32cr::Foundation::PWSTR, @pstm : Void*, @pstg : Void*)
    end
    end

    def initialize(@tymed : Win32cr::System::Com::TYMED, @u : U_e__union_, @pUnkForRelease : Void*)
    end
  end

  @[Extern]
  struct GDI_OBJECT
    property object_type : UInt32
    property u : U_e__struct_

    # Nested Type U_e__struct_
    @[Extern(union: true)]
    struct U_e__struct_
    property hBitmap : Win32cr::System::SystemServices::Userhbitmap*
    property hPalette : Win32cr::System::SystemServices::Userhpalette*
    property hGeneric : Win32cr::System::SystemServices::Userhglobal*
    def initialize(@hBitmap : Win32cr::System::SystemServices::Userhbitmap*, @hPalette : Win32cr::System::SystemServices::Userhpalette*, @hGeneric : Win32cr::System::SystemServices::Userhglobal*)
    end
    end

    def initialize(@object_type : UInt32, @u : U_e__struct_)
    end
  end

  @[Extern]
  struct Userstgmedium
    property u : STGMEDIUM_UNION_
    property pUnkForRelease : Void*

    # Nested Type STGMEDIUM_UNION_
    @[Extern]
    struct STGMEDIUM_UNION_
    property tymed : UInt32
    property u : U_e__struct_

      # Nested Type U_e__struct_
      @[Extern(union: true)]
      struct U_e__struct_
    property hMetaFilePict : Win32cr::System::SystemServices::Userhmetafilepict*
    property hHEnhMetaFile : Win32cr::System::SystemServices::Userhenhmetafile*
    property hGdiHandle : Win32cr::System::Com::GDI_OBJECT*
    property hGlobal : Win32cr::System::SystemServices::Userhglobal*
    property lpszFileName : Win32cr::Foundation::PWSTR
    property pstm : Win32cr::System::Com::BYTE_BLOB*
    property pstg : Win32cr::System::Com::BYTE_BLOB*
    def initialize(@hMetaFilePict : Win32cr::System::SystemServices::Userhmetafilepict*, @hHEnhMetaFile : Win32cr::System::SystemServices::Userhenhmetafile*, @hGdiHandle : Win32cr::System::Com::GDI_OBJECT*, @hGlobal : Win32cr::System::SystemServices::Userhglobal*, @lpszFileName : Win32cr::Foundation::PWSTR, @pstm : Win32cr::System::Com::BYTE_BLOB*, @pstg : Win32cr::System::Com::BYTE_BLOB*)
    end
      end

    def initialize(@tymed : UInt32, @u : U_e__struct_)
    end
    end

    def initialize(@u : STGMEDIUM_UNION_, @pUnkForRelease : Void*)
    end
  end

  @[Extern]
  struct Userflag_stgmedium
    property context_flags : Int32
    property fPassOwnership : Int32
    property stgmed : Win32cr::System::Com::Userstgmedium
    def initialize(@context_flags : Int32, @fPassOwnership : Int32, @stgmed : Win32cr::System::Com::Userstgmedium)
    end
  end

  @[Extern]
  struct FLAG_STGMEDIUM
    property context_flags : Int32
    property fPassOwnership : Int32
    property stgmed : Win32cr::System::Com::STGMEDIUM
    def initialize(@context_flags : Int32, @fPassOwnership : Int32, @stgmed : Win32cr::System::Com::STGMEDIUM)
    end
  end

  @[Extern]
  struct INTERFACEINFO
    property pUnk : Void*
    property iid : LibC::GUID
    property wMethod : UInt16
    def initialize(@pUnk : Void*, @iid : LibC::GUID, @wMethod : UInt16)
    end
  end

  @[Extern]
  struct StorageLayout
    property layout_type : UInt32
    property pwcsElementName : Win32cr::Foundation::PWSTR
    property cOffset : Int64
    property cBytes : Int64
    def initialize(@layout_type : UInt32, @pwcsElementName : Win32cr::Foundation::PWSTR, @cOffset : Int64, @cBytes : Int64)
    end
  end

  @[Extern]
  struct CATEGORYINFO
    property catid : LibC::GUID
    property lcid : UInt32
    property szDescription : UInt16[128]
    def initialize(@catid : LibC::GUID, @lcid : UInt32, @szDescription : UInt16[128])
    end
  end

  @[Extern]
  struct ComCallData
    property dwDispid : UInt32
    property dwReserved : UInt32
    property pUserDefined : Void*
    def initialize(@dwDispid : UInt32, @dwReserved : UInt32, @pUserDefined : Void*)
    end
  end

  @[Extern]
  struct BINDINFO
    property cbSize : UInt32
    property szExtraInfo : Win32cr::Foundation::PWSTR
    property stgmedData : Win32cr::System::Com::STGMEDIUM
    property grfBindInfoF : UInt32
    property dwBindVerb : UInt32
    property szCustomVerb : Win32cr::Foundation::PWSTR
    property cbstgmedData : UInt32
    property dwOptions : UInt32
    property dwOptionsFlags : UInt32
    property dwCodePage : UInt32
    property securityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES
    property iid : LibC::GUID
    property pUnk : Void*
    property dwReserved : UInt32
    def initialize(@cbSize : UInt32, @szExtraInfo : Win32cr::Foundation::PWSTR, @stgmedData : Win32cr::System::Com::STGMEDIUM, @grfBindInfoF : UInt32, @dwBindVerb : UInt32, @szCustomVerb : Win32cr::Foundation::PWSTR, @cbstgmedData : UInt32, @dwOptions : UInt32, @dwOptionsFlags : UInt32, @dwCodePage : UInt32, @securityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES, @iid : LibC::GUID, @pUnk : Void*, @dwReserved : UInt32)
    end
  end

  @[Extern]
  struct AUTHENTICATEINFO
    property dwFlags : UInt32
    property dwReserved : UInt32
    def initialize(@dwFlags : UInt32, @dwReserved : UInt32)
    end
  end

  @[Extern]
  struct SAFEARRAYBOUND
    property cElements : UInt32
    property lLbound : Int32
    def initialize(@cElements : UInt32, @lLbound : Int32)
    end
  end

  @[Extern]
  struct SAFEARRAY
    property cDims : UInt16
    property fFeatures : Win32cr::System::Com::ADVANCED_FEATURE_FLAGS
    property cbElements : UInt32
    property cLocks : UInt32
    property pvData : Void*
    property rgsabound : Win32cr::System::Com::SAFEARRAYBOUND[1]
    def initialize(@cDims : UInt16, @fFeatures : Win32cr::System::Com::ADVANCED_FEATURE_FLAGS, @cbElements : UInt32, @cLocks : UInt32, @pvData : Void*, @rgsabound : Win32cr::System::Com::SAFEARRAYBOUND[1])
    end
  end

  @[Extern]
  struct TYPEDESC
    property anonymous : Anonymous_e__Union_
    property vt : Win32cr::System::Variant::VARENUM

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property lptdesc : Win32cr::System::Com::TYPEDESC*
    property lpadesc : Win32cr::System::Ole::ARRAYDESC*
    property hreftype : UInt32
    def initialize(@lptdesc : Win32cr::System::Com::TYPEDESC*, @lpadesc : Win32cr::System::Ole::ARRAYDESC*, @hreftype : UInt32)
    end
    end

    def initialize(@anonymous : Anonymous_e__Union_, @vt : Win32cr::System::Variant::VARENUM)
    end
  end

  @[Extern]
  struct IDLDESC
    property dwReserved : LibC::UIntPtrT
    property wIDLFlags : Win32cr::System::Com::IDLFLAGS
    def initialize(@dwReserved : LibC::UIntPtrT, @wIDLFlags : Win32cr::System::Com::IDLFLAGS)
    end
  end

  @[Extern]
  struct ELEMDESC
    property tdesc : Win32cr::System::Com::TYPEDESC
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property idldesc : Win32cr::System::Com::IDLDESC
    property paramdesc : Win32cr::System::Ole::PARAMDESC
    def initialize(@idldesc : Win32cr::System::Com::IDLDESC, @paramdesc : Win32cr::System::Ole::PARAMDESC)
    end
    end

    def initialize(@tdesc : Win32cr::System::Com::TYPEDESC, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct TYPEATTR
    property guid : LibC::GUID
    property lcid : UInt32
    property dwReserved : UInt32
    property memidConstructor : Int32
    property memidDestructor : Int32
    property lpstrSchema : Win32cr::Foundation::PWSTR
    property cbSizeInstance : UInt32
    property typekind : Win32cr::System::Com::TYPEKIND
    property cFuncs : UInt16
    property cVars : UInt16
    property cImplTypes : UInt16
    property cbSizeVft : UInt16
    property cbAlignment : UInt16
    property wTypeFlags : UInt16
    property wMajorVerNum : UInt16
    property wMinorVerNum : UInt16
    property tdescAlias : Win32cr::System::Com::TYPEDESC
    property idldescType : Win32cr::System::Com::IDLDESC
    def initialize(@guid : LibC::GUID, @lcid : UInt32, @dwReserved : UInt32, @memidConstructor : Int32, @memidDestructor : Int32, @lpstrSchema : Win32cr::Foundation::PWSTR, @cbSizeInstance : UInt32, @typekind : Win32cr::System::Com::TYPEKIND, @cFuncs : UInt16, @cVars : UInt16, @cImplTypes : UInt16, @cbSizeVft : UInt16, @cbAlignment : UInt16, @wTypeFlags : UInt16, @wMajorVerNum : UInt16, @wMinorVerNum : UInt16, @tdescAlias : Win32cr::System::Com::TYPEDESC, @idldescType : Win32cr::System::Com::IDLDESC)
    end
  end

  @[Extern]
  struct DISPPARAMS
    property rgvarg : Win32cr::System::Variant::VARIANT*
    property rgdispidNamedArgs : Int32*
    property cArgs : UInt32
    property cNamedArgs : UInt32
    def initialize(@rgvarg : Win32cr::System::Variant::VARIANT*, @rgdispidNamedArgs : Int32*, @cArgs : UInt32, @cNamedArgs : UInt32)
    end
  end

  @[Extern]
  struct EXCEPINFO
    property wCode : UInt16
    property wReserved : UInt16
    property bstrSource : Win32cr::Foundation::BSTR
    property bstrDescription : Win32cr::Foundation::BSTR
    property bstrHelpFile : Win32cr::Foundation::BSTR
    property dwHelpContext : UInt32
    property pvReserved : Void*
    property pfnDeferredFillIn : Win32cr::System::Com::LPEXCEPFINO_DEFERRED_FILLIN
    property scode : Int32
    def initialize(@wCode : UInt16, @wReserved : UInt16, @bstrSource : Win32cr::Foundation::BSTR, @bstrDescription : Win32cr::Foundation::BSTR, @bstrHelpFile : Win32cr::Foundation::BSTR, @dwHelpContext : UInt32, @pvReserved : Void*, @pfnDeferredFillIn : Win32cr::System::Com::LPEXCEPFINO_DEFERRED_FILLIN, @scode : Int32)
    end
  end

  @[Extern]
  struct FUNCDESC
    property memid : Int32
    property lprgscode : Int32*
    property lprgelemdescParam : Win32cr::System::Com::ELEMDESC*
    property funckind : Win32cr::System::Com::FUNCKIND
    property invkind : Win32cr::System::Com::INVOKEKIND
    property callconv : Win32cr::System::Com::CALLCONV
    property cParams : Int16
    property cParamsOpt : Int16
    property oVft : Int16
    property cScodes : Int16
    property elemdescFunc : Win32cr::System::Com::ELEMDESC
    property wFuncFlags : Win32cr::System::Com::FUNCFLAGS
    def initialize(@memid : Int32, @lprgscode : Int32*, @lprgelemdescParam : Win32cr::System::Com::ELEMDESC*, @funckind : Win32cr::System::Com::FUNCKIND, @invkind : Win32cr::System::Com::INVOKEKIND, @callconv : Win32cr::System::Com::CALLCONV, @cParams : Int16, @cParamsOpt : Int16, @oVft : Int16, @cScodes : Int16, @elemdescFunc : Win32cr::System::Com::ELEMDESC, @wFuncFlags : Win32cr::System::Com::FUNCFLAGS)
    end
  end

  @[Extern]
  struct VARDESC
    property memid : Int32
    property lpstrSchema : Win32cr::Foundation::PWSTR
    property anonymous : Anonymous_e__Union_
    property elemdescVar : Win32cr::System::Com::ELEMDESC
    property wVarFlags : Win32cr::System::Com::VARFLAGS
    property varkind : Win32cr::System::Com::VARKIND

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property oInst : UInt32
    property lpvarValue : Win32cr::System::Variant::VARIANT*
    def initialize(@oInst : UInt32, @lpvarValue : Win32cr::System::Variant::VARIANT*)
    end
    end

    def initialize(@memid : Int32, @lpstrSchema : Win32cr::Foundation::PWSTR, @anonymous : Anonymous_e__Union_, @elemdescVar : Win32cr::System::Com::ELEMDESC, @wVarFlags : Win32cr::System::Com::VARFLAGS, @varkind : Win32cr::System::Com::VARKIND)
    end
  end

  @[Extern]
  struct CUSTDATAITEM
    property guid : LibC::GUID
    property varValue : Win32cr::System::Variant::VARIANT
    def initialize(@guid : LibC::GUID, @varValue : Win32cr::System::Variant::VARIANT)
    end
  end

  @[Extern]
  struct CUSTDATA
    property cCustData : UInt32
    property prgCustData : Win32cr::System::Com::CUSTDATAITEM*
    def initialize(@cCustData : UInt32, @prgCustData : Win32cr::System::Com::CUSTDATAITEM*)
    end
  end

  @[Extern(union: true)]
  struct BINDPTR
    property lpfuncdesc : Win32cr::System::Com::FUNCDESC*
    property lpvardesc : Win32cr::System::Com::VARDESC*
    property lptcomp : Void*
    def initialize(@lpfuncdesc : Win32cr::System::Com::FUNCDESC*, @lpvardesc : Win32cr::System::Com::VARDESC*, @lptcomp : Void*)
    end
  end

  @[Extern]
  struct TLIBATTR
    property guid : LibC::GUID
    property lcid : UInt32
    property syskind : Win32cr::System::Com::SYSKIND
    property wMajorVerNum : UInt16
    property wMinorVerNum : UInt16
    property wLibFlags : UInt16
    def initialize(@guid : LibC::GUID, @lcid : UInt32, @syskind : Win32cr::System::Com::SYSKIND, @wMajorVerNum : UInt16, @wMinorVerNum : UInt16, @wLibFlags : UInt16)
    end
  end

  @[Extern]
  struct CONNECTDATA
    property pUnk : Void*
    property dwCookie : UInt32
    def initialize(@pUnk : Void*, @dwCookie : UInt32)
    end
  end

  @[Extern]
  struct IUnknownVtable
    getter query_interface : Proc(IUnknown*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IUnknown*, UInt32)
    getter release : Proc(IUnknown*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IUnknown
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IUnknownVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IUnknown*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IUnknown*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IUnknown*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct AsyncIUnknownVtable
    getter query_interface : Proc(AsyncIUnknown*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(AsyncIUnknown*, UInt32)
    getter release : Proc(AsyncIUnknown*, UInt32)
    getter begin_query_interface : Proc(AsyncIUnknown*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter finish_query_interface : Proc(AsyncIUnknown*, Void**, Win32cr::Foundation::HRESULT)
    getter begin_add_ref : Proc(AsyncIUnknown*, Win32cr::Foundation::HRESULT)
    getter finish_add_ref : Proc(AsyncIUnknown*, UInt32)
    getter begin_release : Proc(AsyncIUnknown*, Win32cr::Foundation::HRESULT)
    getter finish_release : Proc(AsyncIUnknown*, UInt32)
    def initialize(@query_interface, @add_ref, @release, @begin_query_interface, @finish_query_interface, @begin_add_ref, @finish_add_ref, @begin_release, @finish_release)
    end
  end

  @[Extern]
  struct AsyncIUnknown
    GUID = LibC::GUID.new(0xe0000_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : AsyncIUnknownVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : AsyncIUnknown*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : AsyncIUnknown*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : AsyncIUnknown*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_query_interface(this : AsyncIUnknown*, riid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_query_interface.call(this, riid)
    end
    def finish_query_interface(this : AsyncIUnknown*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finish_query_interface.call(this, ppvObject)
    end
    def begin_add_ref(this : AsyncIUnknown*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_add_ref.call(this)
    end
    def finish_add_ref(this : AsyncIUnknown*) : UInt32
      @lpVtbl.try &.value.finish_add_ref.call(this)
    end
    def begin_release(this : AsyncIUnknown*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_release.call(this)
    end
    def finish_release(this : AsyncIUnknown*) : UInt32
      @lpVtbl.try &.value.finish_release.call(this)
    end

  end

  @[Extern]
  struct IClassFactoryVtable
    getter query_interface : Proc(IClassFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IClassFactory*, UInt32)
    getter release : Proc(IClassFactory*, UInt32)
    getter create_instance : Proc(IClassFactory*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter lock_server : Proc(IClassFactory*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_instance, @lock_server)
    end
  end

  @[Extern]
  struct IClassFactory
    GUID = LibC::GUID.new(0x1_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IClassFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IClassFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IClassFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IClassFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_instance(this : IClassFactory*, pUnkOuter : Void*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, pUnkOuter, riid, ppvObject)
    end
    def lock_server(this : IClassFactory*, fLock : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_server.call(this, fLock)
    end

  end

  @[Extern]
  struct INoMarshalVtable
    getter query_interface : Proc(INoMarshal*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(INoMarshal*, UInt32)
    getter release : Proc(INoMarshal*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct INoMarshal
    GUID = LibC::GUID.new(0xecc8691b_u32, 0xc1db_u16, 0x4dc0_u16, StaticArray[0x85_u8, 0x5e_u8, 0x65_u8, 0xf6_u8, 0xc5_u8, 0x51_u8, 0xaf_u8, 0x49_u8])
    getter lpVtbl : INoMarshalVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : INoMarshal*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : INoMarshal*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : INoMarshal*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IAgileObjectVtable
    getter query_interface : Proc(IAgileObject*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAgileObject*, UInt32)
    getter release : Proc(IAgileObject*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IAgileObject
    GUID = LibC::GUID.new(0x94ea2b94_u32, 0xe9cc_u16, 0x49e0_u16, StaticArray[0xc0_u8, 0xff_u8, 0xee_u8, 0x64_u8, 0xca_u8, 0x8f_u8, 0x5b_u8, 0x90_u8])
    getter lpVtbl : IAgileObjectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAgileObject*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAgileObject*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAgileObject*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IActivationFilterVtable
    getter query_interface : Proc(IActivationFilter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IActivationFilter*, UInt32)
    getter release : Proc(IActivationFilter*, UInt32)
    getter handle_activation : Proc(IActivationFilter*, UInt32, LibC::GUID*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @handle_activation)
    end
  end

  @[Extern]
  struct IActivationFilter
    GUID = LibC::GUID.new(0x17_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IActivationFilterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IActivationFilter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IActivationFilter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IActivationFilter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def handle_activation(this : IActivationFilter*, dwActivationType : UInt32, rclsid : LibC::GUID*, pReplacementClsId : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.handle_activation.call(this, dwActivationType, rclsid, pReplacementClsId)
    end

  end

  @[Extern]
  struct IMallocVtable
    getter query_interface : Proc(IMalloc*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMalloc*, UInt32)
    getter release : Proc(IMalloc*, UInt32)
    getter alloc : Proc(IMalloc*, LibC::UIntPtrT, Void*)
    getter realloc : Proc(IMalloc*, Void*, LibC::UIntPtrT, Void*)
    getter free : Proc(IMalloc*, Void*, Void)
    getter get_size : Proc(IMalloc*, Void*, LibC::UIntPtrT)
    getter did_alloc : Proc(IMalloc*, Void*, Int32)
    getter heap_minimize : Proc(IMalloc*, Void)
    def initialize(@query_interface, @add_ref, @release, @alloc, @realloc, @free, @get_size, @did_alloc, @heap_minimize)
    end
  end

  @[Extern]
  struct IMalloc
    GUID = LibC::GUID.new(0x2_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IMallocVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMalloc*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMalloc*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMalloc*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def alloc(this : IMalloc*, cb : LibC::UIntPtrT) : Void*
      @lpVtbl.try &.value.alloc.call(this, cb)
    end
    def realloc(this : IMalloc*, pv : Void*, cb : LibC::UIntPtrT) : Void*
      @lpVtbl.try &.value.realloc.call(this, pv, cb)
    end
    def free(this : IMalloc*, pv : Void*) : Void
      @lpVtbl.try &.value.free.call(this, pv)
    end
    def get_size(this : IMalloc*, pv : Void*) : LibC::UIntPtrT
      @lpVtbl.try &.value.get_size.call(this, pv)
    end
    def did_alloc(this : IMalloc*, pv : Void*) : Int32
      @lpVtbl.try &.value.did_alloc.call(this, pv)
    end
    def heap_minimize(this : IMalloc*) : Void
      @lpVtbl.try &.value.heap_minimize.call(this)
    end

  end

  @[Extern]
  struct IStdMarshalInfoVtable
    getter query_interface : Proc(IStdMarshalInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IStdMarshalInfo*, UInt32)
    getter release : Proc(IStdMarshalInfo*, UInt32)
    getter get_class_for_handler : Proc(IStdMarshalInfo*, UInt32, Void*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_class_for_handler)
    end
  end

  @[Extern]
  struct IStdMarshalInfo
    GUID = LibC::GUID.new(0x18_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IStdMarshalInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IStdMarshalInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IStdMarshalInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IStdMarshalInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_class_for_handler(this : IStdMarshalInfo*, dwDestContext : UInt32, pvDestContext : Void*, pClsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_class_for_handler.call(this, dwDestContext, pvDestContext, pClsid)
    end

  end

  @[Extern]
  struct IExternalConnectionVtable
    getter query_interface : Proc(IExternalConnection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IExternalConnection*, UInt32)
    getter release : Proc(IExternalConnection*, UInt32)
    getter add_connection : Proc(IExternalConnection*, UInt32, UInt32, UInt32)
    getter release_connection : Proc(IExternalConnection*, UInt32, UInt32, Win32cr::Foundation::BOOL, UInt32)
    def initialize(@query_interface, @add_ref, @release, @add_connection, @release_connection)
    end
  end

  @[Extern]
  struct IExternalConnection
    GUID = LibC::GUID.new(0x19_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IExternalConnectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IExternalConnection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IExternalConnection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IExternalConnection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_connection(this : IExternalConnection*, extconn : UInt32, reserved : UInt32) : UInt32
      @lpVtbl.try &.value.add_connection.call(this, extconn, reserved)
    end
    def release_connection(this : IExternalConnection*, extconn : UInt32, reserved : UInt32, fLastReleaseCloses : Win32cr::Foundation::BOOL) : UInt32
      @lpVtbl.try &.value.release_connection.call(this, extconn, reserved, fLastReleaseCloses)
    end

  end

  @[Extern]
  struct IMultiQIVtable
    getter query_interface : Proc(IMultiQI*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMultiQI*, UInt32)
    getter release : Proc(IMultiQI*, UInt32)
    getter query_multiple_interfaces : Proc(IMultiQI*, UInt32, Win32cr::System::Com::MULTI_QI*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_multiple_interfaces)
    end
  end

  @[Extern]
  struct IMultiQI
    GUID = LibC::GUID.new(0x20_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IMultiQIVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMultiQI*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMultiQI*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMultiQI*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_multiple_interfaces(this : IMultiQI*, cMQIs : UInt32, pMQIs : Win32cr::System::Com::MULTI_QI*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_multiple_interfaces.call(this, cMQIs, pMQIs)
    end

  end

  @[Extern]
  struct AsyncIMultiQIVtable
    getter query_interface : Proc(AsyncIMultiQI*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(AsyncIMultiQI*, UInt32)
    getter release : Proc(AsyncIMultiQI*, UInt32)
    getter begin_query_multiple_interfaces : Proc(AsyncIMultiQI*, UInt32, Win32cr::System::Com::MULTI_QI*, Win32cr::Foundation::HRESULT)
    getter finish_query_multiple_interfaces : Proc(AsyncIMultiQI*, Win32cr::System::Com::MULTI_QI*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @begin_query_multiple_interfaces, @finish_query_multiple_interfaces)
    end
  end

  @[Extern]
  struct AsyncIMultiQI
    GUID = LibC::GUID.new(0xe0020_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : AsyncIMultiQIVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : AsyncIMultiQI*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : AsyncIMultiQI*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : AsyncIMultiQI*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_query_multiple_interfaces(this : AsyncIMultiQI*, cMQIs : UInt32, pMQIs : Win32cr::System::Com::MULTI_QI*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_query_multiple_interfaces.call(this, cMQIs, pMQIs)
    end
    def finish_query_multiple_interfaces(this : AsyncIMultiQI*, pMQIs : Win32cr::System::Com::MULTI_QI*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finish_query_multiple_interfaces.call(this, pMQIs)
    end

  end

  @[Extern]
  struct IInternalUnknownVtable
    getter query_interface : Proc(IInternalUnknown*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IInternalUnknown*, UInt32)
    getter release : Proc(IInternalUnknown*, UInt32)
    getter query_internal_interface : Proc(IInternalUnknown*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_internal_interface)
    end
  end

  @[Extern]
  struct IInternalUnknown
    GUID = LibC::GUID.new(0x21_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IInternalUnknownVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IInternalUnknown*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IInternalUnknown*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IInternalUnknown*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_internal_interface(this : IInternalUnknown*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_internal_interface.call(this, riid, ppv)
    end

  end

  @[Extern]
  struct IEnumUnknownVtable
    getter query_interface : Proc(IEnumUnknown*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumUnknown*, UInt32)
    getter release : Proc(IEnumUnknown*, UInt32)
    getter next__ : Proc(IEnumUnknown*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumUnknown*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumUnknown*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumUnknown*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumUnknown
    GUID = LibC::GUID.new(0x100_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IEnumUnknownVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumUnknown*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumUnknown*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumUnknown*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumUnknown*, celt : UInt32, rgelt : Void**, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, rgelt, pceltFetched)
    end
    def skip(this : IEnumUnknown*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumUnknown*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumUnknown*, ppenum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppenum)
    end

  end

  @[Extern]
  struct IEnumStringVtable
    getter query_interface : Proc(IEnumString*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumString*, UInt32)
    getter release : Proc(IEnumString*, UInt32)
    getter next__ : Proc(IEnumString*, UInt32, Win32cr::Foundation::PWSTR*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumString*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumString*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumString*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumString
    GUID = LibC::GUID.new(0x101_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IEnumStringVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumString*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumString*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumString*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumString*, celt : UInt32, rgelt : Win32cr::Foundation::PWSTR*, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, rgelt, pceltFetched)
    end
    def skip(this : IEnumString*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumString*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumString*, ppenum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppenum)
    end

  end

  @[Extern]
  struct ISequentialStreamVtable
    getter query_interface : Proc(ISequentialStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISequentialStream*, UInt32)
    getter release : Proc(ISequentialStream*, UInt32)
    getter read : Proc(ISequentialStream*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(ISequentialStream*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write)
    end
  end

  @[Extern]
  struct ISequentialStream
    GUID = LibC::GUID.new(0xc733a30_u32, 0x2a1c_u16, 0x11ce_u16, StaticArray[0xad_u8, 0xe5_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x44_u8, 0x77_u8, 0x3d_u8])
    getter lpVtbl : ISequentialStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISequentialStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISequentialStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISequentialStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : ISequentialStream*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def write(this : ISequentialStream*, pv : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pv, cb, pcbWritten)
    end

  end

  @[Extern]
  struct IStreamVtable
    getter query_interface : Proc(IStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IStream*, UInt32)
    getter release : Proc(IStream*, UInt32)
    getter read : Proc(IStream*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter write : Proc(IStream*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter seek : Proc(IStream*, Int64, Win32cr::System::Com::STREAM_SEEK, UInt64*, Win32cr::Foundation::HRESULT)
    getter set_size : Proc(IStream*, UInt64, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IStream*, Void*, UInt64, UInt64*, UInt64*, Win32cr::Foundation::HRESULT)
    getter commit : Proc(IStream*, Win32cr::System::Com::STGC, Win32cr::Foundation::HRESULT)
    getter revert : Proc(IStream*, Win32cr::Foundation::HRESULT)
    getter lock_region : Proc(IStream*, UInt64, UInt64, Win32cr::System::Com::LOCKTYPE, Win32cr::Foundation::HRESULT)
    getter unlock_region : Proc(IStream*, UInt64, UInt64, UInt32, Win32cr::Foundation::HRESULT)
    getter stat : Proc(IStream*, Win32cr::System::Com::STATSTG*, Win32cr::System::Com::STATFLAG, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IStream*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @read, @write, @seek, @set_size, @copy_to, @commit, @revert, @lock_region, @unlock_region, @stat, @clone)
    end
  end

  @[Extern]
  struct IStream
    GUID = LibC::GUID.new(0xc_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def read(this : IStream*, pv : Void*, cb : UInt32, pcbRead : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.read.call(this, pv, cb, pcbRead)
    end
    def write(this : IStream*, pv : Void*, cb : UInt32, pcbWritten : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.write.call(this, pv, cb, pcbWritten)
    end
    def seek(this : IStream*, dlibMove : Int64, dwOrigin : Win32cr::System::Com::STREAM_SEEK, plibNewPosition : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek.call(this, dlibMove, dwOrigin, plibNewPosition)
    end
    def set_size(this : IStream*, libNewSize : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_size.call(this, libNewSize)
    end
    def copy_to(this : IStream*, pstm : Void*, cb : UInt64, pcbRead : UInt64*, pcbWritten : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, pstm, cb, pcbRead, pcbWritten)
    end
    def commit(this : IStream*, grfCommitFlags : Win32cr::System::Com::STGC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this, grfCommitFlags)
    end
    def revert(this : IStream*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revert.call(this)
    end
    def lock_region(this : IStream*, libOffset : UInt64, cb : UInt64, dwLockType : Win32cr::System::Com::LOCKTYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_region.call(this, libOffset, cb, dwLockType)
    end
    def unlock_region(this : IStream*, libOffset : UInt64, cb : UInt64, dwLockType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_region.call(this, libOffset, cb, dwLockType)
    end
    def stat(this : IStream*, pstatstg : Win32cr::System::Com::STATSTG*, grfStatFlag : Win32cr::System::Com::STATFLAG) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stat.call(this, pstatstg, grfStatFlag)
    end
    def clone(this : IStream*, ppstm : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppstm)
    end

  end

  @[Extern]
  struct IRpcChannelBufferVtable
    getter query_interface : Proc(IRpcChannelBuffer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRpcChannelBuffer*, UInt32)
    getter release : Proc(IRpcChannelBuffer*, UInt32)
    getter get_buffer : Proc(IRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter send_receive : Proc(IRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Win32cr::Foundation::HRESULT)
    getter free_buffer : Proc(IRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, Win32cr::Foundation::HRESULT)
    getter get_dest_ctx : Proc(IRpcChannelBuffer*, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter is_connected : Proc(IRpcChannelBuffer*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_buffer, @send_receive, @free_buffer, @get_dest_ctx, @is_connected)
    end
  end

  @[Extern]
  struct IRpcChannelBuffer
    GUID = LibC::GUID.new(0xd5f56b60_u32, 0x593b_u16, 0x101a_u16, StaticArray[0xb5_u8, 0x69_u8, 0x8_u8, 0x0_u8, 0x2b_u8, 0x2d_u8, 0xbf_u8, 0x7a_u8])
    getter lpVtbl : IRpcChannelBufferVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRpcChannelBuffer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRpcChannelBuffer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRpcChannelBuffer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_buffer(this : IRpcChannelBuffer*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*, riid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer.call(this, pMessage, riid)
    end
    def send_receive(this : IRpcChannelBuffer*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*, pStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_receive.call(this, pMessage, pStatus)
    end
    def free_buffer(this : IRpcChannelBuffer*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_buffer.call(this, pMessage)
    end
    def get_dest_ctx(this : IRpcChannelBuffer*, pdwDestContext : UInt32*, ppvDestContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dest_ctx.call(this, pdwDestContext, ppvDestContext)
    end
    def is_connected(this : IRpcChannelBuffer*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_connected.call(this)
    end

  end

  @[Extern]
  struct IRpcChannelBuffer2Vtable
    getter query_interface : Proc(IRpcChannelBuffer2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRpcChannelBuffer2*, UInt32)
    getter release : Proc(IRpcChannelBuffer2*, UInt32)
    getter get_buffer : Proc(IRpcChannelBuffer2*, Win32cr::System::Com::RPCOLEMESSAGE*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter send_receive : Proc(IRpcChannelBuffer2*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Win32cr::Foundation::HRESULT)
    getter free_buffer : Proc(IRpcChannelBuffer2*, Win32cr::System::Com::RPCOLEMESSAGE*, Win32cr::Foundation::HRESULT)
    getter get_dest_ctx : Proc(IRpcChannelBuffer2*, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter is_connected : Proc(IRpcChannelBuffer2*, Win32cr::Foundation::HRESULT)
    getter get_protocol_version : Proc(IRpcChannelBuffer2*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_buffer, @send_receive, @free_buffer, @get_dest_ctx, @is_connected, @get_protocol_version)
    end
  end

  @[Extern]
  struct IRpcChannelBuffer2
    GUID = LibC::GUID.new(0x594f31d0_u32, 0x7f19_u16, 0x11d0_u16, StaticArray[0xb1_u8, 0x94_u8, 0x0_u8, 0xa0_u8, 0xc9_u8, 0xd_u8, 0xc8_u8, 0xbf_u8])
    getter lpVtbl : IRpcChannelBuffer2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRpcChannelBuffer2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRpcChannelBuffer2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRpcChannelBuffer2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_buffer(this : IRpcChannelBuffer2*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*, riid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer.call(this, pMessage, riid)
    end
    def send_receive(this : IRpcChannelBuffer2*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*, pStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_receive.call(this, pMessage, pStatus)
    end
    def free_buffer(this : IRpcChannelBuffer2*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_buffer.call(this, pMessage)
    end
    def get_dest_ctx(this : IRpcChannelBuffer2*, pdwDestContext : UInt32*, ppvDestContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dest_ctx.call(this, pdwDestContext, ppvDestContext)
    end
    def is_connected(this : IRpcChannelBuffer2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_connected.call(this)
    end
    def get_protocol_version(this : IRpcChannelBuffer2*, pdwVersion : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_protocol_version.call(this, pdwVersion)
    end

  end

  @[Extern]
  struct IAsyncRpcChannelBufferVtable
    getter query_interface : Proc(IAsyncRpcChannelBuffer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAsyncRpcChannelBuffer*, UInt32)
    getter release : Proc(IAsyncRpcChannelBuffer*, UInt32)
    getter get_buffer : Proc(IAsyncRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter send_receive : Proc(IAsyncRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Win32cr::Foundation::HRESULT)
    getter free_buffer : Proc(IAsyncRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, Win32cr::Foundation::HRESULT)
    getter get_dest_ctx : Proc(IAsyncRpcChannelBuffer*, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter is_connected : Proc(IAsyncRpcChannelBuffer*, Win32cr::Foundation::HRESULT)
    getter get_protocol_version : Proc(IAsyncRpcChannelBuffer*, UInt32*, Win32cr::Foundation::HRESULT)
    getter send : Proc(IAsyncRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter receive : Proc(IAsyncRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_dest_ctx_ex : Proc(IAsyncRpcChannelBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_buffer, @send_receive, @free_buffer, @get_dest_ctx, @is_connected, @get_protocol_version, @send, @receive, @get_dest_ctx_ex)
    end
  end

  @[Extern]
  struct IAsyncRpcChannelBuffer
    GUID = LibC::GUID.new(0xa5029fb6_u32, 0x3c34_u16, 0x11d1_u16, StaticArray[0x9c_u8, 0x99_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x98_u8, 0xaa_u8])
    getter lpVtbl : IAsyncRpcChannelBufferVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAsyncRpcChannelBuffer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAsyncRpcChannelBuffer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAsyncRpcChannelBuffer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_buffer(this : IAsyncRpcChannelBuffer*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*, riid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer.call(this, pMessage, riid)
    end
    def send_receive(this : IAsyncRpcChannelBuffer*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*, pStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_receive.call(this, pMessage, pStatus)
    end
    def free_buffer(this : IAsyncRpcChannelBuffer*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_buffer.call(this, pMessage)
    end
    def get_dest_ctx(this : IAsyncRpcChannelBuffer*, pdwDestContext : UInt32*, ppvDestContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dest_ctx.call(this, pdwDestContext, ppvDestContext)
    end
    def is_connected(this : IAsyncRpcChannelBuffer*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_connected.call(this)
    end
    def get_protocol_version(this : IAsyncRpcChannelBuffer*, pdwVersion : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_protocol_version.call(this, pdwVersion)
    end
    def send(this : IAsyncRpcChannelBuffer*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, pSync : Void*, pulStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send.call(this, pMsg, pSync, pulStatus)
    end
    def receive(this : IAsyncRpcChannelBuffer*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, pulStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.receive.call(this, pMsg, pulStatus)
    end
    def get_dest_ctx_ex(this : IAsyncRpcChannelBuffer*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, pdwDestContext : UInt32*, ppvDestContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dest_ctx_ex.call(this, pMsg, pdwDestContext, ppvDestContext)
    end

  end

  @[Extern]
  struct IRpcChannelBuffer3Vtable
    getter query_interface : Proc(IRpcChannelBuffer3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRpcChannelBuffer3*, UInt32)
    getter release : Proc(IRpcChannelBuffer3*, UInt32)
    getter get_buffer : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter send_receive : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Win32cr::Foundation::HRESULT)
    getter free_buffer : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, Win32cr::Foundation::HRESULT)
    getter get_dest_ctx : Proc(IRpcChannelBuffer3*, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter is_connected : Proc(IRpcChannelBuffer3*, Win32cr::Foundation::HRESULT)
    getter get_protocol_version : Proc(IRpcChannelBuffer3*, UInt32*, Win32cr::Foundation::HRESULT)
    getter send : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Win32cr::Foundation::HRESULT)
    getter receive : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter cancel : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, Win32cr::Foundation::HRESULT)
    getter get_call_context : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_dest_ctx_ex : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter get_state : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32*, Win32cr::Foundation::HRESULT)
    getter register_async : Proc(IRpcChannelBuffer3*, Win32cr::System::Com::RPCOLEMESSAGE*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_buffer, @send_receive, @free_buffer, @get_dest_ctx, @is_connected, @get_protocol_version, @send, @receive, @cancel, @get_call_context, @get_dest_ctx_ex, @get_state, @register_async)
    end
  end

  @[Extern]
  struct IRpcChannelBuffer3
    GUID = LibC::GUID.new(0x25b15600_u32, 0x115_u16, 0x11d0_u16, StaticArray[0xbf_u8, 0xd_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xb8_u8, 0xdf_u8, 0xd2_u8])
    getter lpVtbl : IRpcChannelBuffer3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRpcChannelBuffer3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRpcChannelBuffer3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRpcChannelBuffer3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_buffer(this : IRpcChannelBuffer3*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*, riid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_buffer.call(this, pMessage, riid)
    end
    def send_receive(this : IRpcChannelBuffer3*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*, pStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_receive.call(this, pMessage, pStatus)
    end
    def free_buffer(this : IRpcChannelBuffer3*, pMessage : Win32cr::System::Com::RPCOLEMESSAGE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_buffer.call(this, pMessage)
    end
    def get_dest_ctx(this : IRpcChannelBuffer3*, pdwDestContext : UInt32*, ppvDestContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dest_ctx.call(this, pdwDestContext, ppvDestContext)
    end
    def is_connected(this : IRpcChannelBuffer3*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_connected.call(this)
    end
    def get_protocol_version(this : IRpcChannelBuffer3*, pdwVersion : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_protocol_version.call(this, pdwVersion)
    end
    def send(this : IRpcChannelBuffer3*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, pulStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send.call(this, pMsg, pulStatus)
    end
    def receive(this : IRpcChannelBuffer3*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, ulSize : UInt32, pulStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.receive.call(this, pMsg, ulSize, pulStatus)
    end
    def cancel(this : IRpcChannelBuffer3*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cancel.call(this, pMsg)
    end
    def get_call_context(this : IRpcChannelBuffer3*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, riid : LibC::GUID*, pInterface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_call_context.call(this, pMsg, riid, pInterface)
    end
    def get_dest_ctx_ex(this : IRpcChannelBuffer3*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, pdwDestContext : UInt32*, ppvDestContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dest_ctx_ex.call(this, pMsg, pdwDestContext, ppvDestContext)
    end
    def get_state(this : IRpcChannelBuffer3*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, pState : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_state.call(this, pMsg, pState)
    end
    def register_async(this : IRpcChannelBuffer3*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, pAsyncMgr : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_async.call(this, pMsg, pAsyncMgr)
    end

  end

  @[Extern]
  struct IRpcSyntaxNegotiateVtable
    getter query_interface : Proc(IRpcSyntaxNegotiate*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRpcSyntaxNegotiate*, UInt32)
    getter release : Proc(IRpcSyntaxNegotiate*, UInt32)
    getter negotiate_syntax : Proc(IRpcSyntaxNegotiate*, Win32cr::System::Com::RPCOLEMESSAGE*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @negotiate_syntax)
    end
  end

  @[Extern]
  struct IRpcSyntaxNegotiate
    GUID = LibC::GUID.new(0x58a08519_u32, 0x24c8_u16, 0x4935_u16, StaticArray[0xb4_u8, 0x82_u8, 0x3f_u8, 0xd8_u8, 0x23_u8, 0x33_u8, 0x3a_u8, 0x4f_u8])
    getter lpVtbl : IRpcSyntaxNegotiateVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRpcSyntaxNegotiate*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRpcSyntaxNegotiate*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRpcSyntaxNegotiate*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def negotiate_syntax(this : IRpcSyntaxNegotiate*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.negotiate_syntax.call(this, pMsg)
    end

  end

  @[Extern]
  struct IRpcProxyBufferVtable
    getter query_interface : Proc(IRpcProxyBuffer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRpcProxyBuffer*, UInt32)
    getter release : Proc(IRpcProxyBuffer*, UInt32)
    getter connect : Proc(IRpcProxyBuffer*, Void*, Win32cr::Foundation::HRESULT)
    getter disconnect : Proc(IRpcProxyBuffer*, Void)
    def initialize(@query_interface, @add_ref, @release, @connect, @disconnect)
    end
  end

  @[Extern]
  struct IRpcProxyBuffer
    GUID = LibC::GUID.new(0xd5f56a34_u32, 0x593b_u16, 0x101a_u16, StaticArray[0xb5_u8, 0x69_u8, 0x8_u8, 0x0_u8, 0x2b_u8, 0x2d_u8, 0xbf_u8, 0x7a_u8])
    getter lpVtbl : IRpcProxyBufferVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRpcProxyBuffer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRpcProxyBuffer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRpcProxyBuffer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def connect(this : IRpcProxyBuffer*, pRpcChannelBuffer : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connect.call(this, pRpcChannelBuffer)
    end
    def disconnect(this : IRpcProxyBuffer*) : Void
      @lpVtbl.try &.value.disconnect.call(this)
    end

  end

  @[Extern]
  struct IRpcStubBufferVtable
    getter query_interface : Proc(IRpcStubBuffer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRpcStubBuffer*, UInt32)
    getter release : Proc(IRpcStubBuffer*, UInt32)
    getter connect : Proc(IRpcStubBuffer*, Void*, Win32cr::Foundation::HRESULT)
    getter disconnect : Proc(IRpcStubBuffer*, Void)
    getter invoke : Proc(IRpcStubBuffer*, Win32cr::System::Com::RPCOLEMESSAGE*, Void*, Win32cr::Foundation::HRESULT)
    getter is_iid_supported : Proc(IRpcStubBuffer*, LibC::GUID*, Void*)
    getter count_refs : Proc(IRpcStubBuffer*, UInt32)
    getter debug_server_query_interface : Proc(IRpcStubBuffer*, Void**, Win32cr::Foundation::HRESULT)
    getter debug_server_release : Proc(IRpcStubBuffer*, Void*, Void)
    def initialize(@query_interface, @add_ref, @release, @connect, @disconnect, @invoke, @is_iid_supported, @count_refs, @debug_server_query_interface, @debug_server_release)
    end
  end

  @[Extern]
  struct IRpcStubBuffer
    GUID = LibC::GUID.new(0xd5f56afc_u32, 0x593b_u16, 0x101a_u16, StaticArray[0xb5_u8, 0x69_u8, 0x8_u8, 0x0_u8, 0x2b_u8, 0x2d_u8, 0xbf_u8, 0x7a_u8])
    getter lpVtbl : IRpcStubBufferVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRpcStubBuffer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRpcStubBuffer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRpcStubBuffer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def connect(this : IRpcStubBuffer*, pUnkServer : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connect.call(this, pUnkServer)
    end
    def disconnect(this : IRpcStubBuffer*) : Void
      @lpVtbl.try &.value.disconnect.call(this)
    end
    def invoke(this : IRpcStubBuffer*, _prpcmsg : Win32cr::System::Com::RPCOLEMESSAGE*, _p_rpc_channel_buffer : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, _prpcmsg, _p_rpc_channel_buffer)
    end
    def is_iid_supported(this : IRpcStubBuffer*, riid : LibC::GUID*) : Void*
      @lpVtbl.try &.value.is_iid_supported.call(this, riid)
    end
    def count_refs(this : IRpcStubBuffer*) : UInt32
      @lpVtbl.try &.value.count_refs.call(this)
    end
    def debug_server_query_interface(this : IRpcStubBuffer*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.debug_server_query_interface.call(this, ppv)
    end
    def debug_server_release(this : IRpcStubBuffer*, pv : Void*) : Void
      @lpVtbl.try &.value.debug_server_release.call(this, pv)
    end

  end

  @[Extern]
  struct IPSFactoryBufferVtable
    getter query_interface : Proc(IPSFactoryBuffer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPSFactoryBuffer*, UInt32)
    getter release : Proc(IPSFactoryBuffer*, UInt32)
    getter create_proxy : Proc(IPSFactoryBuffer*, Void*, LibC::GUID*, Void**, Void**, Win32cr::Foundation::HRESULT)
    getter create_stub : Proc(IPSFactoryBuffer*, LibC::GUID*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_proxy, @create_stub)
    end
  end

  @[Extern]
  struct IPSFactoryBuffer
    GUID = LibC::GUID.new(0xd5f569d0_u32, 0x593b_u16, 0x101a_u16, StaticArray[0xb5_u8, 0x69_u8, 0x8_u8, 0x0_u8, 0x2b_u8, 0x2d_u8, 0xbf_u8, 0x7a_u8])
    getter lpVtbl : IPSFactoryBufferVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPSFactoryBuffer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPSFactoryBuffer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPSFactoryBuffer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_proxy(this : IPSFactoryBuffer*, pUnkOuter : Void*, riid : LibC::GUID*, ppProxy : Void**, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_proxy.call(this, pUnkOuter, riid, ppProxy, ppv)
    end
    def create_stub(this : IPSFactoryBuffer*, riid : LibC::GUID*, pUnkServer : Void*, ppStub : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_stub.call(this, riid, pUnkServer, ppStub)
    end

  end

  @[Extern]
  struct IChannelHookVtable
    getter query_interface : Proc(IChannelHook*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IChannelHook*, UInt32)
    getter release : Proc(IChannelHook*, UInt32)
    getter client_get_size : Proc(IChannelHook*, LibC::GUID*, LibC::GUID*, UInt32*, Void)
    getter client_fill_buffer : Proc(IChannelHook*, LibC::GUID*, LibC::GUID*, UInt32*, Void*, Void)
    getter client_notify : Proc(IChannelHook*, LibC::GUID*, LibC::GUID*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT, Void)
    getter server_notify : Proc(IChannelHook*, LibC::GUID*, LibC::GUID*, UInt32, Void*, UInt32, Void)
    getter server_get_size : Proc(IChannelHook*, LibC::GUID*, LibC::GUID*, Win32cr::Foundation::HRESULT, UInt32*, Void)
    getter server_fill_buffer : Proc(IChannelHook*, LibC::GUID*, LibC::GUID*, UInt32*, Void*, Win32cr::Foundation::HRESULT, Void)
    def initialize(@query_interface, @add_ref, @release, @client_get_size, @client_fill_buffer, @client_notify, @server_notify, @server_get_size, @server_fill_buffer)
    end
  end

  @[Extern]
  struct IChannelHook
    GUID = LibC::GUID.new(0x1008c4a0_u32, 0x7613_u16, 0x11cf_u16, StaticArray[0x9a_u8, 0xf1_u8, 0x0_u8, 0x20_u8, 0xaf_u8, 0x6e_u8, 0x72_u8, 0xf4_u8])
    getter lpVtbl : IChannelHookVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IChannelHook*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IChannelHook*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IChannelHook*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def client_get_size(this : IChannelHook*, uExtent : LibC::GUID*, riid : LibC::GUID*, pDataSize : UInt32*) : Void
      @lpVtbl.try &.value.client_get_size.call(this, uExtent, riid, pDataSize)
    end
    def client_fill_buffer(this : IChannelHook*, uExtent : LibC::GUID*, riid : LibC::GUID*, pDataSize : UInt32*, pDataBuffer : Void*) : Void
      @lpVtbl.try &.value.client_fill_buffer.call(this, uExtent, riid, pDataSize, pDataBuffer)
    end
    def client_notify(this : IChannelHook*, uExtent : LibC::GUID*, riid : LibC::GUID*, cbDataSize : UInt32, pDataBuffer : Void*, lDataRep : UInt32, hrFault : Win32cr::Foundation::HRESULT) : Void
      @lpVtbl.try &.value.client_notify.call(this, uExtent, riid, cbDataSize, pDataBuffer, lDataRep, hrFault)
    end
    def server_notify(this : IChannelHook*, uExtent : LibC::GUID*, riid : LibC::GUID*, cbDataSize : UInt32, pDataBuffer : Void*, lDataRep : UInt32) : Void
      @lpVtbl.try &.value.server_notify.call(this, uExtent, riid, cbDataSize, pDataBuffer, lDataRep)
    end
    def server_get_size(this : IChannelHook*, uExtent : LibC::GUID*, riid : LibC::GUID*, hrFault : Win32cr::Foundation::HRESULT, pDataSize : UInt32*) : Void
      @lpVtbl.try &.value.server_get_size.call(this, uExtent, riid, hrFault, pDataSize)
    end
    def server_fill_buffer(this : IChannelHook*, uExtent : LibC::GUID*, riid : LibC::GUID*, pDataSize : UInt32*, pDataBuffer : Void*, hrFault : Win32cr::Foundation::HRESULT) : Void
      @lpVtbl.try &.value.server_fill_buffer.call(this, uExtent, riid, pDataSize, pDataBuffer, hrFault)
    end

  end

  @[Extern]
  struct IClientSecurityVtable
    getter query_interface : Proc(IClientSecurity*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IClientSecurity*, UInt32)
    getter release : Proc(IClientSecurity*, UInt32)
    getter query_blanket : Proc(IClientSecurity*, Void*, UInt32*, UInt32*, UInt16**, Win32cr::System::Com::RPC_C_AUTHN_LEVEL*, Win32cr::System::Com::RPC_C_IMP_LEVEL*, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_blanket : Proc(IClientSecurity*, Void*, UInt32, UInt32, Win32cr::Foundation::PWSTR, Win32cr::System::Com::RPC_C_AUTHN_LEVEL, Win32cr::System::Com::RPC_C_IMP_LEVEL, Void*, Win32cr::System::Com::EOLE_AUTHENTICATION_CAPABILITIES, Win32cr::Foundation::HRESULT)
    getter copy_proxy : Proc(IClientSecurity*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_blanket, @set_blanket, @copy_proxy)
    end
  end

  @[Extern]
  struct IClientSecurity
    GUID = LibC::GUID.new(0x13d_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IClientSecurityVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IClientSecurity*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IClientSecurity*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IClientSecurity*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_blanket(this : IClientSecurity*, pProxy : Void*, pAuthnSvc : UInt32*, pAuthzSvc : UInt32*, pServerPrincName : UInt16**, pAuthnLevel : Win32cr::System::Com::RPC_C_AUTHN_LEVEL*, pImpLevel : Win32cr::System::Com::RPC_C_IMP_LEVEL*, pAuthInfo : Void**, pCapabilites : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_blanket.call(this, pProxy, pAuthnSvc, pAuthzSvc, pServerPrincName, pAuthnLevel, pImpLevel, pAuthInfo, pCapabilites)
    end
    def set_blanket(this : IClientSecurity*, pProxy : Void*, dwAuthnSvc : UInt32, dwAuthzSvc : UInt32, pServerPrincName : Win32cr::Foundation::PWSTR, dwAuthnLevel : Win32cr::System::Com::RPC_C_AUTHN_LEVEL, dwImpLevel : Win32cr::System::Com::RPC_C_IMP_LEVEL, pAuthInfo : Void*, dwCapabilities : Win32cr::System::Com::EOLE_AUTHENTICATION_CAPABILITIES) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blanket.call(this, pProxy, dwAuthnSvc, dwAuthzSvc, pServerPrincName, dwAuthnLevel, dwImpLevel, pAuthInfo, dwCapabilities)
    end
    def copy_proxy(this : IClientSecurity*, pProxy : Void*, ppCopy : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_proxy.call(this, pProxy, ppCopy)
    end

  end

  @[Extern]
  struct IServerSecurityVtable
    getter query_interface : Proc(IServerSecurity*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IServerSecurity*, UInt32)
    getter release : Proc(IServerSecurity*, UInt32)
    getter query_blanket : Proc(IServerSecurity*, UInt32*, UInt32*, UInt16**, UInt32*, UInt32*, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter impersonate_client : Proc(IServerSecurity*, Win32cr::Foundation::HRESULT)
    getter revert_to_self : Proc(IServerSecurity*, Win32cr::Foundation::HRESULT)
    getter is_impersonating : Proc(IServerSecurity*, Win32cr::Foundation::BOOL)
    def initialize(@query_interface, @add_ref, @release, @query_blanket, @impersonate_client, @revert_to_self, @is_impersonating)
    end
  end

  @[Extern]
  struct IServerSecurity
    GUID = LibC::GUID.new(0x13e_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IServerSecurityVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IServerSecurity*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IServerSecurity*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IServerSecurity*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_blanket(this : IServerSecurity*, pAuthnSvc : UInt32*, pAuthzSvc : UInt32*, pServerPrincName : UInt16**, pAuthnLevel : UInt32*, pImpLevel : UInt32*, pPrivs : Void**, pCapabilities : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_blanket.call(this, pAuthnSvc, pAuthzSvc, pServerPrincName, pAuthnLevel, pImpLevel, pPrivs, pCapabilities)
    end
    def impersonate_client(this : IServerSecurity*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.impersonate_client.call(this)
    end
    def revert_to_self(this : IServerSecurity*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revert_to_self.call(this)
    end
    def is_impersonating(this : IServerSecurity*) : Win32cr::Foundation::BOOL
      @lpVtbl.try &.value.is_impersonating.call(this)
    end

  end

  @[Extern]
  struct IRpcOptionsVtable
    getter query_interface : Proc(IRpcOptions*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRpcOptions*, UInt32)
    getter release : Proc(IRpcOptions*, UInt32)
    getter set : Proc(IRpcOptions*, Void*, Win32cr::System::Com::RPCOPT_PROPERTIES, LibC::UIntPtrT, Win32cr::Foundation::HRESULT)
    getter query : Proc(IRpcOptions*, Void*, Win32cr::System::Com::RPCOPT_PROPERTIES, LibC::UIntPtrT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set, @query)
    end
  end

  @[Extern]
  struct IRpcOptions
    GUID = LibC::GUID.new(0x144_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IRpcOptionsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRpcOptions*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRpcOptions*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRpcOptions*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set(this : IRpcOptions*, pPrx : Void*, dwProperty : Win32cr::System::Com::RPCOPT_PROPERTIES, dwValue : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set.call(this, pPrx, dwProperty, dwValue)
    end
    def query(this : IRpcOptions*, pPrx : Void*, dwProperty : Win32cr::System::Com::RPCOPT_PROPERTIES, pdwValue : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query.call(this, pPrx, dwProperty, pdwValue)
    end

  end

  @[Extern]
  struct IGlobalOptionsVtable
    getter query_interface : Proc(IGlobalOptions*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IGlobalOptions*, UInt32)
    getter release : Proc(IGlobalOptions*, UInt32)
    getter set : Proc(IGlobalOptions*, Win32cr::System::Com::GLOBALOPT_PROPERTIES, LibC::UIntPtrT, Win32cr::Foundation::HRESULT)
    getter query : Proc(IGlobalOptions*, Win32cr::System::Com::GLOBALOPT_PROPERTIES, LibC::UIntPtrT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set, @query)
    end
  end

  @[Extern]
  struct IGlobalOptions
    GUID = LibC::GUID.new(0x15b_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IGlobalOptionsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IGlobalOptions*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IGlobalOptions*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IGlobalOptions*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set(this : IGlobalOptions*, dwProperty : Win32cr::System::Com::GLOBALOPT_PROPERTIES, dwValue : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set.call(this, dwProperty, dwValue)
    end
    def query(this : IGlobalOptions*, dwProperty : Win32cr::System::Com::GLOBALOPT_PROPERTIES, pdwValue : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query.call(this, dwProperty, pdwValue)
    end

  end

  @[Extern]
  struct ISurrogateVtable
    getter query_interface : Proc(ISurrogate*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISurrogate*, UInt32)
    getter release : Proc(ISurrogate*, UInt32)
    getter load_dll_server : Proc(ISurrogate*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter free_surrogate : Proc(ISurrogate*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @load_dll_server, @free_surrogate)
    end
  end

  @[Extern]
  struct ISurrogate
    GUID = LibC::GUID.new(0x22_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ISurrogateVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISurrogate*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISurrogate*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISurrogate*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def load_dll_server(this : ISurrogate*, clsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_dll_server.call(this, clsid)
    end
    def free_surrogate(this : ISurrogate*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_surrogate.call(this)
    end

  end

  @[Extern]
  struct IGlobalInterfaceTableVtable
    getter query_interface : Proc(IGlobalInterfaceTable*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IGlobalInterfaceTable*, UInt32)
    getter release : Proc(IGlobalInterfaceTable*, UInt32)
    getter register_interface_in_global : Proc(IGlobalInterfaceTable*, Void*, LibC::GUID*, UInt32*, Win32cr::Foundation::HRESULT)
    getter revoke_interface_from_global : Proc(IGlobalInterfaceTable*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_interface_from_global : Proc(IGlobalInterfaceTable*, UInt32, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register_interface_in_global, @revoke_interface_from_global, @get_interface_from_global)
    end
  end

  @[Extern]
  struct IGlobalInterfaceTable
    GUID = LibC::GUID.new(0x146_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IGlobalInterfaceTableVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IGlobalInterfaceTable*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IGlobalInterfaceTable*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IGlobalInterfaceTable*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register_interface_in_global(this : IGlobalInterfaceTable*, pUnk : Void*, riid : LibC::GUID*, pdwCookie : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_interface_in_global.call(this, pUnk, riid, pdwCookie)
    end
    def revoke_interface_from_global(this : IGlobalInterfaceTable*, dwCookie : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revoke_interface_from_global.call(this, dwCookie)
    end
    def get_interface_from_global(this : IGlobalInterfaceTable*, dwCookie : UInt32, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_interface_from_global.call(this, dwCookie, riid, ppv)
    end

  end

  @[Extern]
  struct ISynchronizeVtable
    getter query_interface : Proc(ISynchronize*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISynchronize*, UInt32)
    getter release : Proc(ISynchronize*, UInt32)
    getter wait : Proc(ISynchronize*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter signal : Proc(ISynchronize*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(ISynchronize*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @wait, @signal, @reset)
    end
  end

  @[Extern]
  struct ISynchronize
    GUID = LibC::GUID.new(0x30_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ISynchronizeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISynchronize*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISynchronize*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISynchronize*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def wait(this : ISynchronize*, dwFlags : UInt32, dwMilliseconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait.call(this, dwFlags, dwMilliseconds)
    end
    def signal(this : ISynchronize*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.signal.call(this)
    end
    def reset(this : ISynchronize*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end

  end

  @[Extern]
  struct ISynchronizeHandleVtable
    getter query_interface : Proc(ISynchronizeHandle*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISynchronizeHandle*, UInt32)
    getter release : Proc(ISynchronizeHandle*, UInt32)
    getter get_handle : Proc(ISynchronizeHandle*, Win32cr::Foundation::HANDLE*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_handle)
    end
  end

  @[Extern]
  struct ISynchronizeHandle
    GUID = LibC::GUID.new(0x31_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ISynchronizeHandleVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISynchronizeHandle*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISynchronizeHandle*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISynchronizeHandle*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_handle(this : ISynchronizeHandle*, ph : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_handle.call(this, ph)
    end

  end

  @[Extern]
  struct ISynchronizeEventVtable
    getter query_interface : Proc(ISynchronizeEvent*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISynchronizeEvent*, UInt32)
    getter release : Proc(ISynchronizeEvent*, UInt32)
    getter get_handle : Proc(ISynchronizeEvent*, Win32cr::Foundation::HANDLE*, Win32cr::Foundation::HRESULT)
    getter set_event_handle : Proc(ISynchronizeEvent*, Win32cr::Foundation::HANDLE*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_handle, @set_event_handle)
    end
  end

  @[Extern]
  struct ISynchronizeEvent
    GUID = LibC::GUID.new(0x32_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ISynchronizeEventVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISynchronizeEvent*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISynchronizeEvent*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISynchronizeEvent*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_handle(this : ISynchronizeEvent*, ph : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_handle.call(this, ph)
    end
    def set_event_handle(this : ISynchronizeEvent*, ph : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_event_handle.call(this, ph)
    end

  end

  @[Extern]
  struct ISynchronizeContainerVtable
    getter query_interface : Proc(ISynchronizeContainer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISynchronizeContainer*, UInt32)
    getter release : Proc(ISynchronizeContainer*, UInt32)
    getter add_synchronize : Proc(ISynchronizeContainer*, Void*, Win32cr::Foundation::HRESULT)
    getter wait_multiple : Proc(ISynchronizeContainer*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_synchronize, @wait_multiple)
    end
  end

  @[Extern]
  struct ISynchronizeContainer
    GUID = LibC::GUID.new(0x33_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ISynchronizeContainerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISynchronizeContainer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISynchronizeContainer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISynchronizeContainer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_synchronize(this : ISynchronizeContainer*, pSync : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_synchronize.call(this, pSync)
    end
    def wait_multiple(this : ISynchronizeContainer*, dwFlags : UInt32, dwTimeOut : UInt32, ppSync : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_multiple.call(this, dwFlags, dwTimeOut, ppSync)
    end

  end

  @[Extern]
  struct ISynchronizeMutexVtable
    getter query_interface : Proc(ISynchronizeMutex*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISynchronizeMutex*, UInt32)
    getter release : Proc(ISynchronizeMutex*, UInt32)
    getter wait : Proc(ISynchronizeMutex*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter signal : Proc(ISynchronizeMutex*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(ISynchronizeMutex*, Win32cr::Foundation::HRESULT)
    getter release_mutex : Proc(ISynchronizeMutex*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @wait, @signal, @reset, @release_mutex)
    end
  end

  @[Extern]
  struct ISynchronizeMutex
    GUID = LibC::GUID.new(0x25_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ISynchronizeMutexVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISynchronizeMutex*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISynchronizeMutex*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISynchronizeMutex*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def wait(this : ISynchronizeMutex*, dwFlags : UInt32, dwMilliseconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait.call(this, dwFlags, dwMilliseconds)
    end
    def signal(this : ISynchronizeMutex*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.signal.call(this)
    end
    def reset(this : ISynchronizeMutex*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def release_mutex(this : ISynchronizeMutex*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_mutex.call(this)
    end

  end

  @[Extern]
  struct ICancelMethodCallsVtable
    getter query_interface : Proc(ICancelMethodCalls*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICancelMethodCalls*, UInt32)
    getter release : Proc(ICancelMethodCalls*, UInt32)
    getter cancel : Proc(ICancelMethodCalls*, UInt32, Win32cr::Foundation::HRESULT)
    getter test_cancel : Proc(ICancelMethodCalls*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @cancel, @test_cancel)
    end
  end

  @[Extern]
  struct ICancelMethodCalls
    GUID = LibC::GUID.new(0x29_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ICancelMethodCallsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICancelMethodCalls*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICancelMethodCalls*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICancelMethodCalls*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def cancel(this : ICancelMethodCalls*, ulSeconds : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.cancel.call(this, ulSeconds)
    end
    def test_cancel(this : ICancelMethodCalls*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.test_cancel.call(this)
    end

  end

  @[Extern]
  struct IAsyncManagerVtable
    getter query_interface : Proc(IAsyncManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAsyncManager*, UInt32)
    getter release : Proc(IAsyncManager*, UInt32)
    getter complete_call : Proc(IAsyncManager*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    getter get_call_context : Proc(IAsyncManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_state : Proc(IAsyncManager*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @complete_call, @get_call_context, @get_state)
    end
  end

  @[Extern]
  struct IAsyncManager
    GUID = LibC::GUID.new(0x2a_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IAsyncManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAsyncManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAsyncManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAsyncManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def complete_call(this : IAsyncManager*, result : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.complete_call.call(this, result)
    end
    def get_call_context(this : IAsyncManager*, riid : LibC::GUID*, pInterface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_call_context.call(this, riid, pInterface)
    end
    def get_state(this : IAsyncManager*, pulStateFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_state.call(this, pulStateFlags)
    end

  end

  @[Extern]
  struct ICallFactoryVtable
    getter query_interface : Proc(ICallFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICallFactory*, UInt32)
    getter release : Proc(ICallFactory*, UInt32)
    getter create_call : Proc(ICallFactory*, LibC::GUID*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_call)
    end
  end

  @[Extern]
  struct ICallFactory
    GUID = LibC::GUID.new(0x1c733a30_u32, 0x2a1c_u16, 0x11ce_u16, StaticArray[0xad_u8, 0xe5_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x44_u8, 0x77_u8, 0x3d_u8])
    getter lpVtbl : ICallFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICallFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICallFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICallFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_call(this : ICallFactory*, riid : LibC::GUID*, pCtrlUnk : Void*, riid2 : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_call.call(this, riid, pCtrlUnk, riid2, ppv)
    end

  end

  @[Extern]
  struct IRpcHelperVtable
    getter query_interface : Proc(IRpcHelper*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRpcHelper*, UInt32)
    getter release : Proc(IRpcHelper*, UInt32)
    getter get_dcom_protocol_version : Proc(IRpcHelper*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_iid_from_objref : Proc(IRpcHelper*, Void*, LibC::GUID**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_dcom_protocol_version, @get_iid_from_objref)
    end
  end

  @[Extern]
  struct IRpcHelper
    GUID = LibC::GUID.new(0x149_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IRpcHelperVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRpcHelper*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRpcHelper*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRpcHelper*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_dcom_protocol_version(this : IRpcHelper*, pComVersion : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dcom_protocol_version.call(this, pComVersion)
    end
    def get_iid_from_objref(this : IRpcHelper*, pObjRef : Void*, piid : LibC::GUID**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_iid_from_objref.call(this, pObjRef, piid)
    end

  end

  @[Extern]
  struct IReleaseMarshalBuffersVtable
    getter query_interface : Proc(IReleaseMarshalBuffers*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IReleaseMarshalBuffers*, UInt32)
    getter release : Proc(IReleaseMarshalBuffers*, UInt32)
    getter release_marshal_buffer : Proc(IReleaseMarshalBuffers*, Win32cr::System::Com::RPCOLEMESSAGE*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @release_marshal_buffer)
    end
  end

  @[Extern]
  struct IReleaseMarshalBuffers
    GUID = LibC::GUID.new(0xeb0cb9e8_u32, 0x7996_u16, 0x11d2_u16, StaticArray[0x87_u8, 0x2e_u8, 0x0_u8, 0x0_u8, 0xf8_u8, 0x8_u8, 0x8_u8, 0x59_u8])
    getter lpVtbl : IReleaseMarshalBuffersVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IReleaseMarshalBuffers*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IReleaseMarshalBuffers*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IReleaseMarshalBuffers*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def release_marshal_buffer(this : IReleaseMarshalBuffers*, pMsg : Win32cr::System::Com::RPCOLEMESSAGE*, dwFlags : UInt32, pChnl : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_marshal_buffer.call(this, pMsg, dwFlags, pChnl)
    end

  end

  @[Extern]
  struct IWaitMultipleVtable
    getter query_interface : Proc(IWaitMultiple*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWaitMultiple*, UInt32)
    getter release : Proc(IWaitMultiple*, UInt32)
    getter wait_multiple : Proc(IWaitMultiple*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter add_synchronize : Proc(IWaitMultiple*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @wait_multiple, @add_synchronize)
    end
  end

  @[Extern]
  struct IWaitMultiple
    GUID = LibC::GUID.new(0x2b_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IWaitMultipleVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWaitMultiple*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWaitMultiple*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWaitMultiple*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def wait_multiple(this : IWaitMultiple*, timeout : UInt32, pSync : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_multiple.call(this, timeout, pSync)
    end
    def add_synchronize(this : IWaitMultiple*, pSync : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_synchronize.call(this, pSync)
    end

  end

  @[Extern]
  struct IAddrTrackingControlVtable
    getter query_interface : Proc(IAddrTrackingControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAddrTrackingControl*, UInt32)
    getter release : Proc(IAddrTrackingControl*, UInt32)
    getter enable_com_dynamic_addr_tracking : Proc(IAddrTrackingControl*, Win32cr::Foundation::HRESULT)
    getter disable_com_dynamic_addr_tracking : Proc(IAddrTrackingControl*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @enable_com_dynamic_addr_tracking, @disable_com_dynamic_addr_tracking)
    end
  end

  @[Extern]
  struct IAddrTrackingControl
    GUID = LibC::GUID.new(0x147_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IAddrTrackingControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAddrTrackingControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAddrTrackingControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAddrTrackingControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def enable_com_dynamic_addr_tracking(this : IAddrTrackingControl*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enable_com_dynamic_addr_tracking.call(this)
    end
    def disable_com_dynamic_addr_tracking(this : IAddrTrackingControl*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disable_com_dynamic_addr_tracking.call(this)
    end

  end

  @[Extern]
  struct IAddrExclusionControlVtable
    getter query_interface : Proc(IAddrExclusionControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAddrExclusionControl*, UInt32)
    getter release : Proc(IAddrExclusionControl*, UInt32)
    getter get_current_addr_exclusion_list : Proc(IAddrExclusionControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter update_addr_exclusion_list : Proc(IAddrExclusionControl*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current_addr_exclusion_list, @update_addr_exclusion_list)
    end
  end

  @[Extern]
  struct IAddrExclusionControl
    GUID = LibC::GUID.new(0x148_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IAddrExclusionControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAddrExclusionControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAddrExclusionControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAddrExclusionControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current_addr_exclusion_list(this : IAddrExclusionControl*, riid : LibC::GUID*, ppEnumerator : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current_addr_exclusion_list.call(this, riid, ppEnumerator)
    end
    def update_addr_exclusion_list(this : IAddrExclusionControl*, pEnumerator : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_addr_exclusion_list.call(this, pEnumerator)
    end

  end

  @[Extern]
  struct IPipeByteVtable
    getter query_interface : Proc(IPipeByte*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPipeByte*, UInt32)
    getter release : Proc(IPipeByte*, UInt32)
    getter pull : Proc(IPipeByte*, UInt8*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter push : Proc(IPipeByte*, UInt8*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @pull, @push)
    end
  end

  @[Extern]
  struct IPipeByte
    GUID = LibC::GUID.new(0xdb2f3aca_u32, 0x2f86_u16, 0x11d1_u16, StaticArray[0x8e_u8, 0x4_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x98_u8, 0x9a_u8])
    getter lpVtbl : IPipeByteVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPipeByte*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPipeByte*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPipeByte*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def pull(this : IPipeByte*, buf : UInt8*, cRequest : UInt32, pcReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pull.call(this, buf, cRequest, pcReturned)
    end
    def push(this : IPipeByte*, buf : UInt8*, cSent : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.push.call(this, buf, cSent)
    end

  end

  @[Extern]
  struct AsyncIPipeByteVtable
    getter query_interface : Proc(AsyncIPipeByte*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(AsyncIPipeByte*, UInt32)
    getter release : Proc(AsyncIPipeByte*, UInt32)
    getter begin_pull : Proc(AsyncIPipeByte*, UInt32, Win32cr::Foundation::HRESULT)
    getter finish_pull : Proc(AsyncIPipeByte*, UInt8*, UInt32*, Win32cr::Foundation::HRESULT)
    getter begin_push : Proc(AsyncIPipeByte*, UInt8*, UInt32, Win32cr::Foundation::HRESULT)
    getter finish_push : Proc(AsyncIPipeByte*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @begin_pull, @finish_pull, @begin_push, @finish_push)
    end
  end

  @[Extern]
  struct AsyncIPipeByte
    GUID = LibC::GUID.new(0xdb2f3acb_u32, 0x2f86_u16, 0x11d1_u16, StaticArray[0x8e_u8, 0x4_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x98_u8, 0x9a_u8])
    getter lpVtbl : AsyncIPipeByteVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : AsyncIPipeByte*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : AsyncIPipeByte*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : AsyncIPipeByte*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_pull(this : AsyncIPipeByte*, cRequest : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_pull.call(this, cRequest)
    end
    def finish_pull(this : AsyncIPipeByte*, buf : UInt8*, pcReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finish_pull.call(this, buf, pcReturned)
    end
    def begin_push(this : AsyncIPipeByte*, buf : UInt8*, cSent : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_push.call(this, buf, cSent)
    end
    def finish_push(this : AsyncIPipeByte*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finish_push.call(this)
    end

  end

  @[Extern]
  struct IPipeLongVtable
    getter query_interface : Proc(IPipeLong*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPipeLong*, UInt32)
    getter release : Proc(IPipeLong*, UInt32)
    getter pull : Proc(IPipeLong*, Int32*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter push : Proc(IPipeLong*, Int32*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @pull, @push)
    end
  end

  @[Extern]
  struct IPipeLong
    GUID = LibC::GUID.new(0xdb2f3acc_u32, 0x2f86_u16, 0x11d1_u16, StaticArray[0x8e_u8, 0x4_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x98_u8, 0x9a_u8])
    getter lpVtbl : IPipeLongVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPipeLong*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPipeLong*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPipeLong*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def pull(this : IPipeLong*, buf : Int32*, cRequest : UInt32, pcReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pull.call(this, buf, cRequest, pcReturned)
    end
    def push(this : IPipeLong*, buf : Int32*, cSent : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.push.call(this, buf, cSent)
    end

  end

  @[Extern]
  struct AsyncIPipeLongVtable
    getter query_interface : Proc(AsyncIPipeLong*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(AsyncIPipeLong*, UInt32)
    getter release : Proc(AsyncIPipeLong*, UInt32)
    getter begin_pull : Proc(AsyncIPipeLong*, UInt32, Win32cr::Foundation::HRESULT)
    getter finish_pull : Proc(AsyncIPipeLong*, Int32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter begin_push : Proc(AsyncIPipeLong*, Int32*, UInt32, Win32cr::Foundation::HRESULT)
    getter finish_push : Proc(AsyncIPipeLong*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @begin_pull, @finish_pull, @begin_push, @finish_push)
    end
  end

  @[Extern]
  struct AsyncIPipeLong
    GUID = LibC::GUID.new(0xdb2f3acd_u32, 0x2f86_u16, 0x11d1_u16, StaticArray[0x8e_u8, 0x4_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x98_u8, 0x9a_u8])
    getter lpVtbl : AsyncIPipeLongVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : AsyncIPipeLong*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : AsyncIPipeLong*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : AsyncIPipeLong*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_pull(this : AsyncIPipeLong*, cRequest : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_pull.call(this, cRequest)
    end
    def finish_pull(this : AsyncIPipeLong*, buf : Int32*, pcReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finish_pull.call(this, buf, pcReturned)
    end
    def begin_push(this : AsyncIPipeLong*, buf : Int32*, cSent : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_push.call(this, buf, cSent)
    end
    def finish_push(this : AsyncIPipeLong*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finish_push.call(this)
    end

  end

  @[Extern]
  struct IPipeDoubleVtable
    getter query_interface : Proc(IPipeDouble*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPipeDouble*, UInt32)
    getter release : Proc(IPipeDouble*, UInt32)
    getter pull : Proc(IPipeDouble*, Float64*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter push : Proc(IPipeDouble*, Float64*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @pull, @push)
    end
  end

  @[Extern]
  struct IPipeDouble
    GUID = LibC::GUID.new(0xdb2f3ace_u32, 0x2f86_u16, 0x11d1_u16, StaticArray[0x8e_u8, 0x4_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x98_u8, 0x9a_u8])
    getter lpVtbl : IPipeDoubleVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPipeDouble*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPipeDouble*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPipeDouble*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def pull(this : IPipeDouble*, buf : Float64*, cRequest : UInt32, pcReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pull.call(this, buf, cRequest, pcReturned)
    end
    def push(this : IPipeDouble*, buf : Float64*, cSent : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.push.call(this, buf, cSent)
    end

  end

  @[Extern]
  struct AsyncIPipeDoubleVtable
    getter query_interface : Proc(AsyncIPipeDouble*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(AsyncIPipeDouble*, UInt32)
    getter release : Proc(AsyncIPipeDouble*, UInt32)
    getter begin_pull : Proc(AsyncIPipeDouble*, UInt32, Win32cr::Foundation::HRESULT)
    getter finish_pull : Proc(AsyncIPipeDouble*, Float64*, UInt32*, Win32cr::Foundation::HRESULT)
    getter begin_push : Proc(AsyncIPipeDouble*, Float64*, UInt32, Win32cr::Foundation::HRESULT)
    getter finish_push : Proc(AsyncIPipeDouble*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @begin_pull, @finish_pull, @begin_push, @finish_push)
    end
  end

  @[Extern]
  struct AsyncIPipeDouble
    GUID = LibC::GUID.new(0xdb2f3acf_u32, 0x2f86_u16, 0x11d1_u16, StaticArray[0x8e_u8, 0x4_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x98_u8, 0x9a_u8])
    getter lpVtbl : AsyncIPipeDoubleVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : AsyncIPipeDouble*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : AsyncIPipeDouble*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : AsyncIPipeDouble*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_pull(this : AsyncIPipeDouble*, cRequest : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_pull.call(this, cRequest)
    end
    def finish_pull(this : AsyncIPipeDouble*, buf : Float64*, pcReturned : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finish_pull.call(this, buf, pcReturned)
    end
    def begin_push(this : AsyncIPipeDouble*, buf : Float64*, cSent : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_push.call(this, buf, cSent)
    end
    def finish_push(this : AsyncIPipeDouble*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finish_push.call(this)
    end

  end

  @[Extern]
  struct IEnumContextPropsVtable
    getter query_interface : Proc(IEnumContextProps*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumContextProps*, UInt32)
    getter release : Proc(IEnumContextProps*, UInt32)
    getter next__ : Proc(IEnumContextProps*, UInt32, Win32cr::System::Com::ContextProperty*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumContextProps*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumContextProps*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumContextProps*, Void**, Win32cr::Foundation::HRESULT)
    getter count : Proc(IEnumContextProps*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone, @count)
    end
  end

  @[Extern]
  struct IEnumContextProps
    GUID = LibC::GUID.new(0x1c1_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IEnumContextPropsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumContextProps*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumContextProps*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumContextProps*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumContextProps*, celt : UInt32, pContextProperties : Win32cr::System::Com::ContextProperty*, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, pContextProperties, pceltFetched)
    end
    def skip(this : IEnumContextProps*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumContextProps*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumContextProps*, ppEnumContextProps : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnumContextProps)
    end
    def count(this : IEnumContextProps*, pcelt : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.count.call(this, pcelt)
    end

  end

  @[Extern]
  struct IContextVtable
    getter query_interface : Proc(IContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IContext*, UInt32)
    getter release : Proc(IContext*, UInt32)
    getter set_property : Proc(IContext*, LibC::GUID*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter remove_property : Proc(IContext*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter get_property : Proc(IContext*, LibC::GUID*, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter enum_context_props : Proc(IContext*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_property, @remove_property, @get_property, @enum_context_props)
    end
  end

  @[Extern]
  struct IContext
    GUID = LibC::GUID.new(0x1c0_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_property(this : IContext*, rpolicyId : LibC::GUID*, flags : UInt32, pUnk : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_property.call(this, rpolicyId, flags, pUnk)
    end
    def remove_property(this : IContext*, rPolicyId : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_property.call(this, rPolicyId)
    end
    def get_property(this : IContext*, rGuid : LibC::GUID*, pFlags : UInt32*, ppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property.call(this, rGuid, pFlags, ppUnk)
    end
    def enum_context_props(this : IContext*, ppEnumContextProps : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_context_props.call(this, ppEnumContextProps)
    end

  end

  @[Extern]
  struct IComThreadingInfoVtable
    getter query_interface : Proc(IComThreadingInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IComThreadingInfo*, UInt32)
    getter release : Proc(IComThreadingInfo*, UInt32)
    getter get_current_apartment_type : Proc(IComThreadingInfo*, Win32cr::System::Com::APTTYPE*, Win32cr::Foundation::HRESULT)
    getter get_current_thread_type : Proc(IComThreadingInfo*, Win32cr::System::Com::THDTYPE*, Win32cr::Foundation::HRESULT)
    getter get_current_logical_thread_id : Proc(IComThreadingInfo*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter set_current_logical_thread_id : Proc(IComThreadingInfo*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current_apartment_type, @get_current_thread_type, @get_current_logical_thread_id, @set_current_logical_thread_id)
    end
  end

  @[Extern]
  struct IComThreadingInfo
    GUID = LibC::GUID.new(0x1ce_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IComThreadingInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IComThreadingInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IComThreadingInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IComThreadingInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current_apartment_type(this : IComThreadingInfo*, pAptType : Win32cr::System::Com::APTTYPE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current_apartment_type.call(this, pAptType)
    end
    def get_current_thread_type(this : IComThreadingInfo*, pThreadType : Win32cr::System::Com::THDTYPE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current_thread_type.call(this, pThreadType)
    end
    def get_current_logical_thread_id(this : IComThreadingInfo*, pguidLogicalThreadId : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current_logical_thread_id.call(this, pguidLogicalThreadId)
    end
    def set_current_logical_thread_id(this : IComThreadingInfo*, rguid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_current_logical_thread_id.call(this, rguid)
    end

  end

  @[Extern]
  struct IProcessInitControlVtable
    getter query_interface : Proc(IProcessInitControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProcessInitControl*, UInt32)
    getter release : Proc(IProcessInitControl*, UInt32)
    getter reset_initializer_timeout : Proc(IProcessInitControl*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @reset_initializer_timeout)
    end
  end

  @[Extern]
  struct IProcessInitControl
    GUID = LibC::GUID.new(0x72380d55_u32, 0x8d2b_u16, 0x43a3_u16, StaticArray[0x85_u8, 0x13_u8, 0x2b_u8, 0x6e_u8, 0xf3_u8, 0x14_u8, 0x34_u8, 0xe9_u8])
    getter lpVtbl : IProcessInitControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProcessInitControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProcessInitControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProcessInitControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def reset_initializer_timeout(this : IProcessInitControl*, dwSecondsRemaining : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset_initializer_timeout.call(this, dwSecondsRemaining)
    end

  end

  @[Extern]
  struct IFastRundownVtable
    getter query_interface : Proc(IFastRundown*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFastRundown*, UInt32)
    getter release : Proc(IFastRundown*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IFastRundown
    GUID = LibC::GUID.new(0x40_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IFastRundownVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFastRundown*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFastRundown*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFastRundown*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IMachineGlobalObjectTableVtable
    getter query_interface : Proc(IMachineGlobalObjectTable*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMachineGlobalObjectTable*, UInt32)
    getter release : Proc(IMachineGlobalObjectTable*, UInt32)
    getter register_object : Proc(IMachineGlobalObjectTable*, LibC::GUID*, Win32cr::Foundation::PWSTR, Void*, Win32cr::System::Com::MachineGlobalObjectTableRegistrationToken*, Win32cr::Foundation::HRESULT)
    getter get_object : Proc(IMachineGlobalObjectTable*, LibC::GUID*, Win32cr::Foundation::PWSTR, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter revoke_object : Proc(IMachineGlobalObjectTable*, Win32cr::System::Com::MachineGlobalObjectTableRegistrationToken, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register_object, @get_object, @revoke_object)
    end
  end

  @[Extern]
  struct IMachineGlobalObjectTable
    GUID = LibC::GUID.new(0x26d709ac_u32, 0xf70b_u16, 0x4421_u16, StaticArray[0xa9_u8, 0x6f_u8, 0xd2_u8, 0x87_u8, 0x8f_u8, 0xaf_u8, 0xb0_u8, 0xd_u8])
    getter lpVtbl : IMachineGlobalObjectTableVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMachineGlobalObjectTable*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMachineGlobalObjectTable*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMachineGlobalObjectTable*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register_object(this : IMachineGlobalObjectTable*, clsid : LibC::GUID*, identifier : Win32cr::Foundation::PWSTR, object : Void*, token : Win32cr::System::Com::MachineGlobalObjectTableRegistrationToken*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_object.call(this, clsid, identifier, object, token)
    end
    def get_object(this : IMachineGlobalObjectTable*, clsid : LibC::GUID*, identifier : Win32cr::Foundation::PWSTR, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_object.call(this, clsid, identifier, riid, ppv)
    end
    def revoke_object(this : IMachineGlobalObjectTable*, token : Win32cr::System::Com::MachineGlobalObjectTableRegistrationToken) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revoke_object.call(this, token)
    end

  end

  @[Extern]
  struct ISupportAllowLowerTrustActivationVtable
    getter query_interface : Proc(ISupportAllowLowerTrustActivation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportAllowLowerTrustActivation*, UInt32)
    getter release : Proc(ISupportAllowLowerTrustActivation*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct ISupportAllowLowerTrustActivation
    GUID = LibC::GUID.new(0xe9956ef2_u32, 0x3828_u16, 0x4b4b_u16, StaticArray[0x8f_u8, 0xa9_u8, 0x7d_u8, 0xb6_u8, 0x1d_u8, 0xee_u8, 0x49_u8, 0x54_u8])
    getter lpVtbl : ISupportAllowLowerTrustActivationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportAllowLowerTrustActivation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportAllowLowerTrustActivation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportAllowLowerTrustActivation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct ISupportActivationFromPackageVtable
    getter query_interface : Proc(ISupportActivationFromPackage*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportActivationFromPackage*, UInt32)
    getter release : Proc(ISupportActivationFromPackage*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct ISupportActivationFromPackage
    GUID = LibC::GUID.new(0xa18aae5_u32, 0x5caa_u16, 0x48c5_u16, StaticArray[0xa9_u8, 0xf4_u8, 0x6e_u8, 0x46_u8, 0xdc_u8, 0xd5_u8, 0x8a_u8, 0xd5_u8])
    getter lpVtbl : ISupportActivationFromPackageVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportActivationFromPackage*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportActivationFromPackage*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportActivationFromPackage*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct ISupportCoAddComDependencyOnPackageVtable
    getter query_interface : Proc(ISupportCoAddComDependencyOnPackage*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportCoAddComDependencyOnPackage*, UInt32)
    getter release : Proc(ISupportCoAddComDependencyOnPackage*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct ISupportCoAddComDependencyOnPackage
    GUID = LibC::GUID.new(0xc8059efc_u32, 0x4e98_u16, 0x4fd0_u16, StaticArray[0xbf_u8, 0xc6_u8, 0x44_u8, 0x19_u8, 0xb_u8, 0x80_u8, 0xb8_u8, 0x23_u8])
    getter lpVtbl : ISupportCoAddComDependencyOnPackageVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportCoAddComDependencyOnPackage*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportCoAddComDependencyOnPackage*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportCoAddComDependencyOnPackage*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct ISupportServerMustBeEqualOrGreaterPrivilegeActivationVtable
    getter query_interface : Proc(ISupportServerMustBeEqualOrGreaterPrivilegeActivation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportServerMustBeEqualOrGreaterPrivilegeActivation*, UInt32)
    getter release : Proc(ISupportServerMustBeEqualOrGreaterPrivilegeActivation*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct ISupportServerMustBeEqualOrGreaterPrivilegeActivation
    GUID = LibC::GUID.new(0x5bdb3ee2_u32, 0x46bc_u16, 0x4313_u16, StaticArray[0xb5_u8, 0xfb_u8, 0x80_u8, 0x1c_u8, 0x36_u8, 0xb_u8, 0xa5_u8, 0xf9_u8])
    getter lpVtbl : ISupportServerMustBeEqualOrGreaterPrivilegeActivationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportServerMustBeEqualOrGreaterPrivilegeActivation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportServerMustBeEqualOrGreaterPrivilegeActivation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportServerMustBeEqualOrGreaterPrivilegeActivation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct ISupportDoNotElevateServerActivationVtable
    getter query_interface : Proc(ISupportDoNotElevateServerActivation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportDoNotElevateServerActivation*, UInt32)
    getter release : Proc(ISupportDoNotElevateServerActivation*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct ISupportDoNotElevateServerActivation
    GUID = LibC::GUID.new(0x40aefe22_u32, 0x3ff6_u16, 0x43dc_u16, StaticArray[0x81_u8, 0x8_u8, 0xc8_u8, 0xc4_u8, 0x2_u8, 0xd5_u8, 0x7b_u8, 0x5c_u8])
    getter lpVtbl : ISupportDoNotElevateServerActivationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportDoNotElevateServerActivation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportDoNotElevateServerActivation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportDoNotElevateServerActivation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct ISupportActivateAsActivatorPackagedVtable
    getter query_interface : Proc(ISupportActivateAsActivatorPackaged*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportActivateAsActivatorPackaged*, UInt32)
    getter release : Proc(ISupportActivateAsActivatorPackaged*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct ISupportActivateAsActivatorPackaged
    GUID = LibC::GUID.new(0x765d1df2_u32, 0xf0af_u16, 0x4ef8_u16, StaticArray[0xaa_u8, 0x50_u8, 0x84_u8, 0x78_u8, 0x9c_u8, 0xa3_u8, 0x30_u8, 0xed_u8])
    getter lpVtbl : ISupportActivateAsActivatorPackagedVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportActivateAsActivatorPackaged*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportActivateAsActivatorPackaged*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportActivateAsActivatorPackaged*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct ISupportPackagedComRegistrationVisibilityVtable
    getter query_interface : Proc(ISupportPackagedComRegistrationVisibility*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportPackagedComRegistrationVisibility*, UInt32)
    getter release : Proc(ISupportPackagedComRegistrationVisibility*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct ISupportPackagedComRegistrationVisibility
    GUID = LibC::GUID.new(0x8dc3444e_u32, 0xc7ee_u16, 0x449a_u16, StaticArray[0x9f_u8, 0xb8_u8, 0xb9_u8, 0x17_u8, 0x39_u8, 0x88_u8, 0xd6_u8, 0x6a_u8])
    getter lpVtbl : ISupportPackagedComRegistrationVisibilityVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportPackagedComRegistrationVisibility*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportPackagedComRegistrationVisibility*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportPackagedComRegistrationVisibility*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct ISupportPackagedComElevationEnabledClassesVtable
    getter query_interface : Proc(ISupportPackagedComElevationEnabledClasses*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportPackagedComElevationEnabledClasses*, UInt32)
    getter release : Proc(ISupportPackagedComElevationEnabledClasses*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct ISupportPackagedComElevationEnabledClasses
    GUID = LibC::GUID.new(0xb4219019_u32, 0xf712_u16, 0x4d4f_u16, StaticArray[0xad_u8, 0xe7_u8, 0xf4_u8, 0x68_u8, 0x27_u8, 0x6a_u8, 0xf0_u8, 0xb8_u8])
    getter lpVtbl : ISupportPackagedComElevationEnabledClassesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportPackagedComElevationEnabledClasses*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportPackagedComElevationEnabledClasses*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportPackagedComElevationEnabledClasses*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IPackagedComSyntaxSupportVtable
    getter query_interface : Proc(IPackagedComSyntaxSupport*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPackagedComSyntaxSupport*, UInt32)
    getter release : Proc(IPackagedComSyntaxSupport*, UInt32)
    getter get_supported_version : Proc(IPackagedComSyntaxSupport*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_supported_version)
    end
  end

  @[Extern]
  struct IPackagedComSyntaxSupport
    GUID = LibC::GUID.new(0x8f146474_u32, 0xb228_u16, 0x48fb_u16, StaticArray[0xa5_u8, 0x8c_u8, 0x10_u8, 0x5e_u8, 0xbb_u8, 0x27_u8, 0x3a_u8, 0xbc_u8])
    getter lpVtbl : IPackagedComSyntaxSupportVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPackagedComSyntaxSupport*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPackagedComSyntaxSupport*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPackagedComSyntaxSupport*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_supported_version(this : IPackagedComSyntaxSupport*, supportedVersion : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_supported_version.call(this, supportedVersion)
    end

  end

  @[Extern]
  struct IMallocSpyVtable
    getter query_interface : Proc(IMallocSpy*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMallocSpy*, UInt32)
    getter release : Proc(IMallocSpy*, UInt32)
    getter pre_alloc : Proc(IMallocSpy*, LibC::UIntPtrT, LibC::UIntPtrT)
    getter post_alloc : Proc(IMallocSpy*, Void*, Void*)
    getter pre_free : Proc(IMallocSpy*, Void*, Win32cr::Foundation::BOOL, Void*)
    getter post_free : Proc(IMallocSpy*, Win32cr::Foundation::BOOL, Void)
    getter pre_realloc : Proc(IMallocSpy*, Void*, LibC::UIntPtrT, Void**, Win32cr::Foundation::BOOL, LibC::UIntPtrT)
    getter post_realloc : Proc(IMallocSpy*, Void*, Win32cr::Foundation::BOOL, Void*)
    getter pre_get_size : Proc(IMallocSpy*, Void*, Win32cr::Foundation::BOOL, Void*)
    getter post_get_size : Proc(IMallocSpy*, LibC::UIntPtrT, Win32cr::Foundation::BOOL, LibC::UIntPtrT)
    getter pre_did_alloc : Proc(IMallocSpy*, Void*, Win32cr::Foundation::BOOL, Void*)
    getter post_did_alloc : Proc(IMallocSpy*, Void*, Win32cr::Foundation::BOOL, Int32, Int32)
    getter pre_heap_minimize : Proc(IMallocSpy*, Void)
    getter post_heap_minimize : Proc(IMallocSpy*, Void)
    def initialize(@query_interface, @add_ref, @release, @pre_alloc, @post_alloc, @pre_free, @post_free, @pre_realloc, @post_realloc, @pre_get_size, @post_get_size, @pre_did_alloc, @post_did_alloc, @pre_heap_minimize, @post_heap_minimize)
    end
  end

  @[Extern]
  struct IMallocSpy
    GUID = LibC::GUID.new(0x1d_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IMallocSpyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMallocSpy*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMallocSpy*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMallocSpy*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def pre_alloc(this : IMallocSpy*, cbRequest : LibC::UIntPtrT) : LibC::UIntPtrT
      @lpVtbl.try &.value.pre_alloc.call(this, cbRequest)
    end
    def post_alloc(this : IMallocSpy*, pActual : Void*) : Void*
      @lpVtbl.try &.value.post_alloc.call(this, pActual)
    end
    def pre_free(this : IMallocSpy*, pRequest : Void*, fSpyed : Win32cr::Foundation::BOOL) : Void*
      @lpVtbl.try &.value.pre_free.call(this, pRequest, fSpyed)
    end
    def post_free(this : IMallocSpy*, fSpyed : Win32cr::Foundation::BOOL) : Void
      @lpVtbl.try &.value.post_free.call(this, fSpyed)
    end
    def pre_realloc(this : IMallocSpy*, pRequest : Void*, cbRequest : LibC::UIntPtrT, ppNewRequest : Void**, fSpyed : Win32cr::Foundation::BOOL) : LibC::UIntPtrT
      @lpVtbl.try &.value.pre_realloc.call(this, pRequest, cbRequest, ppNewRequest, fSpyed)
    end
    def post_realloc(this : IMallocSpy*, pActual : Void*, fSpyed : Win32cr::Foundation::BOOL) : Void*
      @lpVtbl.try &.value.post_realloc.call(this, pActual, fSpyed)
    end
    def pre_get_size(this : IMallocSpy*, pRequest : Void*, fSpyed : Win32cr::Foundation::BOOL) : Void*
      @lpVtbl.try &.value.pre_get_size.call(this, pRequest, fSpyed)
    end
    def post_get_size(this : IMallocSpy*, cbActual : LibC::UIntPtrT, fSpyed : Win32cr::Foundation::BOOL) : LibC::UIntPtrT
      @lpVtbl.try &.value.post_get_size.call(this, cbActual, fSpyed)
    end
    def pre_did_alloc(this : IMallocSpy*, pRequest : Void*, fSpyed : Win32cr::Foundation::BOOL) : Void*
      @lpVtbl.try &.value.pre_did_alloc.call(this, pRequest, fSpyed)
    end
    def post_did_alloc(this : IMallocSpy*, pRequest : Void*, fSpyed : Win32cr::Foundation::BOOL, fActual : Int32) : Int32
      @lpVtbl.try &.value.post_did_alloc.call(this, pRequest, fSpyed, fActual)
    end
    def pre_heap_minimize(this : IMallocSpy*) : Void
      @lpVtbl.try &.value.pre_heap_minimize.call(this)
    end
    def post_heap_minimize(this : IMallocSpy*) : Void
      @lpVtbl.try &.value.post_heap_minimize.call(this)
    end

  end

  @[Extern]
  struct IBindCtxVtable
    getter query_interface : Proc(IBindCtx*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IBindCtx*, UInt32)
    getter release : Proc(IBindCtx*, UInt32)
    getter register_object_bound : Proc(IBindCtx*, Void*, Win32cr::Foundation::HRESULT)
    getter revoke_object_bound : Proc(IBindCtx*, Void*, Win32cr::Foundation::HRESULT)
    getter release_bound_objects : Proc(IBindCtx*, Win32cr::Foundation::HRESULT)
    getter set_bind_options : Proc(IBindCtx*, Win32cr::System::Com::BIND_OPTS*, Win32cr::Foundation::HRESULT)
    getter get_bind_options : Proc(IBindCtx*, Win32cr::System::Com::BIND_OPTS*, Win32cr::Foundation::HRESULT)
    getter get_running_object_table : Proc(IBindCtx*, Void**, Win32cr::Foundation::HRESULT)
    getter register_object_param : Proc(IBindCtx*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    getter get_object_param : Proc(IBindCtx*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter enum_object_param : Proc(IBindCtx*, Void**, Win32cr::Foundation::HRESULT)
    getter revoke_object_param : Proc(IBindCtx*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register_object_bound, @revoke_object_bound, @release_bound_objects, @set_bind_options, @get_bind_options, @get_running_object_table, @register_object_param, @get_object_param, @enum_object_param, @revoke_object_param)
    end
  end

  @[Extern]
  struct IBindCtx
    GUID = LibC::GUID.new(0xe_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IBindCtxVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IBindCtx*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IBindCtx*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IBindCtx*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register_object_bound(this : IBindCtx*, punk : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_object_bound.call(this, punk)
    end
    def revoke_object_bound(this : IBindCtx*, punk : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revoke_object_bound.call(this, punk)
    end
    def release_bound_objects(this : IBindCtx*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_bound_objects.call(this)
    end
    def set_bind_options(this : IBindCtx*, pbindopts : Win32cr::System::Com::BIND_OPTS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bind_options.call(this, pbindopts)
    end
    def get_bind_options(this : IBindCtx*, pbindopts : Win32cr::System::Com::BIND_OPTS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_bind_options.call(this, pbindopts)
    end
    def get_running_object_table(this : IBindCtx*, pprot : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_running_object_table.call(this, pprot)
    end
    def register_object_param(this : IBindCtx*, pszKey : Win32cr::Foundation::PWSTR, punk : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_object_param.call(this, pszKey, punk)
    end
    def get_object_param(this : IBindCtx*, pszKey : Win32cr::Foundation::PWSTR, ppunk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_object_param.call(this, pszKey, ppunk)
    end
    def enum_object_param(this : IBindCtx*, ppenum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_object_param.call(this, ppenum)
    end
    def revoke_object_param(this : IBindCtx*, pszKey : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revoke_object_param.call(this, pszKey)
    end

  end

  @[Extern]
  struct IEnumMonikerVtable
    getter query_interface : Proc(IEnumMoniker*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumMoniker*, UInt32)
    getter release : Proc(IEnumMoniker*, UInt32)
    getter next__ : Proc(IEnumMoniker*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumMoniker*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumMoniker*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumMoniker*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumMoniker
    GUID = LibC::GUID.new(0x102_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IEnumMonikerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumMoniker*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumMoniker*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumMoniker*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumMoniker*, celt : UInt32, rgelt : Void**, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, rgelt, pceltFetched)
    end
    def skip(this : IEnumMoniker*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumMoniker*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumMoniker*, ppenum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppenum)
    end

  end

  @[Extern]
  struct IRunnableObjectVtable
    getter query_interface : Proc(IRunnableObject*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRunnableObject*, UInt32)
    getter release : Proc(IRunnableObject*, UInt32)
    getter get_running_class : Proc(IRunnableObject*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter run : Proc(IRunnableObject*, Void*, Win32cr::Foundation::HRESULT)
    getter is_running : Proc(IRunnableObject*, Win32cr::Foundation::BOOL)
    getter lock_running : Proc(IRunnableObject*, Win32cr::Foundation::BOOL, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_contained_object : Proc(IRunnableObject*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_running_class, @run, @is_running, @lock_running, @set_contained_object)
    end
  end

  @[Extern]
  struct IRunnableObject
    GUID = LibC::GUID.new(0x126_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IRunnableObjectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRunnableObject*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRunnableObject*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRunnableObject*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_running_class(this : IRunnableObject*, lpClsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_running_class.call(this, lpClsid)
    end
    def run(this : IRunnableObject*, pbc : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.run.call(this, pbc)
    end
    def is_running(this : IRunnableObject*) : Win32cr::Foundation::BOOL
      @lpVtbl.try &.value.is_running.call(this)
    end
    def lock_running(this : IRunnableObject*, fLock : Win32cr::Foundation::BOOL, fLastUnlockCloses : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_running.call(this, fLock, fLastUnlockCloses)
    end
    def set_contained_object(this : IRunnableObject*, fContained : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_contained_object.call(this, fContained)
    end

  end

  @[Extern]
  struct IRunningObjectTableVtable
    getter query_interface : Proc(IRunningObjectTable*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IRunningObjectTable*, UInt32)
    getter release : Proc(IRunningObjectTable*, UInt32)
    getter register : Proc(IRunningObjectTable*, Win32cr::System::Com::ROT_FLAGS, Void*, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter revoke : Proc(IRunningObjectTable*, UInt32, Win32cr::Foundation::HRESULT)
    getter is_running : Proc(IRunningObjectTable*, Void*, Win32cr::Foundation::HRESULT)
    getter get_object : Proc(IRunningObjectTable*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter note_change_time : Proc(IRunningObjectTable*, UInt32, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    getter get_time_of_last_change : Proc(IRunningObjectTable*, Void*, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    getter enum_running : Proc(IRunningObjectTable*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register, @revoke, @is_running, @get_object, @note_change_time, @get_time_of_last_change, @enum_running)
    end
  end

  @[Extern]
  struct IRunningObjectTable
    GUID = LibC::GUID.new(0x10_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IRunningObjectTableVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IRunningObjectTable*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IRunningObjectTable*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IRunningObjectTable*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register(this : IRunningObjectTable*, grfFlags : Win32cr::System::Com::ROT_FLAGS, punkObject : Void*, pmkObjectName : Void*, pdwRegister : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register.call(this, grfFlags, punkObject, pmkObjectName, pdwRegister)
    end
    def revoke(this : IRunningObjectTable*, dwRegister : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revoke.call(this, dwRegister)
    end
    def is_running(this : IRunningObjectTable*, pmkObjectName : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_running.call(this, pmkObjectName)
    end
    def get_object(this : IRunningObjectTable*, pmkObjectName : Void*, ppunkObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_object.call(this, pmkObjectName, ppunkObject)
    end
    def note_change_time(this : IRunningObjectTable*, dwRegister : UInt32, pfiletime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.note_change_time.call(this, dwRegister, pfiletime)
    end
    def get_time_of_last_change(this : IRunningObjectTable*, pmkObjectName : Void*, pfiletime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_time_of_last_change.call(this, pmkObjectName, pfiletime)
    end
    def enum_running(this : IRunningObjectTable*, ppenumMoniker : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_running.call(this, ppenumMoniker)
    end

  end

  @[Extern]
  struct IPersistVtable
    getter query_interface : Proc(IPersist*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPersist*, UInt32)
    getter release : Proc(IPersist*, UInt32)
    getter get_class_id : Proc(IPersist*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_class_id)
    end
  end

  @[Extern]
  struct IPersist
    GUID = LibC::GUID.new(0x10c_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IPersistVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPersist*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPersist*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPersist*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_class_id(this : IPersist*, pClassID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_class_id.call(this, pClassID)
    end

  end

  @[Extern]
  struct IPersistStreamVtable
    getter query_interface : Proc(IPersistStream*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPersistStream*, UInt32)
    getter release : Proc(IPersistStream*, UInt32)
    getter get_class_id : Proc(IPersistStream*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter is_dirty : Proc(IPersistStream*, Win32cr::Foundation::HRESULT)
    getter load : Proc(IPersistStream*, Void*, Win32cr::Foundation::HRESULT)
    getter save : Proc(IPersistStream*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_size_max : Proc(IPersistStream*, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_class_id, @is_dirty, @load, @save, @get_size_max)
    end
  end

  @[Extern]
  struct IPersistStream
    GUID = LibC::GUID.new(0x109_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IPersistStreamVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPersistStream*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPersistStream*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPersistStream*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_class_id(this : IPersistStream*, pClassID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_class_id.call(this, pClassID)
    end
    def is_dirty(this : IPersistStream*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_dirty.call(this)
    end
    def load(this : IPersistStream*, pStm : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load.call(this, pStm)
    end
    def save(this : IPersistStream*, pStm : Void*, fClearDirty : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save.call(this, pStm, fClearDirty)
    end
    def get_size_max(this : IPersistStream*, pcbSize : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_size_max.call(this, pcbSize)
    end

  end

  @[Extern]
  struct IMonikerVtable
    getter query_interface : Proc(IMoniker*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMoniker*, UInt32)
    getter release : Proc(IMoniker*, UInt32)
    getter get_class_id : Proc(IMoniker*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter is_dirty : Proc(IMoniker*, Win32cr::Foundation::HRESULT)
    getter load : Proc(IMoniker*, Void*, Win32cr::Foundation::HRESULT)
    getter save : Proc(IMoniker*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_size_max : Proc(IMoniker*, UInt64*, Win32cr::Foundation::HRESULT)
    getter bind_to_object : Proc(IMoniker*, Void*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter bind_to_storage : Proc(IMoniker*, Void*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter reduce : Proc(IMoniker*, Void*, UInt32, Void**, Void**, Win32cr::Foundation::HRESULT)
    getter compose_with : Proc(IMoniker*, Void*, Win32cr::Foundation::BOOL, Void**, Win32cr::Foundation::HRESULT)
    getter enum__ : Proc(IMoniker*, Win32cr::Foundation::BOOL, Void**, Win32cr::Foundation::HRESULT)
    getter is_equal : Proc(IMoniker*, Void*, Win32cr::Foundation::HRESULT)
    getter hash : Proc(IMoniker*, UInt32*, Win32cr::Foundation::HRESULT)
    getter is_running : Proc(IMoniker*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter get_time_of_last_change : Proc(IMoniker*, Void*, Void*, Win32cr::Foundation::FILETIME*, Win32cr::Foundation::HRESULT)
    getter inverse : Proc(IMoniker*, Void**, Win32cr::Foundation::HRESULT)
    getter common_prefix_with : Proc(IMoniker*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter relative_path_to : Proc(IMoniker*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter get_display_name : Proc(IMoniker*, Void*, Void*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter parse_display_name : Proc(IMoniker*, Void*, Void*, Win32cr::Foundation::PWSTR, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter is_system_moniker : Proc(IMoniker*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_class_id, @is_dirty, @load, @save, @get_size_max, @bind_to_object, @bind_to_storage, @reduce, @compose_with, @enum__, @is_equal, @hash, @is_running, @get_time_of_last_change, @inverse, @common_prefix_with, @relative_path_to, @get_display_name, @parse_display_name, @is_system_moniker)
    end
  end

  @[Extern]
  struct IMoniker
    GUID = LibC::GUID.new(0xf_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IMonikerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMoniker*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMoniker*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMoniker*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_class_id(this : IMoniker*, pClassID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_class_id.call(this, pClassID)
    end
    def is_dirty(this : IMoniker*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_dirty.call(this)
    end
    def load(this : IMoniker*, pStm : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load.call(this, pStm)
    end
    def save(this : IMoniker*, pStm : Void*, fClearDirty : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save.call(this, pStm, fClearDirty)
    end
    def get_size_max(this : IMoniker*, pcbSize : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_size_max.call(this, pcbSize)
    end
    def bind_to_object(this : IMoniker*, pbc : Void*, pmkToLeft : Void*, riidResult : LibC::GUID*, ppvResult : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.bind_to_object.call(this, pbc, pmkToLeft, riidResult, ppvResult)
    end
    def bind_to_storage(this : IMoniker*, pbc : Void*, pmkToLeft : Void*, riid : LibC::GUID*, ppvObj : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.bind_to_storage.call(this, pbc, pmkToLeft, riid, ppvObj)
    end
    def reduce(this : IMoniker*, pbc : Void*, dwReduceHowFar : UInt32, ppmkToLeft : Void**, ppmkReduced : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reduce.call(this, pbc, dwReduceHowFar, ppmkToLeft, ppmkReduced)
    end
    def compose_with(this : IMoniker*, pmkRight : Void*, fOnlyIfNotGeneric : Win32cr::Foundation::BOOL, ppmkComposite : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.compose_with.call(this, pmkRight, fOnlyIfNotGeneric, ppmkComposite)
    end
    def enum__(this : IMoniker*, fForward : Win32cr::Foundation::BOOL, ppenumMoniker : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum__.call(this, fForward, ppenumMoniker)
    end
    def is_equal(this : IMoniker*, pmkOtherMoniker : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_equal.call(this, pmkOtherMoniker)
    end
    def hash(this : IMoniker*, pdwHash : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hash.call(this, pdwHash)
    end
    def is_running(this : IMoniker*, pbc : Void*, pmkToLeft : Void*, pmkNewlyRunning : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_running.call(this, pbc, pmkToLeft, pmkNewlyRunning)
    end
    def get_time_of_last_change(this : IMoniker*, pbc : Void*, pmkToLeft : Void*, pFileTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_time_of_last_change.call(this, pbc, pmkToLeft, pFileTime)
    end
    def inverse(this : IMoniker*, ppmk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.inverse.call(this, ppmk)
    end
    def common_prefix_with(this : IMoniker*, pmkOther : Void*, ppmkPrefix : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.common_prefix_with.call(this, pmkOther, ppmkPrefix)
    end
    def relative_path_to(this : IMoniker*, pmkOther : Void*, ppmkRelPath : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.relative_path_to.call(this, pmkOther, ppmkRelPath)
    end
    def get_display_name(this : IMoniker*, pbc : Void*, pmkToLeft : Void*, ppszDisplayName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_display_name.call(this, pbc, pmkToLeft, ppszDisplayName)
    end
    def parse_display_name(this : IMoniker*, pbc : Void*, pmkToLeft : Void*, pszDisplayName : Win32cr::Foundation::PWSTR, pchEaten : UInt32*, ppmkOut : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.parse_display_name.call(this, pbc, pmkToLeft, pszDisplayName, pchEaten, ppmkOut)
    end
    def is_system_moniker(this : IMoniker*, pdwMksys : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_system_moniker.call(this, pdwMksys)
    end

  end

  @[Extern]
  struct IROTDataVtable
    getter query_interface : Proc(IROTData*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IROTData*, UInt32)
    getter release : Proc(IROTData*, UInt32)
    getter get_comparison_data : Proc(IROTData*, UInt8*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_comparison_data)
    end
  end

  @[Extern]
  struct IROTData
    GUID = LibC::GUID.new(0xf29f6bc0_u32, 0x5021_u16, 0x11ce_u16, StaticArray[0xaa_u8, 0x15_u8, 0x0_u8, 0x0_u8, 0x69_u8, 0x1_u8, 0x29_u8, 0x3f_u8])
    getter lpVtbl : IROTDataVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IROTData*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IROTData*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IROTData*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_comparison_data(this : IROTData*, pbData : UInt8*, cbMax : UInt32, pcbData : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_comparison_data.call(this, pbData, cbMax, pcbData)
    end

  end

  @[Extern]
  struct IPersistFileVtable
    getter query_interface : Proc(IPersistFile*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPersistFile*, UInt32)
    getter release : Proc(IPersistFile*, UInt32)
    getter get_class_id : Proc(IPersistFile*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter is_dirty : Proc(IPersistFile*, Win32cr::Foundation::HRESULT)
    getter load : Proc(IPersistFile*, Win32cr::Foundation::PWSTR, Win32cr::System::Com::STGM, Win32cr::Foundation::HRESULT)
    getter save : Proc(IPersistFile*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter save_completed : Proc(IPersistFile*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_cur_file : Proc(IPersistFile*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_class_id, @is_dirty, @load, @save, @save_completed, @get_cur_file)
    end
  end

  @[Extern]
  struct IPersistFile
    GUID = LibC::GUID.new(0x10b_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IPersistFileVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPersistFile*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPersistFile*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPersistFile*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_class_id(this : IPersistFile*, pClassID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_class_id.call(this, pClassID)
    end
    def is_dirty(this : IPersistFile*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_dirty.call(this)
    end
    def load(this : IPersistFile*, pszFileName : Win32cr::Foundation::PWSTR, dwMode : Win32cr::System::Com::STGM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load.call(this, pszFileName, dwMode)
    end
    def save(this : IPersistFile*, pszFileName : Win32cr::Foundation::PWSTR, fRemember : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save.call(this, pszFileName, fRemember)
    end
    def save_completed(this : IPersistFile*, pszFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_completed.call(this, pszFileName)
    end
    def get_cur_file(this : IPersistFile*, ppszFileName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_cur_file.call(this, ppszFileName)
    end

  end

  @[Extern]
  struct IEnumFORMATETCVtable
    getter query_interface : Proc(IEnumFORMATETC*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumFORMATETC*, UInt32)
    getter release : Proc(IEnumFORMATETC*, UInt32)
    getter next__ : Proc(IEnumFORMATETC*, UInt32, Win32cr::System::Com::FORMATETC*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumFORMATETC*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumFORMATETC*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumFORMATETC*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumFORMATETC
    GUID = LibC::GUID.new(0x103_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IEnumFORMATETCVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumFORMATETC*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumFORMATETC*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumFORMATETC*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumFORMATETC*, celt : UInt32, rgelt : Win32cr::System::Com::FORMATETC*, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, rgelt, pceltFetched)
    end
    def skip(this : IEnumFORMATETC*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumFORMATETC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumFORMATETC*, ppenum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppenum)
    end

  end

  @[Extern]
  struct IEnumSTATDATAVtable
    getter query_interface : Proc(IEnumSTATDATA*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumSTATDATA*, UInt32)
    getter release : Proc(IEnumSTATDATA*, UInt32)
    getter next__ : Proc(IEnumSTATDATA*, UInt32, Win32cr::System::Com::STATDATA*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumSTATDATA*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumSTATDATA*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumSTATDATA*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumSTATDATA
    GUID = LibC::GUID.new(0x105_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IEnumSTATDATAVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumSTATDATA*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumSTATDATA*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumSTATDATA*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumSTATDATA*, celt : UInt32, rgelt : Win32cr::System::Com::STATDATA*, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, rgelt, pceltFetched)
    end
    def skip(this : IEnumSTATDATA*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumSTATDATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumSTATDATA*, ppenum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppenum)
    end

  end

  @[Extern]
  struct IAdviseSinkVtable
    getter query_interface : Proc(IAdviseSink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAdviseSink*, UInt32)
    getter release : Proc(IAdviseSink*, UInt32)
    getter on_data_change : Proc(IAdviseSink*, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Void)
    getter on_view_change : Proc(IAdviseSink*, UInt32, Int32, Void)
    getter on_rename : Proc(IAdviseSink*, Void*, Void)
    getter on_save : Proc(IAdviseSink*, Void)
    getter on_close : Proc(IAdviseSink*, Void)
    def initialize(@query_interface, @add_ref, @release, @on_data_change, @on_view_change, @on_rename, @on_save, @on_close)
    end
  end

  @[Extern]
  struct IAdviseSink
    GUID = LibC::GUID.new(0x10f_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IAdviseSinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAdviseSink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAdviseSink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAdviseSink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_data_change(this : IAdviseSink*, pFormatetc : Win32cr::System::Com::FORMATETC*, pStgmed : Win32cr::System::Com::STGMEDIUM*) : Void
      @lpVtbl.try &.value.on_data_change.call(this, pFormatetc, pStgmed)
    end
    def on_view_change(this : IAdviseSink*, dwAspect : UInt32, lindex : Int32) : Void
      @lpVtbl.try &.value.on_view_change.call(this, dwAspect, lindex)
    end
    def on_rename(this : IAdviseSink*, pmk : Void*) : Void
      @lpVtbl.try &.value.on_rename.call(this, pmk)
    end
    def on_save(this : IAdviseSink*) : Void
      @lpVtbl.try &.value.on_save.call(this)
    end
    def on_close(this : IAdviseSink*) : Void
      @lpVtbl.try &.value.on_close.call(this)
    end

  end

  @[Extern]
  struct AsyncIAdviseSinkVtable
    getter query_interface : Proc(AsyncIAdviseSink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(AsyncIAdviseSink*, UInt32)
    getter release : Proc(AsyncIAdviseSink*, UInt32)
    getter begin_on_data_change : Proc(AsyncIAdviseSink*, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Void)
    getter finish_on_data_change : Proc(AsyncIAdviseSink*, Void)
    getter begin_on_view_change : Proc(AsyncIAdviseSink*, UInt32, Int32, Void)
    getter finish_on_view_change : Proc(AsyncIAdviseSink*, Void)
    getter begin_on_rename : Proc(AsyncIAdviseSink*, Void*, Void)
    getter finish_on_rename : Proc(AsyncIAdviseSink*, Void)
    getter begin_on_save : Proc(AsyncIAdviseSink*, Void)
    getter finish_on_save : Proc(AsyncIAdviseSink*, Void)
    getter begin_on_close : Proc(AsyncIAdviseSink*, Void)
    getter finish_on_close : Proc(AsyncIAdviseSink*, Void)
    def initialize(@query_interface, @add_ref, @release, @begin_on_data_change, @finish_on_data_change, @begin_on_view_change, @finish_on_view_change, @begin_on_rename, @finish_on_rename, @begin_on_save, @finish_on_save, @begin_on_close, @finish_on_close)
    end
  end

  @[Extern]
  struct AsyncIAdviseSink
    GUID = LibC::GUID.new(0x150_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : AsyncIAdviseSinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : AsyncIAdviseSink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : AsyncIAdviseSink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : AsyncIAdviseSink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_on_data_change(this : AsyncIAdviseSink*, pFormatetc : Win32cr::System::Com::FORMATETC*, pStgmed : Win32cr::System::Com::STGMEDIUM*) : Void
      @lpVtbl.try &.value.begin_on_data_change.call(this, pFormatetc, pStgmed)
    end
    def finish_on_data_change(this : AsyncIAdviseSink*) : Void
      @lpVtbl.try &.value.finish_on_data_change.call(this)
    end
    def begin_on_view_change(this : AsyncIAdviseSink*, dwAspect : UInt32, lindex : Int32) : Void
      @lpVtbl.try &.value.begin_on_view_change.call(this, dwAspect, lindex)
    end
    def finish_on_view_change(this : AsyncIAdviseSink*) : Void
      @lpVtbl.try &.value.finish_on_view_change.call(this)
    end
    def begin_on_rename(this : AsyncIAdviseSink*, pmk : Void*) : Void
      @lpVtbl.try &.value.begin_on_rename.call(this, pmk)
    end
    def finish_on_rename(this : AsyncIAdviseSink*) : Void
      @lpVtbl.try &.value.finish_on_rename.call(this)
    end
    def begin_on_save(this : AsyncIAdviseSink*) : Void
      @lpVtbl.try &.value.begin_on_save.call(this)
    end
    def finish_on_save(this : AsyncIAdviseSink*) : Void
      @lpVtbl.try &.value.finish_on_save.call(this)
    end
    def begin_on_close(this : AsyncIAdviseSink*) : Void
      @lpVtbl.try &.value.begin_on_close.call(this)
    end
    def finish_on_close(this : AsyncIAdviseSink*) : Void
      @lpVtbl.try &.value.finish_on_close.call(this)
    end

  end

  @[Extern]
  struct IAdviseSink2Vtable
    getter query_interface : Proc(IAdviseSink2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAdviseSink2*, UInt32)
    getter release : Proc(IAdviseSink2*, UInt32)
    getter on_data_change : Proc(IAdviseSink2*, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Void)
    getter on_view_change : Proc(IAdviseSink2*, UInt32, Int32, Void)
    getter on_rename : Proc(IAdviseSink2*, Void*, Void)
    getter on_save : Proc(IAdviseSink2*, Void)
    getter on_close : Proc(IAdviseSink2*, Void)
    getter on_link_src_change : Proc(IAdviseSink2*, Void*, Void)
    def initialize(@query_interface, @add_ref, @release, @on_data_change, @on_view_change, @on_rename, @on_save, @on_close, @on_link_src_change)
    end
  end

  @[Extern]
  struct IAdviseSink2
    GUID = LibC::GUID.new(0x125_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IAdviseSink2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAdviseSink2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAdviseSink2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAdviseSink2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_data_change(this : IAdviseSink2*, pFormatetc : Win32cr::System::Com::FORMATETC*, pStgmed : Win32cr::System::Com::STGMEDIUM*) : Void
      @lpVtbl.try &.value.on_data_change.call(this, pFormatetc, pStgmed)
    end
    def on_view_change(this : IAdviseSink2*, dwAspect : UInt32, lindex : Int32) : Void
      @lpVtbl.try &.value.on_view_change.call(this, dwAspect, lindex)
    end
    def on_rename(this : IAdviseSink2*, pmk : Void*) : Void
      @lpVtbl.try &.value.on_rename.call(this, pmk)
    end
    def on_save(this : IAdviseSink2*) : Void
      @lpVtbl.try &.value.on_save.call(this)
    end
    def on_close(this : IAdviseSink2*) : Void
      @lpVtbl.try &.value.on_close.call(this)
    end
    def on_link_src_change(this : IAdviseSink2*, pmk : Void*) : Void
      @lpVtbl.try &.value.on_link_src_change.call(this, pmk)
    end

  end

  @[Extern]
  struct AsyncIAdviseSink2Vtable
    getter query_interface : Proc(AsyncIAdviseSink2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(AsyncIAdviseSink2*, UInt32)
    getter release : Proc(AsyncIAdviseSink2*, UInt32)
    getter begin_on_data_change : Proc(AsyncIAdviseSink2*, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Void)
    getter finish_on_data_change : Proc(AsyncIAdviseSink2*, Void)
    getter begin_on_view_change : Proc(AsyncIAdviseSink2*, UInt32, Int32, Void)
    getter finish_on_view_change : Proc(AsyncIAdviseSink2*, Void)
    getter begin_on_rename : Proc(AsyncIAdviseSink2*, Void*, Void)
    getter finish_on_rename : Proc(AsyncIAdviseSink2*, Void)
    getter begin_on_save : Proc(AsyncIAdviseSink2*, Void)
    getter finish_on_save : Proc(AsyncIAdviseSink2*, Void)
    getter begin_on_close : Proc(AsyncIAdviseSink2*, Void)
    getter finish_on_close : Proc(AsyncIAdviseSink2*, Void)
    getter begin_on_link_src_change : Proc(AsyncIAdviseSink2*, Void*, Void)
    getter finish_on_link_src_change : Proc(AsyncIAdviseSink2*, Void)
    def initialize(@query_interface, @add_ref, @release, @begin_on_data_change, @finish_on_data_change, @begin_on_view_change, @finish_on_view_change, @begin_on_rename, @finish_on_rename, @begin_on_save, @finish_on_save, @begin_on_close, @finish_on_close, @begin_on_link_src_change, @finish_on_link_src_change)
    end
  end

  @[Extern]
  struct AsyncIAdviseSink2
    GUID = LibC::GUID.new(0x151_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : AsyncIAdviseSink2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : AsyncIAdviseSink2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : AsyncIAdviseSink2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : AsyncIAdviseSink2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_on_data_change(this : AsyncIAdviseSink2*, pFormatetc : Win32cr::System::Com::FORMATETC*, pStgmed : Win32cr::System::Com::STGMEDIUM*) : Void
      @lpVtbl.try &.value.begin_on_data_change.call(this, pFormatetc, pStgmed)
    end
    def finish_on_data_change(this : AsyncIAdviseSink2*) : Void
      @lpVtbl.try &.value.finish_on_data_change.call(this)
    end
    def begin_on_view_change(this : AsyncIAdviseSink2*, dwAspect : UInt32, lindex : Int32) : Void
      @lpVtbl.try &.value.begin_on_view_change.call(this, dwAspect, lindex)
    end
    def finish_on_view_change(this : AsyncIAdviseSink2*) : Void
      @lpVtbl.try &.value.finish_on_view_change.call(this)
    end
    def begin_on_rename(this : AsyncIAdviseSink2*, pmk : Void*) : Void
      @lpVtbl.try &.value.begin_on_rename.call(this, pmk)
    end
    def finish_on_rename(this : AsyncIAdviseSink2*) : Void
      @lpVtbl.try &.value.finish_on_rename.call(this)
    end
    def begin_on_save(this : AsyncIAdviseSink2*) : Void
      @lpVtbl.try &.value.begin_on_save.call(this)
    end
    def finish_on_save(this : AsyncIAdviseSink2*) : Void
      @lpVtbl.try &.value.finish_on_save.call(this)
    end
    def begin_on_close(this : AsyncIAdviseSink2*) : Void
      @lpVtbl.try &.value.begin_on_close.call(this)
    end
    def finish_on_close(this : AsyncIAdviseSink2*) : Void
      @lpVtbl.try &.value.finish_on_close.call(this)
    end
    def begin_on_link_src_change(this : AsyncIAdviseSink2*, pmk : Void*) : Void
      @lpVtbl.try &.value.begin_on_link_src_change.call(this, pmk)
    end
    def finish_on_link_src_change(this : AsyncIAdviseSink2*) : Void
      @lpVtbl.try &.value.finish_on_link_src_change.call(this)
    end

  end

  @[Extern]
  struct IDataObjectVtable
    getter query_interface : Proc(IDataObject*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDataObject*, UInt32)
    getter release : Proc(IDataObject*, UInt32)
    getter get_data : Proc(IDataObject*, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Win32cr::Foundation::HRESULT)
    getter get_data_here : Proc(IDataObject*, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Win32cr::Foundation::HRESULT)
    getter query_get_data : Proc(IDataObject*, Win32cr::System::Com::FORMATETC*, Win32cr::Foundation::HRESULT)
    getter get_canonical_format_etc : Proc(IDataObject*, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::FORMATETC*, Win32cr::Foundation::HRESULT)
    getter set_data : Proc(IDataObject*, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter enum_format_etc : Proc(IDataObject*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter d_advise : Proc(IDataObject*, Win32cr::System::Com::FORMATETC*, UInt32, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter d_unadvise : Proc(IDataObject*, UInt32, Win32cr::Foundation::HRESULT)
    getter enum_d_advise : Proc(IDataObject*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_data, @get_data_here, @query_get_data, @get_canonical_format_etc, @set_data, @enum_format_etc, @d_advise, @d_unadvise, @enum_d_advise)
    end
  end

  @[Extern]
  struct IDataObject
    GUID = LibC::GUID.new(0x10e_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IDataObjectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDataObject*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDataObject*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDataObject*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_data(this : IDataObject*, pformatetcIn : Win32cr::System::Com::FORMATETC*, pmedium : Win32cr::System::Com::STGMEDIUM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data.call(this, pformatetcIn, pmedium)
    end
    def get_data_here(this : IDataObject*, pformatetc : Win32cr::System::Com::FORMATETC*, pmedium : Win32cr::System::Com::STGMEDIUM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_data_here.call(this, pformatetc, pmedium)
    end
    def query_get_data(this : IDataObject*, pformatetc : Win32cr::System::Com::FORMATETC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_get_data.call(this, pformatetc)
    end
    def get_canonical_format_etc(this : IDataObject*, pformatectIn : Win32cr::System::Com::FORMATETC*, pformatetcOut : Win32cr::System::Com::FORMATETC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_canonical_format_etc.call(this, pformatectIn, pformatetcOut)
    end
    def set_data(this : IDataObject*, pformatetc : Win32cr::System::Com::FORMATETC*, pmedium : Win32cr::System::Com::STGMEDIUM*, fRelease : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_data.call(this, pformatetc, pmedium, fRelease)
    end
    def enum_format_etc(this : IDataObject*, dwDirection : UInt32, ppenumFormatEtc : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_format_etc.call(this, dwDirection, ppenumFormatEtc)
    end
    def d_advise(this : IDataObject*, pformatetc : Win32cr::System::Com::FORMATETC*, advf : UInt32, pAdvSink : Void*, pdwConnection : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.d_advise.call(this, pformatetc, advf, pAdvSink, pdwConnection)
    end
    def d_unadvise(this : IDataObject*, dwConnection : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.d_unadvise.call(this, dwConnection)
    end
    def enum_d_advise(this : IDataObject*, ppenumAdvise : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_d_advise.call(this, ppenumAdvise)
    end

  end

  @[Extern]
  struct IDataAdviseHolderVtable
    getter query_interface : Proc(IDataAdviseHolder*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDataAdviseHolder*, UInt32)
    getter release : Proc(IDataAdviseHolder*, UInt32)
    getter advise : Proc(IDataAdviseHolder*, Void*, Win32cr::System::Com::FORMATETC*, UInt32, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter unadvise : Proc(IDataAdviseHolder*, UInt32, Win32cr::Foundation::HRESULT)
    getter enum_advise : Proc(IDataAdviseHolder*, Void**, Win32cr::Foundation::HRESULT)
    getter send_on_data_change : Proc(IDataAdviseHolder*, Void*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @advise, @unadvise, @enum_advise, @send_on_data_change)
    end
  end

  @[Extern]
  struct IDataAdviseHolder
    GUID = LibC::GUID.new(0x110_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IDataAdviseHolderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDataAdviseHolder*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDataAdviseHolder*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDataAdviseHolder*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def advise(this : IDataAdviseHolder*, pDataObject : Void*, pFetc : Win32cr::System::Com::FORMATETC*, advf : UInt32, pAdvise : Void*, pdwConnection : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.advise.call(this, pDataObject, pFetc, advf, pAdvise, pdwConnection)
    end
    def unadvise(this : IDataAdviseHolder*, dwConnection : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unadvise.call(this, dwConnection)
    end
    def enum_advise(this : IDataAdviseHolder*, ppenumAdvise : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_advise.call(this, ppenumAdvise)
    end
    def send_on_data_change(this : IDataAdviseHolder*, pDataObject : Void*, dwReserved : UInt32, advf : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_on_data_change.call(this, pDataObject, dwReserved, advf)
    end

  end

  @[Extern]
  struct IClassActivatorVtable
    getter query_interface : Proc(IClassActivator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IClassActivator*, UInt32)
    getter release : Proc(IClassActivator*, UInt32)
    getter get_class_object : Proc(IClassActivator*, LibC::GUID*, UInt32, UInt32, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_class_object)
    end
  end

  @[Extern]
  struct IClassActivator
    GUID = LibC::GUID.new(0x140_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IClassActivatorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IClassActivator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IClassActivator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IClassActivator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_class_object(this : IClassActivator*, rclsid : LibC::GUID*, dwClassContext : UInt32, locale : UInt32, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_class_object.call(this, rclsid, dwClassContext, locale, riid, ppv)
    end

  end

  @[Extern]
  struct IProgressNotifyVtable
    getter query_interface : Proc(IProgressNotify*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProgressNotify*, UInt32)
    getter release : Proc(IProgressNotify*, UInt32)
    getter on_progress : Proc(IProgressNotify*, UInt32, UInt32, Win32cr::Foundation::BOOL, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_progress)
    end
  end

  @[Extern]
  struct IProgressNotify
    GUID = LibC::GUID.new(0xa9d758a0_u32, 0x4617_u16, 0x11cf_u16, StaticArray[0x95_u8, 0xfc_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x68_u8, 0xd_u8, 0xb4_u8])
    getter lpVtbl : IProgressNotifyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProgressNotify*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProgressNotify*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProgressNotify*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_progress(this : IProgressNotify*, dwProgressCurrent : UInt32, dwProgressMaximum : UInt32, fAccurate : Win32cr::Foundation::BOOL, fOwner : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_progress.call(this, dwProgressCurrent, dwProgressMaximum, fAccurate, fOwner)
    end

  end

  @[Extern]
  struct IBlockingLockVtable
    getter query_interface : Proc(IBlockingLock*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IBlockingLock*, UInt32)
    getter release : Proc(IBlockingLock*, UInt32)
    getter lock : Proc(IBlockingLock*, UInt32, Win32cr::Foundation::HRESULT)
    getter unlock : Proc(IBlockingLock*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @lock, @unlock)
    end
  end

  @[Extern]
  struct IBlockingLock
    GUID = LibC::GUID.new(0x30f3d47a_u32, 0x6447_u16, 0x11d1_u16, StaticArray[0x8e_u8, 0x3c_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x38_u8, 0x6d_u8])
    getter lpVtbl : IBlockingLockVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IBlockingLock*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IBlockingLock*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IBlockingLock*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def lock(this : IBlockingLock*, dwTimeout : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock.call(this, dwTimeout)
    end
    def unlock(this : IBlockingLock*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock.call(this)
    end

  end

  @[Extern]
  struct ITimeAndNoticeControlVtable
    getter query_interface : Proc(ITimeAndNoticeControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITimeAndNoticeControl*, UInt32)
    getter release : Proc(ITimeAndNoticeControl*, UInt32)
    getter suppress_changes : Proc(ITimeAndNoticeControl*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @suppress_changes)
    end
  end

  @[Extern]
  struct ITimeAndNoticeControl
    GUID = LibC::GUID.new(0xbc0bf6ae_u32, 0x8878_u16, 0x11d1_u16, StaticArray[0x83_u8, 0xe9_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0xc6_u8, 0xd4_u8])
    getter lpVtbl : ITimeAndNoticeControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITimeAndNoticeControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITimeAndNoticeControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITimeAndNoticeControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def suppress_changes(this : ITimeAndNoticeControl*, res1 : UInt32, res2 : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.suppress_changes.call(this, res1, res2)
    end

  end

  @[Extern]
  struct IOplockStorageVtable
    getter query_interface : Proc(IOplockStorage*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IOplockStorage*, UInt32)
    getter release : Proc(IOplockStorage*, UInt32)
    getter create_storage_ex : Proc(IOplockStorage*, Win32cr::Foundation::PWSTR, UInt32, UInt32, UInt32, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter open_storage_ex : Proc(IOplockStorage*, Win32cr::Foundation::PWSTR, UInt32, UInt32, UInt32, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_storage_ex, @open_storage_ex)
    end
  end

  @[Extern]
  struct IOplockStorage
    GUID = LibC::GUID.new(0x8d19c834_u32, 0x8879_u16, 0x11d1_u16, StaticArray[0x83_u8, 0xe9_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0xc6_u8, 0xd4_u8])
    getter lpVtbl : IOplockStorageVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IOplockStorage*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IOplockStorage*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IOplockStorage*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_storage_ex(this : IOplockStorage*, pwcsName : Win32cr::Foundation::PWSTR, grfMode : UInt32, stgfmt : UInt32, grfAttrs : UInt32, riid : LibC::GUID*, ppstgOpen : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_storage_ex.call(this, pwcsName, grfMode, stgfmt, grfAttrs, riid, ppstgOpen)
    end
    def open_storage_ex(this : IOplockStorage*, pwcsName : Win32cr::Foundation::PWSTR, grfMode : UInt32, stgfmt : UInt32, grfAttrs : UInt32, riid : LibC::GUID*, ppstgOpen : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_storage_ex.call(this, pwcsName, grfMode, stgfmt, grfAttrs, riid, ppstgOpen)
    end

  end

  @[Extern]
  struct IUrlMonVtable
    getter query_interface : Proc(IUrlMon*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IUrlMon*, UInt32)
    getter release : Proc(IUrlMon*, UInt32)
    getter async_get_class_bits : Proc(IUrlMon*, LibC::GUID*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, UInt32, Win32cr::Foundation::PWSTR, Void*, UInt32, LibC::GUID*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @async_get_class_bits)
    end
  end

  @[Extern]
  struct IUrlMon
    GUID = LibC::GUID.new(0x26_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IUrlMonVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IUrlMon*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IUrlMon*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IUrlMon*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def async_get_class_bits(this : IUrlMon*, rclsid : LibC::GUID*, pszTYPE : Win32cr::Foundation::PWSTR, pszExt : Win32cr::Foundation::PWSTR, dwFileVersionMS : UInt32, dwFileVersionLS : UInt32, pszCodeBase : Win32cr::Foundation::PWSTR, pbc : Void*, dwClassContext : UInt32, riid : LibC::GUID*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.async_get_class_bits.call(this, rclsid, pszTYPE, pszExt, dwFileVersionMS, dwFileVersionLS, pszCodeBase, pbc, dwClassContext, riid, flags)
    end

  end

  @[Extern]
  struct IForegroundTransferVtable
    getter query_interface : Proc(IForegroundTransfer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IForegroundTransfer*, UInt32)
    getter release : Proc(IForegroundTransfer*, UInt32)
    getter allow_foreground_transfer : Proc(IForegroundTransfer*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @allow_foreground_transfer)
    end
  end

  @[Extern]
  struct IForegroundTransfer
    GUID = LibC::GUID.new(0x145_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IForegroundTransferVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IForegroundTransfer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IForegroundTransfer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IForegroundTransfer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def allow_foreground_transfer(this : IForegroundTransfer*, lpvReserved : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.allow_foreground_transfer.call(this, lpvReserved)
    end

  end

  @[Extern]
  struct IProcessLockVtable
    getter query_interface : Proc(IProcessLock*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProcessLock*, UInt32)
    getter release : Proc(IProcessLock*, UInt32)
    getter add_ref_on_process : Proc(IProcessLock*, UInt32)
    getter release_ref_on_process : Proc(IProcessLock*, UInt32)
    def initialize(@query_interface, @add_ref, @release, @add_ref_on_process, @release_ref_on_process)
    end
  end

  @[Extern]
  struct IProcessLock
    GUID = LibC::GUID.new(0x1d5_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IProcessLockVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProcessLock*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProcessLock*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProcessLock*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_ref_on_process(this : IProcessLock*) : UInt32
      @lpVtbl.try &.value.add_ref_on_process.call(this)
    end
    def release_ref_on_process(this : IProcessLock*) : UInt32
      @lpVtbl.try &.value.release_ref_on_process.call(this)
    end

  end

  @[Extern]
  struct ISurrogateServiceVtable
    getter query_interface : Proc(ISurrogateService*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISurrogateService*, UInt32)
    getter release : Proc(ISurrogateService*, UInt32)
    getter init : Proc(ISurrogateService*, LibC::GUID*, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter application_launch : Proc(ISurrogateService*, LibC::GUID*, Win32cr::System::Com::ApplicationType, Win32cr::Foundation::HRESULT)
    getter application_free : Proc(ISurrogateService*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter catalog_refresh : Proc(ISurrogateService*, UInt32, Win32cr::Foundation::HRESULT)
    getter process_shutdown : Proc(ISurrogateService*, Win32cr::System::Com::ShutdownType, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @init, @application_launch, @application_free, @catalog_refresh, @process_shutdown)
    end
  end

  @[Extern]
  struct ISurrogateService
    GUID = LibC::GUID.new(0x1d4_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ISurrogateServiceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISurrogateService*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISurrogateService*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISurrogateService*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def init(this : ISurrogateService*, rguidProcessID : LibC::GUID*, pProcessLock : Void*, pfApplicationAware : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init.call(this, rguidProcessID, pProcessLock, pfApplicationAware)
    end
    def application_launch(this : ISurrogateService*, rguidApplID : LibC::GUID*, appType : Win32cr::System::Com::ApplicationType) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.application_launch.call(this, rguidApplID, appType)
    end
    def application_free(this : ISurrogateService*, rguidApplID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.application_free.call(this, rguidApplID)
    end
    def catalog_refresh(this : ISurrogateService*, ulReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.catalog_refresh.call(this, ulReserved)
    end
    def process_shutdown(this : ISurrogateService*, shutdownType : Win32cr::System::Com::ShutdownType) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.process_shutdown.call(this, shutdownType)
    end

  end

  @[Extern]
  struct IInitializeSpyVtable
    getter query_interface : Proc(IInitializeSpy*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IInitializeSpy*, UInt32)
    getter release : Proc(IInitializeSpy*, UInt32)
    getter pre_initialize : Proc(IInitializeSpy*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter post_initialize : Proc(IInitializeSpy*, Win32cr::Foundation::HRESULT, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter pre_uninitialize : Proc(IInitializeSpy*, UInt32, Win32cr::Foundation::HRESULT)
    getter post_uninitialize : Proc(IInitializeSpy*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @pre_initialize, @post_initialize, @pre_uninitialize, @post_uninitialize)
    end
  end

  @[Extern]
  struct IInitializeSpy
    GUID = LibC::GUID.new(0x34_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IInitializeSpyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IInitializeSpy*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IInitializeSpy*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IInitializeSpy*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def pre_initialize(this : IInitializeSpy*, dwCoInit : UInt32, dwCurThreadAptRefs : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pre_initialize.call(this, dwCoInit, dwCurThreadAptRefs)
    end
    def post_initialize(this : IInitializeSpy*, hrCoInit : Win32cr::Foundation::HRESULT, dwCoInit : UInt32, dwNewThreadAptRefs : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.post_initialize.call(this, hrCoInit, dwCoInit, dwNewThreadAptRefs)
    end
    def pre_uninitialize(this : IInitializeSpy*, dwCurThreadAptRefs : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pre_uninitialize.call(this, dwCurThreadAptRefs)
    end
    def post_uninitialize(this : IInitializeSpy*, dwNewThreadAptRefs : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.post_uninitialize.call(this, dwNewThreadAptRefs)
    end

  end

  @[Extern]
  struct IServiceProviderVtable
    getter query_interface : Proc(IServiceProvider*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IServiceProvider*, UInt32)
    getter release : Proc(IServiceProvider*, UInt32)
    getter query_service : Proc(IServiceProvider*, LibC::GUID*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_service)
    end
  end

  @[Extern]
  struct IServiceProvider
    GUID = LibC::GUID.new(0x6d5140c1_u32, 0x7436_u16, 0x11ce_u16, StaticArray[0x80_u8, 0x34_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x60_u8, 0x9_u8, 0xfa_u8])
    getter lpVtbl : IServiceProviderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IServiceProvider*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IServiceProvider*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IServiceProvider*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_service(this : IServiceProvider*, guidService : LibC::GUID*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_service.call(this, guidService, riid, ppvObject)
    end

  end

  @[Extern]
  struct IEnumGUIDVtable
    getter query_interface : Proc(IEnumGUID*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumGUID*, UInt32)
    getter release : Proc(IEnumGUID*, UInt32)
    getter next__ : Proc(IEnumGUID*, UInt32, LibC::GUID*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumGUID*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumGUID*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumGUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumGUID
    GUID = LibC::GUID.new(0x2e000_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IEnumGUIDVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumGUID*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumGUID*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumGUID*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumGUID*, celt : UInt32, rgelt : LibC::GUID*, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, rgelt, pceltFetched)
    end
    def skip(this : IEnumGUID*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumGUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumGUID*, ppenum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppenum)
    end

  end

  @[Extern]
  struct IEnumCATEGORYINFOVtable
    getter query_interface : Proc(IEnumCATEGORYINFO*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumCATEGORYINFO*, UInt32)
    getter release : Proc(IEnumCATEGORYINFO*, UInt32)
    getter next__ : Proc(IEnumCATEGORYINFO*, UInt32, Win32cr::System::Com::CATEGORYINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumCATEGORYINFO*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumCATEGORYINFO*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumCATEGORYINFO*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumCATEGORYINFO
    GUID = LibC::GUID.new(0x2e011_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IEnumCATEGORYINFOVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumCATEGORYINFO*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumCATEGORYINFO*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumCATEGORYINFO*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumCATEGORYINFO*, celt : UInt32, rgelt : Win32cr::System::Com::CATEGORYINFO*, pceltFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, celt, rgelt, pceltFetched)
    end
    def skip(this : IEnumCATEGORYINFO*, celt : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, celt)
    end
    def reset(this : IEnumCATEGORYINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumCATEGORYINFO*, ppenum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppenum)
    end

  end

  @[Extern]
  struct ICatRegisterVtable
    getter query_interface : Proc(ICatRegister*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICatRegister*, UInt32)
    getter release : Proc(ICatRegister*, UInt32)
    getter register_categories : Proc(ICatRegister*, UInt32, Win32cr::System::Com::CATEGORYINFO*, Win32cr::Foundation::HRESULT)
    getter un_register_categories : Proc(ICatRegister*, UInt32, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter register_class_impl_categories : Proc(ICatRegister*, LibC::GUID*, UInt32, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter un_register_class_impl_categories : Proc(ICatRegister*, LibC::GUID*, UInt32, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter register_class_req_categories : Proc(ICatRegister*, LibC::GUID*, UInt32, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter un_register_class_req_categories : Proc(ICatRegister*, LibC::GUID*, UInt32, LibC::GUID*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register_categories, @un_register_categories, @register_class_impl_categories, @un_register_class_impl_categories, @register_class_req_categories, @un_register_class_req_categories)
    end
  end

  @[Extern]
  struct ICatRegister
    GUID = LibC::GUID.new(0x2e012_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ICatRegisterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICatRegister*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICatRegister*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICatRegister*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register_categories(this : ICatRegister*, cCategories : UInt32, rgCategoryInfo : Win32cr::System::Com::CATEGORYINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_categories.call(this, cCategories, rgCategoryInfo)
    end
    def un_register_categories(this : ICatRegister*, cCategories : UInt32, rgcatid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.un_register_categories.call(this, cCategories, rgcatid)
    end
    def register_class_impl_categories(this : ICatRegister*, rclsid : LibC::GUID*, cCategories : UInt32, rgcatid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_class_impl_categories.call(this, rclsid, cCategories, rgcatid)
    end
    def un_register_class_impl_categories(this : ICatRegister*, rclsid : LibC::GUID*, cCategories : UInt32, rgcatid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.un_register_class_impl_categories.call(this, rclsid, cCategories, rgcatid)
    end
    def register_class_req_categories(this : ICatRegister*, rclsid : LibC::GUID*, cCategories : UInt32, rgcatid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_class_req_categories.call(this, rclsid, cCategories, rgcatid)
    end
    def un_register_class_req_categories(this : ICatRegister*, rclsid : LibC::GUID*, cCategories : UInt32, rgcatid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.un_register_class_req_categories.call(this, rclsid, cCategories, rgcatid)
    end

  end

  @[Extern]
  struct ICatInformationVtable
    getter query_interface : Proc(ICatInformation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ICatInformation*, UInt32)
    getter release : Proc(ICatInformation*, UInt32)
    getter enum_categories : Proc(ICatInformation*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_category_desc : Proc(ICatInformation*, LibC::GUID*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter enum_classes_of_categories : Proc(ICatInformation*, UInt32, LibC::GUID*, UInt32, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter is_class_of_categories : Proc(ICatInformation*, LibC::GUID*, UInt32, LibC::GUID*, UInt32, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter enum_impl_categories_of_class : Proc(ICatInformation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter enum_req_categories_of_class : Proc(ICatInformation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @enum_categories, @get_category_desc, @enum_classes_of_categories, @is_class_of_categories, @enum_impl_categories_of_class, @enum_req_categories_of_class)
    end
  end

  @[Extern]
  struct ICatInformation
    GUID = LibC::GUID.new(0x2e013_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ICatInformationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ICatInformation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ICatInformation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ICatInformation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def enum_categories(this : ICatInformation*, lcid : UInt32, ppenumCategoryInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_categories.call(this, lcid, ppenumCategoryInfo)
    end
    def get_category_desc(this : ICatInformation*, rcatid : LibC::GUID*, lcid : UInt32, pszDesc : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_category_desc.call(this, rcatid, lcid, pszDesc)
    end
    def enum_classes_of_categories(this : ICatInformation*, cImplemented : UInt32, rgcatidImpl : LibC::GUID*, cRequired : UInt32, rgcatidReq : LibC::GUID*, ppenumClsid : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_classes_of_categories.call(this, cImplemented, rgcatidImpl, cRequired, rgcatidReq, ppenumClsid)
    end
    def is_class_of_categories(this : ICatInformation*, rclsid : LibC::GUID*, cImplemented : UInt32, rgcatidImpl : LibC::GUID*, cRequired : UInt32, rgcatidReq : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_class_of_categories.call(this, rclsid, cImplemented, rgcatidImpl, cRequired, rgcatidReq)
    end
    def enum_impl_categories_of_class(this : ICatInformation*, rclsid : LibC::GUID*, ppenumCatid : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_impl_categories_of_class.call(this, rclsid, ppenumCatid)
    end
    def enum_req_categories_of_class(this : ICatInformation*, rclsid : LibC::GUID*, ppenumCatid : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_req_categories_of_class.call(this, rclsid, ppenumCatid)
    end

  end

  @[Extern]
  struct IContextCallbackVtable
    getter query_interface : Proc(IContextCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IContextCallback*, UInt32)
    getter release : Proc(IContextCallback*, UInt32)
    getter context_callback : Proc(IContextCallback*, Void*, Win32cr::System::Com::ComCallData*, LibC::GUID*, Int32, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @context_callback)
    end
  end

  @[Extern]
  struct IContextCallback
    GUID = LibC::GUID.new(0x1da_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IContextCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IContextCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IContextCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IContextCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def context_callback(this : IContextCallback*, pfnCallback : Win32cr::System::Com::PFNCONTEXTCALL, pParam : Win32cr::System::Com::ComCallData*, riid : LibC::GUID*, iMethod : Int32, pUnk : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.context_callback.call(this, Win32cr::LibCBridge.arg(pfnCallback, ::Pointer(Void)), pParam, riid, iMethod, pUnk)
    end

  end

  @[Extern]
  struct IBindingVtable
    getter query_interface : Proc(IBinding*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IBinding*, UInt32)
    getter release : Proc(IBinding*, UInt32)
    getter abort : Proc(IBinding*, Win32cr::Foundation::HRESULT)
    getter suspend : Proc(IBinding*, Win32cr::Foundation::HRESULT)
    getter resume : Proc(IBinding*, Win32cr::Foundation::HRESULT)
    getter set_priority : Proc(IBinding*, Int32, Win32cr::Foundation::HRESULT)
    getter get_priority : Proc(IBinding*, Int32*, Win32cr::Foundation::HRESULT)
    getter get_bind_result : Proc(IBinding*, LibC::GUID*, UInt32*, Win32cr::Foundation::PWSTR*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @abort, @suspend, @resume, @set_priority, @get_priority, @get_bind_result)
    end
  end

  @[Extern]
  struct IBinding
    GUID = LibC::GUID.new(0x79eac9c0_u32, 0xbaf9_u16, 0x11ce_u16, StaticArray[0x8c_u8, 0x82_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4b_u8, 0xa9_u8, 0xb_u8])
    getter lpVtbl : IBindingVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IBinding*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IBinding*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IBinding*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def abort(this : IBinding*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.abort.call(this)
    end
    def suspend(this : IBinding*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.suspend.call(this)
    end
    def resume(this : IBinding*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume.call(this)
    end
    def set_priority(this : IBinding*, nPriority : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_priority.call(this, nPriority)
    end
    def get_priority(this : IBinding*, pnPriority : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_priority.call(this, pnPriority)
    end
    def get_bind_result(this : IBinding*, pclsidProtocol : LibC::GUID*, pdwResult : UInt32*, pszResult : Win32cr::Foundation::PWSTR*, pdwReserved : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_bind_result.call(this, pclsidProtocol, pdwResult, pszResult, pdwReserved)
    end

  end

  @[Extern]
  struct IBindStatusCallbackVtable
    getter query_interface : Proc(IBindStatusCallback*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IBindStatusCallback*, UInt32)
    getter release : Proc(IBindStatusCallback*, UInt32)
    getter on_start_binding : Proc(IBindStatusCallback*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter get_priority : Proc(IBindStatusCallback*, Int32*, Win32cr::Foundation::HRESULT)
    getter on_low_resource : Proc(IBindStatusCallback*, UInt32, Win32cr::Foundation::HRESULT)
    getter on_progress : Proc(IBindStatusCallback*, UInt32, UInt32, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter on_stop_binding : Proc(IBindStatusCallback*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_bind_info : Proc(IBindStatusCallback*, UInt32*, Win32cr::System::Com::BINDINFO*, Win32cr::Foundation::HRESULT)
    getter on_data_available : Proc(IBindStatusCallback*, UInt32, UInt32, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Win32cr::Foundation::HRESULT)
    getter on_object_available : Proc(IBindStatusCallback*, LibC::GUID*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_start_binding, @get_priority, @on_low_resource, @on_progress, @on_stop_binding, @get_bind_info, @on_data_available, @on_object_available)
    end
  end

  @[Extern]
  struct IBindStatusCallback
    GUID = LibC::GUID.new(0x79eac9c1_u32, 0xbaf9_u16, 0x11ce_u16, StaticArray[0x8c_u8, 0x82_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4b_u8, 0xa9_u8, 0xb_u8])
    getter lpVtbl : IBindStatusCallbackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IBindStatusCallback*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IBindStatusCallback*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IBindStatusCallback*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_start_binding(this : IBindStatusCallback*, dwReserved : UInt32, pib : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_start_binding.call(this, dwReserved, pib)
    end
    def get_priority(this : IBindStatusCallback*, pnPriority : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_priority.call(this, pnPriority)
    end
    def on_low_resource(this : IBindStatusCallback*, reserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_low_resource.call(this, reserved)
    end
    def on_progress(this : IBindStatusCallback*, ulProgress : UInt32, ulProgressMax : UInt32, ulStatusCode : UInt32, szStatusText : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_progress.call(this, ulProgress, ulProgressMax, ulStatusCode, szStatusText)
    end
    def on_stop_binding(this : IBindStatusCallback*, hresult : Win32cr::Foundation::HRESULT, szError : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_stop_binding.call(this, hresult, szError)
    end
    def get_bind_info(this : IBindStatusCallback*, grfBINDF : UInt32*, pbindinfo : Win32cr::System::Com::BINDINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_bind_info.call(this, grfBINDF, pbindinfo)
    end
    def on_data_available(this : IBindStatusCallback*, grfBSCF : UInt32, dwSize : UInt32, pformatetc : Win32cr::System::Com::FORMATETC*, pstgmed : Win32cr::System::Com::STGMEDIUM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_data_available.call(this, grfBSCF, dwSize, pformatetc, pstgmed)
    end
    def on_object_available(this : IBindStatusCallback*, riid : LibC::GUID*, punk : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_object_available.call(this, riid, punk)
    end

  end

  @[Extern]
  struct IBindStatusCallbackExVtable
    getter query_interface : Proc(IBindStatusCallbackEx*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IBindStatusCallbackEx*, UInt32)
    getter release : Proc(IBindStatusCallbackEx*, UInt32)
    getter on_start_binding : Proc(IBindStatusCallbackEx*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter get_priority : Proc(IBindStatusCallbackEx*, Int32*, Win32cr::Foundation::HRESULT)
    getter on_low_resource : Proc(IBindStatusCallbackEx*, UInt32, Win32cr::Foundation::HRESULT)
    getter on_progress : Proc(IBindStatusCallbackEx*, UInt32, UInt32, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter on_stop_binding : Proc(IBindStatusCallbackEx*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_bind_info : Proc(IBindStatusCallbackEx*, UInt32*, Win32cr::System::Com::BINDINFO*, Win32cr::Foundation::HRESULT)
    getter on_data_available : Proc(IBindStatusCallbackEx*, UInt32, UInt32, Win32cr::System::Com::FORMATETC*, Win32cr::System::Com::STGMEDIUM*, Win32cr::Foundation::HRESULT)
    getter on_object_available : Proc(IBindStatusCallbackEx*, LibC::GUID*, Void*, Win32cr::Foundation::HRESULT)
    getter get_bind_info_ex : Proc(IBindStatusCallbackEx*, UInt32*, Win32cr::System::Com::BINDINFO*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_start_binding, @get_priority, @on_low_resource, @on_progress, @on_stop_binding, @get_bind_info, @on_data_available, @on_object_available, @get_bind_info_ex)
    end
  end

  @[Extern]
  struct IBindStatusCallbackEx
    GUID = LibC::GUID.new(0xaaa74ef9_u32, 0x8ee7_u16, 0x4659_u16, StaticArray[0x88_u8, 0xd9_u8, 0xf8_u8, 0xc5_u8, 0x4_u8, 0xda_u8, 0x73_u8, 0xcc_u8])
    getter lpVtbl : IBindStatusCallbackExVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IBindStatusCallbackEx*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IBindStatusCallbackEx*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IBindStatusCallbackEx*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_start_binding(this : IBindStatusCallbackEx*, dwReserved : UInt32, pib : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_start_binding.call(this, dwReserved, pib)
    end
    def get_priority(this : IBindStatusCallbackEx*, pnPriority : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_priority.call(this, pnPriority)
    end
    def on_low_resource(this : IBindStatusCallbackEx*, reserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_low_resource.call(this, reserved)
    end
    def on_progress(this : IBindStatusCallbackEx*, ulProgress : UInt32, ulProgressMax : UInt32, ulStatusCode : UInt32, szStatusText : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_progress.call(this, ulProgress, ulProgressMax, ulStatusCode, szStatusText)
    end
    def on_stop_binding(this : IBindStatusCallbackEx*, hresult : Win32cr::Foundation::HRESULT, szError : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_stop_binding.call(this, hresult, szError)
    end
    def get_bind_info(this : IBindStatusCallbackEx*, grfBINDF : UInt32*, pbindinfo : Win32cr::System::Com::BINDINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_bind_info.call(this, grfBINDF, pbindinfo)
    end
    def on_data_available(this : IBindStatusCallbackEx*, grfBSCF : UInt32, dwSize : UInt32, pformatetc : Win32cr::System::Com::FORMATETC*, pstgmed : Win32cr::System::Com::STGMEDIUM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_data_available.call(this, grfBSCF, dwSize, pformatetc, pstgmed)
    end
    def on_object_available(this : IBindStatusCallbackEx*, riid : LibC::GUID*, punk : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_object_available.call(this, riid, punk)
    end
    def get_bind_info_ex(this : IBindStatusCallbackEx*, grfBINDF : UInt32*, pbindinfo : Win32cr::System::Com::BINDINFO*, grfBINDF2 : UInt32*, pdwReserved : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_bind_info_ex.call(this, grfBINDF, pbindinfo, grfBINDF2, pdwReserved)
    end

  end

  @[Extern]
  struct IAuthenticateVtable
    getter query_interface : Proc(IAuthenticate*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAuthenticate*, UInt32)
    getter release : Proc(IAuthenticate*, UInt32)
    getter authenticate : Proc(IAuthenticate*, Win32cr::Foundation::HWND*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @authenticate)
    end
  end

  @[Extern]
  struct IAuthenticate
    GUID = LibC::GUID.new(0x79eac9d0_u32, 0xbaf9_u16, 0x11ce_u16, StaticArray[0x8c_u8, 0x82_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4b_u8, 0xa9_u8, 0xb_u8])
    getter lpVtbl : IAuthenticateVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAuthenticate*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAuthenticate*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAuthenticate*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def authenticate(this : IAuthenticate*, phwnd : Win32cr::Foundation::HWND*, pszUsername : Win32cr::Foundation::PWSTR*, pszPassword : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authenticate.call(this, phwnd, pszUsername, pszPassword)
    end

  end

  @[Extern]
  struct IAuthenticateExVtable
    getter query_interface : Proc(IAuthenticateEx*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAuthenticateEx*, UInt32)
    getter release : Proc(IAuthenticateEx*, UInt32)
    getter authenticate : Proc(IAuthenticateEx*, Win32cr::Foundation::HWND*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter authenticate_ex : Proc(IAuthenticateEx*, Win32cr::Foundation::HWND*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::System::Com::AUTHENTICATEINFO*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @authenticate, @authenticate_ex)
    end
  end

  @[Extern]
  struct IAuthenticateEx
    GUID = LibC::GUID.new(0x2ad1edaf_u32, 0xd83d_u16, 0x48b5_u16, StaticArray[0x9a_u8, 0xdf_u8, 0x3_u8, 0xdb_u8, 0xe1_u8, 0x9f_u8, 0x53_u8, 0xbd_u8])
    getter lpVtbl : IAuthenticateExVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAuthenticateEx*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAuthenticateEx*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAuthenticateEx*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def authenticate(this : IAuthenticateEx*, phwnd : Win32cr::Foundation::HWND*, pszUsername : Win32cr::Foundation::PWSTR*, pszPassword : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authenticate.call(this, phwnd, pszUsername, pszPassword)
    end
    def authenticate_ex(this : IAuthenticateEx*, phwnd : Win32cr::Foundation::HWND*, pszUsername : Win32cr::Foundation::PWSTR*, pszPassword : Win32cr::Foundation::PWSTR*, pauthinfo : Win32cr::System::Com::AUTHENTICATEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.authenticate_ex.call(this, phwnd, pszUsername, pszPassword, pauthinfo)
    end

  end

  @[Extern]
  struct IUriVtable
    getter query_interface : Proc(IUri*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IUri*, UInt32)
    getter release : Proc(IUri*, UInt32)
    getter get_property_bstr : Proc(IUri*, Win32cr::System::Com::Uri_PROPERTY, Win32cr::Foundation::BSTR*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_property_length : Proc(IUri*, Win32cr::System::Com::Uri_PROPERTY, UInt32*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_property_dword : Proc(IUri*, Win32cr::System::Com::Uri_PROPERTY, UInt32*, UInt32, Win32cr::Foundation::HRESULT)
    getter has_property : Proc(IUri*, Win32cr::System::Com::Uri_PROPERTY, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_absolute_uri : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_authority : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_display_uri : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_domain : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_extension : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_fragment : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_host : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_password : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_path : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_path_and_query : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_query : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_raw_uri : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_scheme_name : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_user_info : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_user_name : Proc(IUri*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_host_type : Proc(IUri*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_port : Proc(IUri*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_scheme : Proc(IUri*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_zone : Proc(IUri*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_properties : Proc(IUri*, UInt32*, Win32cr::Foundation::HRESULT)
    getter is_equal : Proc(IUri*, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_property_bstr, @get_property_length, @get_property_dword, @has_property, @get_absolute_uri, @get_authority, @get_display_uri, @get_domain, @get_extension, @get_fragment, @get_host, @get_password, @get_path, @get_path_and_query, @get_query, @get_raw_uri, @get_scheme_name, @get_user_info, @get_user_name, @get_host_type, @get_port, @get_scheme, @get_zone, @get_properties, @is_equal)
    end
  end

  @[Extern]
  struct IUri
    GUID = LibC::GUID.new(0xa39ee748_u32, 0x6a27_u16, 0x4817_u16, StaticArray[0xa6_u8, 0xf2_u8, 0x13_u8, 0x91_u8, 0x4b_u8, 0xef_u8, 0x58_u8, 0x90_u8])
    getter lpVtbl : IUriVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IUri*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IUri*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IUri*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_property_bstr(this : IUri*, uriProp : Win32cr::System::Com::Uri_PROPERTY, pbstrProperty : Win32cr::Foundation::BSTR*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_bstr.call(this, uriProp, pbstrProperty, dwFlags)
    end
    def get_property_length(this : IUri*, uriProp : Win32cr::System::Com::Uri_PROPERTY, pcchProperty : UInt32*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_length.call(this, uriProp, pcchProperty, dwFlags)
    end
    def get_property_dword(this : IUri*, uriProp : Win32cr::System::Com::Uri_PROPERTY, pdwProperty : UInt32*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_dword.call(this, uriProp, pdwProperty, dwFlags)
    end
    def has_property(this : IUri*, uriProp : Win32cr::System::Com::Uri_PROPERTY, pfHasProperty : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.has_property.call(this, uriProp, pfHasProperty)
    end
    def get_absolute_uri(this : IUri*, pbstrAbsoluteUri : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_absolute_uri.call(this, pbstrAbsoluteUri)
    end
    def get_authority(this : IUri*, pbstrAuthority : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_authority.call(this, pbstrAuthority)
    end
    def get_display_uri(this : IUri*, pbstrDisplayString : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_display_uri.call(this, pbstrDisplayString)
    end
    def get_domain(this : IUri*, pbstrDomain : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_domain.call(this, pbstrDomain)
    end
    def get_extension(this : IUri*, pbstrExtension : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_extension.call(this, pbstrExtension)
    end
    def get_fragment(this : IUri*, pbstrFragment : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_fragment.call(this, pbstrFragment)
    end
    def get_host(this : IUri*, pbstrHost : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_host.call(this, pbstrHost)
    end
    def get_password(this : IUri*, pbstrPassword : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_password.call(this, pbstrPassword)
    end
    def get_path(this : IUri*, pbstrPath : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_path.call(this, pbstrPath)
    end
    def get_path_and_query(this : IUri*, pbstrPathAndQuery : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_path_and_query.call(this, pbstrPathAndQuery)
    end
    def get_query(this : IUri*, pbstrQuery : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_query.call(this, pbstrQuery)
    end
    def get_raw_uri(this : IUri*, pbstrRawUri : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_raw_uri.call(this, pbstrRawUri)
    end
    def get_scheme_name(this : IUri*, pbstrSchemeName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_scheme_name.call(this, pbstrSchemeName)
    end
    def get_user_info(this : IUri*, pbstrUserInfo : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_user_info.call(this, pbstrUserInfo)
    end
    def get_user_name(this : IUri*, pbstrUserName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_user_name.call(this, pbstrUserName)
    end
    def get_host_type(this : IUri*, pdwHostType : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_host_type.call(this, pdwHostType)
    end
    def get_port(this : IUri*, pdwPort : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_port.call(this, pdwPort)
    end
    def get_scheme(this : IUri*, pdwScheme : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_scheme.call(this, pdwScheme)
    end
    def get_zone(this : IUri*, pdwZone : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_zone.call(this, pdwZone)
    end
    def get_properties(this : IUri*, pdwFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_properties.call(this, pdwFlags)
    end
    def is_equal(this : IUri*, pUri : Void*, pfEqual : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_equal.call(this, pUri, pfEqual)
    end

  end

  @[Extern]
  struct IUriBuilderVtable
    getter query_interface : Proc(IUriBuilder*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IUriBuilder*, UInt32)
    getter release : Proc(IUriBuilder*, UInt32)
    getter create_uri_simple : Proc(IUriBuilder*, UInt32, LibC::UIntPtrT, Void**, Win32cr::Foundation::HRESULT)
    getter create_uri : Proc(IUriBuilder*, UInt32, UInt32, LibC::UIntPtrT, Void**, Win32cr::Foundation::HRESULT)
    getter create_uri_with_flags : Proc(IUriBuilder*, UInt32, UInt32, UInt32, LibC::UIntPtrT, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_uri : Proc(IUriBuilder*, Void**, Win32cr::Foundation::HRESULT)
    getter set_i_uri : Proc(IUriBuilder*, Void*, Win32cr::Foundation::HRESULT)
    getter get_fragment : Proc(IUriBuilder*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_host : Proc(IUriBuilder*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_password : Proc(IUriBuilder*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_path : Proc(IUriBuilder*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_port : Proc(IUriBuilder*, Win32cr::Foundation::BOOL*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_query : Proc(IUriBuilder*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_scheme_name : Proc(IUriBuilder*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_user_name : Proc(IUriBuilder*, UInt32*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter set_fragment : Proc(IUriBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter set_host : Proc(IUriBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter set_password : Proc(IUriBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter set_path : Proc(IUriBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter set_port : Proc(IUriBuilder*, Win32cr::Foundation::BOOL, UInt32, Win32cr::Foundation::HRESULT)
    getter set_query : Proc(IUriBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter set_scheme_name : Proc(IUriBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter set_user_name : Proc(IUriBuilder*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter remove_properties : Proc(IUriBuilder*, UInt32, Win32cr::Foundation::HRESULT)
    getter has_been_modified : Proc(IUriBuilder*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_uri_simple, @create_uri, @create_uri_with_flags, @get_i_uri, @set_i_uri, @get_fragment, @get_host, @get_password, @get_path, @get_port, @get_query, @get_scheme_name, @get_user_name, @set_fragment, @set_host, @set_password, @set_path, @set_port, @set_query, @set_scheme_name, @set_user_name, @remove_properties, @has_been_modified)
    end
  end

  @[Extern]
  struct IUriBuilder
    GUID = LibC::GUID.new(0x4221b2e1_u32, 0x8955_u16, 0x46c0_u16, StaticArray[0xbd_u8, 0x5b_u8, 0xde_u8, 0x98_u8, 0x97_u8, 0x56_u8, 0x5d_u8, 0xe7_u8])
    getter lpVtbl : IUriBuilderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IUriBuilder*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IUriBuilder*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IUriBuilder*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_uri_simple(this : IUriBuilder*, dwAllowEncodingPropertyMask : UInt32, dwReserved : LibC::UIntPtrT, ppIUri : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_uri_simple.call(this, dwAllowEncodingPropertyMask, dwReserved, ppIUri)
    end
    def create_uri(this : IUriBuilder*, dwCreateFlags : UInt32, dwAllowEncodingPropertyMask : UInt32, dwReserved : LibC::UIntPtrT, ppIUri : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_uri.call(this, dwCreateFlags, dwAllowEncodingPropertyMask, dwReserved, ppIUri)
    end
    def create_uri_with_flags(this : IUriBuilder*, dwCreateFlags : UInt32, dwUriBuilderFlags : UInt32, dwAllowEncodingPropertyMask : UInt32, dwReserved : LibC::UIntPtrT, ppIUri : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_uri_with_flags.call(this, dwCreateFlags, dwUriBuilderFlags, dwAllowEncodingPropertyMask, dwReserved, ppIUri)
    end
    def get_i_uri(this : IUriBuilder*, ppIUri : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_uri.call(this, ppIUri)
    end
    def set_i_uri(this : IUriBuilder*, pIUri : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_i_uri.call(this, pIUri)
    end
    def get_fragment(this : IUriBuilder*, pcchFragment : UInt32*, ppwzFragment : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_fragment.call(this, pcchFragment, ppwzFragment)
    end
    def get_host(this : IUriBuilder*, pcchHost : UInt32*, ppwzHost : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_host.call(this, pcchHost, ppwzHost)
    end
    def get_password(this : IUriBuilder*, pcchPassword : UInt32*, ppwzPassword : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_password.call(this, pcchPassword, ppwzPassword)
    end
    def get_path(this : IUriBuilder*, pcchPath : UInt32*, ppwzPath : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_path.call(this, pcchPath, ppwzPath)
    end
    def get_port(this : IUriBuilder*, pfHasPort : Win32cr::Foundation::BOOL*, pdwPort : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_port.call(this, pfHasPort, pdwPort)
    end
    def get_query(this : IUriBuilder*, pcchQuery : UInt32*, ppwzQuery : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_query.call(this, pcchQuery, ppwzQuery)
    end
    def get_scheme_name(this : IUriBuilder*, pcchSchemeName : UInt32*, ppwzSchemeName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_scheme_name.call(this, pcchSchemeName, ppwzSchemeName)
    end
    def get_user_name(this : IUriBuilder*, pcchUserName : UInt32*, ppwzUserName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_user_name.call(this, pcchUserName, ppwzUserName)
    end
    def set_fragment(this : IUriBuilder*, pwzNewValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_fragment.call(this, pwzNewValue)
    end
    def set_host(this : IUriBuilder*, pwzNewValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_host.call(this, pwzNewValue)
    end
    def set_password(this : IUriBuilder*, pwzNewValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_password.call(this, pwzNewValue)
    end
    def set_path(this : IUriBuilder*, pwzNewValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_path.call(this, pwzNewValue)
    end
    def set_port(this : IUriBuilder*, fHasPort : Win32cr::Foundation::BOOL, dwNewValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_port.call(this, fHasPort, dwNewValue)
    end
    def set_query(this : IUriBuilder*, pwzNewValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_query.call(this, pwzNewValue)
    end
    def set_scheme_name(this : IUriBuilder*, pwzNewValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scheme_name.call(this, pwzNewValue)
    end
    def set_user_name(this : IUriBuilder*, pwzNewValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_user_name.call(this, pwzNewValue)
    end
    def remove_properties(this : IUriBuilder*, dwPropertyMask : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_properties.call(this, dwPropertyMask)
    end
    def has_been_modified(this : IUriBuilder*, pfModified : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.has_been_modified.call(this, pfModified)
    end

  end

  @[Extern]
  struct IBindHostVtable
    getter query_interface : Proc(IBindHost*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IBindHost*, UInt32)
    getter release : Proc(IBindHost*, UInt32)
    getter create_moniker : Proc(IBindHost*, Win32cr::Foundation::PWSTR, Void*, Void**, UInt32, Win32cr::Foundation::HRESULT)
    getter moniker_bind_to_storage : Proc(IBindHost*, Void*, Void*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter moniker_bind_to_object : Proc(IBindHost*, Void*, Void*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_moniker, @moniker_bind_to_storage, @moniker_bind_to_object)
    end
  end

  @[Extern]
  struct IBindHost
    GUID = LibC::GUID.new(0xfc4801a1_u32, 0x2ba9_u16, 0x11cf_u16, StaticArray[0xa2_u8, 0x29_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x3d_u8, 0x73_u8, 0x52_u8])
    getter lpVtbl : IBindHostVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IBindHost*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IBindHost*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IBindHost*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_moniker(this : IBindHost*, szName : Win32cr::Foundation::PWSTR, pBC : Void*, ppmk : Void**, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_moniker.call(this, szName, pBC, ppmk, dwReserved)
    end
    def moniker_bind_to_storage(this : IBindHost*, pMk : Void*, pBC : Void*, pBSC : Void*, riid : LibC::GUID*, ppvObj : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.moniker_bind_to_storage.call(this, pMk, pBC, pBSC, riid, ppvObj)
    end
    def moniker_bind_to_object(this : IBindHost*, pMk : Void*, pBC : Void*, pBSC : Void*, riid : LibC::GUID*, ppvObj : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.moniker_bind_to_object.call(this, pMk, pBC, pBSC, riid, ppvObj)
    end

  end

  @[Extern]
  struct IDispatchVtable
    getter query_interface : Proc(IDispatch*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDispatch*, UInt32)
    getter release : Proc(IDispatch*, UInt32)
    getter get_type_info_count : Proc(IDispatch*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IDispatch*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IDispatch*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IDispatch*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke)
    end
  end

  @[Extern]
  struct IDispatch
    GUID = LibC::GUID.new(0x20400_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : IDispatchVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDispatch*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDispatch*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDispatch*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IDispatch*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IDispatch*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IDispatch*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IDispatch*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end

  end

  @[Extern]
  struct ITypeCompVtable
    getter query_interface : Proc(ITypeComp*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITypeComp*, UInt32)
    getter release : Proc(ITypeComp*, UInt32)
    getter bind : Proc(ITypeComp*, Win32cr::Foundation::PWSTR, UInt32, UInt16, Void**, Win32cr::System::Com::DESCKIND*, Win32cr::System::Com::BINDPTR*, Win32cr::Foundation::HRESULT)
    getter bind_type : Proc(ITypeComp*, Win32cr::Foundation::PWSTR, UInt32, Void**, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @bind, @bind_type)
    end
  end

  @[Extern]
  struct ITypeComp
    GUID = LibC::GUID.new(0x20403_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ITypeCompVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITypeComp*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITypeComp*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITypeComp*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def bind(this : ITypeComp*, szName : Win32cr::Foundation::PWSTR, lHashVal : UInt32, wFlags : UInt16, ppTInfo : Void**, pDescKind : Win32cr::System::Com::DESCKIND*, pBindPtr : Win32cr::System::Com::BINDPTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.bind.call(this, szName, lHashVal, wFlags, ppTInfo, pDescKind, pBindPtr)
    end
    def bind_type(this : ITypeComp*, szName : Win32cr::Foundation::PWSTR, lHashVal : UInt32, ppTInfo : Void**, ppTComp : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.bind_type.call(this, szName, lHashVal, ppTInfo, ppTComp)
    end

  end

  @[Extern]
  struct ITypeInfoVtable
    getter query_interface : Proc(ITypeInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITypeInfo*, UInt32)
    getter release : Proc(ITypeInfo*, UInt32)
    getter get_type_attr : Proc(ITypeInfo*, Win32cr::System::Com::TYPEATTR**, Win32cr::Foundation::HRESULT)
    getter get_type_comp : Proc(ITypeInfo*, Void**, Win32cr::Foundation::HRESULT)
    getter get_func_desc : Proc(ITypeInfo*, UInt32, Win32cr::System::Com::FUNCDESC**, Win32cr::Foundation::HRESULT)
    getter get_var_desc : Proc(ITypeInfo*, UInt32, Win32cr::System::Com::VARDESC**, Win32cr::Foundation::HRESULT)
    getter get_names : Proc(ITypeInfo*, Int32, Win32cr::Foundation::BSTR*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_ref_type_of_impl_type : Proc(ITypeInfo*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_impl_type_flags : Proc(ITypeInfo*, UInt32, Win32cr::System::Com::IMPLTYPEFLAGS*, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ITypeInfo*, Win32cr::Foundation::PWSTR*, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ITypeInfo*, Void*, Int32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_documentation : Proc(ITypeInfo*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, UInt32*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_dll_entry : Proc(ITypeInfo*, Int32, Win32cr::System::Com::INVOKEKIND, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, UInt16*, Win32cr::Foundation::HRESULT)
    getter get_ref_type_info : Proc(ITypeInfo*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter address_of_member : Proc(ITypeInfo*, Int32, Win32cr::System::Com::INVOKEKIND, Void**, Win32cr::Foundation::HRESULT)
    getter create_instance : Proc(ITypeInfo*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_mops : Proc(ITypeInfo*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_containing_type_lib : Proc(ITypeInfo*, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter release_type_attr : Proc(ITypeInfo*, Win32cr::System::Com::TYPEATTR*, Void)
    getter release_func_desc : Proc(ITypeInfo*, Win32cr::System::Com::FUNCDESC*, Void)
    getter release_var_desc : Proc(ITypeInfo*, Win32cr::System::Com::VARDESC*, Void)
    def initialize(@query_interface, @add_ref, @release, @get_type_attr, @get_type_comp, @get_func_desc, @get_var_desc, @get_names, @get_ref_type_of_impl_type, @get_impl_type_flags, @get_i_ds_of_names, @invoke, @get_documentation, @get_dll_entry, @get_ref_type_info, @address_of_member, @create_instance, @get_mops, @get_containing_type_lib, @release_type_attr, @release_func_desc, @release_var_desc)
    end
  end

  @[Extern]
  struct ITypeInfo
    GUID = LibC::GUID.new(0x20401_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ITypeInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITypeInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITypeInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITypeInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_attr(this : ITypeInfo*, ppTypeAttr : Win32cr::System::Com::TYPEATTR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_attr.call(this, ppTypeAttr)
    end
    def get_type_comp(this : ITypeInfo*, ppTComp : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_comp.call(this, ppTComp)
    end
    def get_func_desc(this : ITypeInfo*, index : UInt32, ppFuncDesc : Win32cr::System::Com::FUNCDESC**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_func_desc.call(this, index, ppFuncDesc)
    end
    def get_var_desc(this : ITypeInfo*, index : UInt32, ppVarDesc : Win32cr::System::Com::VARDESC**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_var_desc.call(this, index, ppVarDesc)
    end
    def get_names(this : ITypeInfo*, memid : Int32, rgBstrNames : Win32cr::Foundation::BSTR*, cMaxNames : UInt32, pcNames : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names.call(this, memid, rgBstrNames, cMaxNames, pcNames)
    end
    def get_ref_type_of_impl_type(this : ITypeInfo*, index : UInt32, pRefType : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ref_type_of_impl_type.call(this, index, pRefType)
    end
    def get_impl_type_flags(this : ITypeInfo*, index : UInt32, pImplTypeFlags : Win32cr::System::Com::IMPLTYPEFLAGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_impl_type_flags.call(this, index, pImplTypeFlags)
    end
    def get_i_ds_of_names(this : ITypeInfo*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, pMemId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, rgszNames, cNames, pMemId)
    end
    def invoke(this : ITypeInfo*, pvInstance : Void*, memid : Int32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, pvInstance, memid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_documentation(this : ITypeInfo*, memid : Int32, pBstrName : Win32cr::Foundation::BSTR*, pBstrDocString : Win32cr::Foundation::BSTR*, pdwHelpContext : UInt32*, pBstrHelpFile : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_documentation.call(this, memid, pBstrName, pBstrDocString, pdwHelpContext, pBstrHelpFile)
    end
    def get_dll_entry(this : ITypeInfo*, memid : Int32, invKind : Win32cr::System::Com::INVOKEKIND, pBstrDllName : Win32cr::Foundation::BSTR*, pBstrName : Win32cr::Foundation::BSTR*, pwOrdinal : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dll_entry.call(this, memid, invKind, pBstrDllName, pBstrName, pwOrdinal)
    end
    def get_ref_type_info(this : ITypeInfo*, hRefType : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ref_type_info.call(this, hRefType, ppTInfo)
    end
    def address_of_member(this : ITypeInfo*, memid : Int32, invKind : Win32cr::System::Com::INVOKEKIND, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.address_of_member.call(this, memid, invKind, ppv)
    end
    def create_instance(this : ITypeInfo*, pUnkOuter : Void*, riid : LibC::GUID*, ppvObj : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, pUnkOuter, riid, ppvObj)
    end
    def get_mops(this : ITypeInfo*, memid : Int32, pBstrMops : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_mops.call(this, memid, pBstrMops)
    end
    def get_containing_type_lib(this : ITypeInfo*, ppTLib : Void**, pIndex : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_containing_type_lib.call(this, ppTLib, pIndex)
    end
    def release_type_attr(this : ITypeInfo*, pTypeAttr : Win32cr::System::Com::TYPEATTR*) : Void
      @lpVtbl.try &.value.release_type_attr.call(this, pTypeAttr)
    end
    def release_func_desc(this : ITypeInfo*, pFuncDesc : Win32cr::System::Com::FUNCDESC*) : Void
      @lpVtbl.try &.value.release_func_desc.call(this, pFuncDesc)
    end
    def release_var_desc(this : ITypeInfo*, pVarDesc : Win32cr::System::Com::VARDESC*) : Void
      @lpVtbl.try &.value.release_var_desc.call(this, pVarDesc)
    end

  end

  @[Extern]
  struct ITypeInfo2Vtable
    getter query_interface : Proc(ITypeInfo2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITypeInfo2*, UInt32)
    getter release : Proc(ITypeInfo2*, UInt32)
    getter get_type_attr : Proc(ITypeInfo2*, Win32cr::System::Com::TYPEATTR**, Win32cr::Foundation::HRESULT)
    getter get_type_comp : Proc(ITypeInfo2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_func_desc : Proc(ITypeInfo2*, UInt32, Win32cr::System::Com::FUNCDESC**, Win32cr::Foundation::HRESULT)
    getter get_var_desc : Proc(ITypeInfo2*, UInt32, Win32cr::System::Com::VARDESC**, Win32cr::Foundation::HRESULT)
    getter get_names : Proc(ITypeInfo2*, Int32, Win32cr::Foundation::BSTR*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_ref_type_of_impl_type : Proc(ITypeInfo2*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_impl_type_flags : Proc(ITypeInfo2*, UInt32, Win32cr::System::Com::IMPLTYPEFLAGS*, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ITypeInfo2*, Win32cr::Foundation::PWSTR*, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ITypeInfo2*, Void*, Int32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_documentation : Proc(ITypeInfo2*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, UInt32*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_dll_entry : Proc(ITypeInfo2*, Int32, Win32cr::System::Com::INVOKEKIND, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, UInt16*, Win32cr::Foundation::HRESULT)
    getter get_ref_type_info : Proc(ITypeInfo2*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter address_of_member : Proc(ITypeInfo2*, Int32, Win32cr::System::Com::INVOKEKIND, Void**, Win32cr::Foundation::HRESULT)
    getter create_instance : Proc(ITypeInfo2*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_mops : Proc(ITypeInfo2*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_containing_type_lib : Proc(ITypeInfo2*, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter release_type_attr : Proc(ITypeInfo2*, Win32cr::System::Com::TYPEATTR*, Void)
    getter release_func_desc : Proc(ITypeInfo2*, Win32cr::System::Com::FUNCDESC*, Void)
    getter release_var_desc : Proc(ITypeInfo2*, Win32cr::System::Com::VARDESC*, Void)
    getter get_type_kind : Proc(ITypeInfo2*, Win32cr::System::Com::TYPEKIND*, Win32cr::Foundation::HRESULT)
    getter get_type_flags : Proc(ITypeInfo2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_func_index_of_mem_id : Proc(ITypeInfo2*, Int32, Win32cr::System::Com::INVOKEKIND, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_var_index_of_mem_id : Proc(ITypeInfo2*, Int32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_cust_data : Proc(ITypeInfo2*, LibC::GUID*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_func_cust_data : Proc(ITypeInfo2*, UInt32, LibC::GUID*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_param_cust_data : Proc(ITypeInfo2*, UInt32, UInt32, LibC::GUID*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_var_cust_data : Proc(ITypeInfo2*, UInt32, LibC::GUID*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_impl_type_cust_data : Proc(ITypeInfo2*, UInt32, LibC::GUID*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_documentation2 : Proc(ITypeInfo2*, Int32, UInt32, Win32cr::Foundation::BSTR*, UInt32*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_all_cust_data : Proc(ITypeInfo2*, Win32cr::System::Com::CUSTDATA*, Win32cr::Foundation::HRESULT)
    getter get_all_func_cust_data : Proc(ITypeInfo2*, UInt32, Win32cr::System::Com::CUSTDATA*, Win32cr::Foundation::HRESULT)
    getter get_all_param_cust_data : Proc(ITypeInfo2*, UInt32, UInt32, Win32cr::System::Com::CUSTDATA*, Win32cr::Foundation::HRESULT)
    getter get_all_var_cust_data : Proc(ITypeInfo2*, UInt32, Win32cr::System::Com::CUSTDATA*, Win32cr::Foundation::HRESULT)
    getter get_all_impl_type_cust_data : Proc(ITypeInfo2*, UInt32, Win32cr::System::Com::CUSTDATA*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_attr, @get_type_comp, @get_func_desc, @get_var_desc, @get_names, @get_ref_type_of_impl_type, @get_impl_type_flags, @get_i_ds_of_names, @invoke, @get_documentation, @get_dll_entry, @get_ref_type_info, @address_of_member, @create_instance, @get_mops, @get_containing_type_lib, @release_type_attr, @release_func_desc, @release_var_desc, @get_type_kind, @get_type_flags, @get_func_index_of_mem_id, @get_var_index_of_mem_id, @get_cust_data, @get_func_cust_data, @get_param_cust_data, @get_var_cust_data, @get_impl_type_cust_data, @get_documentation2, @get_all_cust_data, @get_all_func_cust_data, @get_all_param_cust_data, @get_all_var_cust_data, @get_all_impl_type_cust_data)
    end
  end

  @[Extern]
  struct ITypeInfo2
    GUID = LibC::GUID.new(0x20412_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ITypeInfo2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITypeInfo2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITypeInfo2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITypeInfo2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_attr(this : ITypeInfo2*, ppTypeAttr : Win32cr::System::Com::TYPEATTR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_attr.call(this, ppTypeAttr)
    end
    def get_type_comp(this : ITypeInfo2*, ppTComp : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_comp.call(this, ppTComp)
    end
    def get_func_desc(this : ITypeInfo2*, index : UInt32, ppFuncDesc : Win32cr::System::Com::FUNCDESC**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_func_desc.call(this, index, ppFuncDesc)
    end
    def get_var_desc(this : ITypeInfo2*, index : UInt32, ppVarDesc : Win32cr::System::Com::VARDESC**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_var_desc.call(this, index, ppVarDesc)
    end
    def get_names(this : ITypeInfo2*, memid : Int32, rgBstrNames : Win32cr::Foundation::BSTR*, cMaxNames : UInt32, pcNames : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names.call(this, memid, rgBstrNames, cMaxNames, pcNames)
    end
    def get_ref_type_of_impl_type(this : ITypeInfo2*, index : UInt32, pRefType : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ref_type_of_impl_type.call(this, index, pRefType)
    end
    def get_impl_type_flags(this : ITypeInfo2*, index : UInt32, pImplTypeFlags : Win32cr::System::Com::IMPLTYPEFLAGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_impl_type_flags.call(this, index, pImplTypeFlags)
    end
    def get_i_ds_of_names(this : ITypeInfo2*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, pMemId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, rgszNames, cNames, pMemId)
    end
    def invoke(this : ITypeInfo2*, pvInstance : Void*, memid : Int32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, pvInstance, memid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_documentation(this : ITypeInfo2*, memid : Int32, pBstrName : Win32cr::Foundation::BSTR*, pBstrDocString : Win32cr::Foundation::BSTR*, pdwHelpContext : UInt32*, pBstrHelpFile : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_documentation.call(this, memid, pBstrName, pBstrDocString, pdwHelpContext, pBstrHelpFile)
    end
    def get_dll_entry(this : ITypeInfo2*, memid : Int32, invKind : Win32cr::System::Com::INVOKEKIND, pBstrDllName : Win32cr::Foundation::BSTR*, pBstrName : Win32cr::Foundation::BSTR*, pwOrdinal : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dll_entry.call(this, memid, invKind, pBstrDllName, pBstrName, pwOrdinal)
    end
    def get_ref_type_info(this : ITypeInfo2*, hRefType : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ref_type_info.call(this, hRefType, ppTInfo)
    end
    def address_of_member(this : ITypeInfo2*, memid : Int32, invKind : Win32cr::System::Com::INVOKEKIND, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.address_of_member.call(this, memid, invKind, ppv)
    end
    def create_instance(this : ITypeInfo2*, pUnkOuter : Void*, riid : LibC::GUID*, ppvObj : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, pUnkOuter, riid, ppvObj)
    end
    def get_mops(this : ITypeInfo2*, memid : Int32, pBstrMops : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_mops.call(this, memid, pBstrMops)
    end
    def get_containing_type_lib(this : ITypeInfo2*, ppTLib : Void**, pIndex : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_containing_type_lib.call(this, ppTLib, pIndex)
    end
    def release_type_attr(this : ITypeInfo2*, pTypeAttr : Win32cr::System::Com::TYPEATTR*) : Void
      @lpVtbl.try &.value.release_type_attr.call(this, pTypeAttr)
    end
    def release_func_desc(this : ITypeInfo2*, pFuncDesc : Win32cr::System::Com::FUNCDESC*) : Void
      @lpVtbl.try &.value.release_func_desc.call(this, pFuncDesc)
    end
    def release_var_desc(this : ITypeInfo2*, pVarDesc : Win32cr::System::Com::VARDESC*) : Void
      @lpVtbl.try &.value.release_var_desc.call(this, pVarDesc)
    end
    def get_type_kind(this : ITypeInfo2*, pTypeKind : Win32cr::System::Com::TYPEKIND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_kind.call(this, pTypeKind)
    end
    def get_type_flags(this : ITypeInfo2*, pTypeFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_flags.call(this, pTypeFlags)
    end
    def get_func_index_of_mem_id(this : ITypeInfo2*, memid : Int32, invKind : Win32cr::System::Com::INVOKEKIND, pFuncIndex : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_func_index_of_mem_id.call(this, memid, invKind, pFuncIndex)
    end
    def get_var_index_of_mem_id(this : ITypeInfo2*, memid : Int32, pVarIndex : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_var_index_of_mem_id.call(this, memid, pVarIndex)
    end
    def get_cust_data(this : ITypeInfo2*, guid : LibC::GUID*, pVarVal : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_cust_data.call(this, guid, pVarVal)
    end
    def get_func_cust_data(this : ITypeInfo2*, index : UInt32, guid : LibC::GUID*, pVarVal : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_func_cust_data.call(this, index, guid, pVarVal)
    end
    def get_param_cust_data(this : ITypeInfo2*, indexFunc : UInt32, indexParam : UInt32, guid : LibC::GUID*, pVarVal : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_param_cust_data.call(this, indexFunc, indexParam, guid, pVarVal)
    end
    def get_var_cust_data(this : ITypeInfo2*, index : UInt32, guid : LibC::GUID*, pVarVal : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_var_cust_data.call(this, index, guid, pVarVal)
    end
    def get_impl_type_cust_data(this : ITypeInfo2*, index : UInt32, guid : LibC::GUID*, pVarVal : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_impl_type_cust_data.call(this, index, guid, pVarVal)
    end
    def get_documentation2(this : ITypeInfo2*, memid : Int32, lcid : UInt32, pbstrHelpString : Win32cr::Foundation::BSTR*, pdwHelpStringContext : UInt32*, pbstrHelpStringDll : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_documentation2.call(this, memid, lcid, pbstrHelpString, pdwHelpStringContext, pbstrHelpStringDll)
    end
    def get_all_cust_data(this : ITypeInfo2*, pCustData : Win32cr::System::Com::CUSTDATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_all_cust_data.call(this, pCustData)
    end
    def get_all_func_cust_data(this : ITypeInfo2*, index : UInt32, pCustData : Win32cr::System::Com::CUSTDATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_all_func_cust_data.call(this, index, pCustData)
    end
    def get_all_param_cust_data(this : ITypeInfo2*, indexFunc : UInt32, indexParam : UInt32, pCustData : Win32cr::System::Com::CUSTDATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_all_param_cust_data.call(this, indexFunc, indexParam, pCustData)
    end
    def get_all_var_cust_data(this : ITypeInfo2*, index : UInt32, pCustData : Win32cr::System::Com::CUSTDATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_all_var_cust_data.call(this, index, pCustData)
    end
    def get_all_impl_type_cust_data(this : ITypeInfo2*, index : UInt32, pCustData : Win32cr::System::Com::CUSTDATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_all_impl_type_cust_data.call(this, index, pCustData)
    end

  end

  @[Extern]
  struct ITypeLibVtable
    getter query_interface : Proc(ITypeLib*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITypeLib*, UInt32)
    getter release : Proc(ITypeLib*, UInt32)
    getter get_type_info_count : Proc(ITypeLib*, UInt32)
    getter get_type_info : Proc(ITypeLib*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_type_info_type : Proc(ITypeLib*, UInt32, Win32cr::System::Com::TYPEKIND*, Win32cr::Foundation::HRESULT)
    getter get_type_info_of_guid : Proc(ITypeLib*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_lib_attr : Proc(ITypeLib*, Win32cr::System::Com::TLIBATTR**, Win32cr::Foundation::HRESULT)
    getter get_type_comp : Proc(ITypeLib*, Void**, Win32cr::Foundation::HRESULT)
    getter get_documentation : Proc(ITypeLib*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, UInt32*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter is_name : Proc(ITypeLib*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter find_name : Proc(ITypeLib*, Win32cr::Foundation::PWSTR, UInt32, Void**, Int32*, UInt16*, Win32cr::Foundation::HRESULT)
    getter release_t_lib_attr : Proc(ITypeLib*, Win32cr::System::Com::TLIBATTR*, Void)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_type_info_type, @get_type_info_of_guid, @get_lib_attr, @get_type_comp, @get_documentation, @is_name, @find_name, @release_t_lib_attr)
    end
  end

  @[Extern]
  struct ITypeLib
    GUID = LibC::GUID.new(0x20402_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ITypeLibVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITypeLib*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITypeLib*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITypeLib*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ITypeLib*) : UInt32
      @lpVtbl.try &.value.get_type_info_count.call(this)
    end
    def get_type_info(this : ITypeLib*, index : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, index, ppTInfo)
    end
    def get_type_info_type(this : ITypeLib*, index : UInt32, pTKind : Win32cr::System::Com::TYPEKIND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_type.call(this, index, pTKind)
    end
    def get_type_info_of_guid(this : ITypeLib*, guid : LibC::GUID*, ppTinfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_of_guid.call(this, guid, ppTinfo)
    end
    def get_lib_attr(this : ITypeLib*, ppTLibAttr : Win32cr::System::Com::TLIBATTR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lib_attr.call(this, ppTLibAttr)
    end
    def get_type_comp(this : ITypeLib*, ppTComp : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_comp.call(this, ppTComp)
    end
    def get_documentation(this : ITypeLib*, index : Int32, pBstrName : Win32cr::Foundation::BSTR*, pBstrDocString : Win32cr::Foundation::BSTR*, pdwHelpContext : UInt32*, pBstrHelpFile : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_documentation.call(this, index, pBstrName, pBstrDocString, pdwHelpContext, pBstrHelpFile)
    end
    def is_name(this : ITypeLib*, szNameBuf : Win32cr::Foundation::PWSTR, lHashVal : UInt32, pfName : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_name.call(this, szNameBuf, lHashVal, pfName)
    end
    def find_name(this : ITypeLib*, szNameBuf : Win32cr::Foundation::PWSTR, lHashVal : UInt32, ppTInfo : Void**, rgMemId : Int32*, pcFound : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.find_name.call(this, szNameBuf, lHashVal, ppTInfo, rgMemId, pcFound)
    end
    def release_t_lib_attr(this : ITypeLib*, pTLibAttr : Win32cr::System::Com::TLIBATTR*) : Void
      @lpVtbl.try &.value.release_t_lib_attr.call(this, pTLibAttr)
    end

  end

  @[Extern]
  struct ITypeLib2Vtable
    getter query_interface : Proc(ITypeLib2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITypeLib2*, UInt32)
    getter release : Proc(ITypeLib2*, UInt32)
    getter get_type_info_count : Proc(ITypeLib2*, UInt32)
    getter get_type_info : Proc(ITypeLib2*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_type_info_type : Proc(ITypeLib2*, UInt32, Win32cr::System::Com::TYPEKIND*, Win32cr::Foundation::HRESULT)
    getter get_type_info_of_guid : Proc(ITypeLib2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_lib_attr : Proc(ITypeLib2*, Win32cr::System::Com::TLIBATTR**, Win32cr::Foundation::HRESULT)
    getter get_type_comp : Proc(ITypeLib2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_documentation : Proc(ITypeLib2*, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::BSTR*, UInt32*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter is_name : Proc(ITypeLib2*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter find_name : Proc(ITypeLib2*, Win32cr::Foundation::PWSTR, UInt32, Void**, Int32*, UInt16*, Win32cr::Foundation::HRESULT)
    getter release_t_lib_attr : Proc(ITypeLib2*, Win32cr::System::Com::TLIBATTR*, Void)
    getter get_cust_data : Proc(ITypeLib2*, LibC::GUID*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_lib_statistics : Proc(ITypeLib2*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_documentation2 : Proc(ITypeLib2*, Int32, UInt32, Win32cr::Foundation::BSTR*, UInt32*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_all_cust_data : Proc(ITypeLib2*, Win32cr::System::Com::CUSTDATA*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_type_info_type, @get_type_info_of_guid, @get_lib_attr, @get_type_comp, @get_documentation, @is_name, @find_name, @release_t_lib_attr, @get_cust_data, @get_lib_statistics, @get_documentation2, @get_all_cust_data)
    end
  end

  @[Extern]
  struct ITypeLib2
    GUID = LibC::GUID.new(0x20411_u32, 0x0_u16, 0x0_u16, StaticArray[0xc0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x46_u8])
    getter lpVtbl : ITypeLib2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITypeLib2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITypeLib2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITypeLib2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ITypeLib2*) : UInt32
      @lpVtbl.try &.value.get_type_info_count.call(this)
    end
    def get_type_info(this : ITypeLib2*, index : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, index, ppTInfo)
    end
    def get_type_info_type(this : ITypeLib2*, index : UInt32, pTKind : Win32cr::System::Com::TYPEKIND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_type.call(this, index, pTKind)
    end
    def get_type_info_of_guid(this : ITypeLib2*, guid : LibC::GUID*, ppTinfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_of_guid.call(this, guid, ppTinfo)
    end
    def get_lib_attr(this : ITypeLib2*, ppTLibAttr : Win32cr::System::Com::TLIBATTR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lib_attr.call(this, ppTLibAttr)
    end
    def get_type_comp(this : ITypeLib2*, ppTComp : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_comp.call(this, ppTComp)
    end
    def get_documentation(this : ITypeLib2*, index : Int32, pBstrName : Win32cr::Foundation::BSTR*, pBstrDocString : Win32cr::Foundation::BSTR*, pdwHelpContext : UInt32*, pBstrHelpFile : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_documentation.call(this, index, pBstrName, pBstrDocString, pdwHelpContext, pBstrHelpFile)
    end
    def is_name(this : ITypeLib2*, szNameBuf : Win32cr::Foundation::PWSTR, lHashVal : UInt32, pfName : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_name.call(this, szNameBuf, lHashVal, pfName)
    end
    def find_name(this : ITypeLib2*, szNameBuf : Win32cr::Foundation::PWSTR, lHashVal : UInt32, ppTInfo : Void**, rgMemId : Int32*, pcFound : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.find_name.call(this, szNameBuf, lHashVal, ppTInfo, rgMemId, pcFound)
    end
    def release_t_lib_attr(this : ITypeLib2*, pTLibAttr : Win32cr::System::Com::TLIBATTR*) : Void
      @lpVtbl.try &.value.release_t_lib_attr.call(this, pTLibAttr)
    end
    def get_cust_data(this : ITypeLib2*, guid : LibC::GUID*, pVarVal : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_cust_data.call(this, guid, pVarVal)
    end
    def get_lib_statistics(this : ITypeLib2*, pcUniqueNames : UInt32*, pcchUniqueNames : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lib_statistics.call(this, pcUniqueNames, pcchUniqueNames)
    end
    def get_documentation2(this : ITypeLib2*, index : Int32, lcid : UInt32, pbstrHelpString : Win32cr::Foundation::BSTR*, pdwHelpStringContext : UInt32*, pbstrHelpStringDll : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_documentation2.call(this, index, lcid, pbstrHelpString, pdwHelpStringContext, pbstrHelpStringDll)
    end
    def get_all_cust_data(this : ITypeLib2*, pCustData : Win32cr::System::Com::CUSTDATA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_all_cust_data.call(this, pCustData)
    end

  end

  @[Extern]
  struct IErrorInfoVtable
    getter query_interface : Proc(IErrorInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IErrorInfo*, UInt32)
    getter release : Proc(IErrorInfo*, UInt32)
    getter get_guid : Proc(IErrorInfo*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter get_source : Proc(IErrorInfo*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_description : Proc(IErrorInfo*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_help_file : Proc(IErrorInfo*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_help_context : Proc(IErrorInfo*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_guid, @get_source, @get_description, @get_help_file, @get_help_context)
    end
  end

  @[Extern]
  struct IErrorInfo
    GUID = LibC::GUID.new(0x1cf2b120_u32, 0x547d_u16, 0x101b_u16, StaticArray[0x8e_u8, 0x65_u8, 0x8_u8, 0x0_u8, 0x2b_u8, 0x2b_u8, 0xd1_u8, 0x19_u8])
    getter lpVtbl : IErrorInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IErrorInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IErrorInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IErrorInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_guid(this : IErrorInfo*, pGUID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_guid.call(this, pGUID)
    end
    def get_source(this : IErrorInfo*, pBstrSource : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_source.call(this, pBstrSource)
    end
    def get_description(this : IErrorInfo*, pBstrDescription : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_description.call(this, pBstrDescription)
    end
    def get_help_file(this : IErrorInfo*, pBstrHelpFile : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_help_file.call(this, pBstrHelpFile)
    end
    def get_help_context(this : IErrorInfo*, pdwHelpContext : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_help_context.call(this, pdwHelpContext)
    end

  end

  @[Extern]
  struct ISupportErrorInfoVtable
    getter query_interface : Proc(ISupportErrorInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISupportErrorInfo*, UInt32)
    getter release : Proc(ISupportErrorInfo*, UInt32)
    getter interface_supports_error_info : Proc(ISupportErrorInfo*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @interface_supports_error_info)
    end
  end

  @[Extern]
  struct ISupportErrorInfo
    GUID = LibC::GUID.new(0xdf0b3d60_u32, 0x548f_u16, 0x101b_u16, StaticArray[0x8e_u8, 0x65_u8, 0x8_u8, 0x0_u8, 0x2b_u8, 0x2b_u8, 0xd1_u8, 0x19_u8])
    getter lpVtbl : ISupportErrorInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISupportErrorInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISupportErrorInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISupportErrorInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def interface_supports_error_info(this : ISupportErrorInfo*, riid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.interface_supports_error_info.call(this, riid)
    end

  end

  @[Extern]
  struct IErrorLogVtable
    getter query_interface : Proc(IErrorLog*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IErrorLog*, UInt32)
    getter release : Proc(IErrorLog*, UInt32)
    getter add_error : Proc(IErrorLog*, Win32cr::Foundation::PWSTR, Win32cr::System::Com::EXCEPINFO*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_error)
    end
  end

  @[Extern]
  struct IErrorLog
    GUID = LibC::GUID.new(0x3127ca40_u32, 0x446e_u16, 0x11ce_u16, StaticArray[0x81_u8, 0x35_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4b_u8, 0xb8_u8, 0x51_u8])
    getter lpVtbl : IErrorLogVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IErrorLog*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IErrorLog*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IErrorLog*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_error(this : IErrorLog*, pszPropName : Win32cr::Foundation::PWSTR, pExcepInfo : Win32cr::System::Com::EXCEPINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_error.call(this, pszPropName, pExcepInfo)
    end

  end

  @[Extern]
  struct ITypeLibRegistrationReaderVtable
    getter query_interface : Proc(ITypeLibRegistrationReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITypeLibRegistrationReader*, UInt32)
    getter release : Proc(ITypeLibRegistrationReader*, UInt32)
    getter enum_type_lib_registrations : Proc(ITypeLibRegistrationReader*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @enum_type_lib_registrations)
    end
  end

  @[Extern]
  struct ITypeLibRegistrationReader
    GUID = LibC::GUID.new(0xed6a8a2a_u32, 0xb160_u16, 0x4e77_u16, StaticArray[0x8f_u8, 0x73_u8, 0xaa_u8, 0x74_u8, 0x35_u8, 0xcd_u8, 0x5c_u8, 0x27_u8])
    getter lpVtbl : ITypeLibRegistrationReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITypeLibRegistrationReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITypeLibRegistrationReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITypeLibRegistrationReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def enum_type_lib_registrations(this : ITypeLibRegistrationReader*, ppEnumUnknown : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_type_lib_registrations.call(this, ppEnumUnknown)
    end

  end

  @[Extern]
  struct ITypeLibRegistrationVtable
    getter query_interface : Proc(ITypeLibRegistration*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITypeLibRegistration*, UInt32)
    getter release : Proc(ITypeLibRegistration*, UInt32)
    getter get_guid : Proc(ITypeLibRegistration*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter get_version : Proc(ITypeLibRegistration*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_lcid : Proc(ITypeLibRegistration*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_win32_path : Proc(ITypeLibRegistration*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_win64_path : Proc(ITypeLibRegistration*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_display_name : Proc(ITypeLibRegistration*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_flags : Proc(ITypeLibRegistration*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_help_dir : Proc(ITypeLibRegistration*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_guid, @get_version, @get_lcid, @get_win32_path, @get_win64_path, @get_display_name, @get_flags, @get_help_dir)
    end
  end

  @[Extern]
  struct ITypeLibRegistration
    GUID = LibC::GUID.new(0x76a3e735_u32, 0x2df_u16, 0x4a12_u16, StaticArray[0x98_u8, 0xeb_u8, 0x4_u8, 0x3a_u8, 0xd3_u8, 0x60_u8, 0xa_u8, 0xf3_u8])
    getter lpVtbl : ITypeLibRegistrationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITypeLibRegistration*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITypeLibRegistration*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITypeLibRegistration*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_guid(this : ITypeLibRegistration*, pGuid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_guid.call(this, pGuid)
    end
    def get_version(this : ITypeLibRegistration*, pVersion : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_version.call(this, pVersion)
    end
    def get_lcid(this : ITypeLibRegistration*, pLcid : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lcid.call(this, pLcid)
    end
    def get_win32_path(this : ITypeLibRegistration*, pWin32Path : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_win32_path.call(this, pWin32Path)
    end
    def get_win64_path(this : ITypeLibRegistration*, pWin64Path : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_win64_path.call(this, pWin64Path)
    end
    def get_display_name(this : ITypeLibRegistration*, pDisplayName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_display_name.call(this, pDisplayName)
    end
    def get_flags(this : ITypeLibRegistration*, pFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_flags.call(this, pFlags)
    end
    def get_help_dir(this : ITypeLibRegistration*, pHelpDir : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_help_dir.call(this, pHelpDir)
    end

  end

  @[Extern]
  struct IEnumConnectionsVtable
    getter query_interface : Proc(IEnumConnections*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumConnections*, UInt32)
    getter release : Proc(IEnumConnections*, UInt32)
    getter next__ : Proc(IEnumConnections*, UInt32, Win32cr::System::Com::CONNECTDATA*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumConnections*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumConnections*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumConnections*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumConnections
    GUID = LibC::GUID.new(0xb196b287_u32, 0xbab4_u16, 0x101a_u16, StaticArray[0xb6_u8, 0x9c_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x34_u8, 0x1d_u8, 0x7_u8])
    getter lpVtbl : IEnumConnectionsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumConnections*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumConnections*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumConnections*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumConnections*, cConnections : UInt32, rgcd : Win32cr::System::Com::CONNECTDATA*, pcFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, cConnections, rgcd, pcFetched)
    end
    def skip(this : IEnumConnections*, cConnections : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, cConnections)
    end
    def reset(this : IEnumConnections*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumConnections*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnum)
    end

  end

  @[Extern]
  struct IConnectionPointVtable
    getter query_interface : Proc(IConnectionPoint*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IConnectionPoint*, UInt32)
    getter release : Proc(IConnectionPoint*, UInt32)
    getter get_connection_interface : Proc(IConnectionPoint*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter get_connection_point_container : Proc(IConnectionPoint*, Void**, Win32cr::Foundation::HRESULT)
    getter advise : Proc(IConnectionPoint*, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter unadvise : Proc(IConnectionPoint*, UInt32, Win32cr::Foundation::HRESULT)
    getter enum_connections : Proc(IConnectionPoint*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_connection_interface, @get_connection_point_container, @advise, @unadvise, @enum_connections)
    end
  end

  @[Extern]
  struct IConnectionPoint
    GUID = LibC::GUID.new(0xb196b286_u32, 0xbab4_u16, 0x101a_u16, StaticArray[0xb6_u8, 0x9c_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x34_u8, 0x1d_u8, 0x7_u8])
    getter lpVtbl : IConnectionPointVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IConnectionPoint*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IConnectionPoint*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IConnectionPoint*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_connection_interface(this : IConnectionPoint*, pIID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_connection_interface.call(this, pIID)
    end
    def get_connection_point_container(this : IConnectionPoint*, ppCPC : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_connection_point_container.call(this, ppCPC)
    end
    def advise(this : IConnectionPoint*, pUnkSink : Void*, pdwCookie : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.advise.call(this, pUnkSink, pdwCookie)
    end
    def unadvise(this : IConnectionPoint*, dwCookie : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unadvise.call(this, dwCookie)
    end
    def enum_connections(this : IConnectionPoint*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_connections.call(this, ppEnum)
    end

  end

  @[Extern]
  struct IEnumConnectionPointsVtable
    getter query_interface : Proc(IEnumConnectionPoints*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumConnectionPoints*, UInt32)
    getter release : Proc(IEnumConnectionPoints*, UInt32)
    getter next__ : Proc(IEnumConnectionPoints*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumConnectionPoints*, UInt32, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumConnectionPoints*, Win32cr::Foundation::HRESULT)
    getter clone : Proc(IEnumConnectionPoints*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @next__, @skip, @reset, @clone)
    end
  end

  @[Extern]
  struct IEnumConnectionPoints
    GUID = LibC::GUID.new(0xb196b285_u32, 0xbab4_u16, 0x101a_u16, StaticArray[0xb6_u8, 0x9c_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x34_u8, 0x1d_u8, 0x7_u8])
    getter lpVtbl : IEnumConnectionPointsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumConnectionPoints*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumConnectionPoints*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumConnectionPoints*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def next__(this : IEnumConnectionPoints*, cConnections : UInt32, ppCP : Void**, pcFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, cConnections, ppCP, pcFetched)
    end
    def skip(this : IEnumConnectionPoints*, cConnections : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, cConnections)
    end
    def reset(this : IEnumConnectionPoints*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def clone(this : IEnumConnectionPoints*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnum)
    end

  end

  @[Extern]
  struct IConnectionPointContainerVtable
    getter query_interface : Proc(IConnectionPointContainer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IConnectionPointContainer*, UInt32)
    getter release : Proc(IConnectionPointContainer*, UInt32)
    getter enum_connection_points : Proc(IConnectionPointContainer*, Void**, Win32cr::Foundation::HRESULT)
    getter find_connection_point : Proc(IConnectionPointContainer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @enum_connection_points, @find_connection_point)
    end
  end

  @[Extern]
  struct IConnectionPointContainer
    GUID = LibC::GUID.new(0xb196b284_u32, 0xbab4_u16, 0x101a_u16, StaticArray[0xb6_u8, 0x9c_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x34_u8, 0x1d_u8, 0x7_u8])
    getter lpVtbl : IConnectionPointContainerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IConnectionPointContainer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IConnectionPointContainer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IConnectionPointContainer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def enum_connection_points(this : IConnectionPointContainer*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_connection_points.call(this, ppEnum)
    end
    def find_connection_point(this : IConnectionPointContainer*, riid : LibC::GUID*, ppCP : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.find_connection_point.call(this, riid, ppCP)
    end

  end

  @[Extern]
  struct IPersistMemoryVtable
    getter query_interface : Proc(IPersistMemory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPersistMemory*, UInt32)
    getter release : Proc(IPersistMemory*, UInt32)
    getter get_class_id : Proc(IPersistMemory*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter is_dirty : Proc(IPersistMemory*, Win32cr::Foundation::HRESULT)
    getter load : Proc(IPersistMemory*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter save : Proc(IPersistMemory*, Void*, Win32cr::Foundation::BOOL, UInt32, Win32cr::Foundation::HRESULT)
    getter get_size_max : Proc(IPersistMemory*, UInt32*, Win32cr::Foundation::HRESULT)
    getter init_new : Proc(IPersistMemory*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_class_id, @is_dirty, @load, @save, @get_size_max, @init_new)
    end
  end

  @[Extern]
  struct IPersistMemory
    GUID = LibC::GUID.new(0xbd1ae5e0_u32, 0xa6ae_u16, 0x11ce_u16, StaticArray[0xbd_u8, 0x37_u8, 0x50_u8, 0x42_u8, 0x0_u8, 0xc1_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IPersistMemoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPersistMemory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPersistMemory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPersistMemory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_class_id(this : IPersistMemory*, pClassID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_class_id.call(this, pClassID)
    end
    def is_dirty(this : IPersistMemory*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_dirty.call(this)
    end
    def load(this : IPersistMemory*, pMem : Void*, cbSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load.call(this, pMem, cbSize)
    end
    def save(this : IPersistMemory*, pMem : Void*, fClearDirty : Win32cr::Foundation::BOOL, cbSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save.call(this, pMem, fClearDirty, cbSize)
    end
    def get_size_max(this : IPersistMemory*, pCbSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_size_max.call(this, pCbSize)
    end
    def init_new(this : IPersistMemory*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_new.call(this)
    end

  end

  @[Extern]
  struct IPersistStreamInitVtable
    getter query_interface : Proc(IPersistStreamInit*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPersistStreamInit*, UInt32)
    getter release : Proc(IPersistStreamInit*, UInt32)
    getter get_class_id : Proc(IPersistStreamInit*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    getter is_dirty : Proc(IPersistStreamInit*, Win32cr::Foundation::HRESULT)
    getter load : Proc(IPersistStreamInit*, Void*, Win32cr::Foundation::HRESULT)
    getter save : Proc(IPersistStreamInit*, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_size_max : Proc(IPersistStreamInit*, UInt64*, Win32cr::Foundation::HRESULT)
    getter init_new : Proc(IPersistStreamInit*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_class_id, @is_dirty, @load, @save, @get_size_max, @init_new)
    end
  end

  @[Extern]
  struct IPersistStreamInit
    GUID = LibC::GUID.new(0x7fd52380_u32, 0x4e07_u16, 0x101b_u16, StaticArray[0xae_u8, 0x2d_u8, 0x8_u8, 0x0_u8, 0x2b_u8, 0x2e_u8, 0xc7_u8, 0x13_u8])
    getter lpVtbl : IPersistStreamInitVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPersistStreamInit*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPersistStreamInit*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPersistStreamInit*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_class_id(this : IPersistStreamInit*, pClassID : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_class_id.call(this, pClassID)
    end
    def is_dirty(this : IPersistStreamInit*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_dirty.call(this)
    end
    def load(this : IPersistStreamInit*, pStm : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load.call(this, pStm)
    end
    def save(this : IPersistStreamInit*, pStm : Void*, fClearDirty : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save.call(this, pStm, fClearDirty)
    end
    def get_size_max(this : IPersistStreamInit*, pCbSize : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_size_max.call(this, pCbSize)
    end
    def init_new(this : IPersistStreamInit*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.init_new.call(this)
    end

  end

  def coBuildVersion : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoBuildVersion, "ole32.dll"
    {% end %}
  end

  def coInitialize(pvReserved : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoInitialize(pvReserved), "ole32.dll"
    {% end %}
  end

  def coRegisterMallocSpy(pMallocSpy : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRegisterMallocSpy(pMallocSpy), "ole32.dll"
    {% end %}
  end

  def coRevokeMallocSpy : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRevokeMallocSpy, "ole32.dll"
    {% end %}
  end

  def coRegisterInitializeSpy(pSpy : Void*, puliCookie : UInt64*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRegisterInitializeSpy(pSpy, puliCookie), "ole32.dll"
    {% end %}
  end

  def coRevokeInitializeSpy(uliCookie : UInt64) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRevokeInitializeSpy(uliCookie), "ole32.dll"
    {% end %}
  end

  def coGetSystemSecurityPermissions(comSDType : Win32cr::System::Com::COMSD, ppSD : Win32cr::Security::PSECURITY_DESCRIPTOR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetSystemSecurityPermissions(comSDType, ppSD), "ole32.dll"
    {% end %}
  end

  def coLoadLibrary(lpszLibName : Win32cr::Foundation::PWSTR, bAutoFree : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HINSTANCE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoLoadLibrary(lpszLibName, bAutoFree), "ole32.dll"
    {% end %}
  end

  def coFreeLibrary(hInst : Win32cr::Foundation::HINSTANCE) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoFreeLibrary(hInst), "ole32.dll"
    {% end %}
  end

  def coFreeAllLibraries : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoFreeAllLibraries, "ole32.dll"
    {% end %}
  end

  def coAllowSetForegroundWindow(pUnk : Void*, lpvReserved : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoAllowSetForegroundWindow(pUnk, lpvReserved), "ole32.dll"
    {% end %}
  end

  def dcomChannelSetHResult(pvReserved : Void*, pulReserved : UInt32*, appsHR : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DcomChannelSetHResult(pvReserved, pulReserved, appsHR), "ole32.dll"
    {% end %}
  end

  def coIsOle1Class(rclsid : LibC::GUID*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoIsOle1Class(rclsid), "ole32.dll"
    {% end %}
  end

  def cLSIDFromProgIDEx(lpszProgID : Win32cr::Foundation::PWSTR, lpclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLSIDFromProgIDEx(lpszProgID, lpclsid), "ole32.dll"
    {% end %}
  end

  def coFileTimeToDosDateTime(lpFileTime : Win32cr::Foundation::FILETIME*, lpDosDate : UInt16*, lpDosTime : UInt16*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoFileTimeToDosDateTime(lpFileTime, lpDosDate, lpDosTime), "ole32.dll"
    {% end %}
  end

  def coDosDateTimeToFileTime(nDosDate : UInt16, nDosTime : UInt16, lpFileTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoDosDateTimeToFileTime(nDosDate, nDosTime, lpFileTime), "ole32.dll"
    {% end %}
  end

  def coFileTimeNow(lpFileTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoFileTimeNow(lpFileTime), "ole32.dll"
    {% end %}
  end

  def coRegisterChannelHook(extension_uuid : LibC::GUID*, pChannelHook : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRegisterChannelHook(extension_uuid, pChannelHook), "ole32.dll"
    {% end %}
  end

  def coTreatAsClass(clsidOld : LibC::GUID*, clsidNew : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoTreatAsClass(clsidOld, clsidNew), "ole32.dll"
    {% end %}
  end

  def createDataAdviseHolder(ppDAHolder : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateDataAdviseHolder(ppDAHolder), "ole32.dll"
    {% end %}
  end

  def createDataCache(pUnkOuter : Void*, rclsid : LibC::GUID*, iid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateDataCache(pUnkOuter, rclsid, iid, ppv), "ole32.dll"
    {% end %}
  end

  def coInstall(pbc : Void*, dwFlags : UInt32, pClassSpec : Win32cr::System::Com::Uclsspec*, pQuery : Win32cr::System::Com::QUERYCONTEXT*, pszCodeBase : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoInstall(pbc, dwFlags, pClassSpec, pQuery, pszCodeBase), "ole32.dll"
    {% end %}
  end

  def bindMoniker(pmk : Void*, grfOpt : UInt32, iidResult : LibC::GUID*, ppvResult : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BindMoniker(pmk, grfOpt, iidResult, ppvResult), "ole32.dll"
    {% end %}
  end

  def coGetObject(pszName : Win32cr::Foundation::PWSTR, pBindOptions : Win32cr::System::Com::BIND_OPTS*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetObject(pszName, pBindOptions, riid, ppv), "ole32.dll"
    {% end %}
  end

  def mkParseDisplayName(pbc : Void*, szUserName : Win32cr::Foundation::PWSTR, pchEaten : UInt32*, ppmk : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MkParseDisplayName(pbc, szUserName, pchEaten, ppmk), "ole32.dll"
    {% end %}
  end

  def monikerRelativePathTo(pmkSrc : Void*, pmkDest : Void*, ppmkRelPath : Void**, dwReserved : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MonikerRelativePathTo(pmkSrc, pmkDest, ppmkRelPath, dwReserved), "ole32.dll"
    {% end %}
  end

  def monikerCommonPrefixWith(pmkThis : Void*, pmkOther : Void*, ppmkCommon : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MonikerCommonPrefixWith(pmkThis, pmkOther, ppmkCommon), "ole32.dll"
    {% end %}
  end

  def createBindCtx(reserved : UInt32, ppbc : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateBindCtx(reserved, ppbc), "ole32.dll"
    {% end %}
  end

  def createGenericComposite(pmkFirst : Void*, pmkRest : Void*, ppmkComposite : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateGenericComposite(pmkFirst, pmkRest, ppmkComposite), "ole32.dll"
    {% end %}
  end

  def getClassFile(szFilename : Win32cr::Foundation::PWSTR, pclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetClassFile(szFilename, pclsid), "ole32.dll"
    {% end %}
  end

  def createClassMoniker(rclsid : LibC::GUID*, ppmk : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateClassMoniker(rclsid, ppmk), "ole32.dll"
    {% end %}
  end

  def createFileMoniker(lpszPathName : Win32cr::Foundation::PWSTR, ppmk : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateFileMoniker(lpszPathName, ppmk), "ole32.dll"
    {% end %}
  end

  def createItemMoniker(lpszDelim : Win32cr::Foundation::PWSTR, lpszItem : Win32cr::Foundation::PWSTR, ppmk : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateItemMoniker(lpszDelim, lpszItem, ppmk), "ole32.dll"
    {% end %}
  end

  def createAntiMoniker(ppmk : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateAntiMoniker(ppmk), "ole32.dll"
    {% end %}
  end

  def createPointerMoniker(punk : Void*, ppmk : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreatePointerMoniker(punk, ppmk), "ole32.dll"
    {% end %}
  end

  def createObjrefMoniker(punk : Void*, ppmk : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateObjrefMoniker(punk, ppmk), "ole32.dll"
    {% end %}
  end

  def getRunningObjectTable(reserved : UInt32, pprot : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetRunningObjectTable(reserved, pprot), "ole32.dll"
    {% end %}
  end

  def createStdProgressIndicator(hwndParent : Win32cr::Foundation::HWND, pszTitle : Win32cr::Foundation::PWSTR, pIbscCaller : Void*, ppIbsc : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateStdProgressIndicator(hwndParent, pszTitle, pIbscCaller, ppIbsc), "ole32.dll"
    {% end %}
  end

  def coGetMalloc(dwMemContext : UInt32, ppMalloc : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetMalloc(dwMemContext, ppMalloc), "ole32.dll"
    {% end %}
  end

  def coUninitialize : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoUninitialize, "ole32.dll"
    {% end %}
  end

  def coGetCurrentProcess : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetCurrentProcess, "ole32.dll"
    {% end %}
  end

  def coInitializeEx(pvReserved : Void*, dwCoInit : Win32cr::System::Com::COINIT) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoInitializeEx(pvReserved, dwCoInit), "ole32.dll"
    {% end %}
  end

  def coGetCallerTID(lpdwTID : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetCallerTID(lpdwTID), "ole32.dll"
    {% end %}
  end

  def coGetCurrentLogicalThreadId(pguid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetCurrentLogicalThreadId(pguid), "ole32.dll"
    {% end %}
  end

  def coGetContextToken(pToken : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetContextToken(pToken), "ole32.dll"
    {% end %}
  end

  def coGetApartmentType(pAptType : Win32cr::System::Com::APTTYPE*, pAptQualifier : Win32cr::System::Com::APTTYPEQUALIFIER*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetApartmentType(pAptType, pAptQualifier), "ole32.dll"
    {% end %}
  end

  def coIncrementMTAUsage(pCookie : Win32cr::System::Com::CO_MTA_USAGE_COOKIE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoIncrementMTAUsage(pCookie), "ole32.dll"
    {% end %}
  end

  def coDecrementMTAUsage(cookie : Win32cr::System::Com::CO_MTA_USAGE_COOKIE) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoDecrementMTAUsage(cookie), "ole32.dll"
    {% end %}
  end

  def coAllowUnmarshalerCLSID(clsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoAllowUnmarshalerCLSID(clsid), "ole32.dll"
    {% end %}
  end

  def coGetObjectContext(riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetObjectContext(riid, ppv), "ole32.dll"
    {% end %}
  end

  def coGetClassObject(rclsid : LibC::GUID*, dwClsContext : Win32cr::System::Com::CLSCTX, pvReserved : Void*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetClassObject(rclsid, dwClsContext, pvReserved, riid, ppv), "ole32.dll"
    {% end %}
  end

  def coRegisterClassObject(rclsid : LibC::GUID*, pUnk : Void*, dwClsContext : Win32cr::System::Com::CLSCTX, flags : Win32cr::System::Com::REGCLS, lpdwRegister : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRegisterClassObject(rclsid, pUnk, dwClsContext, flags, lpdwRegister), "ole32.dll"
    {% end %}
  end

  def coRevokeClassObject(dwRegister : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRevokeClassObject(dwRegister), "ole32.dll"
    {% end %}
  end

  def coResumeClassObjects : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoResumeClassObjects, "ole32.dll"
    {% end %}
  end

  def coSuspendClassObjects : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoSuspendClassObjects, "ole32.dll"
    {% end %}
  end

  def coAddRefServerProcess : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoAddRefServerProcess, "ole32.dll"
    {% end %}
  end

  def coReleaseServerProcess : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoReleaseServerProcess, "ole32.dll"
    {% end %}
  end

  def coGetPSClsid(riid : LibC::GUID*, pClsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetPSClsid(riid, pClsid), "ole32.dll"
    {% end %}
  end

  def coRegisterPSClsid(riid : LibC::GUID*, rclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRegisterPSClsid(riid, rclsid), "ole32.dll"
    {% end %}
  end

  def coRegisterSurrogate(pSurrogate : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRegisterSurrogate(pSurrogate), "ole32.dll"
    {% end %}
  end

  def coDisconnectObject(pUnk : Void*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoDisconnectObject(pUnk, dwReserved), "ole32.dll"
    {% end %}
  end

  def coLockObjectExternal(pUnk : Void*, fLock : Win32cr::Foundation::BOOL, fLastUnlockReleases : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoLockObjectExternal(pUnk, fLock, fLastUnlockReleases), "ole32.dll"
    {% end %}
  end

  def coIsHandlerConnected(pUnk : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoIsHandlerConnected(pUnk), "ole32.dll"
    {% end %}
  end

  def coCreateFreeThreadedMarshaler(punkOuter : Void*, ppunkMarshal : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoCreateFreeThreadedMarshaler(punkOuter, ppunkMarshal), "ole32.dll"
    {% end %}
  end

  def coFreeUnusedLibraries : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoFreeUnusedLibraries, "ole32.dll"
    {% end %}
  end

  def coFreeUnusedLibrariesEx(dwUnloadDelay : UInt32, dwReserved : UInt32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoFreeUnusedLibrariesEx(dwUnloadDelay, dwReserved), "ole32.dll"
    {% end %}
  end

  def coDisconnectContext(dwTimeout : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoDisconnectContext(dwTimeout), "ole32.dll"
    {% end %}
  end

  def coInitializeSecurity(pSecDesc : Win32cr::Security::PSECURITY_DESCRIPTOR, cAuthSvc : Int32, asAuthSvc : Win32cr::System::Com::SOLE_AUTHENTICATION_SERVICE*, pReserved1 : Void*, dwAuthnLevel : Win32cr::System::Com::RPC_C_AUTHN_LEVEL, dwImpLevel : Win32cr::System::Com::RPC_C_IMP_LEVEL, pAuthList : Void*, dwCapabilities : Win32cr::System::Com::EOLE_AUTHENTICATION_CAPABILITIES, pReserved3 : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoInitializeSecurity(pSecDesc, cAuthSvc, asAuthSvc, pReserved1, dwAuthnLevel, dwImpLevel, pAuthList, dwCapabilities, pReserved3), "ole32.dll"
    {% end %}
  end

  def coGetCallContext(riid : LibC::GUID*, ppInterface : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetCallContext(riid, ppInterface), "ole32.dll"
    {% end %}
  end

  def coQueryProxyBlanket(pProxy : Void*, pwAuthnSvc : UInt32*, pAuthzSvc : UInt32*, pServerPrincName : Win32cr::Foundation::PWSTR*, pAuthnLevel : UInt32*, pImpLevel : UInt32*, pAuthInfo : Void**, pCapabilites : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoQueryProxyBlanket(pProxy, pwAuthnSvc, pAuthzSvc, pServerPrincName, pAuthnLevel, pImpLevel, pAuthInfo, pCapabilites), "ole32.dll"
    {% end %}
  end

  def coSetProxyBlanket(pProxy : Void*, dwAuthnSvc : UInt32, dwAuthzSvc : UInt32, pServerPrincName : Win32cr::Foundation::PWSTR, dwAuthnLevel : Win32cr::System::Com::RPC_C_AUTHN_LEVEL, dwImpLevel : Win32cr::System::Com::RPC_C_IMP_LEVEL, pAuthInfo : Void*, dwCapabilities : Win32cr::System::Com::EOLE_AUTHENTICATION_CAPABILITIES) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoSetProxyBlanket(pProxy, dwAuthnSvc, dwAuthzSvc, pServerPrincName, dwAuthnLevel, dwImpLevel, pAuthInfo, dwCapabilities), "ole32.dll"
    {% end %}
  end

  def coCopyProxy(pProxy : Void*, ppCopy : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoCopyProxy(pProxy, ppCopy), "ole32.dll"
    {% end %}
  end

  def coQueryClientBlanket(pAuthnSvc : UInt32*, pAuthzSvc : UInt32*, pServerPrincName : Win32cr::Foundation::PWSTR*, pAuthnLevel : UInt32*, pImpLevel : UInt32*, pPrivs : Void**, pCapabilities : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoQueryClientBlanket(pAuthnSvc, pAuthzSvc, pServerPrincName, pAuthnLevel, pImpLevel, pPrivs, pCapabilities), "ole32.dll"
    {% end %}
  end

  def coImpersonateClient : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoImpersonateClient, "ole32.dll"
    {% end %}
  end

  def coRevertToSelf : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRevertToSelf, "ole32.dll"
    {% end %}
  end

  def coQueryAuthenticationServices(pcAuthSvc : UInt32*, asAuthSvc : Win32cr::System::Com::SOLE_AUTHENTICATION_SERVICE**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoQueryAuthenticationServices(pcAuthSvc, asAuthSvc), "ole32.dll"
    {% end %}
  end

  def coSwitchCallContext(pNewObject : Void*, ppOldObject : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoSwitchCallContext(pNewObject, ppOldObject), "ole32.dll"
    {% end %}
  end

  def coCreateInstance(rclsid : LibC::GUID*, pUnkOuter : Void*, dwClsContext : Win32cr::System::Com::CLSCTX, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoCreateInstance(rclsid, pUnkOuter, dwClsContext, riid, ppv), "ole32.dll"
    {% end %}
  end

  def coCreateInstanceEx(clsid : LibC::GUID*, punkOuter : Void*, dwClsCtx : Win32cr::System::Com::CLSCTX, pServerInfo : Win32cr::System::Com::COSERVERINFO*, dwCount : UInt32, pResults : Win32cr::System::Com::MULTI_QI*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoCreateInstanceEx(clsid, punkOuter, dwClsCtx, pServerInfo, dwCount, pResults), "ole32.dll"
    {% end %}
  end

  def coCreateInstanceFromApp(clsid : LibC::GUID*, punkOuter : Void*, dwClsCtx : Win32cr::System::Com::CLSCTX, reserved : Void*, dwCount : UInt32, pResults : Win32cr::System::Com::MULTI_QI*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoCreateInstanceFromApp(clsid, punkOuter, dwClsCtx, reserved, dwCount, pResults), "ole32.dll"
    {% end %}
  end

  def coRegisterActivationFilter(pActivationFilter : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRegisterActivationFilter(pActivationFilter), "ole32.dll"
    {% end %}
  end

  def coGetCancelObject(dwThreadId : UInt32, iid : LibC::GUID*, ppUnk : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetCancelObject(dwThreadId, iid, ppUnk), "ole32.dll"
    {% end %}
  end

  def coSetCancelObject(pUnk : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoSetCancelObject(pUnk), "ole32.dll"
    {% end %}
  end

  def coCancelCall(dwThreadId : UInt32, ulTimeout : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoCancelCall(dwThreadId, ulTimeout), "ole32.dll"
    {% end %}
  end

  def coTestCancel : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoTestCancel, "ole32.dll"
    {% end %}
  end

  def coEnableCallCancellation(pReserved : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoEnableCallCancellation(pReserved), "ole32.dll"
    {% end %}
  end

  def coDisableCallCancellation(pReserved : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoDisableCallCancellation(pReserved), "ole32.dll"
    {% end %}
  end

  def stringFromCLSID(rclsid : LibC::GUID*, lplpsz : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.StringFromCLSID(rclsid, lplpsz), "ole32.dll"
    {% end %}
  end

  def cLSIDFromString(lpsz : Win32cr::Foundation::PWSTR, pclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLSIDFromString(lpsz, pclsid), "ole32.dll"
    {% end %}
  end

  def stringFromIID(rclsid : LibC::GUID*, lplpsz : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.StringFromIID(rclsid, lplpsz), "ole32.dll"
    {% end %}
  end

  def iIDFromString(lpsz : Win32cr::Foundation::PWSTR, lpiid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IIDFromString(lpsz, lpiid), "ole32.dll"
    {% end %}
  end

  def progIDFromCLSID(clsid : LibC::GUID*, lplpszProgID : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ProgIDFromCLSID(clsid, lplpszProgID), "ole32.dll"
    {% end %}
  end

  def cLSIDFromProgID(lpszProgID : Win32cr::Foundation::PWSTR, lpclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CLSIDFromProgID(lpszProgID, lpclsid), "ole32.dll"
    {% end %}
  end

  def stringFromGUID2(rguid : LibC::GUID*, lpsz : Win32cr::Foundation::PWSTR, cchMax : Int32) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.StringFromGUID2(rguid, lpsz, cchMax), "ole32.dll"
    {% end %}
  end

  def coCreateGuid(pguid : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoCreateGuid(pguid), "ole32.dll"
    {% end %}
  end

  def coWaitForMultipleHandles(dwFlags : UInt32, dwTimeout : UInt32, cHandles : UInt32, pHandles : Win32cr::Foundation::HANDLE*, lpdwindex : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoWaitForMultipleHandles(dwFlags, dwTimeout, cHandles, pHandles, lpdwindex), "ole32.dll"
    {% end %}
  end

  def coWaitForMultipleObjects(dwFlags : UInt32, dwTimeout : UInt32, cHandles : UInt32, pHandles : Win32cr::Foundation::HANDLE*, lpdwindex : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoWaitForMultipleObjects(dwFlags, dwTimeout, cHandles, pHandles, lpdwindex), "ole32.dll"
    {% end %}
  end

  def coGetTreatAsClass(clsidOld : LibC::GUID*, pClsidNew : LibC::GUID*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoGetTreatAsClass(clsidOld, pClsidNew), "ole32.dll"
    {% end %}
  end

  def coInvalidateRemoteMachineBindings(pszMachineName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoInvalidateRemoteMachineBindings(pszMachineName), "ole32.dll"
    {% end %}
  end

  def coTaskMemAlloc(cb : LibC::UIntPtrT) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoTaskMemAlloc(cb), "ole32.dll"
    {% end %}
  end

  def coTaskMemRealloc(pv : Void*, cb : LibC::UIntPtrT) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoTaskMemRealloc(pv, cb), "ole32.dll"
    {% end %}
  end

  # Forwards to `LibC.CoTaskMemFree`, which Crystal's standard library declares in `c/combaseapi`.
  def coTaskMemFree(pv : Void*) : Void
    {% if !flag?(:docs) %}
    ::LibC.CoTaskMemFree(Win32cr::LibCBridge.arg(pv, Pointer(Void)))
    {% end %}
  end

  # Loaded from `api-ms-win-core-com-l1-1-3.dll` at runtime: there is no import library for it.
  def coRegisterDeviceCatalog(deviceInstanceId : Win32cr::Foundation::PWSTR, cookie : Win32cr::System::Com::CO_DEVICE_CATALOG_COOKIE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRegisterDeviceCatalog(deviceInstanceId, cookie), "api-ms-win-core-com-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-com-l1-1-3.dll` at runtime: there is no import library for it.
  def coRevokeDeviceCatalog(cookie : Win32cr::System::Com::CO_DEVICE_CATALOG_COOKIE) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CoRevokeDeviceCatalog(cookie), "api-ms-win-core-com-l1-1-3.dll", link: false
    {% end %}
  end

  def createUri(pwzURI : Win32cr::Foundation::PWSTR, dwFlags : Win32cr::System::Com::URI_CREATE_FLAGS, dwReserved : LibC::UIntPtrT, ppURI : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateUri(pwzURI, dwFlags, dwReserved, ppURI), "urlmon.dll"
    {% end %}
  end

  def createUriWithFragment(pwzURI : Win32cr::Foundation::PWSTR, pwzFragment : Win32cr::Foundation::PWSTR, dwFlags : UInt32, dwReserved : LibC::UIntPtrT, ppURI : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateUriWithFragment(pwzURI, pwzFragment, dwFlags, dwReserved, ppURI), "urlmon.dll"
    {% end %}
  end

  def createUriFromMultiByteString(pszANSIInputUri : Win32cr::Foundation::PSTR, dwEncodingFlags : UInt32, dwCodePage : UInt32, dwCreateFlags : UInt32, dwReserved : LibC::UIntPtrT, ppUri : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateUriFromMultiByteString(pszANSIInputUri, dwEncodingFlags, dwCodePage, dwCreateFlags, dwReserved, ppUri), "urlmon.dll"
    {% end %}
  end

  def createIUriBuilder(pIUri : Void*, dwFlags : UInt32, dwReserved : LibC::UIntPtrT, ppIUriBuilder : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateIUriBuilder(pIUri, dwFlags, dwReserved, ppIUriBuilder), "urlmon.dll"
    {% end %}
  end

  def setErrorInfo(dwReserved : UInt32, perrinfo : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetErrorInfo(dwReserved, perrinfo), "oleaut32.dll"
    {% end %}
  end

  def getErrorInfo(dwReserved : UInt32, pperrinfo : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetErrorInfo(dwReserved, pperrinfo), "oleaut32.dll"
    {% end %}
  end

  @[Link("ole32")]
  @[Link("urlmon")]
  @[Link("oleaut32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun CoBuildVersion : UInt32

    # :nodoc:
    fun CoInitialize(pvReserved : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRegisterMallocSpy(pMallocSpy : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRevokeMallocSpy : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRegisterInitializeSpy(pSpy : Void*, puliCookie : UInt64*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRevokeInitializeSpy(uliCookie : UInt64) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetSystemSecurityPermissions(comSDType : Win32cr::System::Com::COMSD, ppSD : Win32cr::Security::PSECURITY_DESCRIPTOR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoLoadLibrary(lpszLibName : Win32cr::Foundation::PWSTR, bAutoFree : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HINSTANCE

    # :nodoc:
    fun CoFreeLibrary(hInst : Win32cr::Foundation::HINSTANCE) : Void

    # :nodoc:
    fun CoFreeAllLibraries : Void

    # :nodoc:
    fun CoAllowSetForegroundWindow(pUnk : Void*, lpvReserved : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DcomChannelSetHResult(pvReserved : Void*, pulReserved : UInt32*, appsHR : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoIsOle1Class(rclsid : LibC::GUID*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CLSIDFromProgIDEx(lpszProgID : Win32cr::Foundation::PWSTR, lpclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoFileTimeToDosDateTime(lpFileTime : Win32cr::Foundation::FILETIME*, lpDosDate : UInt16*, lpDosTime : UInt16*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CoDosDateTimeToFileTime(nDosDate : UInt16, nDosTime : UInt16, lpFileTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CoFileTimeNow(lpFileTime : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRegisterChannelHook(extension_uuid : LibC::GUID*, pChannelHook : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoTreatAsClass(clsidOld : LibC::GUID*, clsidNew : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateDataAdviseHolder(ppDAHolder : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateDataCache(pUnkOuter : Void*, rclsid : LibC::GUID*, iid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoInstall(pbc : Void*, dwFlags : UInt32, pClassSpec : Win32cr::System::Com::Uclsspec*, pQuery : Win32cr::System::Com::QUERYCONTEXT*, pszCodeBase : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun BindMoniker(pmk : Void*, grfOpt : UInt32, iidResult : LibC::GUID*, ppvResult : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetObject(pszName : Win32cr::Foundation::PWSTR, pBindOptions : Win32cr::System::Com::BIND_OPTS*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MkParseDisplayName(pbc : Void*, szUserName : Win32cr::Foundation::PWSTR, pchEaten : UInt32*, ppmk : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MonikerRelativePathTo(pmkSrc : Void*, pmkDest : Void*, ppmkRelPath : Void**, dwReserved : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MonikerCommonPrefixWith(pmkThis : Void*, pmkOther : Void*, ppmkCommon : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateBindCtx(reserved : UInt32, ppbc : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateGenericComposite(pmkFirst : Void*, pmkRest : Void*, ppmkComposite : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun GetClassFile(szFilename : Win32cr::Foundation::PWSTR, pclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateClassMoniker(rclsid : LibC::GUID*, ppmk : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateFileMoniker(lpszPathName : Win32cr::Foundation::PWSTR, ppmk : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateItemMoniker(lpszDelim : Win32cr::Foundation::PWSTR, lpszItem : Win32cr::Foundation::PWSTR, ppmk : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateAntiMoniker(ppmk : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreatePointerMoniker(punk : Void*, ppmk : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateObjrefMoniker(punk : Void*, ppmk : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun GetRunningObjectTable(reserved : UInt32, pprot : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateStdProgressIndicator(hwndParent : Win32cr::Foundation::HWND, pszTitle : Win32cr::Foundation::PWSTR, pIbscCaller : Void*, ppIbsc : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetMalloc(dwMemContext : UInt32, ppMalloc : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoUninitialize : Void

    # :nodoc:
    fun CoGetCurrentProcess : UInt32

    # :nodoc:
    fun CoInitializeEx(pvReserved : Void*, dwCoInit : Win32cr::System::Com::COINIT) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetCallerTID(lpdwTID : UInt32*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetCurrentLogicalThreadId(pguid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetContextToken(pToken : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetApartmentType(pAptType : Win32cr::System::Com::APTTYPE*, pAptQualifier : Win32cr::System::Com::APTTYPEQUALIFIER*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoIncrementMTAUsage(pCookie : Win32cr::System::Com::CO_MTA_USAGE_COOKIE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoDecrementMTAUsage(cookie : Win32cr::System::Com::CO_MTA_USAGE_COOKIE) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoAllowUnmarshalerCLSID(clsid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetObjectContext(riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetClassObject(rclsid : LibC::GUID*, dwClsContext : Win32cr::System::Com::CLSCTX, pvReserved : Void*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRegisterClassObject(rclsid : LibC::GUID*, pUnk : Void*, dwClsContext : Win32cr::System::Com::CLSCTX, flags : Win32cr::System::Com::REGCLS, lpdwRegister : UInt32*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRevokeClassObject(dwRegister : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoResumeClassObjects : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoSuspendClassObjects : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoAddRefServerProcess : UInt32

    # :nodoc:
    fun CoReleaseServerProcess : UInt32

    # :nodoc:
    fun CoGetPSClsid(riid : LibC::GUID*, pClsid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRegisterPSClsid(riid : LibC::GUID*, rclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRegisterSurrogate(pSurrogate : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoDisconnectObject(pUnk : Void*, dwReserved : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoLockObjectExternal(pUnk : Void*, fLock : Win32cr::Foundation::BOOL, fLastUnlockReleases : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoIsHandlerConnected(pUnk : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CoCreateFreeThreadedMarshaler(punkOuter : Void*, ppunkMarshal : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoFreeUnusedLibraries : Void

    # :nodoc:
    fun CoFreeUnusedLibrariesEx(dwUnloadDelay : UInt32, dwReserved : UInt32) : Void

    # :nodoc:
    fun CoDisconnectContext(dwTimeout : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoInitializeSecurity(pSecDesc : Win32cr::Security::PSECURITY_DESCRIPTOR, cAuthSvc : Int32, asAuthSvc : Win32cr::System::Com::SOLE_AUTHENTICATION_SERVICE*, pReserved1 : Void*, dwAuthnLevel : Win32cr::System::Com::RPC_C_AUTHN_LEVEL, dwImpLevel : Win32cr::System::Com::RPC_C_IMP_LEVEL, pAuthList : Void*, dwCapabilities : Win32cr::System::Com::EOLE_AUTHENTICATION_CAPABILITIES, pReserved3 : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetCallContext(riid : LibC::GUID*, ppInterface : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoQueryProxyBlanket(pProxy : Void*, pwAuthnSvc : UInt32*, pAuthzSvc : UInt32*, pServerPrincName : Win32cr::Foundation::PWSTR*, pAuthnLevel : UInt32*, pImpLevel : UInt32*, pAuthInfo : Void**, pCapabilites : UInt32*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoSetProxyBlanket(pProxy : Void*, dwAuthnSvc : UInt32, dwAuthzSvc : UInt32, pServerPrincName : Win32cr::Foundation::PWSTR, dwAuthnLevel : Win32cr::System::Com::RPC_C_AUTHN_LEVEL, dwImpLevel : Win32cr::System::Com::RPC_C_IMP_LEVEL, pAuthInfo : Void*, dwCapabilities : Win32cr::System::Com::EOLE_AUTHENTICATION_CAPABILITIES) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoCopyProxy(pProxy : Void*, ppCopy : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoQueryClientBlanket(pAuthnSvc : UInt32*, pAuthzSvc : UInt32*, pServerPrincName : Win32cr::Foundation::PWSTR*, pAuthnLevel : UInt32*, pImpLevel : UInt32*, pPrivs : Void**, pCapabilities : UInt32*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoImpersonateClient : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRevertToSelf : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoQueryAuthenticationServices(pcAuthSvc : UInt32*, asAuthSvc : Win32cr::System::Com::SOLE_AUTHENTICATION_SERVICE**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoSwitchCallContext(pNewObject : Void*, ppOldObject : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoCreateInstance(rclsid : LibC::GUID*, pUnkOuter : Void*, dwClsContext : Win32cr::System::Com::CLSCTX, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoCreateInstanceEx(clsid : LibC::GUID*, punkOuter : Void*, dwClsCtx : Win32cr::System::Com::CLSCTX, pServerInfo : Win32cr::System::Com::COSERVERINFO*, dwCount : UInt32, pResults : Win32cr::System::Com::MULTI_QI*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoCreateInstanceFromApp(clsid : LibC::GUID*, punkOuter : Void*, dwClsCtx : Win32cr::System::Com::CLSCTX, reserved : Void*, dwCount : UInt32, pResults : Win32cr::System::Com::MULTI_QI*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoRegisterActivationFilter(pActivationFilter : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetCancelObject(dwThreadId : UInt32, iid : LibC::GUID*, ppUnk : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoSetCancelObject(pUnk : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoCancelCall(dwThreadId : UInt32, ulTimeout : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoTestCancel : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoEnableCallCancellation(pReserved : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoDisableCallCancellation(pReserved : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun StringFromCLSID(rclsid : LibC::GUID*, lplpsz : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CLSIDFromString(lpsz : Win32cr::Foundation::PWSTR, pclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun StringFromIID(rclsid : LibC::GUID*, lplpsz : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun IIDFromString(lpsz : Win32cr::Foundation::PWSTR, lpiid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun ProgIDFromCLSID(clsid : LibC::GUID*, lplpszProgID : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CLSIDFromProgID(lpszProgID : Win32cr::Foundation::PWSTR, lpclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun StringFromGUID2(rguid : LibC::GUID*, lpsz : Win32cr::Foundation::PWSTR, cchMax : Int32) : Int32

    # :nodoc:
    fun CoCreateGuid(pguid : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoWaitForMultipleHandles(dwFlags : UInt32, dwTimeout : UInt32, cHandles : UInt32, pHandles : Win32cr::Foundation::HANDLE*, lpdwindex : UInt32*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoWaitForMultipleObjects(dwFlags : UInt32, dwTimeout : UInt32, cHandles : UInt32, pHandles : Win32cr::Foundation::HANDLE*, lpdwindex : UInt32*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoGetTreatAsClass(clsidOld : LibC::GUID*, pClsidNew : LibC::GUID*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoInvalidateRemoteMachineBindings(pszMachineName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CoTaskMemAlloc(cb : LibC::UIntPtrT) : Void*

    # :nodoc:
    fun CoTaskMemRealloc(pv : Void*, cb : LibC::UIntPtrT) : Void*

    # Commented out due to being part of LibC (declared in c/combaseapi)
    # :nodoc:
    #fun CoTaskMemFree(pv : Void*) : Void

    # CoRegisterDeviceCatalog is loaded from api-ms-win-core-com-l1-1-3.dll at runtime; there is no import library for it.

    # CoRevokeDeviceCatalog is loaded from api-ms-win-core-com-l1-1-3.dll at runtime; there is no import library for it.

    # :nodoc:
    fun CreateUri(pwzURI : Win32cr::Foundation::PWSTR, dwFlags : Win32cr::System::Com::URI_CREATE_FLAGS, dwReserved : LibC::UIntPtrT, ppURI : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateUriWithFragment(pwzURI : Win32cr::Foundation::PWSTR, pwzFragment : Win32cr::Foundation::PWSTR, dwFlags : UInt32, dwReserved : LibC::UIntPtrT, ppURI : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateUriFromMultiByteString(pszANSIInputUri : Win32cr::Foundation::PSTR, dwEncodingFlags : UInt32, dwCodePage : UInt32, dwCreateFlags : UInt32, dwReserved : LibC::UIntPtrT, ppUri : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun CreateIUriBuilder(pIUri : Void*, dwFlags : UInt32, dwReserved : LibC::UIntPtrT, ppIUriBuilder : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun SetErrorInfo(dwReserved : UInt32, perrinfo : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun GetErrorInfo(dwReserved : UInt32, pperrinfo : Void**) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end