require "./../foundation.cr"
require "./com.cr"
require "./com/structured_storage.cr"
require "./../libc_bridge.cr"

module Win32cr::System::AddressBook
  extend self
  alias LPWABACTIONITEM = LibC::IntPtrT
  alias LPALLOCATEBUFFER = Proc(UInt32, Void**, Int32)

  alias LPALLOCATEMORE = Proc(UInt32, Void*, Void**, Int32)

  alias LPFREEBUFFER = Proc(Void*, UInt32)

  alias LPNOTIFCALLBACK = Proc(Void*, UInt32, Win32cr::System::AddressBook::NOTIFICATION*, Int32)

  alias LPFNABSDI = Proc(LibC::UIntPtrT, Void*, Win32cr::Foundation::BOOL)

  alias LPFNDISMISS = Proc(LibC::UIntPtrT, Void*, Nil)

  alias LPFNBUTTON = Proc(LibC::UIntPtrT, Void*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Int32)

  alias CALLERRELEASE = Proc(UInt32, Void*, Void*, Nil)

  alias PFNIDLE = Proc(Void*, Win32cr::Foundation::BOOL)

  # Parameter 1 is a `Win32cr::System::AddressBook::LPALLOCATEBUFFER`, passed as its `pointer`.
  # Parameter 2 is a `Win32cr::System::AddressBook::LPFREEBUFFER`, passed as its `pointer`.
  alias LPOPENSTREAMONFILE = Proc(Void*, Void*, UInt32, Int8*, Int8*, Void**, Win32cr::Foundation::HRESULT)

  alias LPDISPATCHNOTIFICATIONS = Proc(UInt32, Win32cr::Foundation::HRESULT)

  alias LPCREATECONVERSATIONINDEX = Proc(UInt32, UInt8*, UInt32*, UInt8**, Int32)

  alias LPWABOPEN = Proc(Void**, Void**, Win32cr::System::AddressBook::WAB_PARAM*, UInt32, Win32cr::Foundation::HRESULT)

  # Parameter 5 is a `Win32cr::System::AddressBook::LPALLOCATEBUFFER`, passed as its `pointer`.
  # Parameter 6 is a `Win32cr::System::AddressBook::LPALLOCATEMORE`, passed as its `pointer`.
  # Parameter 7 is a `Win32cr::System::AddressBook::LPFREEBUFFER`, passed as its `pointer`.
  alias LPWABOPENEX = Proc(Void**, Void**, Win32cr::System::AddressBook::WAB_PARAM*, UInt32, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)

  alias LPWABALLOCATEBUFFER = Proc(Void*, UInt32, Void**, Int32)

  alias LPWABALLOCATEMORE = Proc(Void*, UInt32, Void*, Void**, Int32)

  alias LPWABFREEBUFFER = Proc(Void*, Void*, UInt32)

  PROP_ID_SECURE_MIN = 26608_u32
  PROP_ID_SECURE_MAX = 26623_u32
  MAPI_DIM = 1_u32
  Fmapiunicode = 0_u32
  Hrsuccess = 0_u32
  MAPI_P1 = 268435456_u32
  MAPI_SUBMITTED = 2147483648_u32
  MAPI_SHORTTERM = 128_u32
  MAPI_NOTRECIP = 64_u32
  MAPI_THISSESSION = 32_u32
  MAPI_NOW = 16_u32
  MAPI_NOTRESERVED = 8_u32
  MAPI_COMPOUND = 128_u32
  Cchprofilenamemax = 64_u32
  Cchprofilepassmax = 64_u32
  MV_FLAG = 4096_u32
  PROP_ID_NULL = 0_u32
  PROP_ID_INVALID = 65535_u32
  MV_INSTANCE = 8192_u32
  TABLE_CHANGED = 1_u32
  TABLE_ERROR = 2_u32
  TABLE_ROW_ADDED = 3_u32
  TABLE_ROW_DELETED = 4_u32
  TABLE_ROW_MODIFIED = 5_u32
  TABLE_SORT_DONE = 6_u32
  TABLE_RESTRICT_DONE = 7_u32
  TABLE_SETCOL_DONE = 8_u32
  TABLE_RELOAD = 9_u32
  Szmapinotificationmsg = "MAPI Notify window message"
  MAPI_ERROR_VERSION = 0_i32
  MAPI_USE_DEFAULT = 64_u32
  MNID_ID = 0_u32
  MNID_STRING = 1_u32
  WAB_LOCAL_CONTAINERS = 1048576_u32
  WAB_PROFILE_CONTENTS = 2097152_u32
  WAB_IGNORE_PROFILES = 8388608_u32
  MAPI_ONE_OFF_NO_RICH_INFO = 1_u32
  UI_SERVICE = 2_u32
  SERVICE_UI_ALWAYS = 2_u32
  SERVICE_UI_ALLOWED = 16_u32
  UI_CURRENT_PROVIDER_FIRST = 4_u32
  WABOBJECT_LDAPURL_RETURN_MAILUSER = 1_u32
  WABOBJECT_ME_NEW = 1_u32
  WABOBJECT_ME_NOCREATE = 2_u32
  WAB_VCARD_FILE = 0_u32
  WAB_VCARD_STREAM = 1_u32
  WAB_USE_OE_SENDMAIL = 1_u32
  WAB_ENABLE_PROFILES = 4194304_u32
  WAB_DISPLAY_LDAPURL = 1_u32
  WAB_CONTEXT_ADRLIST = 2_u32
  WAB_DISPLAY_ISNTDS = 4_u32
  WAB_DLL_NAME = "WAB32.DLL"
  WAB_DLL_PATH_KEY = "Software\\Microsoft\\WAB\\DLLPath"
  E_IMAPI_REQUEST_CANCELLED = -1062600702_i32
  E_IMAPI_RECORDER_REQUIRED = -1062600701_i32
  S_IMAPI_SPEEDADJUSTED = 11141124_i32
  S_IMAPI_ROTATIONADJUSTED = 11141125_i32
  S_IMAPI_BOTHADJUSTED = 11141126_i32
  E_IMAPI_BURN_VERIFICATION_FAILED = -1062600697_i32
  S_IMAPI_COMMAND_HAS_SENSE_DATA = 11141632_i32
  E_IMAPI_RECORDER_NO_SUCH_MODE_PAGE = -1062600191_i32
  E_IMAPI_RECORDER_MEDIA_NO_MEDIA = -1062600190_i32
  E_IMAPI_RECORDER_MEDIA_INCOMPATIBLE = -1062600189_i32
  E_IMAPI_RECORDER_MEDIA_UPSIDE_DOWN = -1062600188_i32
  E_IMAPI_RECORDER_MEDIA_BECOMING_READY = -1062600187_i32
  E_IMAPI_RECORDER_MEDIA_FORMAT_IN_PROGRESS = -1062600186_i32
  E_IMAPI_RECORDER_MEDIA_BUSY = -1062600185_i32
  E_IMAPI_RECORDER_INVALID_MODE_PARAMETERS = -1062600184_i32
  E_IMAPI_RECORDER_MEDIA_WRITE_PROTECTED = -1062600183_i32
  E_IMAPI_RECORDER_NO_SUCH_FEATURE = -1062600182_i32
  E_IMAPI_RECORDER_FEATURE_IS_NOT_CURRENT = -1062600181_i32
  E_IMAPI_RECORDER_GET_CONFIGURATION_NOT_SUPPORTED = -1062600180_i32
  E_IMAPI_RECORDER_COMMAND_TIMEOUT = -1062600179_i32
  E_IMAPI_RECORDER_DVD_STRUCTURE_NOT_PRESENT = -1062600178_i32
  E_IMAPI_RECORDER_MEDIA_SPEED_MISMATCH = -1062600177_i32
  E_IMAPI_RECORDER_LOCKED = -1062600176_i32
  E_IMAPI_RECORDER_CLIENT_NAME_IS_NOT_VALID = -1062600175_i32
  E_IMAPI_RECORDER_MEDIA_NOT_FORMATTED = -1062600174_i32
  E_IMAPI_RECORDER_INVALID_RESPONSE_FROM_DEVICE = -1062599937_i32
  E_IMAPI_LOSS_OF_STREAMING = -1062599936_i32
  E_IMAPI_UNEXPECTED_RESPONSE_FROM_DEVICE = -1062599935_i32
  S_IMAPI_WRITE_NOT_IN_PROGRESS = 11141890_i32
  E_IMAPI_DF2DATA_WRITE_IN_PROGRESS = -1062599680_i32
  E_IMAPI_DF2DATA_WRITE_NOT_IN_PROGRESS = -1062599679_i32
  E_IMAPI_DF2DATA_INVALID_MEDIA_STATE = -1062599678_i32
  E_IMAPI_DF2DATA_STREAM_NOT_SUPPORTED = -1062599677_i32
  E_IMAPI_DF2DATA_STREAM_TOO_LARGE_FOR_CURRENT_MEDIA = -1062599676_i32
  E_IMAPI_DF2DATA_MEDIA_NOT_BLANK = -1062599675_i32
  E_IMAPI_DF2DATA_MEDIA_IS_NOT_SUPPORTED = -1062599674_i32
  E_IMAPI_DF2DATA_RECORDER_NOT_SUPPORTED = -1062599673_i32
  E_IMAPI_DF2DATA_CLIENT_NAME_IS_NOT_VALID = -1062599672_i32
  E_IMAPI_DF2TAO_WRITE_IN_PROGRESS = -1062599424_i32
  E_IMAPI_DF2TAO_WRITE_NOT_IN_PROGRESS = -1062599423_i32
  E_IMAPI_DF2TAO_MEDIA_IS_NOT_PREPARED = -1062599422_i32
  E_IMAPI_DF2TAO_MEDIA_IS_PREPARED = -1062599421_i32
  E_IMAPI_DF2TAO_PROPERTY_FOR_BLANK_MEDIA_ONLY = -1062599420_i32
  E_IMAPI_DF2TAO_TABLE_OF_CONTENTS_EMPTY_DISC = -1062599419_i32
  E_IMAPI_DF2TAO_MEDIA_IS_NOT_BLANK = -1062599418_i32
  E_IMAPI_DF2TAO_MEDIA_IS_NOT_SUPPORTED = -1062599417_i32
  E_IMAPI_DF2TAO_TRACK_LIMIT_REACHED = -1062599416_i32
  E_IMAPI_DF2TAO_NOT_ENOUGH_SPACE = -1062599415_i32
  E_IMAPI_DF2TAO_NO_RECORDER_SPECIFIED = -1062599414_i32
  E_IMAPI_DF2TAO_INVALID_ISRC = -1062599413_i32
  E_IMAPI_DF2TAO_INVALID_MCN = -1062599412_i32
  E_IMAPI_DF2TAO_STREAM_NOT_SUPPORTED = -1062599411_i32
  E_IMAPI_DF2TAO_RECORDER_NOT_SUPPORTED = -1062599410_i32
  E_IMAPI_DF2TAO_CLIENT_NAME_IS_NOT_VALID = -1062599409_i32
  E_IMAPI_DF2RAW_WRITE_IN_PROGRESS = -1062599168_i32
  E_IMAPI_DF2RAW_WRITE_NOT_IN_PROGRESS = -1062599167_i32
  E_IMAPI_DF2RAW_MEDIA_IS_NOT_PREPARED = -1062599166_i32
  E_IMAPI_DF2RAW_MEDIA_IS_PREPARED = -1062599165_i32
  E_IMAPI_DF2RAW_CLIENT_NAME_IS_NOT_VALID = -1062599164_i32
  E_IMAPI_DF2RAW_MEDIA_IS_NOT_BLANK = -1062599162_i32
  E_IMAPI_DF2RAW_MEDIA_IS_NOT_SUPPORTED = -1062599161_i32
  E_IMAPI_DF2RAW_NOT_ENOUGH_SPACE = -1062599159_i32
  E_IMAPI_DF2RAW_NO_RECORDER_SPECIFIED = -1062599158_i32
  E_IMAPI_DF2RAW_STREAM_NOT_SUPPORTED = -1062599155_i32
  E_IMAPI_DF2RAW_DATA_BLOCK_TYPE_NOT_SUPPORTED = -1062599154_i32
  E_IMAPI_DF2RAW_STREAM_LEADIN_TOO_SHORT = -1062599153_i32
  E_IMAPI_DF2RAW_RECORDER_NOT_SUPPORTED = -1062599152_i32
  E_IMAPI_ERASE_RECORDER_IN_USE = -2136340224_i32
  E_IMAPI_ERASE_ONLY_ONE_RECORDER_SUPPORTED = -2136340223_i32
  E_IMAPI_ERASE_DISC_INFORMATION_TOO_SMALL = -2136340222_i32
  E_IMAPI_ERASE_MODE_PAGE_2A_TOO_SMALL = -2136340221_i32
  E_IMAPI_ERASE_MEDIA_IS_NOT_ERASABLE = -2136340220_i32
  E_IMAPI_ERASE_DRIVE_FAILED_ERASE_COMMAND = -2136340219_i32
  E_IMAPI_ERASE_TOOK_LONGER_THAN_ONE_HOUR = -2136340218_i32
  E_IMAPI_ERASE_UNEXPECTED_DRIVE_RESPONSE_DURING_ERASE = -2136340217_i32
  E_IMAPI_ERASE_DRIVE_FAILED_SPINUP_COMMAND = -2136340216_i32
  E_IMAPI_ERASE_MEDIA_IS_NOT_SUPPORTED = -1062598391_i32
  E_IMAPI_ERASE_RECORDER_NOT_SUPPORTED = -1062598390_i32
  E_IMAPI_ERASE_CLIENT_NAME_IS_NOT_VALID = -1062598389_i32
  E_IMAPI_RAW_IMAGE_IS_READ_ONLY = -2136339968_i32
  E_IMAPI_RAW_IMAGE_TOO_MANY_TRACKS = -2136339967_i32
  E_IMAPI_RAW_IMAGE_SECTOR_TYPE_NOT_SUPPORTED = -2136339966_i32
  E_IMAPI_RAW_IMAGE_NO_TRACKS = -2136339965_i32
  E_IMAPI_RAW_IMAGE_TRACKS_ALREADY_ADDED = -2136339964_i32
  E_IMAPI_RAW_IMAGE_INSUFFICIENT_SPACE = -2136339963_i32
  E_IMAPI_RAW_IMAGE_TOO_MANY_TRACK_INDEXES = -2136339962_i32
  E_IMAPI_RAW_IMAGE_TRACK_INDEX_NOT_FOUND = -2136339961_i32
  S_IMAPI_RAW_IMAGE_TRACK_INDEX_ALREADY_EXISTS = 11143688_i32
  E_IMAPI_RAW_IMAGE_TRACK_INDEX_OFFSET_ZERO_CANNOT_BE_CLEARED = -2136339959_i32
  E_IMAPI_RAW_IMAGE_TRACK_INDEX_TOO_CLOSE_TO_OTHER_INDEX = -2136339958_i32
  FACILITY_IMAPI2 = 170_u32
  IMAPI_E_FSI_INTERNAL_ERROR = -1062555392_i32
  IMAPI_E_INVALID_PARAM = -1062555391_i32
  IMAPI_E_READONLY = -1062555390_i32
  IMAPI_E_NO_OUTPUT = -1062555389_i32
  IMAPI_E_INVALID_VOLUME_NAME = -1062555388_i32
  IMAPI_E_INVALID_DATE = -1062555387_i32
  IMAPI_E_FILE_SYSTEM_NOT_EMPTY = -1062555386_i32
  IMAPI_E_NOT_FILE = -1062555384_i32
  IMAPI_E_NOT_DIR = -1062555383_i32
  IMAPI_E_DIR_NOT_EMPTY = -1062555382_i32
  IMAPI_E_NOT_IN_FILE_SYSTEM = -1062555381_i32
  IMAPI_E_INVALID_PATH = -1062555376_i32
  IMAPI_E_RESTRICTED_NAME_VIOLATION = -1062555375_i32
  IMAPI_E_DUP_NAME = -1062555374_i32
  IMAPI_E_NO_UNIQUE_NAME = -1062555373_i32
  IMAPI_E_ITEM_NOT_FOUND = -1062555368_i32
  IMAPI_E_FILE_NOT_FOUND = -1062555367_i32
  IMAPI_E_DIR_NOT_FOUND = -1062555366_i32
  IMAPI_E_IMAGE_SIZE_LIMIT = -1062555360_i32
  IMAPI_E_IMAGE_TOO_BIG = -1062555359_i32
  IMAPI_E_DATA_STREAM_INCONSISTENCY = -1062555352_i32
  IMAPI_E_DATA_STREAM_READ_FAILURE = -1062555351_i32
  IMAPI_E_DATA_STREAM_CREATE_FAILURE = -1062555350_i32
  IMAPI_E_DIRECTORY_READ_FAILURE = -1062555349_i32
  IMAPI_E_TOO_MANY_DIRS = -1062555344_i32
  IMAPI_E_ISO9660_LEVELS = -1062555343_i32
  IMAPI_E_DATA_TOO_BIG = -1062555342_i32
  IMAPI_E_INCOMPATIBLE_PREVIOUS_SESSION = -1062555341_i32
  IMAPI_E_STASHFILE_OPEN_FAILURE = -1062555336_i32
  IMAPI_E_STASHFILE_SEEK_FAILURE = -1062555335_i32
  IMAPI_E_STASHFILE_WRITE_FAILURE = -1062555334_i32
  IMAPI_E_STASHFILE_READ_FAILURE = -1062555333_i32
  IMAPI_E_INVALID_WORKING_DIRECTORY = -1062555328_i32
  IMAPI_E_WORKING_DIRECTORY_SPACE = -1062555327_i32
  IMAPI_E_STASHFILE_MOVE = -1062555326_i32
  IMAPI_E_BOOT_IMAGE_DATA = -1062555320_i32
  IMAPI_E_BOOT_OBJECT_CONFLICT = -1062555319_i32
  IMAPI_E_BOOT_EMULATION_IMAGE_SIZE_MISMATCH = -1062555318_i32
  IMAPI_E_EMPTY_DISC = -1062555312_i32
  IMAPI_E_NO_SUPPORTED_FILE_SYSTEM = -1062555311_i32
  IMAPI_E_FILE_SYSTEM_NOT_FOUND = -1062555310_i32
  IMAPI_E_FILE_SYSTEM_READ_CONSISTENCY_ERROR = -1062555309_i32
  IMAPI_E_FILE_SYSTEM_FEATURE_NOT_SUPPORTED = -1062555308_i32
  IMAPI_E_IMPORT_TYPE_COLLISION_FILE_EXISTS_AS_DIRECTORY = -1062555307_i32
  IMAPI_E_IMPORT_SEEK_FAILURE = -1062555306_i32
  IMAPI_E_IMPORT_READ_FAILURE = -1062555305_i32
  IMAPI_E_DISC_MISMATCH = -1062555304_i32
  IMAPI_E_IMPORT_MEDIA_NOT_ALLOWED = -1062555303_i32
  IMAPI_E_UDF_NOT_WRITE_COMPATIBLE = -1062555302_i32
  IMAPI_E_INCOMPATIBLE_MULTISESSION_TYPE = -1062555301_i32
  IMAPI_E_NO_COMPATIBLE_MULTISESSION_TYPE = -1062555300_i32
  IMAPI_E_MULTISESSION_NOT_SET = -1062555299_i32
  IMAPI_E_IMPORT_TYPE_COLLISION_DIRECTORY_EXISTS_AS_FILE = -1062555298_i32
  IMAPI_S_IMAGE_FEATURE_NOT_SUPPORTED = 11186527_i32
  IMAPI_E_PROPERTY_NOT_ACCESSIBLE = -1062555296_i32
  IMAPI_E_UDF_REVISION_CHANGE_NOT_ALLOWED = -1062555295_i32
  IMAPI_E_BAD_MULTISESSION_PARAMETER = -1062555294_i32
  IMAPI_E_FILE_SYSTEM_CHANGE_NOT_ALLOWED = -1062555293_i32
  IMAPI_E_IMAGEMANAGER_IMAGE_NOT_ALIGNED = -1062555136_i32
  IMAPI_E_IMAGEMANAGER_NO_VALID_VD_FOUND = -1062555135_i32
  IMAPI_E_IMAGEMANAGER_NO_IMAGE = -1062555134_i32
  IMAPI_E_IMAGEMANAGER_IMAGE_TOO_BIG = -1062555133_i32
  MAPI_E_CALL_FAILED = -2147467259_i32
  MAPI_E_NOT_ENOUGH_MEMORY = -2147024882_i32
  MAPI_E_INVALID_PARAMETER = -2147024809_i32
  MAPI_E_INTERFACE_NOT_SUPPORTED = -2147467262_i32
  MAPI_E_NO_ACCESS = -2147024891_i32
  TAD_ALL_ROWS = 1_u32
  PRILOWEST = -32768_i32
  PRIHIGHEST = 32767_u32
  PRIUSER = 0_u32
  OPENSTREAMONFILE = "OpenStreamOnFile"
  Szhrdispatchnotifications = "HrDispatchNotifications"
  Szsccreateconversationindex = "ScCreateConversationIndex"

  enum Gender
    Genderunspecified = 0_i32
    Genderfemale = 1_i32
    Gendermale = 2_i32
  end

  @[Extern]
  struct ENTRYID
    property abFlags : UInt8[4]
    property ab : UInt8[1]
    def initialize(@abFlags : UInt8[4], @ab : UInt8[1])
    end
  end

  @[Extern]
  struct MAPIUID
    property ab : UInt8[16]
    def initialize(@ab : UInt8[16])
    end
  end

  @[Extern]
  struct SPropTagArray
    property cValues : UInt32
    property aulPropTag : UInt32[1]
    def initialize(@cValues : UInt32, @aulPropTag : UInt32[1])
    end
  end

  @[Extern]
  struct SBinary
    property cb : UInt32
    property lpb : UInt8*
    def initialize(@cb : UInt32, @lpb : UInt8*)
    end
  end

  @[Extern]
  struct SShortArray
    property cValues : UInt32
    property lpi : Int16*
    def initialize(@cValues : UInt32, @lpi : Int16*)
    end
  end

  @[Extern]
  struct SGuidArray
    property cValues : UInt32
    property lpguid : LibC::GUID*
    def initialize(@cValues : UInt32, @lpguid : LibC::GUID*)
    end
  end

  @[Extern]
  struct SRealArray
    property cValues : UInt32
    property lpflt : Float32*
    def initialize(@cValues : UInt32, @lpflt : Float32*)
    end
  end

  @[Extern]
  struct SLongArray
    property cValues : UInt32
    property lpl : Int32*
    def initialize(@cValues : UInt32, @lpl : Int32*)
    end
  end

  @[Extern]
  struct SLargeIntegerArray
    property cValues : UInt32
    property lpli : Int64*
    def initialize(@cValues : UInt32, @lpli : Int64*)
    end
  end

  @[Extern]
  struct SDateTimeArray
    property cValues : UInt32
    property lpft : Win32cr::Foundation::FILETIME*
    def initialize(@cValues : UInt32, @lpft : Win32cr::Foundation::FILETIME*)
    end
  end

  @[Extern]
  struct SAppTimeArray
    property cValues : UInt32
    property lpat : Float64*
    def initialize(@cValues : UInt32, @lpat : Float64*)
    end
  end

  @[Extern]
  struct SCurrencyArray
    property cValues : UInt32
    property lpcur : Win32cr::System::Com::CY*
    def initialize(@cValues : UInt32, @lpcur : Win32cr::System::Com::CY*)
    end
  end

  @[Extern]
  struct SBinaryArray
    property cValues : UInt32
    property lpbin : Win32cr::System::AddressBook::SBinary*
    def initialize(@cValues : UInt32, @lpbin : Win32cr::System::AddressBook::SBinary*)
    end
  end

  @[Extern]
  struct SDoubleArray
    property cValues : UInt32
    property lpdbl : Float64*
    def initialize(@cValues : UInt32, @lpdbl : Float64*)
    end
  end

  @[Extern]
  struct SWStringArray
    property cValues : UInt32
    property lppszW : Win32cr::Foundation::PWSTR*
    def initialize(@cValues : UInt32, @lppszW : Win32cr::Foundation::PWSTR*)
    end
  end

  @[Extern]
  struct SLPSTRArray
    property cValues : UInt32
    property lppszA : Win32cr::Foundation::PSTR*
    def initialize(@cValues : UInt32, @lppszA : Win32cr::Foundation::PSTR*)
    end
  end

  @[Extern(union: true)]
  struct UPV__
    property i : Int16
    property l : Int32
    property ul : UInt32
    property flt : Float32
    property dbl : Float64
    property b : UInt16
    property cur : Win32cr::System::Com::CY
    property at : Float64
    property ft : Win32cr::Foundation::FILETIME
    property lpszA : Win32cr::Foundation::PSTR
    property bin : Win32cr::System::AddressBook::SBinary
    property lpszW : Win32cr::Foundation::PWSTR
    property lpguid : LibC::GUID*
    property li : Int64
    property m_vi : Win32cr::System::AddressBook::SShortArray
    property m_vl : Win32cr::System::AddressBook::SLongArray
    property m_vflt : Win32cr::System::AddressBook::SRealArray
    property m_vdbl : Win32cr::System::AddressBook::SDoubleArray
    property m_vcur : Win32cr::System::AddressBook::SCurrencyArray
    property m_vat : Win32cr::System::AddressBook::SAppTimeArray
    property m_vft : Win32cr::System::AddressBook::SDateTimeArray
    property m_vbin : Win32cr::System::AddressBook::SBinaryArray
    property m_vsz_a : Win32cr::System::AddressBook::SLPSTRArray
    property m_vsz_w : Win32cr::System::AddressBook::SWStringArray
    property m_vguid : Win32cr::System::AddressBook::SGuidArray
    property m_vli : Win32cr::System::AddressBook::SLargeIntegerArray
    property err : Int32
    property x : Int32
    def initialize(@i : Int16, @l : Int32, @ul : UInt32, @flt : Float32, @dbl : Float64, @b : UInt16, @cur : Win32cr::System::Com::CY, @at : Float64, @ft : Win32cr::Foundation::FILETIME, @lpszA : Win32cr::Foundation::PSTR, @bin : Win32cr::System::AddressBook::SBinary, @lpszW : Win32cr::Foundation::PWSTR, @lpguid : LibC::GUID*, @li : Int64, @m_vi : Win32cr::System::AddressBook::SShortArray, @m_vl : Win32cr::System::AddressBook::SLongArray, @m_vflt : Win32cr::System::AddressBook::SRealArray, @m_vdbl : Win32cr::System::AddressBook::SDoubleArray, @m_vcur : Win32cr::System::AddressBook::SCurrencyArray, @m_vat : Win32cr::System::AddressBook::SAppTimeArray, @m_vft : Win32cr::System::AddressBook::SDateTimeArray, @m_vbin : Win32cr::System::AddressBook::SBinaryArray, @m_vsz_a : Win32cr::System::AddressBook::SLPSTRArray, @m_vsz_w : Win32cr::System::AddressBook::SWStringArray, @m_vguid : Win32cr::System::AddressBook::SGuidArray, @m_vli : Win32cr::System::AddressBook::SLargeIntegerArray, @err : Int32, @x : Int32)
    end
  end

  @[Extern]
  struct SPropValue
    property ulPropTag : UInt32
    property dwAlignPad : UInt32
    property value : Win32cr::System::AddressBook::UPV__
    def initialize(@ulPropTag : UInt32, @dwAlignPad : UInt32, @value : Win32cr::System::AddressBook::UPV__)
    end
  end

  @[Extern]
  struct SPropProblem
    property ulIndex : UInt32
    property ulPropTag : UInt32
    property scode : Int32
    def initialize(@ulIndex : UInt32, @ulPropTag : UInt32, @scode : Int32)
    end
  end

  @[Extern]
  struct SPropProblemArray
    property cProblem : UInt32
    property aProblem : Win32cr::System::AddressBook::SPropProblem[1]
    def initialize(@cProblem : UInt32, @aProblem : Win32cr::System::AddressBook::SPropProblem[1])
    end
  end

  @[Extern]
  struct FLATENTRY
    property cb : UInt32
    property abEntry : UInt8[1]
    def initialize(@cb : UInt32, @abEntry : UInt8[1])
    end
  end

  @[Extern]
  struct FLATENTRYLIST
    property cEntries : UInt32
    property cbEntries : UInt32
    property abEntries : UInt8[1]
    def initialize(@cEntries : UInt32, @cbEntries : UInt32, @abEntries : UInt8[1])
    end
  end

  @[Extern]
  struct MTSID
    property cb : UInt32
    property ab : UInt8[1]
    def initialize(@cb : UInt32, @ab : UInt8[1])
    end
  end

  @[Extern]
  struct FLATMTSIDLIST
    property cMTSIDs : UInt32
    property cbMTSIDs : UInt32
    property abMTSIDs : UInt8[1]
    def initialize(@cMTSIDs : UInt32, @cbMTSIDs : UInt32, @abMTSIDs : UInt8[1])
    end
  end

  @[Extern]
  struct ADRENTRY
    property ulReserved1 : UInt32
    property cValues : UInt32
    property rgPropVals : Win32cr::System::AddressBook::SPropValue*
    def initialize(@ulReserved1 : UInt32, @cValues : UInt32, @rgPropVals : Win32cr::System::AddressBook::SPropValue*)
    end
  end

  @[Extern]
  struct ADRLIST
    property cEntries : UInt32
    property aEntries : Win32cr::System::AddressBook::ADRENTRY[1]
    def initialize(@cEntries : UInt32, @aEntries : Win32cr::System::AddressBook::ADRENTRY[1])
    end
  end

  @[Extern]
  struct SRow
    property ulAdrEntryPad : UInt32
    property cValues : UInt32
    property lpProps : Win32cr::System::AddressBook::SPropValue*
    def initialize(@ulAdrEntryPad : UInt32, @cValues : UInt32, @lpProps : Win32cr::System::AddressBook::SPropValue*)
    end
  end

  @[Extern]
  struct SRowSet
    property cRows : UInt32
    property aRow : Win32cr::System::AddressBook::SRow[1]
    def initialize(@cRows : UInt32, @aRow : Win32cr::System::AddressBook::SRow[1])
    end
  end

  @[Extern]
  struct MAPIERROR
    property ulVersion : UInt32
    property lpszError : Int8*
    property lpszComponent : Int8*
    property ulLowLevelError : UInt32
    property ulContext : UInt32
    def initialize(@ulVersion : UInt32, @lpszError : Int8*, @lpszComponent : Int8*, @ulLowLevelError : UInt32, @ulContext : UInt32)
    end
  end

  @[Extern]
  struct ERROR_NOTIFICATION
    property cbEntryID : UInt32
    property lpEntryID : Win32cr::System::AddressBook::ENTRYID*
    property scode : Int32
    property ulFlags : UInt32
    property lpMAPIError : Win32cr::System::AddressBook::MAPIERROR*
    def initialize(@cbEntryID : UInt32, @lpEntryID : Win32cr::System::AddressBook::ENTRYID*, @scode : Int32, @ulFlags : UInt32, @lpMAPIError : Win32cr::System::AddressBook::MAPIERROR*)
    end
  end

  @[Extern]
  struct NEWMAIL_NOTIFICATION
    property cbEntryID : UInt32
    property lpEntryID : Win32cr::System::AddressBook::ENTRYID*
    property cbParentID : UInt32
    property lpParentID : Win32cr::System::AddressBook::ENTRYID*
    property ulFlags : UInt32
    property lpszMessageClass : Int8*
    property ulMessageFlags : UInt32
    def initialize(@cbEntryID : UInt32, @lpEntryID : Win32cr::System::AddressBook::ENTRYID*, @cbParentID : UInt32, @lpParentID : Win32cr::System::AddressBook::ENTRYID*, @ulFlags : UInt32, @lpszMessageClass : Int8*, @ulMessageFlags : UInt32)
    end
  end

  @[Extern]
  struct OBJECT_NOTIFICATION
    property cbEntryID : UInt32
    property lpEntryID : Win32cr::System::AddressBook::ENTRYID*
    property ulObjType : UInt32
    property cbParentID : UInt32
    property lpParentID : Win32cr::System::AddressBook::ENTRYID*
    property cbOldID : UInt32
    property lpOldID : Win32cr::System::AddressBook::ENTRYID*
    property cbOldParentID : UInt32
    property lpOldParentID : Win32cr::System::AddressBook::ENTRYID*
    property lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*
    def initialize(@cbEntryID : UInt32, @lpEntryID : Win32cr::System::AddressBook::ENTRYID*, @ulObjType : UInt32, @cbParentID : UInt32, @lpParentID : Win32cr::System::AddressBook::ENTRYID*, @cbOldID : UInt32, @lpOldID : Win32cr::System::AddressBook::ENTRYID*, @cbOldParentID : UInt32, @lpOldParentID : Win32cr::System::AddressBook::ENTRYID*, @lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*)
    end
  end

  @[Extern]
  struct TABLE_NOTIFICATION
    property ulTableEvent : UInt32
    property hResult : Win32cr::Foundation::HRESULT
    property propIndex : Win32cr::System::AddressBook::SPropValue
    property propPrior : Win32cr::System::AddressBook::SPropValue
    property row : Win32cr::System::AddressBook::SRow
    property ulPad : UInt32
    def initialize(@ulTableEvent : UInt32, @hResult : Win32cr::Foundation::HRESULT, @propIndex : Win32cr::System::AddressBook::SPropValue, @propPrior : Win32cr::System::AddressBook::SPropValue, @row : Win32cr::System::AddressBook::SRow, @ulPad : UInt32)
    end
  end

  @[Extern]
  struct EXTENDED_NOTIFICATION
    property ulEvent : UInt32
    property cb : UInt32
    property pbEventParameters : UInt8*
    def initialize(@ulEvent : UInt32, @cb : UInt32, @pbEventParameters : UInt8*)
    end
  end

  @[Extern]
  struct STATUS_OBJECT_NOTIFICATION
    property cbEntryID : UInt32
    property lpEntryID : Win32cr::System::AddressBook::ENTRYID*
    property cValues : UInt32
    property lpPropVals : Win32cr::System::AddressBook::SPropValue*
    def initialize(@cbEntryID : UInt32, @lpEntryID : Win32cr::System::AddressBook::ENTRYID*, @cValues : UInt32, @lpPropVals : Win32cr::System::AddressBook::SPropValue*)
    end
  end

  @[Extern]
  struct NOTIFICATION
    property ulEventType : UInt32
    property ulAlignPad : UInt32
    property info : Info_e__union_

    # Nested Type Info_e__union_
    @[Extern(union: true)]
    struct Info_e__union_
    property err : Win32cr::System::AddressBook::ERROR_NOTIFICATION
    property newmail : Win32cr::System::AddressBook::NEWMAIL_NOTIFICATION
    property obj : Win32cr::System::AddressBook::OBJECT_NOTIFICATION
    property tab : Win32cr::System::AddressBook::TABLE_NOTIFICATION
    property ext : Win32cr::System::AddressBook::EXTENDED_NOTIFICATION
    property statobj : Win32cr::System::AddressBook::STATUS_OBJECT_NOTIFICATION
    def initialize(@err : Win32cr::System::AddressBook::ERROR_NOTIFICATION, @newmail : Win32cr::System::AddressBook::NEWMAIL_NOTIFICATION, @obj : Win32cr::System::AddressBook::OBJECT_NOTIFICATION, @tab : Win32cr::System::AddressBook::TABLE_NOTIFICATION, @ext : Win32cr::System::AddressBook::EXTENDED_NOTIFICATION, @statobj : Win32cr::System::AddressBook::STATUS_OBJECT_NOTIFICATION)
    end
    end

    def initialize(@ulEventType : UInt32, @ulAlignPad : UInt32, @info : Info_e__union_)
    end
  end

  @[Extern]
  struct MAPINAMEID
    property lpguid : LibC::GUID*
    property ulKind : UInt32
    property kind : Kind_e__Union_

    # Nested Type Kind_e__Union_
    @[Extern(union: true)]
    struct Kind_e__Union_
    property lID : Int32
    property lpwstrName : Win32cr::Foundation::PWSTR
    def initialize(@lID : Int32, @lpwstrName : Win32cr::Foundation::PWSTR)
    end
    end

    def initialize(@lpguid : LibC::GUID*, @ulKind : UInt32, @kind : Kind_e__Union_)
    end
  end

  @[Extern]
  struct SSortOrder
    property ulPropTag : UInt32
    property ulOrder : UInt32
    def initialize(@ulPropTag : UInt32, @ulOrder : UInt32)
    end
  end

  @[Extern]
  struct SSortOrderSet
    property cSorts : UInt32
    property cCategories : UInt32
    property cExpanded : UInt32
    property aSort : Win32cr::System::AddressBook::SSortOrder[1]
    def initialize(@cSorts : UInt32, @cCategories : UInt32, @cExpanded : UInt32, @aSort : Win32cr::System::AddressBook::SSortOrder[1])
    end
  end

  @[Extern]
  struct SAndRestriction
    property cRes : UInt32
    property lpRes : Win32cr::System::AddressBook::SRestriction*
    def initialize(@cRes : UInt32, @lpRes : Win32cr::System::AddressBook::SRestriction*)
    end
  end

  @[Extern]
  struct SOrRestriction
    property cRes : UInt32
    property lpRes : Win32cr::System::AddressBook::SRestriction*
    def initialize(@cRes : UInt32, @lpRes : Win32cr::System::AddressBook::SRestriction*)
    end
  end

  @[Extern]
  struct SNotRestriction
    property ulReserved : UInt32
    property lpRes : Win32cr::System::AddressBook::SRestriction*
    def initialize(@ulReserved : UInt32, @lpRes : Win32cr::System::AddressBook::SRestriction*)
    end
  end

  @[Extern]
  struct SContentRestriction
    property ulFuzzyLevel : UInt32
    property ulPropTag : UInt32
    property lpProp : Win32cr::System::AddressBook::SPropValue*
    def initialize(@ulFuzzyLevel : UInt32, @ulPropTag : UInt32, @lpProp : Win32cr::System::AddressBook::SPropValue*)
    end
  end

  @[Extern]
  struct SBitMaskRestriction
    property relBMR : UInt32
    property ulPropTag : UInt32
    property ulMask : UInt32
    def initialize(@relBMR : UInt32, @ulPropTag : UInt32, @ulMask : UInt32)
    end
  end

  @[Extern]
  struct SPropertyRestriction
    property relop : UInt32
    property ulPropTag : UInt32
    property lpProp : Win32cr::System::AddressBook::SPropValue*
    def initialize(@relop : UInt32, @ulPropTag : UInt32, @lpProp : Win32cr::System::AddressBook::SPropValue*)
    end
  end

  @[Extern]
  struct SComparePropsRestriction
    property relop : UInt32
    property ulPropTag1 : UInt32
    property ulPropTag2 : UInt32
    def initialize(@relop : UInt32, @ulPropTag1 : UInt32, @ulPropTag2 : UInt32)
    end
  end

  @[Extern]
  struct SSizeRestriction
    property relop : UInt32
    property ulPropTag : UInt32
    property cb : UInt32
    def initialize(@relop : UInt32, @ulPropTag : UInt32, @cb : UInt32)
    end
  end

  @[Extern]
  struct SExistRestriction
    property ulReserved1 : UInt32
    property ulPropTag : UInt32
    property ulReserved2 : UInt32
    def initialize(@ulReserved1 : UInt32, @ulPropTag : UInt32, @ulReserved2 : UInt32)
    end
  end

  @[Extern]
  struct SSubRestriction
    property ulSubObject : UInt32
    property lpRes : Win32cr::System::AddressBook::SRestriction*
    def initialize(@ulSubObject : UInt32, @lpRes : Win32cr::System::AddressBook::SRestriction*)
    end
  end

  @[Extern]
  struct SCommentRestriction
    property cValues : UInt32
    property lpRes : Win32cr::System::AddressBook::SRestriction*
    property lpProp : Win32cr::System::AddressBook::SPropValue*
    def initialize(@cValues : UInt32, @lpRes : Win32cr::System::AddressBook::SRestriction*, @lpProp : Win32cr::System::AddressBook::SPropValue*)
    end
  end

  @[Extern]
  struct SRestriction
    property rt : UInt32
    property res : Res_e__union_

    # Nested Type Res_e__union_
    @[Extern(union: true)]
    struct Res_e__union_
    property resCompareProps : Win32cr::System::AddressBook::SComparePropsRestriction
    property resAnd : Win32cr::System::AddressBook::SAndRestriction
    property resOr : Win32cr::System::AddressBook::SOrRestriction
    property resNot : Win32cr::System::AddressBook::SNotRestriction
    property resContent : Win32cr::System::AddressBook::SContentRestriction
    property resProperty : Win32cr::System::AddressBook::SPropertyRestriction
    property resBitMask : Win32cr::System::AddressBook::SBitMaskRestriction
    property resSize : Win32cr::System::AddressBook::SSizeRestriction
    property resExist : Win32cr::System::AddressBook::SExistRestriction
    property resSub : Win32cr::System::AddressBook::SSubRestriction
    property resComment : Win32cr::System::AddressBook::SCommentRestriction
    def initialize(@resCompareProps : Win32cr::System::AddressBook::SComparePropsRestriction, @resAnd : Win32cr::System::AddressBook::SAndRestriction, @resOr : Win32cr::System::AddressBook::SOrRestriction, @resNot : Win32cr::System::AddressBook::SNotRestriction, @resContent : Win32cr::System::AddressBook::SContentRestriction, @resProperty : Win32cr::System::AddressBook::SPropertyRestriction, @resBitMask : Win32cr::System::AddressBook::SBitMaskRestriction, @resSize : Win32cr::System::AddressBook::SSizeRestriction, @resExist : Win32cr::System::AddressBook::SExistRestriction, @resSub : Win32cr::System::AddressBook::SSubRestriction, @resComment : Win32cr::System::AddressBook::SCommentRestriction)
    end
    end

    def initialize(@rt : UInt32, @res : Res_e__union_)
    end
  end

  @[Extern]
  struct FlagList
    property cFlags : UInt32
    property ulFlag : UInt32[1]
    def initialize(@cFlags : UInt32, @ulFlag : UInt32[1])
    end
  end

  @[Extern]
  struct ADRPARM
    property cbABContEntryID : UInt32
    property lpABContEntryID : Win32cr::System::AddressBook::ENTRYID*
    property ulFlags : UInt32
    property lpReserved : Void*
    property ulHelpContext : UInt32
    property lpszHelpFileName : Int8*
    property lpfnABSDI : Win32cr::System::AddressBook::LPFNABSDI
    property lpfnDismiss : Win32cr::System::AddressBook::LPFNDISMISS
    property lpvDismissContext : Void*
    property lpszCaption : Int8*
    property lpszNewEntryTitle : Int8*
    property lpszDestWellsTitle : Int8*
    property cDestFields : UInt32
    property nDestFieldFocus : UInt32
    property lppszDestTitles : Int8**
    property lpulDestComps : UInt32*
    property lpContRestriction : Win32cr::System::AddressBook::SRestriction*
    property lpHierRestriction : Win32cr::System::AddressBook::SRestriction*
    def initialize(@cbABContEntryID : UInt32, @lpABContEntryID : Win32cr::System::AddressBook::ENTRYID*, @ulFlags : UInt32, @lpReserved : Void*, @ulHelpContext : UInt32, @lpszHelpFileName : Int8*, @lpfnABSDI : Win32cr::System::AddressBook::LPFNABSDI, @lpfnDismiss : Win32cr::System::AddressBook::LPFNDISMISS, @lpvDismissContext : Void*, @lpszCaption : Int8*, @lpszNewEntryTitle : Int8*, @lpszDestWellsTitle : Int8*, @cDestFields : UInt32, @nDestFieldFocus : UInt32, @lppszDestTitles : Int8**, @lpulDestComps : UInt32*, @lpContRestriction : Win32cr::System::AddressBook::SRestriction*, @lpHierRestriction : Win32cr::System::AddressBook::SRestriction*)
    end
  end

  @[Extern]
  struct DTBLLABEL
    property ulbLpszLabelName : UInt32
    property ulFlags : UInt32
    def initialize(@ulbLpszLabelName : UInt32, @ulFlags : UInt32)
    end
  end

  @[Extern]
  struct DTBLEDIT
    property ulbLpszCharsAllowed : UInt32
    property ulFlags : UInt32
    property ulNumCharsAllowed : UInt32
    property ulPropTag : UInt32
    def initialize(@ulbLpszCharsAllowed : UInt32, @ulFlags : UInt32, @ulNumCharsAllowed : UInt32, @ulPropTag : UInt32)
    end
  end

  @[Extern]
  struct DTBLLBX
    property ulFlags : UInt32
    property ulPRSetProperty : UInt32
    property ulPRTableName : UInt32
    def initialize(@ulFlags : UInt32, @ulPRSetProperty : UInt32, @ulPRTableName : UInt32)
    end
  end

  @[Extern]
  struct DTBLCOMBOBOX
    property ulbLpszCharsAllowed : UInt32
    property ulFlags : UInt32
    property ulNumCharsAllowed : UInt32
    property ulPRPropertyName : UInt32
    property ulPRTableName : UInt32
    def initialize(@ulbLpszCharsAllowed : UInt32, @ulFlags : UInt32, @ulNumCharsAllowed : UInt32, @ulPRPropertyName : UInt32, @ulPRTableName : UInt32)
    end
  end

  @[Extern]
  struct DTBLDDLBX
    property ulFlags : UInt32
    property ulPRDisplayProperty : UInt32
    property ulPRSetProperty : UInt32
    property ulPRTableName : UInt32
    def initialize(@ulFlags : UInt32, @ulPRDisplayProperty : UInt32, @ulPRSetProperty : UInt32, @ulPRTableName : UInt32)
    end
  end

  @[Extern]
  struct DTBLCHECKBOX
    property ulbLpszLabel : UInt32
    property ulFlags : UInt32
    property ulPRPropertyName : UInt32
    def initialize(@ulbLpszLabel : UInt32, @ulFlags : UInt32, @ulPRPropertyName : UInt32)
    end
  end

  @[Extern]
  struct DTBLGROUPBOX
    property ulbLpszLabel : UInt32
    property ulFlags : UInt32
    def initialize(@ulbLpszLabel : UInt32, @ulFlags : UInt32)
    end
  end

  @[Extern]
  struct DTBLBUTTON
    property ulbLpszLabel : UInt32
    property ulFlags : UInt32
    property ulPRControl : UInt32
    def initialize(@ulbLpszLabel : UInt32, @ulFlags : UInt32, @ulPRControl : UInt32)
    end
  end

  @[Extern]
  struct DTBLPAGE
    property ulbLpszLabel : UInt32
    property ulFlags : UInt32
    property ulbLpszComponent : UInt32
    property ulContext : UInt32
    def initialize(@ulbLpszLabel : UInt32, @ulFlags : UInt32, @ulbLpszComponent : UInt32, @ulContext : UInt32)
    end
  end

  @[Extern]
  struct DTBLRADIOBUTTON
    property ulbLpszLabel : UInt32
    property ulFlags : UInt32
    property ulcButtons : UInt32
    property ulPropTag : UInt32
    property lReturnValue : Int32
    def initialize(@ulbLpszLabel : UInt32, @ulFlags : UInt32, @ulcButtons : UInt32, @ulPropTag : UInt32, @lReturnValue : Int32)
    end
  end

  @[Extern]
  struct DTBLMVLISTBOX
    property ulFlags : UInt32
    property ulMVPropTag : UInt32
    def initialize(@ulFlags : UInt32, @ulMVPropTag : UInt32)
    end
  end

  @[Extern]
  struct DTBLMVDDLBX
    property ulFlags : UInt32
    property ulMVPropTag : UInt32
    def initialize(@ulFlags : UInt32, @ulMVPropTag : UInt32)
    end
  end

  @[Extern]
  struct DTCTL
    property ulCtlType : UInt32
    property ulCtlFlags : UInt32
    property lpbNotif : UInt8*
    property cbNotif : UInt32
    property lpszFilter : Int8*
    property ulItemID : UInt32
    property ctl : Ctl_e__union_

    # Nested Type Ctl_e__union_
    @[Extern(union: true)]
    struct Ctl_e__union_
    property lpv : Void*
    property lplabel : Win32cr::System::AddressBook::DTBLLABEL*
    property lpedit : Win32cr::System::AddressBook::DTBLEDIT*
    property lplbx : Win32cr::System::AddressBook::DTBLLBX*
    property lpcombobox : Win32cr::System::AddressBook::DTBLCOMBOBOX*
    property lpddlbx : Win32cr::System::AddressBook::DTBLDDLBX*
    property lpcheckbox : Win32cr::System::AddressBook::DTBLCHECKBOX*
    property lpgroupbox : Win32cr::System::AddressBook::DTBLGROUPBOX*
    property lpbutton : Win32cr::System::AddressBook::DTBLBUTTON*
    property lpradiobutton : Win32cr::System::AddressBook::DTBLRADIOBUTTON*
    property lpmvlbx : Win32cr::System::AddressBook::DTBLMVLISTBOX*
    property lpmvddlbx : Win32cr::System::AddressBook::DTBLMVDDLBX*
    property lppage : Win32cr::System::AddressBook::DTBLPAGE*
    def initialize(@lpv : Void*, @lplabel : Win32cr::System::AddressBook::DTBLLABEL*, @lpedit : Win32cr::System::AddressBook::DTBLEDIT*, @lplbx : Win32cr::System::AddressBook::DTBLLBX*, @lpcombobox : Win32cr::System::AddressBook::DTBLCOMBOBOX*, @lpddlbx : Win32cr::System::AddressBook::DTBLDDLBX*, @lpcheckbox : Win32cr::System::AddressBook::DTBLCHECKBOX*, @lpgroupbox : Win32cr::System::AddressBook::DTBLGROUPBOX*, @lpbutton : Win32cr::System::AddressBook::DTBLBUTTON*, @lpradiobutton : Win32cr::System::AddressBook::DTBLRADIOBUTTON*, @lpmvlbx : Win32cr::System::AddressBook::DTBLMVLISTBOX*, @lpmvddlbx : Win32cr::System::AddressBook::DTBLMVDDLBX*, @lppage : Win32cr::System::AddressBook::DTBLPAGE*)
    end
    end

    def initialize(@ulCtlType : UInt32, @ulCtlFlags : UInt32, @lpbNotif : UInt8*, @cbNotif : UInt32, @lpszFilter : Int8*, @ulItemID : UInt32, @ctl : Ctl_e__union_)
    end
  end

  @[Extern]
  struct DTPAGE
    property cctl : UInt32
    property lpszResourceName : Int8*
    property anonymous : Anonymous_e__Union_
    property lpctl : Win32cr::System::AddressBook::DTCTL*

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property lpszComponent : Int8*
    property ulItemID : UInt32
    def initialize(@lpszComponent : Int8*, @ulItemID : UInt32)
    end
    end

    def initialize(@cctl : UInt32, @lpszResourceName : Int8*, @anonymous : Anonymous_e__Union_, @lpctl : Win32cr::System::AddressBook::DTCTL*)
    end
  end

  @[Extern]
  struct WAB_PARAM
    property cbSize : UInt32
    property hwnd : Win32cr::Foundation::HWND
    property szFileName : Win32cr::Foundation::PSTR
    property ulFlags : UInt32
    property guidPSExt : LibC::GUID
    def initialize(@cbSize : UInt32, @hwnd : Win32cr::Foundation::HWND, @szFileName : Win32cr::Foundation::PSTR, @ulFlags : UInt32, @guidPSExt : LibC::GUID)
    end
  end

  @[Extern]
  struct WABIMPORTPARAM
    property cbSize : UInt32
    property lpAdrBook : Void*
    property hWnd : Win32cr::Foundation::HWND
    property ulFlags : UInt32
    property lpszFileName : Win32cr::Foundation::PSTR
    def initialize(@cbSize : UInt32, @lpAdrBook : Void*, @hWnd : Win32cr::Foundation::HWND, @ulFlags : UInt32, @lpszFileName : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct WABEXTDISPLAY
    property cbSize : UInt32
    property lpWABObject : Void*
    property lpAdrBook : Void*
    property lpPropObj : Void*
    property fReadOnly : Win32cr::Foundation::BOOL
    property fDataChanged : Win32cr::Foundation::BOOL
    property ulFlags : UInt32
    property lpv : Void*
    property lpsz : Int8*
    def initialize(@cbSize : UInt32, @lpWABObject : Void*, @lpAdrBook : Void*, @lpPropObj : Void*, @fReadOnly : Win32cr::Foundation::BOOL, @fDataChanged : Win32cr::Foundation::BOOL, @ulFlags : UInt32, @lpv : Void*, @lpsz : Int8*)
    end
  end

  @[Extern]
  struct NOTIFKEY
    property cb : UInt32
    property ab : UInt8[1]
    def initialize(@cb : UInt32, @ab : UInt8[1])
    end
  end

  @[Extern]
  struct IMAPIAdviseSinkVtable
    getter query_interface : Proc(IMAPIAdviseSink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMAPIAdviseSink*, UInt32)
    getter release : Proc(IMAPIAdviseSink*, UInt32)
    getter on_notify : Proc(IMAPIAdviseSink*, UInt32, Win32cr::System::AddressBook::NOTIFICATION*, UInt32)
    def initialize(@query_interface, @add_ref, @release, @on_notify)
    end
  end

  @[Extern]
  struct IMAPIAdviseSink
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMAPIAdviseSinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMAPIAdviseSink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMAPIAdviseSink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMAPIAdviseSink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_notify(this : IMAPIAdviseSink*, cNotif : UInt32, lpNotifications : Win32cr::System::AddressBook::NOTIFICATION*) : UInt32
      @lpVtbl.try &.value.on_notify.call(this, cNotif, lpNotifications)
    end

  end

  @[Extern]
  struct IMAPIProgressVtable
    getter query_interface : Proc(IMAPIProgress*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMAPIProgress*, UInt32)
    getter release : Proc(IMAPIProgress*, UInt32)
    getter progress : Proc(IMAPIProgress*, UInt32, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter get_flags : Proc(IMAPIProgress*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_max : Proc(IMAPIProgress*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_min : Proc(IMAPIProgress*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_limits : Proc(IMAPIProgress*, UInt32*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @progress, @get_flags, @get_max, @get_min, @set_limits)
    end
  end

  @[Extern]
  struct IMAPIProgress
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMAPIProgressVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMAPIProgress*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMAPIProgress*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMAPIProgress*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def progress(this : IMAPIProgress*, ulValue : UInt32, ulCount : UInt32, ulTotal : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.progress.call(this, ulValue, ulCount, ulTotal)
    end
    def get_flags(this : IMAPIProgress*, lpulFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_flags.call(this, lpulFlags)
    end
    def get_max(this : IMAPIProgress*, lpulMax : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_max.call(this, lpulMax)
    end
    def get_min(this : IMAPIProgress*, lpulMin : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_min.call(this, lpulMin)
    end
    def set_limits(this : IMAPIProgress*, lpulMin : UInt32*, lpulMax : UInt32*, lpulFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_limits.call(this, lpulMin, lpulMax, lpulFlags)
    end

  end

  @[Extern]
  struct IMAPIPropVtable
    getter query_interface : Proc(IMAPIProp*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMAPIProp*, UInt32)
    getter release : Proc(IMAPIProp*, UInt32)
    getter get_last_error : Proc(IMAPIProp*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IMAPIProp*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IMAPIProp*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IMAPIProp*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IMAPIProp*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IMAPIProp*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IMAPIProp*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IMAPIProp*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IMAPIProp*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IMAPIProp*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IMAPIProp*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names)
    end
  end

  @[Extern]
  struct IMAPIProp
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMAPIPropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMAPIProp*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMAPIProp*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMAPIProp*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMAPIProp*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IMAPIProp*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IMAPIProp*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IMAPIProp*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IMAPIProp*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IMAPIProp*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IMAPIProp*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IMAPIProp*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IMAPIProp*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IMAPIProp*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IMAPIProp*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end

  end

  @[Extern]
  struct IMAPITableVtable
    getter query_interface : Proc(IMAPITable*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMAPITable*, UInt32)
    getter release : Proc(IMAPITable*, UInt32)
    getter get_last_error : Proc(IMAPITable*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter advise : Proc(IMAPITable*, UInt32, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter unadvise : Proc(IMAPITable*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_status : Proc(IMAPITable*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_columns : Proc(IMAPITable*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, Win32cr::Foundation::HRESULT)
    getter query_columns : Proc(IMAPITable*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter get_row_count : Proc(IMAPITable*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter seek_row : Proc(IMAPITable*, UInt32, Int32, Int32*, Win32cr::Foundation::HRESULT)
    getter seek_row_approx : Proc(IMAPITable*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter query_position : Proc(IMAPITable*, UInt32*, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter find_row : Proc(IMAPITable*, Win32cr::System::AddressBook::SRestriction*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter restrict : Proc(IMAPITable*, Win32cr::System::AddressBook::SRestriction*, UInt32, Win32cr::Foundation::HRESULT)
    getter create_bookmark : Proc(IMAPITable*, UInt32*, Win32cr::Foundation::HRESULT)
    getter free_bookmark : Proc(IMAPITable*, UInt32, Win32cr::Foundation::HRESULT)
    getter sort_table : Proc(IMAPITable*, Win32cr::System::AddressBook::SSortOrderSet*, UInt32, Win32cr::Foundation::HRESULT)
    getter query_sort_order : Proc(IMAPITable*, Win32cr::System::AddressBook::SSortOrderSet**, Win32cr::Foundation::HRESULT)
    getter query_rows : Proc(IMAPITable*, Int32, UInt32, Win32cr::System::AddressBook::SRowSet**, Win32cr::Foundation::HRESULT)
    getter abort : Proc(IMAPITable*, Win32cr::Foundation::HRESULT)
    getter expand_row : Proc(IMAPITable*, UInt32, UInt8*, UInt32, UInt32, Win32cr::System::AddressBook::SRowSet**, UInt32*, Win32cr::Foundation::HRESULT)
    getter collapse_row : Proc(IMAPITable*, UInt32, UInt8*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter wait_for_completion : Proc(IMAPITable*, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_collapse_state : Proc(IMAPITable*, UInt32, UInt32, UInt8*, UInt32*, UInt8**, Win32cr::Foundation::HRESULT)
    getter set_collapse_state : Proc(IMAPITable*, UInt32, UInt32, UInt8*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @advise, @unadvise, @get_status, @set_columns, @query_columns, @get_row_count, @seek_row, @seek_row_approx, @query_position, @find_row, @restrict, @create_bookmark, @free_bookmark, @sort_table, @query_sort_order, @query_rows, @abort, @expand_row, @collapse_row, @wait_for_completion, @get_collapse_state, @set_collapse_state)
    end
  end

  @[Extern]
  struct IMAPITable
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMAPITableVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMAPITable*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMAPITable*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMAPITable*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMAPITable*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def advise(this : IMAPITable*, ulEventMask : UInt32, lpAdviseSink : Void*, lpulConnection : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.advise.call(this, ulEventMask, lpAdviseSink, lpulConnection)
    end
    def unadvise(this : IMAPITable*, ulConnection : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unadvise.call(this, ulConnection)
    end
    def get_status(this : IMAPITable*, lpulTableStatus : UInt32*, lpulTableType : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status.call(this, lpulTableStatus, lpulTableType)
    end
    def set_columns(this : IMAPITable*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_columns.call(this, lpPropTagArray, ulFlags)
    end
    def query_columns(this : IMAPITable*, ulFlags : UInt32, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_columns.call(this, ulFlags, lpPropTagArray)
    end
    def get_row_count(this : IMAPITable*, ulFlags : UInt32, lpulCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_row_count.call(this, ulFlags, lpulCount)
    end
    def seek_row(this : IMAPITable*, bkOrigin : UInt32, lRowCount : Int32, lplRowsSought : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek_row.call(this, bkOrigin, lRowCount, lplRowsSought)
    end
    def seek_row_approx(this : IMAPITable*, ulNumerator : UInt32, ulDenominator : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.seek_row_approx.call(this, ulNumerator, ulDenominator)
    end
    def query_position(this : IMAPITable*, lpulRow : UInt32*, lpulNumerator : UInt32*, lpulDenominator : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_position.call(this, lpulRow, lpulNumerator, lpulDenominator)
    end
    def find_row(this : IMAPITable*, lpRestriction : Win32cr::System::AddressBook::SRestriction*, bkOrigin : UInt32, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.find_row.call(this, lpRestriction, bkOrigin, ulFlags)
    end
    def restrict(this : IMAPITable*, lpRestriction : Win32cr::System::AddressBook::SRestriction*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.restrict.call(this, lpRestriction, ulFlags)
    end
    def create_bookmark(this : IMAPITable*, lpbkPosition : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_bookmark.call(this, lpbkPosition)
    end
    def free_bookmark(this : IMAPITable*, bkPosition : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_bookmark.call(this, bkPosition)
    end
    def sort_table(this : IMAPITable*, lpSortCriteria : Win32cr::System::AddressBook::SSortOrderSet*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.sort_table.call(this, lpSortCriteria, ulFlags)
    end
    def query_sort_order(this : IMAPITable*, lppSortCriteria : Win32cr::System::AddressBook::SSortOrderSet**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_sort_order.call(this, lppSortCriteria)
    end
    def query_rows(this : IMAPITable*, lRowCount : Int32, ulFlags : UInt32, lppRows : Win32cr::System::AddressBook::SRowSet**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_rows.call(this, lRowCount, ulFlags, lppRows)
    end
    def abort(this : IMAPITable*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.abort.call(this)
    end
    def expand_row(this : IMAPITable*, cbInstanceKey : UInt32, pbInstanceKey : UInt8*, ulRowCount : UInt32, ulFlags : UInt32, lppRows : Win32cr::System::AddressBook::SRowSet**, lpulMoreRows : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.expand_row.call(this, cbInstanceKey, pbInstanceKey, ulRowCount, ulFlags, lppRows, lpulMoreRows)
    end
    def collapse_row(this : IMAPITable*, cbInstanceKey : UInt32, pbInstanceKey : UInt8*, ulFlags : UInt32, lpulRowCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.collapse_row.call(this, cbInstanceKey, pbInstanceKey, ulFlags, lpulRowCount)
    end
    def wait_for_completion(this : IMAPITable*, ulFlags : UInt32, ulTimeout : UInt32, lpulTableStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_completion.call(this, ulFlags, ulTimeout, lpulTableStatus)
    end
    def get_collapse_state(this : IMAPITable*, ulFlags : UInt32, cbInstanceKey : UInt32, lpbInstanceKey : UInt8*, lpcbCollapseState : UInt32*, lppbCollapseState : UInt8**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_collapse_state.call(this, ulFlags, cbInstanceKey, lpbInstanceKey, lpcbCollapseState, lppbCollapseState)
    end
    def set_collapse_state(this : IMAPITable*, ulFlags : UInt32, cbCollapseState : UInt32, pbCollapseState : UInt8*, lpbkLocation : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_collapse_state.call(this, ulFlags, cbCollapseState, pbCollapseState, lpbkLocation)
    end

  end

  @[Extern]
  struct IProfSectVtable
    getter query_interface : Proc(IProfSect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProfSect*, UInt32)
    getter release : Proc(IProfSect*, UInt32)
    getter get_last_error : Proc(IProfSect*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IProfSect*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IProfSect*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IProfSect*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IProfSect*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IProfSect*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IProfSect*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IProfSect*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IProfSect*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IProfSect*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IProfSect*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names)
    end
  end

  @[Extern]
  struct IProfSect
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IProfSectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProfSect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProfSect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProfSect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IProfSect*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IProfSect*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IProfSect*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IProfSect*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IProfSect*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IProfSect*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IProfSect*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IProfSect*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IProfSect*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IProfSect*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IProfSect*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end

  end

  @[Extern]
  struct IMAPIStatusVtable
    getter query_interface : Proc(IMAPIStatus*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMAPIStatus*, UInt32)
    getter release : Proc(IMAPIStatus*, UInt32)
    getter get_last_error : Proc(IMAPIStatus*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IMAPIStatus*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IMAPIStatus*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IMAPIStatus*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IMAPIStatus*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IMAPIStatus*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IMAPIStatus*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IMAPIStatus*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IMAPIStatus*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IMAPIStatus*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IMAPIStatus*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter validate_state : Proc(IMAPIStatus*, LibC::UIntPtrT, UInt32, Win32cr::Foundation::HRESULT)
    getter settings_dialog : Proc(IMAPIStatus*, LibC::UIntPtrT, UInt32, Win32cr::Foundation::HRESULT)
    getter change_password : Proc(IMAPIStatus*, Int8*, Int8*, UInt32, Win32cr::Foundation::HRESULT)
    getter flush_queues : Proc(IMAPIStatus*, LibC::UIntPtrT, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @validate_state, @settings_dialog, @change_password, @flush_queues)
    end
  end

  @[Extern]
  struct IMAPIStatus
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMAPIStatusVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMAPIStatus*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMAPIStatus*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMAPIStatus*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMAPIStatus*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IMAPIStatus*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IMAPIStatus*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IMAPIStatus*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IMAPIStatus*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IMAPIStatus*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IMAPIStatus*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IMAPIStatus*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IMAPIStatus*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IMAPIStatus*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IMAPIStatus*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def validate_state(this : IMAPIStatus*, ulUIParam : LibC::UIntPtrT, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.validate_state.call(this, ulUIParam, ulFlags)
    end
    def settings_dialog(this : IMAPIStatus*, ulUIParam : LibC::UIntPtrT, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.settings_dialog.call(this, ulUIParam, ulFlags)
    end
    def change_password(this : IMAPIStatus*, lpOldPass : Int8*, lpNewPass : Int8*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.change_password.call(this, lpOldPass, lpNewPass, ulFlags)
    end
    def flush_queues(this : IMAPIStatus*, ulUIParam : LibC::UIntPtrT, cbTargetTransport : UInt32, lpTargetTransport : Win32cr::System::AddressBook::ENTRYID*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.flush_queues.call(this, ulUIParam, cbTargetTransport, lpTargetTransport, ulFlags)
    end

  end

  @[Extern]
  struct IMAPIContainerVtable
    getter query_interface : Proc(IMAPIContainer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMAPIContainer*, UInt32)
    getter release : Proc(IMAPIContainer*, UInt32)
    getter get_last_error : Proc(IMAPIContainer*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IMAPIContainer*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IMAPIContainer*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IMAPIContainer*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IMAPIContainer*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IMAPIContainer*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IMAPIContainer*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IMAPIContainer*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IMAPIContainer*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IMAPIContainer*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IMAPIContainer*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter get_contents_table : Proc(IMAPIContainer*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_hierarchy_table : Proc(IMAPIContainer*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter open_entry : Proc(IMAPIContainer*, UInt32, Win32cr::System::AddressBook::ENTRYID*, LibC::GUID*, UInt32, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter set_search_criteria : Proc(IMAPIContainer*, Win32cr::System::AddressBook::SRestriction*, Win32cr::System::AddressBook::SBinaryArray*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_search_criteria : Proc(IMAPIContainer*, UInt32, Win32cr::System::AddressBook::SRestriction**, Win32cr::System::AddressBook::SBinaryArray**, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @get_contents_table, @get_hierarchy_table, @open_entry, @set_search_criteria, @get_search_criteria)
    end
  end

  @[Extern]
  struct IMAPIContainer
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMAPIContainerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMAPIContainer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMAPIContainer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMAPIContainer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMAPIContainer*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IMAPIContainer*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IMAPIContainer*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IMAPIContainer*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IMAPIContainer*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IMAPIContainer*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IMAPIContainer*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IMAPIContainer*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IMAPIContainer*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IMAPIContainer*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IMAPIContainer*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def get_contents_table(this : IMAPIContainer*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_contents_table.call(this, ulFlags, lppTable)
    end
    def get_hierarchy_table(this : IMAPIContainer*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hierarchy_table.call(this, ulFlags, lppTable)
    end
    def open_entry(this : IMAPIContainer*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, lpInterface : LibC::GUID*, ulFlags : UInt32, lpulObjType : UInt32*, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_entry.call(this, cbEntryID, lpEntryID, lpInterface, ulFlags, lpulObjType, lppUnk)
    end
    def set_search_criteria(this : IMAPIContainer*, lpRestriction : Win32cr::System::AddressBook::SRestriction*, lpContainerList : Win32cr::System::AddressBook::SBinaryArray*, ulSearchFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_search_criteria.call(this, lpRestriction, lpContainerList, ulSearchFlags)
    end
    def get_search_criteria(this : IMAPIContainer*, ulFlags : UInt32, lppRestriction : Win32cr::System::AddressBook::SRestriction**, lppContainerList : Win32cr::System::AddressBook::SBinaryArray**, lpulSearchState : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_search_criteria.call(this, ulFlags, lppRestriction, lppContainerList, lpulSearchState)
    end

  end

  @[Extern]
  struct IABContainerVtable
    getter query_interface : Proc(IABContainer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IABContainer*, UInt32)
    getter release : Proc(IABContainer*, UInt32)
    getter get_last_error : Proc(IABContainer*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IABContainer*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IABContainer*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IABContainer*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IABContainer*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IABContainer*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IABContainer*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IABContainer*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IABContainer*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IABContainer*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IABContainer*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter get_contents_table : Proc(IABContainer*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_hierarchy_table : Proc(IABContainer*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter open_entry : Proc(IABContainer*, UInt32, Win32cr::System::AddressBook::ENTRYID*, LibC::GUID*, UInt32, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter set_search_criteria : Proc(IABContainer*, Win32cr::System::AddressBook::SRestriction*, Win32cr::System::AddressBook::SBinaryArray*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_search_criteria : Proc(IABContainer*, UInt32, Win32cr::System::AddressBook::SRestriction**, Win32cr::System::AddressBook::SBinaryArray**, UInt32*, Win32cr::Foundation::HRESULT)
    getter create_entry : Proc(IABContainer*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter copy_entries : Proc(IABContainer*, Win32cr::System::AddressBook::SBinaryArray*, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter delete_entries : Proc(IABContainer*, Win32cr::System::AddressBook::SBinaryArray*, UInt32, Win32cr::Foundation::HRESULT)
    getter resolve_names : Proc(IABContainer*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, Win32cr::System::AddressBook::ADRLIST*, Win32cr::System::AddressBook::FlagList*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @get_contents_table, @get_hierarchy_table, @open_entry, @set_search_criteria, @get_search_criteria, @create_entry, @copy_entries, @delete_entries, @resolve_names)
    end
  end

  @[Extern]
  struct IABContainer
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IABContainerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IABContainer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IABContainer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IABContainer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IABContainer*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IABContainer*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IABContainer*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IABContainer*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IABContainer*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IABContainer*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IABContainer*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IABContainer*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IABContainer*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IABContainer*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IABContainer*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def get_contents_table(this : IABContainer*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_contents_table.call(this, ulFlags, lppTable)
    end
    def get_hierarchy_table(this : IABContainer*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hierarchy_table.call(this, ulFlags, lppTable)
    end
    def open_entry(this : IABContainer*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, lpInterface : LibC::GUID*, ulFlags : UInt32, lpulObjType : UInt32*, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_entry.call(this, cbEntryID, lpEntryID, lpInterface, ulFlags, lpulObjType, lppUnk)
    end
    def set_search_criteria(this : IABContainer*, lpRestriction : Win32cr::System::AddressBook::SRestriction*, lpContainerList : Win32cr::System::AddressBook::SBinaryArray*, ulSearchFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_search_criteria.call(this, lpRestriction, lpContainerList, ulSearchFlags)
    end
    def get_search_criteria(this : IABContainer*, ulFlags : UInt32, lppRestriction : Win32cr::System::AddressBook::SRestriction**, lppContainerList : Win32cr::System::AddressBook::SBinaryArray**, lpulSearchState : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_search_criteria.call(this, ulFlags, lppRestriction, lppContainerList, lpulSearchState)
    end
    def create_entry(this : IABContainer*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, ulCreateFlags : UInt32, lppMAPIPropEntry : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_entry.call(this, cbEntryID, lpEntryID, ulCreateFlags, lppMAPIPropEntry)
    end
    def copy_entries(this : IABContainer*, lpEntries : Win32cr::System::AddressBook::SBinaryArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_entries.call(this, lpEntries, ulUIParam, lpProgress, ulFlags)
    end
    def delete_entries(this : IABContainer*, lpEntries : Win32cr::System::AddressBook::SBinaryArray*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_entries.call(this, lpEntries, ulFlags)
    end
    def resolve_names(this : IABContainer*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpAdrList : Win32cr::System::AddressBook::ADRLIST*, lpFlagList : Win32cr::System::AddressBook::FlagList*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resolve_names.call(this, lpPropTagArray, ulFlags, lpAdrList, lpFlagList)
    end

  end

  @[Extern]
  struct IMailUserVtable
    getter query_interface : Proc(IMailUser*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMailUser*, UInt32)
    getter release : Proc(IMailUser*, UInt32)
    getter get_last_error : Proc(IMailUser*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IMailUser*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IMailUser*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IMailUser*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IMailUser*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IMailUser*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IMailUser*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IMailUser*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IMailUser*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IMailUser*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IMailUser*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names)
    end
  end

  @[Extern]
  struct IMailUser
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMailUserVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMailUser*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMailUser*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMailUser*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMailUser*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IMailUser*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IMailUser*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IMailUser*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IMailUser*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IMailUser*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IMailUser*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IMailUser*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IMailUser*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IMailUser*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IMailUser*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end

  end

  @[Extern]
  struct IDistListVtable
    getter query_interface : Proc(IDistList*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDistList*, UInt32)
    getter release : Proc(IDistList*, UInt32)
    getter get_last_error : Proc(IDistList*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IDistList*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IDistList*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IDistList*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IDistList*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IDistList*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IDistList*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IDistList*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IDistList*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IDistList*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IDistList*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter get_contents_table : Proc(IDistList*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_hierarchy_table : Proc(IDistList*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter open_entry : Proc(IDistList*, UInt32, Win32cr::System::AddressBook::ENTRYID*, LibC::GUID*, UInt32, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter set_search_criteria : Proc(IDistList*, Win32cr::System::AddressBook::SRestriction*, Win32cr::System::AddressBook::SBinaryArray*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_search_criteria : Proc(IDistList*, UInt32, Win32cr::System::AddressBook::SRestriction**, Win32cr::System::AddressBook::SBinaryArray**, UInt32*, Win32cr::Foundation::HRESULT)
    getter create_entry : Proc(IDistList*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter copy_entries : Proc(IDistList*, Win32cr::System::AddressBook::SBinaryArray*, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter delete_entries : Proc(IDistList*, Win32cr::System::AddressBook::SBinaryArray*, UInt32, Win32cr::Foundation::HRESULT)
    getter resolve_names : Proc(IDistList*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, Win32cr::System::AddressBook::ADRLIST*, Win32cr::System::AddressBook::FlagList*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @get_contents_table, @get_hierarchy_table, @open_entry, @set_search_criteria, @get_search_criteria, @create_entry, @copy_entries, @delete_entries, @resolve_names)
    end
  end

  @[Extern]
  struct IDistList
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IDistListVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDistList*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDistList*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDistList*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IDistList*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IDistList*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IDistList*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IDistList*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IDistList*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IDistList*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IDistList*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IDistList*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IDistList*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IDistList*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IDistList*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def get_contents_table(this : IDistList*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_contents_table.call(this, ulFlags, lppTable)
    end
    def get_hierarchy_table(this : IDistList*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hierarchy_table.call(this, ulFlags, lppTable)
    end
    def open_entry(this : IDistList*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, lpInterface : LibC::GUID*, ulFlags : UInt32, lpulObjType : UInt32*, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_entry.call(this, cbEntryID, lpEntryID, lpInterface, ulFlags, lpulObjType, lppUnk)
    end
    def set_search_criteria(this : IDistList*, lpRestriction : Win32cr::System::AddressBook::SRestriction*, lpContainerList : Win32cr::System::AddressBook::SBinaryArray*, ulSearchFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_search_criteria.call(this, lpRestriction, lpContainerList, ulSearchFlags)
    end
    def get_search_criteria(this : IDistList*, ulFlags : UInt32, lppRestriction : Win32cr::System::AddressBook::SRestriction**, lppContainerList : Win32cr::System::AddressBook::SBinaryArray**, lpulSearchState : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_search_criteria.call(this, ulFlags, lppRestriction, lppContainerList, lpulSearchState)
    end
    def create_entry(this : IDistList*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, ulCreateFlags : UInt32, lppMAPIPropEntry : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_entry.call(this, cbEntryID, lpEntryID, ulCreateFlags, lppMAPIPropEntry)
    end
    def copy_entries(this : IDistList*, lpEntries : Win32cr::System::AddressBook::SBinaryArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_entries.call(this, lpEntries, ulUIParam, lpProgress, ulFlags)
    end
    def delete_entries(this : IDistList*, lpEntries : Win32cr::System::AddressBook::SBinaryArray*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_entries.call(this, lpEntries, ulFlags)
    end
    def resolve_names(this : IDistList*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpAdrList : Win32cr::System::AddressBook::ADRLIST*, lpFlagList : Win32cr::System::AddressBook::FlagList*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resolve_names.call(this, lpPropTagArray, ulFlags, lpAdrList, lpFlagList)
    end

  end

  @[Extern]
  struct IMAPIFolderVtable
    getter query_interface : Proc(IMAPIFolder*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMAPIFolder*, UInt32)
    getter release : Proc(IMAPIFolder*, UInt32)
    getter get_last_error : Proc(IMAPIFolder*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IMAPIFolder*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IMAPIFolder*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IMAPIFolder*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter get_contents_table : Proc(IMAPIFolder*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_hierarchy_table : Proc(IMAPIFolder*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter open_entry : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::ENTRYID*, LibC::GUID*, UInt32, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter set_search_criteria : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SRestriction*, Win32cr::System::AddressBook::SBinaryArray*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_search_criteria : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::SRestriction**, Win32cr::System::AddressBook::SBinaryArray**, UInt32*, Win32cr::Foundation::HRESULT)
    getter create_message : Proc(IMAPIFolder*, LibC::GUID*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter copy_messages : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SBinaryArray*, LibC::GUID*, Void*, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter delete_messages : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SBinaryArray*, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter create_folder : Proc(IMAPIFolder*, UInt32, Int8*, Int8*, LibC::GUID*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter copy_folder : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::ENTRYID*, LibC::GUID*, Void*, Int8*, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter delete_folder : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::ENTRYID*, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_read_flags : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SBinaryArray*, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_message_status : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_message_status : Proc(IMAPIFolder*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter save_contents_sort : Proc(IMAPIFolder*, Win32cr::System::AddressBook::SSortOrderSet*, UInt32, Win32cr::Foundation::HRESULT)
    getter empty_folder : Proc(IMAPIFolder*, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @get_contents_table, @get_hierarchy_table, @open_entry, @set_search_criteria, @get_search_criteria, @create_message, @copy_messages, @delete_messages, @create_folder, @copy_folder, @delete_folder, @set_read_flags, @get_message_status, @set_message_status, @save_contents_sort, @empty_folder)
    end
  end

  @[Extern]
  struct IMAPIFolder
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMAPIFolderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMAPIFolder*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMAPIFolder*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMAPIFolder*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMAPIFolder*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IMAPIFolder*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IMAPIFolder*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IMAPIFolder*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IMAPIFolder*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IMAPIFolder*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IMAPIFolder*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IMAPIFolder*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IMAPIFolder*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IMAPIFolder*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IMAPIFolder*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def get_contents_table(this : IMAPIFolder*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_contents_table.call(this, ulFlags, lppTable)
    end
    def get_hierarchy_table(this : IMAPIFolder*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hierarchy_table.call(this, ulFlags, lppTable)
    end
    def open_entry(this : IMAPIFolder*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, lpInterface : LibC::GUID*, ulFlags : UInt32, lpulObjType : UInt32*, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_entry.call(this, cbEntryID, lpEntryID, lpInterface, ulFlags, lpulObjType, lppUnk)
    end
    def set_search_criteria(this : IMAPIFolder*, lpRestriction : Win32cr::System::AddressBook::SRestriction*, lpContainerList : Win32cr::System::AddressBook::SBinaryArray*, ulSearchFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_search_criteria.call(this, lpRestriction, lpContainerList, ulSearchFlags)
    end
    def get_search_criteria(this : IMAPIFolder*, ulFlags : UInt32, lppRestriction : Win32cr::System::AddressBook::SRestriction**, lppContainerList : Win32cr::System::AddressBook::SBinaryArray**, lpulSearchState : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_search_criteria.call(this, ulFlags, lppRestriction, lppContainerList, lpulSearchState)
    end
    def create_message(this : IMAPIFolder*, lpInterface : LibC::GUID*, ulFlags : UInt32, lppMessage : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_message.call(this, lpInterface, ulFlags, lppMessage)
    end
    def copy_messages(this : IMAPIFolder*, lpMsgList : Win32cr::System::AddressBook::SBinaryArray*, lpInterface : LibC::GUID*, lpDestFolder : Void*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_messages.call(this, lpMsgList, lpInterface, lpDestFolder, ulUIParam, lpProgress, ulFlags)
    end
    def delete_messages(this : IMAPIFolder*, lpMsgList : Win32cr::System::AddressBook::SBinaryArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_messages.call(this, lpMsgList, ulUIParam, lpProgress, ulFlags)
    end
    def create_folder(this : IMAPIFolder*, ulFolderType : UInt32, lpszFolderName : Int8*, lpszFolderComment : Int8*, lpInterface : LibC::GUID*, ulFlags : UInt32, lppFolder : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_folder.call(this, ulFolderType, lpszFolderName, lpszFolderComment, lpInterface, ulFlags, lppFolder)
    end
    def copy_folder(this : IMAPIFolder*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, lpInterface : LibC::GUID*, lpDestFolder : Void*, lpszNewFolderName : Int8*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_folder.call(this, cbEntryID, lpEntryID, lpInterface, lpDestFolder, lpszNewFolderName, ulUIParam, lpProgress, ulFlags)
    end
    def delete_folder(this : IMAPIFolder*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_folder.call(this, cbEntryID, lpEntryID, ulUIParam, lpProgress, ulFlags)
    end
    def set_read_flags(this : IMAPIFolder*, lpMsgList : Win32cr::System::AddressBook::SBinaryArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_read_flags.call(this, lpMsgList, ulUIParam, lpProgress, ulFlags)
    end
    def get_message_status(this : IMAPIFolder*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, ulFlags : UInt32, lpulMessageStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_message_status.call(this, cbEntryID, lpEntryID, ulFlags, lpulMessageStatus)
    end
    def set_message_status(this : IMAPIFolder*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, ulNewStatus : UInt32, ulNewStatusMask : UInt32, lpulOldStatus : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_message_status.call(this, cbEntryID, lpEntryID, ulNewStatus, ulNewStatusMask, lpulOldStatus)
    end
    def save_contents_sort(this : IMAPIFolder*, lpSortCriteria : Win32cr::System::AddressBook::SSortOrderSet*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_contents_sort.call(this, lpSortCriteria, ulFlags)
    end
    def empty_folder(this : IMAPIFolder*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.empty_folder.call(this, ulUIParam, lpProgress, ulFlags)
    end

  end

  @[Extern]
  struct IMsgStoreVtable
    getter query_interface : Proc(IMsgStore*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMsgStore*, UInt32)
    getter release : Proc(IMsgStore*, UInt32)
    getter get_last_error : Proc(IMsgStore*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IMsgStore*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IMsgStore*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IMsgStore*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IMsgStore*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IMsgStore*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IMsgStore*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IMsgStore*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IMsgStore*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IMsgStore*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IMsgStore*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter advise : Proc(IMsgStore*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter unadvise : Proc(IMsgStore*, UInt32, Win32cr::Foundation::HRESULT)
    getter compare_entry_i_ds : Proc(IMsgStore*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter open_entry : Proc(IMsgStore*, UInt32, Win32cr::System::AddressBook::ENTRYID*, LibC::GUID*, UInt32, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter set_receive_folder : Proc(IMsgStore*, Int8*, UInt32, UInt32, Win32cr::System::AddressBook::ENTRYID*, Win32cr::Foundation::HRESULT)
    getter get_receive_folder : Proc(IMsgStore*, Int8*, UInt32, UInt32*, Win32cr::System::AddressBook::ENTRYID**, Int8**, Win32cr::Foundation::HRESULT)
    getter get_receive_folder_table : Proc(IMsgStore*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter store_logoff : Proc(IMsgStore*, UInt32*, Win32cr::Foundation::HRESULT)
    getter abort_submit : Proc(IMsgStore*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_outgoing_queue : Proc(IMsgStore*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_lock_state : Proc(IMsgStore*, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter finished_msg : Proc(IMsgStore*, UInt32, UInt32, Win32cr::System::AddressBook::ENTRYID*, Win32cr::Foundation::HRESULT)
    getter notify_new_mail : Proc(IMsgStore*, Win32cr::System::AddressBook::NOTIFICATION*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @advise, @unadvise, @compare_entry_i_ds, @open_entry, @set_receive_folder, @get_receive_folder, @get_receive_folder_table, @store_logoff, @abort_submit, @get_outgoing_queue, @set_lock_state, @finished_msg, @notify_new_mail)
    end
  end

  @[Extern]
  struct IMsgStore
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMsgStoreVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMsgStore*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMsgStore*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMsgStore*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMsgStore*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IMsgStore*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IMsgStore*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IMsgStore*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IMsgStore*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IMsgStore*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IMsgStore*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IMsgStore*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IMsgStore*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IMsgStore*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IMsgStore*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def advise(this : IMsgStore*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, ulEventMask : UInt32, lpAdviseSink : Void*, lpulConnection : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.advise.call(this, cbEntryID, lpEntryID, ulEventMask, lpAdviseSink, lpulConnection)
    end
    def unadvise(this : IMsgStore*, ulConnection : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unadvise.call(this, ulConnection)
    end
    def compare_entry_i_ds(this : IMsgStore*, cbEntryID1 : UInt32, lpEntryID1 : Win32cr::System::AddressBook::ENTRYID*, cbEntryID2 : UInt32, lpEntryID2 : Win32cr::System::AddressBook::ENTRYID*, ulFlags : UInt32, lpulResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.compare_entry_i_ds.call(this, cbEntryID1, lpEntryID1, cbEntryID2, lpEntryID2, ulFlags, lpulResult)
    end
    def open_entry(this : IMsgStore*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, lpInterface : LibC::GUID*, ulFlags : UInt32, lpulObjType : UInt32*, ppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_entry.call(this, cbEntryID, lpEntryID, lpInterface, ulFlags, lpulObjType, ppUnk)
    end
    def set_receive_folder(this : IMsgStore*, lpszMessageClass : Int8*, ulFlags : UInt32, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_receive_folder.call(this, lpszMessageClass, ulFlags, cbEntryID, lpEntryID)
    end
    def get_receive_folder(this : IMsgStore*, lpszMessageClass : Int8*, ulFlags : UInt32, lpcbEntryID : UInt32*, lppEntryID : Win32cr::System::AddressBook::ENTRYID**, lppszExplicitClass : Int8**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_receive_folder.call(this, lpszMessageClass, ulFlags, lpcbEntryID, lppEntryID, lppszExplicitClass)
    end
    def get_receive_folder_table(this : IMsgStore*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_receive_folder_table.call(this, ulFlags, lppTable)
    end
    def store_logoff(this : IMsgStore*, lpulFlags : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.store_logoff.call(this, lpulFlags)
    end
    def abort_submit(this : IMsgStore*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.abort_submit.call(this, cbEntryID, lpEntryID, ulFlags)
    end
    def get_outgoing_queue(this : IMsgStore*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_outgoing_queue.call(this, ulFlags, lppTable)
    end
    def set_lock_state(this : IMsgStore*, lpMessage : Void*, ulLockState : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_lock_state.call(this, lpMessage, ulLockState)
    end
    def finished_msg(this : IMsgStore*, ulFlags : UInt32, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.finished_msg.call(this, ulFlags, cbEntryID, lpEntryID)
    end
    def notify_new_mail(this : IMsgStore*, lpNotification : Win32cr::System::AddressBook::NOTIFICATION*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_new_mail.call(this, lpNotification)
    end

  end

  @[Extern]
  struct IMessageVtable
    getter query_interface : Proc(IMessage*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMessage*, UInt32)
    getter release : Proc(IMessage*, UInt32)
    getter get_last_error : Proc(IMessage*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IMessage*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IMessage*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IMessage*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IMessage*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IMessage*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IMessage*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IMessage*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IMessage*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IMessage*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IMessage*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter get_attachment_table : Proc(IMessage*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter open_attach : Proc(IMessage*, UInt32, LibC::GUID*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_attach : Proc(IMessage*, LibC::GUID*, UInt32, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter delete_attach : Proc(IMessage*, UInt32, LibC::UIntPtrT, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_recipient_table : Proc(IMessage*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter modify_recipients : Proc(IMessage*, UInt32, Win32cr::System::AddressBook::ADRLIST*, Win32cr::Foundation::HRESULT)
    getter submit_message : Proc(IMessage*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_read_flag : Proc(IMessage*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @get_attachment_table, @open_attach, @create_attach, @delete_attach, @get_recipient_table, @modify_recipients, @submit_message, @set_read_flag)
    end
  end

  @[Extern]
  struct IMessage
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMessageVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMessage*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMessage*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMessage*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMessage*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IMessage*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IMessage*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IMessage*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IMessage*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IMessage*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IMessage*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IMessage*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IMessage*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IMessage*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IMessage*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def get_attachment_table(this : IMessage*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attachment_table.call(this, ulFlags, lppTable)
    end
    def open_attach(this : IMessage*, ulAttachmentNum : UInt32, lpInterface : LibC::GUID*, ulFlags : UInt32, lppAttach : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_attach.call(this, ulAttachmentNum, lpInterface, ulFlags, lppAttach)
    end
    def create_attach(this : IMessage*, lpInterface : LibC::GUID*, ulFlags : UInt32, lpulAttachmentNum : UInt32*, lppAttach : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_attach.call(this, lpInterface, ulFlags, lpulAttachmentNum, lppAttach)
    end
    def delete_attach(this : IMessage*, ulAttachmentNum : UInt32, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_attach.call(this, ulAttachmentNum, ulUIParam, lpProgress, ulFlags)
    end
    def get_recipient_table(this : IMessage*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_recipient_table.call(this, ulFlags, lppTable)
    end
    def modify_recipients(this : IMessage*, ulFlags : UInt32, lpMods : Win32cr::System::AddressBook::ADRLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.modify_recipients.call(this, ulFlags, lpMods)
    end
    def submit_message(this : IMessage*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.submit_message.call(this, ulFlags)
    end
    def set_read_flag(this : IMessage*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_read_flag.call(this, ulFlags)
    end

  end

  @[Extern]
  struct IAttachVtable
    getter query_interface : Proc(IAttach*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAttach*, UInt32)
    getter release : Proc(IAttach*, UInt32)
    getter get_last_error : Proc(IAttach*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IAttach*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IAttach*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IAttach*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IAttach*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IAttach*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IAttach*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IAttach*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IAttach*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IAttach*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IAttach*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names)
    end
  end

  @[Extern]
  struct IAttach
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IAttachVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAttach*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAttach*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAttach*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IAttach*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IAttach*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IAttach*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IAttach*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IAttach*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IAttach*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IAttach*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IAttach*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IAttach*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IAttach*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IAttach*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end

  end

  @[Extern]
  struct IMAPIControlVtable
    getter query_interface : Proc(IMAPIControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMAPIControl*, UInt32)
    getter release : Proc(IMAPIControl*, UInt32)
    getter get_last_error : Proc(IMAPIControl*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter activate : Proc(IMAPIControl*, UInt32, LibC::UIntPtrT, Win32cr::Foundation::HRESULT)
    getter get_state : Proc(IMAPIControl*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @activate, @get_state)
    end
  end

  @[Extern]
  struct IMAPIControl
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IMAPIControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMAPIControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMAPIControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMAPIControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IMAPIControl*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def activate(this : IMAPIControl*, ulFlags : UInt32, ulUIParam : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.activate.call(this, ulFlags, ulUIParam)
    end
    def get_state(this : IMAPIControl*, ulFlags : UInt32, lpulState : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_state.call(this, ulFlags, lpulState)
    end

  end

  @[Extern]
  struct IProviderAdminVtable
    getter query_interface : Proc(IProviderAdmin*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProviderAdmin*, UInt32)
    getter release : Proc(IProviderAdmin*, UInt32)
    getter get_last_error : Proc(IProviderAdmin*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter get_provider_table : Proc(IProviderAdmin*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_provider : Proc(IProviderAdmin*, Int8*, UInt32, Win32cr::System::AddressBook::SPropValue*, LibC::UIntPtrT, UInt32, Win32cr::System::AddressBook::MAPIUID*, Win32cr::Foundation::HRESULT)
    getter delete_provider : Proc(IProviderAdmin*, Win32cr::System::AddressBook::MAPIUID*, Win32cr::Foundation::HRESULT)
    getter open_profile_section : Proc(IProviderAdmin*, Win32cr::System::AddressBook::MAPIUID*, LibC::GUID*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @get_provider_table, @create_provider, @delete_provider, @open_profile_section)
    end
  end

  @[Extern]
  struct IProviderAdmin
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IProviderAdminVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProviderAdmin*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProviderAdmin*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProviderAdmin*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IProviderAdmin*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def get_provider_table(this : IProviderAdmin*, ulFlags : UInt32, lppTable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_provider_table.call(this, ulFlags, lppTable)
    end
    def create_provider(this : IProviderAdmin*, lpszProvider : Int8*, cValues : UInt32, lpProps : Win32cr::System::AddressBook::SPropValue*, ulUIParam : LibC::UIntPtrT, ulFlags : UInt32, lpUID : Win32cr::System::AddressBook::MAPIUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_provider.call(this, lpszProvider, cValues, lpProps, ulUIParam, ulFlags, lpUID)
    end
    def delete_provider(this : IProviderAdmin*, lpUID : Win32cr::System::AddressBook::MAPIUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_provider.call(this, lpUID)
    end
    def open_profile_section(this : IProviderAdmin*, lpUID : Win32cr::System::AddressBook::MAPIUID*, lpInterface : LibC::GUID*, ulFlags : UInt32, lppProfSect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_profile_section.call(this, lpUID, lpInterface, ulFlags, lppProfSect)
    end

  end

  @[Extern]
  struct ITableDataVtable
    getter query_interface : Proc(ITableData*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ITableData*, UInt32)
    getter release : Proc(ITableData*, UInt32)
    getter hr_get_view : Proc(ITableData*, Win32cr::System::AddressBook::SSortOrderSet*, Void*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter hr_modify_row : Proc(ITableData*, Win32cr::System::AddressBook::SRow*, Win32cr::Foundation::HRESULT)
    getter hr_delete_row : Proc(ITableData*, Win32cr::System::AddressBook::SPropValue*, Win32cr::Foundation::HRESULT)
    getter hr_query_row : Proc(ITableData*, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SRow**, UInt32*, Win32cr::Foundation::HRESULT)
    getter hr_enum_row : Proc(ITableData*, UInt32, Win32cr::System::AddressBook::SRow**, Win32cr::Foundation::HRESULT)
    getter hr_notify : Proc(ITableData*, UInt32, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::Foundation::HRESULT)
    getter hr_insert_row : Proc(ITableData*, UInt32, Win32cr::System::AddressBook::SRow*, Win32cr::Foundation::HRESULT)
    getter hr_modify_rows : Proc(ITableData*, UInt32, Win32cr::System::AddressBook::SRowSet*, Win32cr::Foundation::HRESULT)
    getter hr_delete_rows : Proc(ITableData*, UInt32, Win32cr::System::AddressBook::SRowSet*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @hr_get_view, @hr_modify_row, @hr_delete_row, @hr_query_row, @hr_enum_row, @hr_notify, @hr_insert_row, @hr_modify_rows, @hr_delete_rows)
    end
  end

  @[Extern]
  struct ITableData
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : ITableDataVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ITableData*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ITableData*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ITableData*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def hr_get_view(this : ITableData*, lpSSortOrderSet : Win32cr::System::AddressBook::SSortOrderSet*, lpfCallerRelease : Win32cr::System::AddressBook::CALLERRELEASE, ulCallerData : UInt32, lppMAPITable : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_get_view.call(this, lpSSortOrderSet, Win32cr::LibCBridge.arg(lpfCallerRelease, ::Pointer(Void)), ulCallerData, lppMAPITable)
    end
    def hr_modify_row(this : ITableData*, param0 : Win32cr::System::AddressBook::SRow*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_modify_row.call(this, param0)
    end
    def hr_delete_row(this : ITableData*, lpSPropValue : Win32cr::System::AddressBook::SPropValue*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_delete_row.call(this, lpSPropValue)
    end
    def hr_query_row(this : ITableData*, lpsPropValue : Win32cr::System::AddressBook::SPropValue*, lppSRow : Win32cr::System::AddressBook::SRow**, lpuliRow : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_query_row.call(this, lpsPropValue, lppSRow, lpuliRow)
    end
    def hr_enum_row(this : ITableData*, ulRowNumber : UInt32, lppSRow : Win32cr::System::AddressBook::SRow**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_enum_row.call(this, ulRowNumber, lppSRow)
    end
    def hr_notify(this : ITableData*, ulFlags : UInt32, cValues : UInt32, lpSPropValue : Win32cr::System::AddressBook::SPropValue*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_notify.call(this, ulFlags, cValues, lpSPropValue)
    end
    def hr_insert_row(this : ITableData*, uliRow : UInt32, lpSRow : Win32cr::System::AddressBook::SRow*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_insert_row.call(this, uliRow, lpSRow)
    end
    def hr_modify_rows(this : ITableData*, ulFlags : UInt32, lpSRowSet : Win32cr::System::AddressBook::SRowSet*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_modify_rows.call(this, ulFlags, lpSRowSet)
    end
    def hr_delete_rows(this : ITableData*, ulFlags : UInt32, lprowsetToDelete : Win32cr::System::AddressBook::SRowSet*, cRowsDeleted : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_delete_rows.call(this, ulFlags, lprowsetToDelete, cRowsDeleted)
    end

  end

  @[Extern]
  struct IPropDataVtable
    getter query_interface : Proc(IPropData*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPropData*, UInt32)
    getter release : Proc(IPropData*, UInt32)
    getter get_last_error : Proc(IPropData*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IPropData*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IPropData*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IPropData*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IPropData*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IPropData*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IPropData*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IPropData*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IPropData*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IPropData*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IPropData*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter hr_set_obj_access : Proc(IPropData*, UInt32, Win32cr::Foundation::HRESULT)
    getter hr_set_prop_access : Proc(IPropData*, Win32cr::System::AddressBook::SPropTagArray*, UInt32*, Win32cr::Foundation::HRESULT)
    getter hr_get_prop_access : Proc(IPropData*, Win32cr::System::AddressBook::SPropTagArray**, UInt32**, Win32cr::Foundation::HRESULT)
    getter hr_add_obj_props : Proc(IPropData*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @hr_set_obj_access, @hr_set_prop_access, @hr_get_prop_access, @hr_add_obj_props)
    end
  end

  @[Extern]
  struct IPropData
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IPropDataVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPropData*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPropData*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPropData*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IPropData*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IPropData*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IPropData*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IPropData*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IPropData*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IPropData*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IPropData*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IPropData*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IPropData*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IPropData*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IPropData*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def hr_set_obj_access(this : IPropData*, ulAccess : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_set_obj_access.call(this, ulAccess)
    end
    def hr_set_prop_access(this : IPropData*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, rgulAccess : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_set_prop_access.call(this, lpPropTagArray, rgulAccess)
    end
    def hr_get_prop_access(this : IPropData*, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**, lprgulAccess : UInt32**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_get_prop_access.call(this, lppPropTagArray, lprgulAccess)
    end
    def hr_add_obj_props(this : IPropData*, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lprgulAccess : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.hr_add_obj_props.call(this, lppPropTagArray, lprgulAccess)
    end

  end

  @[Extern]
  struct IAddrBookVtable
    getter query_interface : Proc(IAddrBook*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAddrBook*, UInt32)
    getter release : Proc(IAddrBook*, UInt32)
    getter get_last_error : Proc(IAddrBook*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter save_changes : Proc(IAddrBook*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_props : Proc(IAddrBook*, Win32cr::System::AddressBook::SPropTagArray*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_prop_list : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_property : Proc(IAddrBook*, UInt32, LibC::GUID*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter set_props : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::SPropValue*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter delete_props : Proc(IAddrBook*, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_to : Proc(IAddrBook*, UInt32, LibC::GUID*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter copy_props : Proc(IAddrBook*, Win32cr::System::AddressBook::SPropTagArray*, LibC::UIntPtrT, Void*, LibC::GUID*, Void*, UInt32, Win32cr::System::AddressBook::SPropProblemArray**, Win32cr::Foundation::HRESULT)
    getter get_names_from_i_ds : Proc(IAddrBook*, Win32cr::System::AddressBook::SPropTagArray**, LibC::GUID*, UInt32, UInt32*, Win32cr::System::AddressBook::MAPINAMEID***, Win32cr::Foundation::HRESULT)
    getter get_i_ds_from_names : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::MAPINAMEID**, UInt32, Win32cr::System::AddressBook::SPropTagArray**, Win32cr::Foundation::HRESULT)
    getter open_entry : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::ENTRYID*, LibC::GUID*, UInt32, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter compare_entry_i_ds : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter advise : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Void*, UInt32*, Win32cr::Foundation::HRESULT)
    getter unadvise : Proc(IAddrBook*, UInt32, Win32cr::Foundation::HRESULT)
    getter create_one_off : Proc(IAddrBook*, Int8*, Int8*, Int8*, UInt32, UInt32*, Win32cr::System::AddressBook::ENTRYID**, Win32cr::Foundation::HRESULT)
    getter new_entry : Proc(IAddrBook*, UInt32, UInt32, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32, Win32cr::System::AddressBook::ENTRYID*, UInt32*, Win32cr::System::AddressBook::ENTRYID**, Win32cr::Foundation::HRESULT)
    getter resolve_name : Proc(IAddrBook*, LibC::UIntPtrT, UInt32, Int8*, Win32cr::System::AddressBook::ADRLIST*, Win32cr::Foundation::HRESULT)
    getter address : Proc(IAddrBook*, UInt32*, Win32cr::System::AddressBook::ADRPARM*, Win32cr::System::AddressBook::ADRLIST**, Win32cr::Foundation::HRESULT)
    getter details : Proc(IAddrBook*, LibC::UIntPtrT*, Void*, Void*, UInt32, Win32cr::System::AddressBook::ENTRYID*, Void*, Void*, Int8*, UInt32, Win32cr::Foundation::HRESULT)
    getter recip_options : Proc(IAddrBook*, UInt32, UInt32, Win32cr::System::AddressBook::ADRENTRY*, Win32cr::Foundation::HRESULT)
    getter query_default_recip_opt : Proc(IAddrBook*, Int8*, UInt32, UInt32*, Win32cr::System::AddressBook::SPropValue**, Win32cr::Foundation::HRESULT)
    getter get_pab : Proc(IAddrBook*, UInt32*, Win32cr::System::AddressBook::ENTRYID**, Win32cr::Foundation::HRESULT)
    getter set_pab : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::ENTRYID*, Win32cr::Foundation::HRESULT)
    getter get_default_dir : Proc(IAddrBook*, UInt32*, Win32cr::System::AddressBook::ENTRYID**, Win32cr::Foundation::HRESULT)
    getter set_default_dir : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::ENTRYID*, Win32cr::Foundation::HRESULT)
    getter get_search_path : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::SRowSet**, Win32cr::Foundation::HRESULT)
    getter set_search_path : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::SRowSet*, Win32cr::Foundation::HRESULT)
    getter prepare_recips : Proc(IAddrBook*, UInt32, Win32cr::System::AddressBook::SPropTagArray*, Win32cr::System::AddressBook::ADRLIST*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @save_changes, @get_props, @get_prop_list, @open_property, @set_props, @delete_props, @copy_to, @copy_props, @get_names_from_i_ds, @get_i_ds_from_names, @open_entry, @compare_entry_i_ds, @advise, @unadvise, @create_one_off, @new_entry, @resolve_name, @address, @details, @recip_options, @query_default_recip_opt, @get_pab, @set_pab, @get_default_dir, @set_default_dir, @get_search_path, @set_search_path, @prepare_recips)
    end
  end

  @[Extern]
  struct IAddrBook
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IAddrBookVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAddrBook*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAddrBook*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAddrBook*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IAddrBook*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def save_changes(this : IAddrBook*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.save_changes.call(this, ulFlags)
    end
    def get_props(this : IAddrBook*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, ulFlags : UInt32, lpcValues : UInt32*, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_props.call(this, lpPropTagArray, ulFlags, lpcValues, lppPropArray)
    end
    def get_prop_list(this : IAddrBook*, ulFlags : UInt32, lppPropTagArray : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prop_list.call(this, ulFlags, lppPropTagArray)
    end
    def open_property(this : IAddrBook*, ulPropTag : UInt32, lpiid : LibC::GUID*, ulInterfaceOptions : UInt32, ulFlags : UInt32, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property.call(this, ulPropTag, lpiid, ulInterfaceOptions, ulFlags, lppUnk)
    end
    def set_props(this : IAddrBook*, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_props.call(this, cValues, lpPropArray, lppProblems)
    end
    def delete_props(this : IAddrBook*, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_props.call(this, lpPropTagArray, lppProblems)
    end
    def copy_to(this : IAddrBook*, ciidExclude : UInt32, rgiidExclude : LibC::GUID*, lpExcludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_to.call(this, ciidExclude, rgiidExclude, lpExcludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def copy_props(this : IAddrBook*, lpIncludeProps : Win32cr::System::AddressBook::SPropTagArray*, ulUIParam : LibC::UIntPtrT, lpProgress : Void*, lpInterface : LibC::GUID*, lpDestObj : Void*, ulFlags : UInt32, lppProblems : Win32cr::System::AddressBook::SPropProblemArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.copy_props.call(this, lpIncludeProps, ulUIParam, lpProgress, lpInterface, lpDestObj, ulFlags, lppProblems)
    end
    def get_names_from_i_ds(this : IAddrBook*, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**, lpPropSetGuid : LibC::GUID*, ulFlags : UInt32, lpcPropNames : UInt32*, lpppPropNames : Win32cr::System::AddressBook::MAPINAMEID***) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_names_from_i_ds.call(this, lppPropTags, lpPropSetGuid, ulFlags, lpcPropNames, lpppPropNames)
    end
    def get_i_ds_from_names(this : IAddrBook*, cPropNames : UInt32, lppPropNames : Win32cr::System::AddressBook::MAPINAMEID**, ulFlags : UInt32, lppPropTags : Win32cr::System::AddressBook::SPropTagArray**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_from_names.call(this, cPropNames, lppPropNames, ulFlags, lppPropTags)
    end
    def open_entry(this : IAddrBook*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, lpInterface : LibC::GUID*, ulFlags : UInt32, lpulObjType : UInt32*, lppUnk : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_entry.call(this, cbEntryID, lpEntryID, lpInterface, ulFlags, lpulObjType, lppUnk)
    end
    def compare_entry_i_ds(this : IAddrBook*, cbEntryID1 : UInt32, lpEntryID1 : Win32cr::System::AddressBook::ENTRYID*, cbEntryID2 : UInt32, lpEntryID2 : Win32cr::System::AddressBook::ENTRYID*, ulFlags : UInt32, lpulResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.compare_entry_i_ds.call(this, cbEntryID1, lpEntryID1, cbEntryID2, lpEntryID2, ulFlags, lpulResult)
    end
    def advise(this : IAddrBook*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, ulEventMask : UInt32, lpAdviseSink : Void*, lpulConnection : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.advise.call(this, cbEntryID, lpEntryID, ulEventMask, lpAdviseSink, lpulConnection)
    end
    def unadvise(this : IAddrBook*, ulConnection : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unadvise.call(this, ulConnection)
    end
    def create_one_off(this : IAddrBook*, lpszName : Int8*, lpszAdrType : Int8*, lpszAddress : Int8*, ulFlags : UInt32, lpcbEntryID : UInt32*, lppEntryID : Win32cr::System::AddressBook::ENTRYID**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_one_off.call(this, lpszName, lpszAdrType, lpszAddress, ulFlags, lpcbEntryID, lppEntryID)
    end
    def new_entry(this : IAddrBook*, ulUIParam : UInt32, ulFlags : UInt32, cbEIDContainer : UInt32, lpEIDContainer : Win32cr::System::AddressBook::ENTRYID*, cbEIDNewEntryTpl : UInt32, lpEIDNewEntryTpl : Win32cr::System::AddressBook::ENTRYID*, lpcbEIDNewEntry : UInt32*, lppEIDNewEntry : Win32cr::System::AddressBook::ENTRYID**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.new_entry.call(this, ulUIParam, ulFlags, cbEIDContainer, lpEIDContainer, cbEIDNewEntryTpl, lpEIDNewEntryTpl, lpcbEIDNewEntry, lppEIDNewEntry)
    end
    def resolve_name(this : IAddrBook*, ulUIParam : LibC::UIntPtrT, ulFlags : UInt32, lpszNewEntryTitle : Int8*, lpAdrList : Win32cr::System::AddressBook::ADRLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resolve_name.call(this, ulUIParam, ulFlags, lpszNewEntryTitle, lpAdrList)
    end
    def address(this : IAddrBook*, lpulUIParam : UInt32*, lpAdrParms : Win32cr::System::AddressBook::ADRPARM*, lppAdrList : Win32cr::System::AddressBook::ADRLIST**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.address.call(this, lpulUIParam, lpAdrParms, lppAdrList)
    end
    def details(this : IAddrBook*, lpulUIParam : LibC::UIntPtrT*, lpfnDismiss : Win32cr::System::AddressBook::LPFNDISMISS, lpvDismissContext : Void*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*, lpfButtonCallback : Win32cr::System::AddressBook::LPFNBUTTON, lpvButtonContext : Void*, lpszButtonText : Int8*, ulFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.details.call(this, lpulUIParam, Win32cr::LibCBridge.arg(lpfnDismiss, ::Pointer(Void)), lpvDismissContext, cbEntryID, lpEntryID, Win32cr::LibCBridge.arg(lpfButtonCallback, ::Pointer(Void)), lpvButtonContext, lpszButtonText, ulFlags)
    end
    def recip_options(this : IAddrBook*, ulUIParam : UInt32, ulFlags : UInt32, lpRecip : Win32cr::System::AddressBook::ADRENTRY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.recip_options.call(this, ulUIParam, ulFlags, lpRecip)
    end
    def query_default_recip_opt(this : IAddrBook*, lpszAdrType : Int8*, ulFlags : UInt32, lpcValues : UInt32*, lppOptions : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_default_recip_opt.call(this, lpszAdrType, ulFlags, lpcValues, lppOptions)
    end
    def get_pab(this : IAddrBook*, lpcbEntryID : UInt32*, lppEntryID : Win32cr::System::AddressBook::ENTRYID**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pab.call(this, lpcbEntryID, lppEntryID)
    end
    def set_pab(this : IAddrBook*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_pab.call(this, cbEntryID, lpEntryID)
    end
    def get_default_dir(this : IAddrBook*, lpcbEntryID : UInt32*, lppEntryID : Win32cr::System::AddressBook::ENTRYID**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_default_dir.call(this, lpcbEntryID, lppEntryID)
    end
    def set_default_dir(this : IAddrBook*, cbEntryID : UInt32, lpEntryID : Win32cr::System::AddressBook::ENTRYID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_default_dir.call(this, cbEntryID, lpEntryID)
    end
    def get_search_path(this : IAddrBook*, ulFlags : UInt32, lppSearchPath : Win32cr::System::AddressBook::SRowSet**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_search_path.call(this, ulFlags, lppSearchPath)
    end
    def set_search_path(this : IAddrBook*, ulFlags : UInt32, lpSearchPath : Win32cr::System::AddressBook::SRowSet*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_search_path.call(this, ulFlags, lpSearchPath)
    end
    def prepare_recips(this : IAddrBook*, ulFlags : UInt32, lpPropTagArray : Win32cr::System::AddressBook::SPropTagArray*, lpRecipList : Win32cr::System::AddressBook::ADRLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.prepare_recips.call(this, ulFlags, lpPropTagArray, lpRecipList)
    end

  end

  @[Extern]
  struct IWABObjectVtable
    getter query_interface : Proc(IWABObject*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWABObject*, UInt32)
    getter release : Proc(IWABObject*, UInt32)
    getter get_last_error : Proc(IWABObject*, Win32cr::Foundation::HRESULT, UInt32, Win32cr::System::AddressBook::MAPIERROR**, Win32cr::Foundation::HRESULT)
    getter allocate_buffer : Proc(IWABObject*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter allocate_more : Proc(IWABObject*, UInt32, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter free_buffer : Proc(IWABObject*, Void*, Win32cr::Foundation::HRESULT)
    getter backup : Proc(IWABObject*, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter import : Proc(IWABObject*, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter find : Proc(IWABObject*, Void*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter v_card_display : Proc(IWABObject*, Void*, Win32cr::Foundation::HWND, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter ldap_url : Proc(IWABObject*, Void*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::PSTR, Void**, Win32cr::Foundation::HRESULT)
    getter v_card_create : Proc(IWABObject*, Void*, UInt32, Win32cr::Foundation::PSTR, Void*, Win32cr::Foundation::HRESULT)
    getter v_card_retrieve : Proc(IWABObject*, Void*, UInt32, Win32cr::Foundation::PSTR, Void**, Win32cr::Foundation::HRESULT)
    getter get_me : Proc(IWABObject*, Void*, UInt32, UInt32*, Win32cr::System::AddressBook::SBinary*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter set_me : Proc(IWABObject*, Void*, UInt32, Win32cr::System::AddressBook::SBinary, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_last_error, @allocate_buffer, @allocate_more, @free_buffer, @backup, @import, @find, @v_card_display, @ldap_url, @v_card_create, @v_card_retrieve, @get_me, @set_me)
    end
  end

  @[Extern]
  struct IWABObject
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IWABObjectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWABObject*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWABObject*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWABObject*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_last_error(this : IWABObject*, hResult : Win32cr::Foundation::HRESULT, ulFlags : UInt32, lppMAPIError : Win32cr::System::AddressBook::MAPIERROR**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_last_error.call(this, hResult, ulFlags, lppMAPIError)
    end
    def allocate_buffer(this : IWABObject*, cbSize : UInt32, lppBuffer : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.allocate_buffer.call(this, cbSize, lppBuffer)
    end
    def allocate_more(this : IWABObject*, cbSize : UInt32, lpObject : Void*, lppBuffer : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.allocate_more.call(this, cbSize, lpObject, lppBuffer)
    end
    def free_buffer(this : IWABObject*, lpBuffer : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.free_buffer.call(this, lpBuffer)
    end
    def backup(this : IWABObject*, lpFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.backup.call(this, lpFileName)
    end
    def import(this : IWABObject*, lpWIP : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.import.call(this, lpWIP)
    end
    def find(this : IWABObject*, lpIAB : Void*, hWnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.find.call(this, lpIAB, hWnd)
    end
    def v_card_display(this : IWABObject*, lpIAB : Void*, hWnd : Win32cr::Foundation::HWND, lpszFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.v_card_display.call(this, lpIAB, hWnd, lpszFileName)
    end
    def ldap_url(this : IWABObject*, lpIAB : Void*, hWnd : Win32cr::Foundation::HWND, ulFlags : UInt32, lpszURL : Win32cr::Foundation::PSTR, lppMailUser : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.ldap_url.call(this, lpIAB, hWnd, ulFlags, lpszURL, lppMailUser)
    end
    def v_card_create(this : IWABObject*, lpIAB : Void*, ulFlags : UInt32, lpszVCard : Win32cr::Foundation::PSTR, lpMailUser : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.v_card_create.call(this, lpIAB, ulFlags, lpszVCard, lpMailUser)
    end
    def v_card_retrieve(this : IWABObject*, lpIAB : Void*, ulFlags : UInt32, lpszVCard : Win32cr::Foundation::PSTR, lppMailUser : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.v_card_retrieve.call(this, lpIAB, ulFlags, lpszVCard, lppMailUser)
    end
    def get_me(this : IWABObject*, lpIAB : Void*, ulFlags : UInt32, lpdwAction : UInt32*, lpsbEID : Win32cr::System::AddressBook::SBinary*, hwnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_me.call(this, lpIAB, ulFlags, lpdwAction, lpsbEID, hwnd)
    end
    def set_me(this : IWABObject*, lpIAB : Void*, ulFlags : UInt32, sbEID : Win32cr::System::AddressBook::SBinary, hwnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_me.call(this, lpIAB, ulFlags, sbEID, hwnd)
    end

  end

  @[Extern]
  struct IWABExtInitVtable
    getter query_interface : Proc(IWABExtInit*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWABExtInit*, UInt32)
    getter release : Proc(IWABExtInit*, UInt32)
    getter initialize__ : Proc(IWABExtInit*, Win32cr::System::AddressBook::WABEXTDISPLAY*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__)
    end
  end

  @[Extern]
  struct IWABExtInit
    GUID = LibC::GUID.new(0xea22ebf0_u32, 0x87a4_u16, 0x11d1_u16, StaticArray[0x9a_u8, 0xcf_u8, 0x0_u8, 0xa0_u8, 0xc9_u8, 0x1f_u8, 0x9c_u8, 0x8b_u8])
    getter lpVtbl : IWABExtInitVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWABExtInit*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWABExtInit*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWABExtInit*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IWABExtInit*, lpWABExtDisplay : Win32cr::System::AddressBook::WABEXTDISPLAY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, lpWABExtDisplay)
    end

  end

  def createTable(lpInterface : LibC::GUID*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpAllocateMore : Win32cr::System::AddressBook::LPALLOCATEMORE, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, lpvReserved : Void*, ulTableType : UInt32, ulPropTagIndexColumn : UInt32, lpSPropTagArrayColumns : Win32cr::System::AddressBook::SPropTagArray*, lppTableData : Void**) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateTable(lpInterface, lpAllocateBuffer, lpAllocateMore, lpFreeBuffer, lpvReserved, ulTableType, ulPropTagIndexColumn, lpSPropTagArrayColumns, lppTableData), "rtm.dll"
    {% end %}
  end

  def createIProp(lpInterface : LibC::GUID*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpAllocateMore : Win32cr::System::AddressBook::LPALLOCATEMORE, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, lpvReserved : Void*, lppPropData : Void**) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateIProp(lpInterface, lpAllocateBuffer, lpAllocateMore, lpFreeBuffer, lpvReserved, lppPropData), "mapi32.dll"
    {% end %}
  end

  def mAPIInitIdle(lpvReserved : Void*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MAPIInitIdle(lpvReserved), "mapi32.dll"
    {% end %}
  end

  def mAPIDeinitIdle : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MAPIDeinitIdle, "mapi32.dll"
    {% end %}
  end

  def ftgRegisterIdleRoutine(lpfnIdle : Win32cr::System::AddressBook::PFNIDLE, lpvIdleParam : Void*, priIdle : Int16, csecIdle : UInt32, iroIdle : UInt16) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FtgRegisterIdleRoutine(lpfnIdle, lpvIdleParam, priIdle, csecIdle, iroIdle), "mapi32.dll"
    {% end %}
  end

  def deregisterIdleRoutine(ftg : Void*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DeregisterIdleRoutine(ftg), "mapi32.dll"
    {% end %}
  end

  def enableIdleRoutine(ftg : Void*, fEnable : Win32cr::Foundation::BOOL) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnableIdleRoutine(ftg, fEnable), "mapi32.dll"
    {% end %}
  end

  def changeIdleRoutine(ftg : Void*, lpfnIdle : Win32cr::System::AddressBook::PFNIDLE, lpvIdleParam : Void*, priIdle : Int16, csecIdle : UInt32, iroIdle : UInt16, ircIdle : UInt16) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ChangeIdleRoutine(ftg, lpfnIdle, lpvIdleParam, priIdle, csecIdle, iroIdle, ircIdle), "mapi32.dll"
    {% end %}
  end

  def mAPIGetDefaultMalloc : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MAPIGetDefaultMalloc, "mapi32.dll"
    {% end %}
  end

  def openStreamOnFile(lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, ulFlags : UInt32, lpszFileName : Int8*, lpszPrefix : Int8*, lppStream : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenStreamOnFile(lpAllocateBuffer, lpFreeBuffer, ulFlags, lpszFileName, lpszPrefix, lppStream), "mapi32.dll"
    {% end %}
  end

  def propCopyMore(lpSPropValueDest : Win32cr::System::AddressBook::SPropValue*, lpSPropValueSrc : Win32cr::System::AddressBook::SPropValue*, lpfAllocMore : Win32cr::System::AddressBook::LPALLOCATEMORE, lpvObject : Void*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PropCopyMore(lpSPropValueDest, lpSPropValueSrc, lpfAllocMore, lpvObject), "mapi32.dll"
    {% end %}
  end

  def ulPropSize(lpSPropValue : Win32cr::System::AddressBook::SPropValue*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UlPropSize(lpSPropValue), "mapi32.dll"
    {% end %}
  end

  def fEqualNames(lpName1 : Win32cr::System::AddressBook::MAPINAMEID*, lpName2 : Win32cr::System::AddressBook::MAPINAMEID*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FEqualNames(lpName1, lpName2), "mapi32.dll"
    {% end %}
  end

  def fPropContainsProp(lpSPropValueDst : Win32cr::System::AddressBook::SPropValue*, lpSPropValueSrc : Win32cr::System::AddressBook::SPropValue*, ulFuzzyLevel : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FPropContainsProp(lpSPropValueDst, lpSPropValueSrc, ulFuzzyLevel), "mapi32.dll"
    {% end %}
  end

  def fPropCompareProp(lpSPropValue1 : Win32cr::System::AddressBook::SPropValue*, ulRelOp : UInt32, lpSPropValue2 : Win32cr::System::AddressBook::SPropValue*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FPropCompareProp(lpSPropValue1, ulRelOp, lpSPropValue2), "mapi32.dll"
    {% end %}
  end

  def lPropCompareProp(lpSPropValueA : Win32cr::System::AddressBook::SPropValue*, lpSPropValueB : Win32cr::System::AddressBook::SPropValue*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LPropCompareProp(lpSPropValueA, lpSPropValueB), "mapi32.dll"
    {% end %}
  end

  def hrAddColumns(lptbl : Void*, lpproptagColumnsNew : Win32cr::System::AddressBook::SPropTagArray*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrAddColumns(lptbl, lpproptagColumnsNew, lpAllocateBuffer, lpFreeBuffer), "mapi32.dll"
    {% end %}
  end

  def hrAddColumnsEx(lptbl : Void*, lpproptagColumnsNew : Win32cr::System::AddressBook::SPropTagArray*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, lpfnFilterColumns : LibC::IntPtrT) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrAddColumnsEx(lptbl, lpproptagColumnsNew, lpAllocateBuffer, lpFreeBuffer, lpfnFilterColumns), "mapi32.dll"
    {% end %}
  end

  def hrAllocAdviseSink(lpfnCallback : Win32cr::System::AddressBook::LPNOTIFCALLBACK, lpvContext : Void*, lppAdviseSink : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrAllocAdviseSink(lpfnCallback, lpvContext, lppAdviseSink), "mapi32.dll"
    {% end %}
  end

  def hrThisThreadAdviseSink(lpAdviseSink : Void*, lppAdviseSink : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrThisThreadAdviseSink(lpAdviseSink, lppAdviseSink), "mapi32.dll"
    {% end %}
  end

  def hrDispatchNotifications(ulFlags : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrDispatchNotifications(ulFlags), "mapi32.dll"
    {% end %}
  end

  def buildDisplayTable(lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpAllocateMore : Win32cr::System::AddressBook::LPALLOCATEMORE, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, lpMalloc : Void*, hInstance : Win32cr::Foundation::HINSTANCE, cPages : UInt32, lpPage : Win32cr::System::AddressBook::DTPAGE*, ulFlags : UInt32, lppTable : Void**, lppTblData : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BuildDisplayTable(lpAllocateBuffer, lpAllocateMore, lpFreeBuffer, lpMalloc, hInstance, cPages, lpPage, ulFlags, lppTable, lppTblData), "mapi32.dll"
    {% end %}
  end

  def scCountNotifications(cNotifications : Int32, lpNotifications : Win32cr::System::AddressBook::NOTIFICATION*, lpcb : UInt32*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScCountNotifications(cNotifications, lpNotifications, lpcb), "mapi32.dll"
    {% end %}
  end

  def scCopyNotifications(cNotification : Int32, lpNotifications : Win32cr::System::AddressBook::NOTIFICATION*, lpvDst : Void*, lpcb : UInt32*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScCopyNotifications(cNotification, lpNotifications, lpvDst, lpcb), "mapi32.dll"
    {% end %}
  end

  def scRelocNotifications(cNotification : Int32, lpNotifications : Win32cr::System::AddressBook::NOTIFICATION*, lpvBaseOld : Void*, lpvBaseNew : Void*, lpcb : UInt32*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScRelocNotifications(cNotification, lpNotifications, lpvBaseOld, lpvBaseNew, lpcb), "mapi32.dll"
    {% end %}
  end

  def scCountProps(cValues : Int32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lpcb : UInt32*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScCountProps(cValues, lpPropArray, lpcb), "mapi32.dll"
    {% end %}
  end

  def lpValFindProp(ulPropTag : UInt32, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*) : Win32cr::System::AddressBook::SPropValue*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LpValFindProp(ulPropTag, cValues, lpPropArray), "mapi32.dll"
    {% end %}
  end

  def scCopyProps(cValues : Int32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lpvDst : Void*, lpcb : UInt32*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScCopyProps(cValues, lpPropArray, lpvDst, lpcb), "mapi32.dll"
    {% end %}
  end

  def scRelocProps(cValues : Int32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lpvBaseOld : Void*, lpvBaseNew : Void*, lpcb : UInt32*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScRelocProps(cValues, lpPropArray, lpvBaseOld, lpvBaseNew, lpcb), "mapi32.dll"
    {% end %}
  end

  def scDupPropset(cValues : Int32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScDupPropset(cValues, lpPropArray, lpAllocateBuffer, lppPropArray), "mapi32.dll"
    {% end %}
  end

  def ulAddRef(lpunk : Void*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UlAddRef(lpunk), "mapi32.dll"
    {% end %}
  end

  def ulRelease(lpunk : Void*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UlRelease(lpunk), "mapi32.dll"
    {% end %}
  end

  def hrGetOneProp(lpMapiProp : Void*, ulPropTag : UInt32, lppProp : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrGetOneProp(lpMapiProp, ulPropTag, lppProp), "mapi32.dll"
    {% end %}
  end

  def hrSetOneProp(lpMapiProp : Void*, lpProp : Win32cr::System::AddressBook::SPropValue*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrSetOneProp(lpMapiProp, lpProp), "mapi32.dll"
    {% end %}
  end

  def fPropExists(lpMapiProp : Void*, ulPropTag : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FPropExists(lpMapiProp, ulPropTag), "mapi32.dll"
    {% end %}
  end

  def ppropFindProp(lpPropArray : Win32cr::System::AddressBook::SPropValue*, cValues : UInt32, ulPropTag : UInt32) : Win32cr::System::AddressBook::SPropValue*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PpropFindProp(lpPropArray, cValues, ulPropTag), "mapi32.dll"
    {% end %}
  end

  def freePadrlist(lpAdrlist : Win32cr::System::AddressBook::ADRLIST*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FreePadrlist(lpAdrlist), "mapi32.dll"
    {% end %}
  end

  def freeProws(lpRows : Win32cr::System::AddressBook::SRowSet*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FreeProws(lpRows), "mapi32.dll"
    {% end %}
  end

  def hrQueryAllRows(lpTable : Void*, lpPropTags : Win32cr::System::AddressBook::SPropTagArray*, lpRestriction : Win32cr::System::AddressBook::SRestriction*, lpSortOrderSet : Win32cr::System::AddressBook::SSortOrderSet*, crowsMax : Int32, lppRows : Win32cr::System::AddressBook::SRowSet**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrQueryAllRows(lpTable, lpPropTags, lpRestriction, lpSortOrderSet, crowsMax, lppRows), "mapi32.dll"
    {% end %}
  end

  def szFindCh(lpsz : Int8*, ch : UInt16) : Int8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SzFindCh(lpsz, ch), "mapi32.dll"
    {% end %}
  end

  def szFindLastCh(lpsz : Int8*, ch : UInt16) : Int8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SzFindLastCh(lpsz, ch), "mapi32.dll"
    {% end %}
  end

  def szFindSz(lpsz : Int8*, lpszKey : Int8*) : Int8*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SzFindSz(lpsz, lpszKey), "mapi32.dll"
    {% end %}
  end

  def uFromSz(lpsz : Int8*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UFromSz(lpsz), "mapi32.dll"
    {% end %}
  end

  def scUNCFromLocalPath(lpszLocal : Win32cr::Foundation::PSTR, lpszUNC : Win32cr::Foundation::PSTR, cchUNC : UInt32) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScUNCFromLocalPath(lpszLocal, lpszUNC, cchUNC), "mapi32.dll"
    {% end %}
  end

  def scLocalPathFromUNC(lpszUNC : Win32cr::Foundation::PSTR, lpszLocal : Win32cr::Foundation::PSTR, cchLocal : UInt32) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScLocalPathFromUNC(lpszUNC, lpszLocal, cchLocal), "mapi32.dll"
    {% end %}
  end

  def ftAddFt(ftAddend1 : Win32cr::Foundation::FILETIME, ftAddend2 : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::FILETIME
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FtAddFt(ftAddend1, ftAddend2), "mapi32.dll"
    {% end %}
  end

  def ftMulDwDw(ftMultiplicand : UInt32, ftMultiplier : UInt32) : Win32cr::Foundation::FILETIME
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FtMulDwDw(ftMultiplicand, ftMultiplier), "mapi32.dll"
    {% end %}
  end

  def ftMulDw(ftMultiplier : UInt32, ftMultiplicand : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::FILETIME
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FtMulDw(ftMultiplier, ftMultiplicand), "mapi32.dll"
    {% end %}
  end

  def ftSubFt(ftMinuend : Win32cr::Foundation::FILETIME, ftSubtrahend : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::FILETIME
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FtSubFt(ftMinuend, ftSubtrahend), "mapi32.dll"
    {% end %}
  end

  def ftNegFt(ft : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::FILETIME
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FtNegFt(ft), "mapi32.dll"
    {% end %}
  end

  def scCreateConversationIndex(cbParent : UInt32, lpbParent : UInt8*, lpcbConvIndex : UInt32*, lppbConvIndex : UInt8**) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScCreateConversationIndex(cbParent, lpbParent, lpcbConvIndex, lppbConvIndex), "mapi32.dll"
    {% end %}
  end

  def wrapStoreEntryID(ulFlags : UInt32, lpszDLLName : Int8*, cbOrigEntry : UInt32, lpOrigEntry : Win32cr::System::AddressBook::ENTRYID*, lpcbWrappedEntry : UInt32*, lppWrappedEntry : Win32cr::System::AddressBook::ENTRYID**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WrapStoreEntryID(ulFlags, lpszDLLName, cbOrigEntry, lpOrigEntry, lpcbWrappedEntry, lppWrappedEntry), "mapi32.dll"
    {% end %}
  end

  def rTFSync(lpMessage : Void*, ulFlags : UInt32, lpfMessageUpdated : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RTFSync(lpMessage, ulFlags, lpfMessageUpdated), "mapi32.dll"
    {% end %}
  end

  def wrapCompressedRTFStream(lpCompressedRTFStream : Void*, ulFlags : UInt32, lpUncompressedRTFStream : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WrapCompressedRTFStream(lpCompressedRTFStream, ulFlags, lpUncompressedRTFStream), "mapi32.dll"
    {% end %}
  end

  def hrIStorageFromStream(lpUnkIn : Void*, lpInterface : LibC::GUID*, ulFlags : UInt32, lppStorageOut : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HrIStorageFromStream(lpUnkIn, lpInterface, ulFlags, lppStorageOut), "mapi32.dll"
    {% end %}
  end

  def scInitMapiUtil(ulFlags : UInt32) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ScInitMapiUtil(ulFlags), "mapi32.dll"
    {% end %}
  end

  def deinitMapiUtil : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DeinitMapiUtil, "mapi32.dll"
    {% end %}
  end

  @[Link("rtm")]
  @[Link("mapi32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun CreateTable(lpInterface : LibC::GUID*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpAllocateMore : Win32cr::System::AddressBook::LPALLOCATEMORE, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, lpvReserved : Void*, ulTableType : UInt32, ulPropTagIndexColumn : UInt32, lpSPropTagArrayColumns : Win32cr::System::AddressBook::SPropTagArray*, lppTableData : Void**) : Int32

    # :nodoc:
    fun CreateIProp(lpInterface : LibC::GUID*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpAllocateMore : Win32cr::System::AddressBook::LPALLOCATEMORE, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, lpvReserved : Void*, lppPropData : Void**) : Int32

    # :nodoc:
    fun MAPIInitIdle(lpvReserved : Void*) : Int32

    # :nodoc:
    fun MAPIDeinitIdle : Void

    # :nodoc:
    fun FtgRegisterIdleRoutine(lpfnIdle : Win32cr::System::AddressBook::PFNIDLE, lpvIdleParam : Void*, priIdle : Int16, csecIdle : UInt32, iroIdle : UInt16) : Void*

    # :nodoc:
    fun DeregisterIdleRoutine(ftg : Void*) : Void

    # :nodoc:
    fun EnableIdleRoutine(ftg : Void*, fEnable : Win32cr::Foundation::BOOL) : Void

    # :nodoc:
    fun ChangeIdleRoutine(ftg : Void*, lpfnIdle : Win32cr::System::AddressBook::PFNIDLE, lpvIdleParam : Void*, priIdle : Int16, csecIdle : UInt32, iroIdle : UInt16, ircIdle : UInt16) : Void

    # :nodoc:
    fun MAPIGetDefaultMalloc : Void*

    # :nodoc:
    fun OpenStreamOnFile(lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, ulFlags : UInt32, lpszFileName : Int8*, lpszPrefix : Int8*, lppStream : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun PropCopyMore(lpSPropValueDest : Win32cr::System::AddressBook::SPropValue*, lpSPropValueSrc : Win32cr::System::AddressBook::SPropValue*, lpfAllocMore : Win32cr::System::AddressBook::LPALLOCATEMORE, lpvObject : Void*) : Int32

    # :nodoc:
    fun UlPropSize(lpSPropValue : Win32cr::System::AddressBook::SPropValue*) : UInt32

    # :nodoc:
    fun FEqualNames(lpName1 : Win32cr::System::AddressBook::MAPINAMEID*, lpName2 : Win32cr::System::AddressBook::MAPINAMEID*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun FPropContainsProp(lpSPropValueDst : Win32cr::System::AddressBook::SPropValue*, lpSPropValueSrc : Win32cr::System::AddressBook::SPropValue*, ulFuzzyLevel : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun FPropCompareProp(lpSPropValue1 : Win32cr::System::AddressBook::SPropValue*, ulRelOp : UInt32, lpSPropValue2 : Win32cr::System::AddressBook::SPropValue*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun LPropCompareProp(lpSPropValueA : Win32cr::System::AddressBook::SPropValue*, lpSPropValueB : Win32cr::System::AddressBook::SPropValue*) : Int32

    # :nodoc:
    fun HrAddColumns(lptbl : Void*, lpproptagColumnsNew : Win32cr::System::AddressBook::SPropTagArray*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HrAddColumnsEx(lptbl : Void*, lpproptagColumnsNew : Win32cr::System::AddressBook::SPropTagArray*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, lpfnFilterColumns : LibC::IntPtrT) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HrAllocAdviseSink(lpfnCallback : Win32cr::System::AddressBook::LPNOTIFCALLBACK, lpvContext : Void*, lppAdviseSink : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HrThisThreadAdviseSink(lpAdviseSink : Void*, lppAdviseSink : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HrDispatchNotifications(ulFlags : UInt32) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun BuildDisplayTable(lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lpAllocateMore : Win32cr::System::AddressBook::LPALLOCATEMORE, lpFreeBuffer : Win32cr::System::AddressBook::LPFREEBUFFER, lpMalloc : Void*, hInstance : Win32cr::Foundation::HINSTANCE, cPages : UInt32, lpPage : Win32cr::System::AddressBook::DTPAGE*, ulFlags : UInt32, lppTable : Void**, lppTblData : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun ScCountNotifications(cNotifications : Int32, lpNotifications : Win32cr::System::AddressBook::NOTIFICATION*, lpcb : UInt32*) : Int32

    # :nodoc:
    fun ScCopyNotifications(cNotification : Int32, lpNotifications : Win32cr::System::AddressBook::NOTIFICATION*, lpvDst : Void*, lpcb : UInt32*) : Int32

    # :nodoc:
    fun ScRelocNotifications(cNotification : Int32, lpNotifications : Win32cr::System::AddressBook::NOTIFICATION*, lpvBaseOld : Void*, lpvBaseNew : Void*, lpcb : UInt32*) : Int32

    # :nodoc:
    fun ScCountProps(cValues : Int32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lpcb : UInt32*) : Int32

    # :nodoc:
    fun LpValFindProp(ulPropTag : UInt32, cValues : UInt32, lpPropArray : Win32cr::System::AddressBook::SPropValue*) : Win32cr::System::AddressBook::SPropValue*

    # :nodoc:
    fun ScCopyProps(cValues : Int32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lpvDst : Void*, lpcb : UInt32*) : Int32

    # :nodoc:
    fun ScRelocProps(cValues : Int32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lpvBaseOld : Void*, lpvBaseNew : Void*, lpcb : UInt32*) : Int32

    # :nodoc:
    fun ScDupPropset(cValues : Int32, lpPropArray : Win32cr::System::AddressBook::SPropValue*, lpAllocateBuffer : Win32cr::System::AddressBook::LPALLOCATEBUFFER, lppPropArray : Win32cr::System::AddressBook::SPropValue**) : Int32

    # :nodoc:
    fun UlAddRef(lpunk : Void*) : UInt32

    # :nodoc:
    fun UlRelease(lpunk : Void*) : UInt32

    # :nodoc:
    fun HrGetOneProp(lpMapiProp : Void*, ulPropTag : UInt32, lppProp : Win32cr::System::AddressBook::SPropValue**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HrSetOneProp(lpMapiProp : Void*, lpProp : Win32cr::System::AddressBook::SPropValue*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun FPropExists(lpMapiProp : Void*, ulPropTag : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun PpropFindProp(lpPropArray : Win32cr::System::AddressBook::SPropValue*, cValues : UInt32, ulPropTag : UInt32) : Win32cr::System::AddressBook::SPropValue*

    # :nodoc:
    fun FreePadrlist(lpAdrlist : Win32cr::System::AddressBook::ADRLIST*) : Void

    # :nodoc:
    fun FreeProws(lpRows : Win32cr::System::AddressBook::SRowSet*) : Void

    # :nodoc:
    fun HrQueryAllRows(lpTable : Void*, lpPropTags : Win32cr::System::AddressBook::SPropTagArray*, lpRestriction : Win32cr::System::AddressBook::SRestriction*, lpSortOrderSet : Win32cr::System::AddressBook::SSortOrderSet*, crowsMax : Int32, lppRows : Win32cr::System::AddressBook::SRowSet**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun SzFindCh(lpsz : Int8*, ch : UInt16) : Int8*

    # :nodoc:
    fun SzFindLastCh(lpsz : Int8*, ch : UInt16) : Int8*

    # :nodoc:
    fun SzFindSz(lpsz : Int8*, lpszKey : Int8*) : Int8*

    # :nodoc:
    fun UFromSz(lpsz : Int8*) : UInt32

    # :nodoc:
    fun ScUNCFromLocalPath(lpszLocal : Win32cr::Foundation::PSTR, lpszUNC : Win32cr::Foundation::PSTR, cchUNC : UInt32) : Int32

    # :nodoc:
    fun ScLocalPathFromUNC(lpszUNC : Win32cr::Foundation::PSTR, lpszLocal : Win32cr::Foundation::PSTR, cchLocal : UInt32) : Int32

    # :nodoc:
    fun FtAddFt(ftAddend1 : Win32cr::Foundation::FILETIME, ftAddend2 : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::FILETIME

    # :nodoc:
    fun FtMulDwDw(ftMultiplicand : UInt32, ftMultiplier : UInt32) : Win32cr::Foundation::FILETIME

    # :nodoc:
    fun FtMulDw(ftMultiplier : UInt32, ftMultiplicand : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::FILETIME

    # :nodoc:
    fun FtSubFt(ftMinuend : Win32cr::Foundation::FILETIME, ftSubtrahend : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::FILETIME

    # :nodoc:
    fun FtNegFt(ft : Win32cr::Foundation::FILETIME) : Win32cr::Foundation::FILETIME

    # :nodoc:
    fun ScCreateConversationIndex(cbParent : UInt32, lpbParent : UInt8*, lpcbConvIndex : UInt32*, lppbConvIndex : UInt8**) : Int32

    # :nodoc:
    fun WrapStoreEntryID(ulFlags : UInt32, lpszDLLName : Int8*, cbOrigEntry : UInt32, lpOrigEntry : Win32cr::System::AddressBook::ENTRYID*, lpcbWrappedEntry : UInt32*, lppWrappedEntry : Win32cr::System::AddressBook::ENTRYID**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun RTFSync(lpMessage : Void*, ulFlags : UInt32, lpfMessageUpdated : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun WrapCompressedRTFStream(lpCompressedRTFStream : Void*, ulFlags : UInt32, lpUncompressedRTFStream : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HrIStorageFromStream(lpUnkIn : Void*, lpInterface : LibC::GUID*, ulFlags : UInt32, lppStorageOut : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun ScInitMapiUtil(ulFlags : UInt32) : Int32

    # :nodoc:
    fun DeinitMapiUtil : Void

  end
  {% end %}
end