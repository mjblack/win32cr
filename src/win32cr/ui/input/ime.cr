require "./../../foundation.cr"
require "./../../graphics/gdi.cr"
require "./../../system/com.cr"
require "./../windows_and_messaging.cr"
require "./keyboard_and_mouse.cr"
require "./../../libc_bridge.cr"

module Win32cr::UI::Input::Ime
  extend self
  alias HIMC = Void*
  alias HIMCC = Void*
  alias IMCENUMPROC = Proc(Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::LPARAM, Win32cr::Foundation::BOOL)

  alias REGISTERWORDENUMPROCA = Proc(Win32cr::Foundation::PSTR, UInt32, Win32cr::Foundation::PSTR, Void*, Int32)

  alias REGISTERWORDENUMPROCW = Proc(Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Void*, Int32)

  alias PFNLOG = Proc(Win32cr::UI::Input::Ime::IMEDP*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::BOOL)

  alias Fpcreateifecommoninstancetype = Proc(Void**, Win32cr::Foundation::HRESULT)

  alias Fpcreateifelanguageinstancetype = Proc(LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)

  alias Fpcreateifedictionaryinstancetype = Proc(Void**, Win32cr::Foundation::HRESULT)

  CATID_MSIME_IImePadApplet_VER7 = LibC::GUID.new(0x4a0f8e31_u32, 0xc3ee_u16, 0x11d1_u16, StaticArray[0xaf_u8, 0xef_u8, 0x0_u8, 0x80_u8, 0x5f_u8, 0xc_u8, 0x8b_u8, 0x6d_u8])
  CATID_MSIME_IImePadApplet_VER80 = LibC::GUID.new(0x56f7a792_u32, 0xfef1_u16, 0x11d3_u16, StaticArray[0x84_u8, 0x63_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x7a_u8, 0x6_u8, 0xe5_u8])
  CATID_MSIME_IImePadApplet_VER81 = LibC::GUID.new(0x656520b0_u32, 0xbb88_u16, 0x11d4_u16, StaticArray[0x84_u8, 0xc0_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x7a_u8, 0x6_u8, 0xe5_u8])
  CATID_MSIME_IImePadApplet900 = LibC::GUID.new(0xfaae51bf_u32, 0x5e5b_u16, 0x4a1d_u16, StaticArray[0x8d_u8, 0xe1_u8, 0x17_u8, 0xc1_u8, 0xd9_u8, 0xe1_u8, 0x72_u8, 0x8d_u8])
  CATID_MSIME_IImePadApplet1000 = LibC::GUID.new(0xe081e1d6_u32, 0x2389_u16, 0x43cb_u16, StaticArray[0xb6_u8, 0x6f_u8, 0x60_u8, 0x9f_u8, 0x82_u8, 0x3d_u8, 0x9f_u8, 0x9c_u8])
  CATID_MSIME_IImePadApplet1200 = LibC::GUID.new(0xa47fb5fc_u32, 0x7d15_u16, 0x4223_u16, StaticArray[0xa7_u8, 0x89_u8, 0xb7_u8, 0x81_u8, 0xbf_u8, 0x9a_u8, 0xe6_u8, 0x67_u8])
  CATID_MSIME_IImePadApplet = LibC::GUID.new(0x7566cad1_u32, 0x4ec9_u16, 0x4478_u16, StaticArray[0x9f_u8, 0xe9_u8, 0x8e_u8, 0xd7_u8, 0x66_u8, 0x61_u8, 0x9e_u8, 0xdf_u8])
  FEID_NONE = 0_u32
  FEID_CHINESE_TRADITIONAL = 1_u32
  FEID_CHINESE_SIMPLIFIED = 2_u32
  FEID_CHINESE_HONGKONG = 3_u32
  FEID_CHINESE_SINGAPORE = 4_u32
  FEID_JAPANESE = 5_u32
  FEID_KOREAN = 6_u32
  FEID_KOREAN_JOHAB = 7_u32
  INFOMASK_NONE = 0_u32
  INFOMASK_QUERY_CAND = 1_u32
  INFOMASK_APPLY_CAND = 2_u32
  INFOMASK_APPLY_CAND_EX = 4_u32
  INFOMASK_STRING_FIX = 65536_u32
  INFOMASK_HIDE_CAND = 131072_u32
  INFOMASK_BLOCK_CAND = 262144_u32
  IMEFAREASTINFO_TYPE_DEFAULT = 0_u32
  IMEFAREASTINFO_TYPE_READING = 1_u32
  IMEFAREASTINFO_TYPE_COMMENT = 2_u32
  IMEFAREASTINFO_TYPE_COSTTIME = 3_u32
  CHARINFO_APPLETID_MASK = 4278190080_u32
  CHARINFO_FEID_MASK = 15728640_u32
  CHARINFO_CHARID_MASK = 65535_u32
  MAX_APPLETTITLE = 64_u32
  MAX_FONTFACE = 32_u32
  IPACFG_NONE = 0_i32
  IPACFG_PROPERTY = 1_i32
  IPACFG_HELP = 2_i32
  IPACFG_TITLE = 65536_i32
  IPACFG_TITLEFONTFACE = 131072_i32
  IPACFG_CATEGORY = 262144_i32
  IPACFG_LANG = 16_i32
  IPACID_NONE = 0_u32
  IPACID_SOFTKEY = 1_u32
  IPACID_HANDWRITING = 2_u32
  IPACID_STROKESEARCH = 3_u32
  IPACID_RADICALSEARCH = 4_u32
  IPACID_SYMBOLSEARCH = 5_u32
  IPACID_VOICE = 6_u32
  IPACID_EPWING = 7_u32
  IPACID_OCR = 8_u32
  IPACID_CHARLIST = 9_u32
  IPACID_USER = 256_u32
  IMEPADREQ_FIRST = 4096_u32
  IMEPADREQ_INSERTSTRINGCANDIDATE = 4098_u32
  IMEPADREQ_INSERTITEMCANDIDATE = 4099_u32
  IMEPADREQ_SENDKEYCONTROL = 4101_u32
  IMEPADREQ_GETSELECTEDSTRING = 4103_u32
  IMEPADREQ_SETAPPLETDATA = 4105_u32
  IMEPADREQ_GETAPPLETDATA = 4106_u32
  IMEPADREQ_SETTITLEFONT = 4107_u32
  IMEPADREQ_GETCOMPOSITIONSTRINGID = 4109_u32
  IMEPADREQ_INSERTSTRINGCANDIDATEINFO = 4110_u32
  IMEPADREQ_CHANGESTRINGCANDIDATEINFO = 4111_u32
  IMEPADREQ_INSERTSTRINGINFO = 4114_u32
  IMEPADREQ_CHANGESTRINGINFO = 4115_u32
  IMEPADREQ_GETCURRENTUILANGID = 4120_u32
  IMEPADCTRL_CONVERTALL = 1_u32
  IMEPADCTRL_DETERMINALL = 2_u32
  IMEPADCTRL_DETERMINCHAR = 3_u32
  IMEPADCTRL_CLEARALL = 4_u32
  IMEPADCTRL_CARETSET = 5_u32
  IMEPADCTRL_CARETLEFT = 6_u32
  IMEPADCTRL_CARETRIGHT = 7_u32
  IMEPADCTRL_CARETTOP = 8_u32
  IMEPADCTRL_CARETBOTTOM = 9_u32
  IMEPADCTRL_CARETBACKSPACE = 10_u32
  IMEPADCTRL_CARETDELETE = 11_u32
  IMEPADCTRL_PHRASEDELETE = 12_u32
  IMEPADCTRL_INSERTSPACE = 13_u32
  IMEPADCTRL_INSERTFULLSPACE = 14_u32
  IMEPADCTRL_INSERTHALFSPACE = 15_u32
  IMEPADCTRL_ONIME = 16_u32
  IMEPADCTRL_OFFIME = 17_u32
  IMEPADCTRL_ONPRECONVERSION = 18_u32
  IMEPADCTRL_OFFPRECONVERSION = 19_u32
  IMEPADCTRL_PHONETICCANDIDATE = 20_u32
  IMEKEYCTRLMASK_ALT = 1_u32
  IMEKEYCTRLMASK_CTRL = 2_u32
  IMEKEYCTRLMASK_SHIFT = 4_u32
  IMEKEYCTRL_UP = 1_u32
  IMEKEYCTRL_DOWN = 0_u32
  IMEPN_FIRST = 256_u32
  IMEPN_ACTIVATE = 257_u32
  IMEPN_INACTIVATE = 258_u32
  IMEPN_SHOW = 260_u32
  IMEPN_HIDE = 261_u32
  IMEPN_SIZECHANGING = 262_u32
  IMEPN_SIZECHANGED = 263_u32
  IMEPN_CONFIG = 264_u32
  IMEPN_HELP = 265_u32
  IMEPN_QUERYCAND = 266_u32
  IMEPN_APPLYCAND = 267_u32
  IMEPN_APPLYCANDEX = 268_u32
  IMEPN_SETTINGCHANGED = 269_u32
  IMEPN_USER = 356_u32
  IPAWS_ENABLED = 1_i32
  IPAWS_SIZINGNOTIFY = 4_i32
  IPAWS_VERTICALFIXED = 256_i32
  IPAWS_HORIZONTALFIXED = 512_i32
  IPAWS_SIZEFIXED = 768_i32
  IPAWS_MAXWIDTHFIXED = 4096_i32
  IPAWS_MAXHEIGHTFIXED = 8192_i32
  IPAWS_MAXSIZEFIXED = 12288_i32
  IPAWS_MINWIDTHFIXED = 65536_i32
  IPAWS_MINHEIGHTFIXED = 131072_i32
  IPAWS_MINSIZEFIXED = 196608_i32
  STYLE_DESCRIPTION_SIZE = 32_u32
  IMEMENUITEM_STRING_SIZE = 80_u32
  IMC_GETCANDIDATEPOS = 7_u32
  IMC_SETCANDIDATEPOS = 8_u32
  IMC_GETCOMPOSITIONFONT = 9_u32
  IMC_SETCOMPOSITIONFONT = 10_u32
  IMC_GETCOMPOSITIONWINDOW = 11_u32
  IMC_SETCOMPOSITIONWINDOW = 12_u32
  IMC_GETSTATUSWINDOWPOS = 15_u32
  IMC_SETSTATUSWINDOWPOS = 16_u32
  IMC_CLOSESTATUSWINDOW = 33_u32
  IMC_OPENSTATUSWINDOW = 34_u32
  NI_FINALIZECONVERSIONRESULT = 20_u32
  ISC_SHOWUICANDIDATEWINDOW = 1_u32
  ISC_SHOWUICOMPOSITIONWINDOW = 2147483648_u32
  ISC_SHOWUIGUIDELINE = 1073741824_u32
  ISC_SHOWUIALLCANDIDATEWINDOW = 15_u32
  ISC_SHOWUIALL = 3221225487_u32
  MOD_LEFT = 32768_u32
  MOD_RIGHT = 16384_u32
  MOD_ON_KEYUP = 2048_u32
  MOD_IGNORE_ALL_MODIFIER = 1024_u32
  IME_HOTKEY_DSWITCH_FIRST = 256_u32
  IME_HOTKEY_DSWITCH_LAST = 287_u32
  IME_HOTKEY_PRIVATE_FIRST = 512_u32
  IME_HOTKEY_PRIVATE_LAST = 543_u32
  CS_INSERTCHAR = 8192_u32
  CS_NOMOVECARET = 16384_u32
  IMEVER_0310 = 196618_u32
  IMEVER_0400 = 262144_u32
  IME_PROP_AT_CARET = 65536_u32
  IME_PROP_SPECIAL_UI = 131072_u32
  IME_PROP_CANDLIST_START_FROM_1 = 262144_u32
  IME_PROP_UNICODE = 524288_u32
  IME_PROP_COMPLETE_ON_UNSELECT = 1048576_u32
  UI_CAP_2700 = 1_u32
  UI_CAP_ROT90 = 2_u32
  UI_CAP_ROTANY = 4_u32
  SCS_CAP_COMPSTR = 1_u32
  SCS_CAP_MAKEREAD = 2_u32
  SCS_CAP_SETRECONVERTSTRING = 4_u32
  SELECT_CAP_CONVERSION = 1_u32
  SELECT_CAP_SENTENCE = 2_u32
  GL_LEVEL_NOGUIDELINE = 0_u32
  GL_LEVEL_FATAL = 1_u32
  GL_LEVEL_ERROR = 2_u32
  GL_LEVEL_WARNING = 3_u32
  GL_LEVEL_INFORMATION = 4_u32
  GL_ID_UNKNOWN = 0_u32
  GL_ID_NOMODULE = 1_u32
  GL_ID_NODICTIONARY = 16_u32
  GL_ID_CANNOTSAVE = 17_u32
  GL_ID_NOCONVERT = 32_u32
  GL_ID_TYPINGERROR = 33_u32
  GL_ID_TOOMANYSTROKE = 34_u32
  GL_ID_READINGCONFLICT = 35_u32
  GL_ID_INPUTREADING = 36_u32
  GL_ID_INPUTRADICAL = 37_u32
  GL_ID_INPUTCODE = 38_u32
  GL_ID_INPUTSYMBOL = 39_u32
  GL_ID_CHOOSECANDIDATE = 40_u32
  GL_ID_REVERSECONVERSION = 41_u32
  GL_ID_PRIVATE_FIRST = 32768_u32
  GL_ID_PRIVATE_LAST = 65535_u32
  ATTR_INPUT = 0_u32
  ATTR_TARGET_CONVERTED = 1_u32
  ATTR_CONVERTED = 2_u32
  ATTR_TARGET_NOTCONVERTED = 3_u32
  ATTR_INPUT_ERROR = 4_u32
  ATTR_FIXEDCONVERTED = 5_u32
  CFS_DEFAULT = 0_u32
  CFS_RECT = 1_u32
  CFS_POINT = 2_u32
  CFS_FORCE_POSITION = 32_u32
  CFS_CANDIDATEPOS = 64_u32
  CFS_EXCLUDE = 128_u32
  IME_CAND_UNKNOWN = 0_u32
  IME_CAND_READ = 1_u32
  IME_CAND_CODE = 2_u32
  IME_CAND_MEANING = 3_u32
  IME_CAND_RADICAL = 4_u32
  IME_CAND_STROKE = 5_u32
  IMN_CLOSESTATUSWINDOW = 1_u32
  IMN_OPENSTATUSWINDOW = 2_u32
  IMN_CHANGECANDIDATE = 3_u32
  IMN_CLOSECANDIDATE = 4_u32
  IMN_OPENCANDIDATE = 5_u32
  IMN_SETCONVERSIONMODE = 6_u32
  IMN_SETSENTENCEMODE = 7_u32
  IMN_SETOPENSTATUS = 8_u32
  IMN_SETCANDIDATEPOS = 9_u32
  IMN_SETCOMPOSITIONFONT = 10_u32
  IMN_SETCOMPOSITIONWINDOW = 11_u32
  IMN_SETSTATUSWINDOWPOS = 12_u32
  IMN_GUIDELINE = 13_u32
  IMN_PRIVATE = 14_u32
  IMR_COMPOSITIONWINDOW = 1_u32
  IMR_CANDIDATEWINDOW = 2_u32
  IMR_COMPOSITIONFONT = 3_u32
  IMR_RECONVERTSTRING = 4_u32
  IMR_CONFIRMRECONVERTSTRING = 5_u32
  IMR_QUERYCHARPOSITION = 6_u32
  IMR_DOCUMENTFEED = 7_u32
  IMM_ERROR_NODATA = -1_i32
  IMM_ERROR_GENERAL = -2_i32
  IME_CONFIG_GENERAL = 1_u32
  IME_CONFIG_REGISTERWORD = 2_u32
  IME_CONFIG_SELECTDICTIONARY = 3_u32
  IME_REGWORD_STYLE_EUDC = 1_u32
  IME_REGWORD_STYLE_USER_FIRST = 2147483648_u32
  IME_REGWORD_STYLE_USER_LAST = 4294967295_u32
  IACE_CHILDREN = 1_u32
  IACE_DEFAULT = 16_u32
  IACE_IGNORENOCONTEXT = 32_u32
  IGIMIF_RIGHTMENU = 1_u32
  IGIMII_CMODE = 1_u32
  IGIMII_SMODE = 2_u32
  IGIMII_CONFIGURE = 4_u32
  IGIMII_TOOLS = 8_u32
  IGIMII_HELP = 16_u32
  IGIMII_OTHER = 32_u32
  IGIMII_INPUTTOOLS = 64_u32
  IMFT_RADIOCHECK = 1_u32
  IMFT_SEPARATOR = 2_u32
  IMFT_SUBMENU = 4_u32
  SOFTKEYBOARD_TYPE_T1 = 1_u32
  SOFTKEYBOARD_TYPE_C1 = 2_u32
  IMMGWL_IMC = 0_u32
  IMMGWLP_IMC = 0_u32
  IMC_SETCONVERSIONMODE = 2_u32
  IMC_SETSENTENCEMODE = 4_u32
  IMC_SETOPENSTATUS = 6_u32
  IMC_GETSOFTKBDFONT = 17_u32
  IMC_SETSOFTKBDFONT = 18_u32
  IMC_GETSOFTKBDPOS = 19_u32
  IMC_SETSOFTKBDPOS = 20_u32
  IMC_GETSOFTKBDSUBTYPE = 21_u32
  IMC_SETSOFTKBDSUBTYPE = 22_u32
  IMC_SETSOFTKBDDATA = 24_u32
  NI_CONTEXTUPDATED = 3_u32
  IME_SYSINFO_WINLOGON = 1_u32
  INIT_STATUSWNDPOS = 1_u32
  INIT_CONVERSION = 2_u32
  INIT_SENTENCE = 4_u32
  INIT_LOGFONT = 8_u32
  INIT_COMPFORM = 16_u32
  INIT_SOFTKBDPOS = 32_u32
  IME_PROP_END_UNLOAD = 1_u32
  IME_PROP_KBD_CHAR_FIRST = 2_u32
  IME_PROP_IGNORE_UPKEYS = 4_u32
  IME_PROP_NEED_ALTKEY = 8_u32
  IME_PROP_NO_KEYS_ON_CLOSE = 16_u32
  IME_PROP_ACCEPT_WIDE_VKEY = 32_u32
  UI_CAP_SOFTKBD = 65536_u32
  IMN_SOFTKBDDESTROYED = 17_u32
  IME_UI_CLASS_NAME_SIZE = 16_u32
  IME_ESC_STRING_BUFFER_SIZE = 80_u32
  Szimejapan = "MSIME.Japan"
  Szimekorea = "MSIME.Korea"
  Szimechina = "MSIME.China"
  Szimetaiwan = "MSIME.Taiwan"
  CLSID_VERSION_DEPENDENT_MSIME_JAPANESE = LibC::GUID.new(0x6a91029e_u32, 0xaa49_u16, 0x471b_u16, StaticArray[0xae_u8, 0xe7_u8, 0x7d_u8, 0x33_u8, 0x27_u8, 0x85_u8, 0x66_u8, 0xd_u8])
  IFEC_S_ALREADY_DEFAULT = 291840_i32
  FELANG_REQ_CONV = 65536_u32
  FELANG_REQ_RECONV = 131072_u32
  FELANG_REQ_REV = 196608_u32
  FELANG_CMODE_MONORUBY = 2_u32
  FELANG_CMODE_NOPRUNING = 4_u32
  FELANG_CMODE_KATAKANAOUT = 8_u32
  FELANG_CMODE_HIRAGANAOUT = 0_u32
  FELANG_CMODE_HALFWIDTHOUT = 16_u32
  FELANG_CMODE_FULLWIDTHOUT = 32_u32
  FELANG_CMODE_BOPOMOFO = 64_u32
  FELANG_CMODE_HANGUL = 128_u32
  FELANG_CMODE_PINYIN = 256_u32
  FELANG_CMODE_PRECONV = 512_u32
  FELANG_CMODE_RADICAL = 1024_u32
  FELANG_CMODE_UNKNOWNREADING = 2048_u32
  FELANG_CMODE_MERGECAND = 4096_u32
  FELANG_CMODE_ROMAN = 8192_u32
  FELANG_CMODE_BESTFIRST = 16384_u32
  FELANG_CMODE_USENOREVWORDS = 32768_u32
  FELANG_CMODE_NONE = 16777216_u32
  FELANG_CMODE_PLAURALCLAUSE = 33554432_u32
  FELANG_CMODE_SINGLECONVERT = 67108864_u32
  FELANG_CMODE_AUTOMATIC = 134217728_u32
  FELANG_CMODE_PHRASEPREDICT = 268435456_u32
  FELANG_CMODE_CONVERSATION = 536870912_u32
  FELANG_CMODE_NAME = 268435456_u32
  FELANG_CMODE_NOINVISIBLECHAR = 1073741824_u32
  E_NOCAND = 48_u32
  E_NOTENOUGH_BUFFER = 49_u32
  E_NOTENOUGH_WDD = 50_u32
  E_LARGEINPUT = 51_u32
  FELANG_CLMN_WBREAK = 1_u32
  FELANG_CLMN_NOWBREAK = 2_u32
  FELANG_CLMN_PBREAK = 4_u32
  FELANG_CLMN_NOPBREAK = 8_u32
  FELANG_CLMN_FIXR = 16_u32
  FELANG_CLMN_FIXD = 32_u32
  FELANG_INVALD_PO = 65535_u32
  IFED_POS_NONE = 0_u32
  IFED_POS_NOUN = 1_u32
  IFED_POS_VERB = 2_u32
  IFED_POS_ADJECTIVE = 4_u32
  IFED_POS_ADJECTIVE_VERB = 8_u32
  IFED_POS_ADVERB = 16_u32
  IFED_POS_ADNOUN = 32_u32
  IFED_POS_CONJUNCTION = 64_u32
  IFED_POS_INTERJECTION = 128_u32
  IFED_POS_INDEPENDENT = 255_u32
  IFED_POS_INFLECTIONALSUFFIX = 256_u32
  IFED_POS_PREFIX = 512_u32
  IFED_POS_SUFFIX = 1024_u32
  IFED_POS_AFFIX = 1536_u32
  IFED_POS_TANKANJI = 2048_u32
  IFED_POS_IDIOMS = 4096_u32
  IFED_POS_SYMBOLS = 8192_u32
  IFED_POS_PARTICLE = 16384_u32
  IFED_POS_AUXILIARY_VERB = 32768_u32
  IFED_POS_SUB_VERB = 65536_u32
  IFED_POS_DEPENDENT = 114688_u32
  IFED_POS_ALL = 131071_u32
  IFED_SELECT_NONE = 0_u32
  IFED_SELECT_READING = 1_u32
  IFED_SELECT_DISPLAY = 2_u32
  IFED_SELECT_POS = 4_u32
  IFED_SELECT_COMMENT = 8_u32
  IFED_SELECT_ALL = 15_u32
  IFED_REG_NONE = 0_u32
  IFED_REG_USER = 1_u32
  IFED_REG_AUTO = 2_u32
  IFED_REG_GRAMMAR = 4_u32
  IFED_REG_ALL = 7_u32
  IFED_TYPE_NONE = 0_u32
  IFED_TYPE_GENERAL = 1_u32
  IFED_TYPE_NAMEPLACE = 2_u32
  IFED_TYPE_SPEECH = 4_u32
  IFED_TYPE_REVERSE = 8_u32
  IFED_TYPE_ENGLISH = 16_u32
  IFED_TYPE_ALL = 31_u32
  IFED_S_MORE_ENTRIES = 291328_i32
  IFED_S_EMPTY_DICTIONARY = 291329_i32
  IFED_S_WORD_EXISTS = 291330_i32
  IFED_S_COMMENT_CHANGED = 291331_i32
  IFED_E_NOT_FOUND = -2147192064_i32
  IFED_E_INVALID_FORMAT = -2147192063_i32
  IFED_E_OPEN_FAILED = -2147192062_i32
  IFED_E_WRITE_FAILED = -2147192061_i32
  IFED_E_NO_ENTRY = -2147192060_i32
  IFED_E_REGISTER_FAILED = -2147192059_i32
  IFED_E_NOT_USER_DIC = -2147192058_i32
  IFED_E_NOT_SUPPORTED = -2147192057_i32
  IFED_E_USER_COMMENT = -2147192056_i32
  IFED_E_REGISTER_ILLEGAL_POS = -2147192055_i32
  IFED_E_REGISTER_IMPROPER_WORD = -2147192054_i32
  IFED_E_REGISTER_DISCONNECTED = -2147192053_i32
  Cbcommentmax = 256_u32
  Wchprivate1 = 57344_u32
  POS_UNDEFINED = 0_u32
  JPOS_UNDEFINED = 0_u32
  JPOS_MEISHI_FUTSU = 100_u32
  JPOS_MEISHI_SAHEN = 101_u32
  JPOS_MEISHI_ZAHEN = 102_u32
  JPOS_MEISHI_KEIYOUDOUSHI = 103_u32
  JPOS_HUKUSIMEISHI = 104_u32
  JPOS_MEISA_KEIDOU = 105_u32
  JPOS_JINMEI = 106_u32
  JPOS_JINMEI_SEI = 107_u32
  JPOS_JINMEI_MEI = 108_u32
  JPOS_CHIMEI = 109_u32
  JPOS_CHIMEI_KUNI = 110_u32
  JPOS_CHIMEI_KEN = 111_u32
  JPOS_CHIMEI_GUN = 112_u32
  JPOS_CHIMEI_KU = 113_u32
  JPOS_CHIMEI_SHI = 114_u32
  JPOS_CHIMEI_MACHI = 115_u32
  JPOS_CHIMEI_MURA = 116_u32
  JPOS_CHIMEI_EKI = 117_u32
  JPOS_SONOTA = 118_u32
  JPOS_SHAMEI = 119_u32
  JPOS_SOSHIKI = 120_u32
  JPOS_KENCHIKU = 121_u32
  JPOS_BUPPIN = 122_u32
  JPOS_DAIMEISHI = 123_u32
  JPOS_DAIMEISHI_NINSHOU = 124_u32
  JPOS_DAIMEISHI_SHIJI = 125_u32
  JPOS_KAZU = 126_u32
  JPOS_KAZU_SURYOU = 127_u32
  JPOS_KAZU_SUSHI = 128_u32
  JPOS_5DAN_AWA = 200_u32
  JPOS_5DAN_KA = 201_u32
  JPOS_5DAN_GA = 202_u32
  JPOS_5DAN_SA = 203_u32
  JPOS_5DAN_TA = 204_u32
  JPOS_5DAN_NA = 205_u32
  JPOS_5DAN_BA = 206_u32
  JPOS_5DAN_MA = 207_u32
  JPOS_5DAN_RA = 208_u32
  JPOS_5DAN_AWAUON = 209_u32
  JPOS_5DAN_KASOKUON = 210_u32
  JPOS_5DAN_RAHEN = 211_u32
  JPOS_4DAN_HA = 212_u32
  JPOS_1DAN = 213_u32
  JPOS_TOKUSHU_KAHEN = 214_u32
  JPOS_TOKUSHU_SAHENSURU = 215_u32
  JPOS_TOKUSHU_SAHEN = 216_u32
  JPOS_TOKUSHU_ZAHEN = 217_u32
  JPOS_TOKUSHU_NAHEN = 218_u32
  JPOS_KURU_KI = 219_u32
  JPOS_KURU_KITA = 220_u32
  JPOS_KURU_KITARA = 221_u32
  JPOS_KURU_KITARI = 222_u32
  JPOS_KURU_KITAROU = 223_u32
  JPOS_KURU_KITE = 224_u32
  JPOS_KURU_KUREBA = 225_u32
  JPOS_KURU_KO = 226_u32
  JPOS_KURU_KOI = 227_u32
  JPOS_KURU_KOYOU = 228_u32
  JPOS_SURU_SA = 229_u32
  JPOS_SURU_SI = 230_u32
  JPOS_SURU_SITA = 231_u32
  JPOS_SURU_SITARA = 232_u32
  JPOS_SURU_SIATRI = 233_u32
  JPOS_SURU_SITAROU = 234_u32
  JPOS_SURU_SITE = 235_u32
  JPOS_SURU_SIYOU = 236_u32
  JPOS_SURU_SUREBA = 237_u32
  JPOS_SURU_SE = 238_u32
  JPOS_SURU_SEYO = 239_u32
  JPOS_KEIYOU = 300_u32
  JPOS_KEIYOU_GARU = 301_u32
  JPOS_KEIYOU_GE = 302_u32
  JPOS_KEIYOU_ME = 303_u32
  JPOS_KEIYOU_YUU = 304_u32
  JPOS_KEIYOU_U = 305_u32
  JPOS_KEIDOU = 400_u32
  JPOS_KEIDOU_NO = 401_u32
  JPOS_KEIDOU_TARU = 402_u32
  JPOS_KEIDOU_GARU = 403_u32
  JPOS_FUKUSHI = 500_u32
  JPOS_FUKUSHI_SAHEN = 501_u32
  JPOS_FUKUSHI_NI = 502_u32
  JPOS_FUKUSHI_NANO = 503_u32
  JPOS_FUKUSHI_DA = 504_u32
  JPOS_FUKUSHI_TO = 505_u32
  JPOS_FUKUSHI_TOSURU = 506_u32
  JPOS_RENTAISHI = 600_u32
  JPOS_RENTAISHI_SHIJI = 601_u32
  JPOS_SETSUZOKUSHI = 650_u32
  JPOS_KANDOUSHI = 670_u32
  JPOS_SETTOU = 700_u32
  JPOS_SETTOU_KAKU = 701_u32
  JPOS_SETTOU_SAI = 702_u32
  JPOS_SETTOU_FUKU = 703_u32
  JPOS_SETTOU_MI = 704_u32
  JPOS_SETTOU_DAISHOU = 705_u32
  JPOS_SETTOU_KOUTEI = 706_u32
  JPOS_SETTOU_CHOUTAN = 707_u32
  JPOS_SETTOU_SHINKYU = 708_u32
  JPOS_SETTOU_JINMEI = 709_u32
  JPOS_SETTOU_CHIMEI = 710_u32
  JPOS_SETTOU_SONOTA = 711_u32
  JPOS_SETTOU_JOSUSHI = 712_u32
  JPOS_SETTOU_TEINEI_O = 713_u32
  JPOS_SETTOU_TEINEI_GO = 714_u32
  JPOS_SETTOU_TEINEI_ON = 715_u32
  JPOS_SETSUBI = 800_u32
  JPOS_SETSUBI_TEKI = 801_u32
  JPOS_SETSUBI_SEI = 802_u32
  JPOS_SETSUBI_KA = 803_u32
  JPOS_SETSUBI_CHU = 804_u32
  JPOS_SETSUBI_FU = 805_u32
  JPOS_SETSUBI_RYU = 806_u32
  JPOS_SETSUBI_YOU = 807_u32
  JPOS_SETSUBI_KATA = 808_u32
  JPOS_SETSUBI_MEISHIRENDAKU = 809_u32
  JPOS_SETSUBI_JINMEI = 810_u32
  JPOS_SETSUBI_CHIMEI = 811_u32
  JPOS_SETSUBI_KUNI = 812_u32
  JPOS_SETSUBI_KEN = 813_u32
  JPOS_SETSUBI_GUN = 814_u32
  JPOS_SETSUBI_KU = 815_u32
  JPOS_SETSUBI_SHI = 816_u32
  JPOS_SETSUBI_MACHI = 817_u32
  JPOS_SETSUBI_CHOU = 818_u32
  JPOS_SETSUBI_MURA = 819_u32
  JPOS_SETSUBI_SON = 820_u32
  JPOS_SETSUBI_EKI = 821_u32
  JPOS_SETSUBI_SONOTA = 822_u32
  JPOS_SETSUBI_SHAMEI = 823_u32
  JPOS_SETSUBI_SOSHIKI = 824_u32
  JPOS_SETSUBI_KENCHIKU = 825_u32
  JPOS_RENYOU_SETSUBI = 826_u32
  JPOS_SETSUBI_JOSUSHI = 827_u32
  JPOS_SETSUBI_JOSUSHIPLUS = 828_u32
  JPOS_SETSUBI_JIKAN = 829_u32
  JPOS_SETSUBI_JIKANPLUS = 830_u32
  JPOS_SETSUBI_TEINEI = 831_u32
  JPOS_SETSUBI_SAN = 832_u32
  JPOS_SETSUBI_KUN = 833_u32
  JPOS_SETSUBI_SAMA = 834_u32
  JPOS_SETSUBI_DONO = 835_u32
  JPOS_SETSUBI_FUKUSU = 836_u32
  JPOS_SETSUBI_TACHI = 837_u32
  JPOS_SETSUBI_RA = 838_u32
  JPOS_TANKANJI = 900_u32
  JPOS_TANKANJI_KAO = 901_u32
  JPOS_KANYOUKU = 902_u32
  JPOS_DOKURITSUGO = 903_u32
  JPOS_FUTEIGO = 904_u32
  JPOS_KIGOU = 905_u32
  JPOS_EIJI = 906_u32
  JPOS_KUTEN = 907_u32
  JPOS_TOUTEN = 908_u32
  JPOS_KANJI = 909_u32
  JPOS_OPENBRACE = 910_u32
  JPOS_CLOSEBRACE = 911_u32
  JPOS_YOKUSEI = 912_u32
  JPOS_TANSHUKU = 913_u32
  VERSION_ID_JAPANESE = 16777216_u32
  VERSION_ID_KOREAN = 33554432_u32
  VERSION_ID_CHINESE_TRADITIONAL = 67108864_u32
  VERSION_ID_CHINESE_SIMPLIFIED = 134217728_u32
  RWM_SERVICE = "MSIMEService"
  FID_MSIME_VERSION = 0_u32
  RWM_UIREADY = "MSIMEUIReady"
  RWM_MOUSE = "MSIMEMouseOperation"
  VERSION_MOUSE_OPERATION = 1_u32
  IMEMOUSERET_NOTHANDLED = -1_i32
  IMEMOUSE_VERSION = 255_u32
  IMEMOUSE_NONE = 0_u32
  IMEMOUSE_LDOWN = 1_u32
  IMEMOUSE_RDOWN = 2_u32
  IMEMOUSE_MDOWN = 4_u32
  IMEMOUSE_WUP = 16_u32
  IMEMOUSE_WDOWN = 32_u32
  RWM_RECONVERT = "MSIMEReconvert"
  FID_RECONVERT_VERSION = 268435456_u32
  VERSION_RECONVERSION = 1_u32
  RWM_RECONVERTREQUEST = "MSIMEReconvertRequest"
  VERSION_DOCUMENTFEED = 1_u32
  RWM_DOCUMENTFEED = "MSIMEDocumentFeed"
  VERSION_QUERYPOSITION = 1_u32
  RWM_QUERYPOSITION = "MSIMEQueryPosition"
  RWM_MODEBIAS = "MSIMEModeBias"
  VERSION_MODEBIAS = 1_u32
  MODEBIAS_GETVERSION = 0_u32
  MODEBIAS_SETVALUE = 1_u32
  MODEBIAS_GETVALUE = 2_u32
  MODEBIASMODE_DEFAULT = 0_u32
  MODEBIASMODE_FILENAME = 1_u32
  MODEBIASMODE_READING = 2_u32
  MODEBIASMODE_DIGIT = 4_u32
  RWM_SHOWIMEPAD = "MSIMEShowImePad"
  SHOWIMEPAD_DEFAULT = 0_u32
  SHOWIMEPAD_CATEGORY = 1_u32
  SHOWIMEPAD_GUID = 2_u32
  RWM_KEYMAP = "MSIMEKeyMap"
  RWM_CHGKEYMAP = "MSIMEChangeKeyMap"
  RWM_NTFYKEYMAP = "MSIMENotifyKeyMap"
  FID_MSIME_KMS_VERSION = 1_u32
  FID_MSIME_KMS_INIT = 2_u32
  FID_MSIME_KMS_TERM = 3_u32
  FID_MSIME_KMS_DEL_KEYLIST = 4_u32
  FID_MSIME_KMS_NOTIFY = 5_u32
  FID_MSIME_KMS_GETMAP = 6_u32
  FID_MSIME_KMS_INVOKE = 7_u32
  FID_MSIME_KMS_SETMAP = 8_u32
  FID_MSIME_KMS_FUNCDESC = 9_u32
  FID_MSIME_KMS_GETMAPSEAMLESS = 10_u32
  FID_MSIME_KMS_GETMAPFAST = 11_u32
  IMEKMS_NOCOMPOSITION = 0_u32
  IMEKMS_COMPOSITION = 1_u32
  IMEKMS_SELECTION = 2_u32
  IMEKMS_IMEOFF = 3_u32
  IMEKMS_2NDLEVEL = 4_u32
  IMEKMS_INPTGL = 5_u32
  IMEKMS_CANDIDATE = 6_u32
  IMEKMS_TYPECAND = 7_u32
  RWM_RECONVERTOPTIONS = "MSIMEReconvertOptions"
  RECONVOPT_NONE = 0_u32
  RECONVOPT_USECANCELNOTIFY = 1_u32
  GCSEX_CANCELRECONVERT = 268435456_u32
  CLSID_ImePlugInDictDictionaryList_CHS = LibC::GUID.new(0x7bf0129b_u32, 0x5bef_u16, 0x4de4_u16, StaticArray[0x9b_u8, 0xb_u8, 0x5e_u8, 0xdb_u8, 0x66_u8, 0xac_u8, 0x2f_u8, 0xa6_u8])
  CLSID_ImePlugInDictDictionaryList_JPN = LibC::GUID.new(0x4fe2776b_u32, 0xb0f9_u16, 0x4396_u16, StaticArray[0xb5_u8, 0xfc_u8, 0xe9_u8, 0xd4_u8, 0xcf_u8, 0x1e_u8, 0xc1_u8, 0x95_u8])

  CLSID_CActiveIMM = LibC::GUID.new(0x4955dd33_u32, 0xb159_u16, 0x11d0_u16, StaticArray[0x8f_u8, 0xcf_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6b_u8, 0xcc_u8, 0x59_u8])

  enum SET_COMPOSITION_STRING_TYPE : UInt32
    SCS_SETSTR = 9_u32
    SCS_CHANGEATTR = 18_u32
    SCS_CHANGECLAUSE = 36_u32
    SCS_SETRECONVERTSTRING = 65536_u32
    SCS_QUERYRECONVERTSTRING = 131072_u32
  end
  enum GET_GUIDE_LINE_TYPE : UInt32
    GGL_LEVEL = 1_u32
    GGL_INDEX = 2_u32
    GGL_STRING = 3_u32
    GGL_PRIVATE = 4_u32
  end
  enum NOTIFY_IME_INDEX : UInt32
    CPS_CANCEL = 4_u32
    CPS_COMPLETE = 1_u32
    CPS_CONVERT = 2_u32
    CPS_REVERT = 3_u32
  end
  enum NOTIFY_IME_ACTION : UInt32
    NI_CHANGECANDIDATELIST = 19_u32
    NI_CLOSECANDIDATE = 17_u32
    NI_COMPOSITIONSTR = 21_u32
    NI_IMEMENUSELECTED = 24_u32
    NI_OPENCANDIDATE = 16_u32
    NI_SELECTCANDIDATESTR = 18_u32
    NI_SETCANDIDATE_PAGESIZE = 23_u32
    NI_SETCANDIDATE_PAGESTART = 22_u32
  end
  enum GET_CONVERSION_LIST_FLAG : UInt32
    GCL_CONVERSION = 1_u32
    GCL_REVERSECONVERSION = 2_u32
    GCL_REVERSE_LENGTH = 3_u32
  end
  enum IME_PAD_REQUEST_FLAGS : UInt32
    IMEPADREQ_INSERTSTRING = 4097_u32
    IMEPADREQ_SENDCONTROL = 4100_u32
    IMEPADREQ_SETAPPLETSIZE = 4104_u32
    IMEPADREQ_GETCOMPOSITIONSTRING = 4102_u32
    IMEPADREQ_GETCOMPOSITIONSTRINGINFO = 4108_u32
    IMEPADREQ_DELETESTRING = 4112_u32
    IMEPADREQ_CHANGESTRING = 4113_u32
    IMEPADREQ_GETAPPLHWND = 4116_u32
    IMEPADREQ_FORCEIMEPADWINDOWSHOW = 4117_u32
    IMEPADREQ_POSTMODALNOTIFY = 4118_u32
    IMEPADREQ_GETDEFAULTUILANGID = 4119_u32
    IMEPADREQ_GETAPPLETUISTYLE = 4121_u32
    IMEPADREQ_SETAPPLETUISTYLE = 4122_u32
    IMEPADREQ_ISAPPLETACTIVE = 4123_u32
    IMEPADREQ_ISIMEPADWINDOWVISIBLE = 4124_u32
    IMEPADREQ_SETAPPLETMINMAXSIZE = 4125_u32
    IMEPADREQ_GETCONVERSIONSTATUS = 4126_u32
    IMEPADREQ_GETVERSION = 4127_u32
    IMEPADREQ_GETCURRENTIMEINFO = 4128_u32
  end
  @[Flags]
  enum IME_CONVERSION_MODE : UInt32
    IME_CMODE_ALPHANUMERIC = 0_u32
    IME_CMODE_NATIVE = 1_u32
    IME_CMODE_CHINESE = 1_u32
    IME_CMODE_HANGUL = 1_u32
    IME_CMODE_JAPANESE = 1_u32
    IME_CMODE_KATAKANA = 2_u32
    IME_CMODE_LANGUAGE = 3_u32
    IME_CMODE_FULLSHAPE = 8_u32
    IME_CMODE_ROMAN = 16_u32
    IME_CMODE_CHARCODE = 32_u32
    IME_CMODE_HANJACONVERT = 64_u32
    IME_CMODE_NATIVESYMBOL = 128_u32
    IME_CMODE_HANGEUL = 1_u32
    IME_CMODE_SOFTKBD = 128_u32
    IME_CMODE_NOCONVERSION = 256_u32
    IME_CMODE_EUDC = 512_u32
    IME_CMODE_SYMBOL = 1024_u32
    IME_CMODE_FIXED = 2048_u32
    IME_CMODE_RESERVED = 4026531840_u32
  end
  @[Flags]
  enum IME_SENTENCE_MODE : UInt32
    IME_SMODE_NONE = 0_u32
    IME_SMODE_PLAURALCLAUSE = 1_u32
    IME_SMODE_SINGLECONVERT = 2_u32
    IME_SMODE_AUTOMATIC = 4_u32
    IME_SMODE_PHRASEPREDICT = 8_u32
    IME_SMODE_CONVERSATION = 16_u32
    IME_SMODE_RESERVED = 61440_u32
  end
  @[Flags]
  enum IME_COMPOSITION_STRING : UInt32
    GCS_COMPREADSTR = 1_u32
    GCS_COMPREADATTR = 2_u32
    GCS_COMPREADCLAUSE = 4_u32
    GCS_COMPSTR = 8_u32
    GCS_COMPATTR = 16_u32
    GCS_COMPCLAUSE = 32_u32
    GCS_CURSORPOS = 128_u32
    GCS_DELTASTART = 256_u32
    GCS_RESULTREADSTR = 512_u32
    GCS_RESULTREADCLAUSE = 1024_u32
    GCS_RESULTSTR = 2048_u32
    GCS_RESULTCLAUSE = 4096_u32
  end
  enum IME_ESCAPE : UInt32
    IME_ESC_QUERY_SUPPORT = 3_u32
    IME_ESC_RESERVED_FIRST = 4_u32
    IME_ESC_RESERVED_LAST = 2047_u32
    IME_ESC_PRIVATE_FIRST = 2048_u32
    IME_ESC_PRIVATE_LAST = 4095_u32
    IME_ESC_SEQUENCE_TO_INTERNAL = 4097_u32
    IME_ESC_GET_EUDC_DICTIONARY = 4099_u32
    IME_ESC_SET_EUDC_DICTIONARY = 4100_u32
    IME_ESC_MAX_KEY = 4101_u32
    IME_ESC_IME_NAME = 4102_u32
    IME_ESC_SYNC_HOTKEY = 4103_u32
    IME_ESC_HANJA_MODE = 4104_u32
    IME_ESC_AUTOMATA = 4105_u32
    IME_ESC_PRIVATE_HOTKEY = 4106_u32
    IME_ESC_GETHELPFILENAME = 4107_u32
  end
  enum IME_HOTKEY_IDENTIFIER : UInt32
    IME_CHOTKEY_IME_NONIME_TOGGLE = 16_u32
    IME_CHOTKEY_SHAPE_TOGGLE = 17_u32
    IME_CHOTKEY_SYMBOL_TOGGLE = 18_u32
    IME_JHOTKEY_CLOSE_OPEN = 48_u32
    IME_KHOTKEY_SHAPE_TOGGLE = 80_u32
    IME_KHOTKEY_HANJACONVERT = 81_u32
    IME_KHOTKEY_ENGLISH = 82_u32
    IME_THOTKEY_IME_NONIME_TOGGLE = 112_u32
    IME_THOTKEY_SHAPE_TOGGLE = 113_u32
    IME_THOTKEY_SYMBOL_TOGGLE = 114_u32
    IME_ITHOTKEY_RESEND_RESULTSTR = 512_u32
    IME_ITHOTKEY_PREVIOUS_COMPOSITION = 513_u32
    IME_ITHOTKEY_UISTYLE_TOGGLE = 514_u32
    IME_ITHOTKEY_RECONVERTSTRING = 515_u32
  end
  enum IMEREG
    IFED_REG_HEAD = 0_i32
    IFED_REG_TAIL = 1_i32
    IFED_REG_DEL = 2_i32
  end
  enum IMEFMT
    IFED_UNKNOWN = 0_i32
    IFED_MSIME2_BIN_SYSTEM = 1_i32
    IFED_MSIME2_BIN_USER = 2_i32
    IFED_MSIME2_TEXT_USER = 3_i32
    IFED_MSIME95_BIN_SYSTEM = 4_i32
    IFED_MSIME95_BIN_USER = 5_i32
    IFED_MSIME95_TEXT_USER = 6_i32
    IFED_MSIME97_BIN_SYSTEM = 7_i32
    IFED_MSIME97_BIN_USER = 8_i32
    IFED_MSIME97_TEXT_USER = 9_i32
    IFED_MSIME98_BIN_SYSTEM = 10_i32
    IFED_MSIME98_BIN_USER = 11_i32
    IFED_MSIME98_TEXT_USER = 12_i32
    IFED_ACTIVE_DICT = 13_i32
    IFED_ATOK9 = 14_i32
    IFED_ATOK10 = 15_i32
    IFED_NEC_AI_ = 16_i32
    IFED_WX_II = 17_i32
    IFED_WX_III = 18_i32
    IFED_VJE_20 = 19_i32
    IFED_MSIME98_SYSTEM_CE = 20_i32
    IFED_MSIME_BIN_SYSTEM = 21_i32
    IFED_MSIME_BIN_USER = 22_i32
    IFED_MSIME_TEXT_USER = 23_i32
    IFED_PIME2_BIN_USER = 24_i32
    IFED_PIME2_BIN_SYSTEM = 25_i32
    IFED_PIME2_BIN_STANDARD_SYSTEM = 26_i32
  end
  enum IMEUCT
    IFED_UCT_NONE = 0_i32
    IFED_UCT_STRING_SJIS = 1_i32
    IFED_UCT_STRING_UNICODE = 2_i32
    IFED_UCT_USER_DEFINED = 3_i32
    IFED_UCT_MAX = 4_i32
  end
  enum IMEREL
    IFED_REL_NONE = 0_i32
    IFED_REL_NO = 1_i32
    IFED_REL_GA = 2_i32
    IFED_REL_WO = 3_i32
    IFED_REL_NI = 4_i32
    IFED_REL_DE = 5_i32
    IFED_REL_YORI = 6_i32
    IFED_REL_KARA = 7_i32
    IFED_REL_MADE = 8_i32
    IFED_REL_HE = 9_i32
    IFED_REL_TO = 10_i32
    IFED_REL_IDEOM = 11_i32
    IFED_REL_FUKU_YOUGEN = 12_i32
    IFED_REL_KEIYOU_YOUGEN = 13_i32
    IFED_REL_KEIDOU1_YOUGEN = 14_i32
    IFED_REL_KEIDOU2_YOUGEN = 15_i32
    IFED_REL_TAIGEN = 16_i32
    IFED_REL_YOUGEN = 17_i32
    IFED_REL_RENTAI_MEI = 18_i32
    IFED_REL_RENSOU = 19_i32
    IFED_REL_KEIYOU_TO_YOUGEN = 20_i32
    IFED_REL_KEIYOU_TARU_YOUGEN = 21_i32
    IFED_REL_UNKNOWN1 = 22_i32
    IFED_REL_UNKNOWN2 = 23_i32
    IFED_REL_ALL = 24_i32
  end

  @[Extern]
  struct COMPOSITIONFORM
    property dwStyle : UInt32
    property ptCurrentPos : Win32cr::Foundation::POINT
    property rcArea : Win32cr::Foundation::RECT
    def initialize(@dwStyle : UInt32, @ptCurrentPos : Win32cr::Foundation::POINT, @rcArea : Win32cr::Foundation::RECT)
    end
  end

  @[Extern]
  struct CANDIDATEFORM
    property dwIndex : UInt32
    property dwStyle : UInt32
    property ptCurrentPos : Win32cr::Foundation::POINT
    property rcArea : Win32cr::Foundation::RECT
    def initialize(@dwIndex : UInt32, @dwStyle : UInt32, @ptCurrentPos : Win32cr::Foundation::POINT, @rcArea : Win32cr::Foundation::RECT)
    end
  end

  @[Extern]
  struct CANDIDATELIST
    property dwSize : UInt32
    property dwStyle : UInt32
    property dwCount : UInt32
    property dwSelection : UInt32
    property dwPageStart : UInt32
    property dwPageSize : UInt32
    property dwOffset : UInt32[1]
    def initialize(@dwSize : UInt32, @dwStyle : UInt32, @dwCount : UInt32, @dwSelection : UInt32, @dwPageStart : UInt32, @dwPageSize : UInt32, @dwOffset : UInt32[1])
    end
  end

  @[Extern]
  struct REGISTERWORDA
    property lpReading : Win32cr::Foundation::PSTR
    property lpWord : Win32cr::Foundation::PSTR
    def initialize(@lpReading : Win32cr::Foundation::PSTR, @lpWord : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct REGISTERWORDW
    property lpReading : Win32cr::Foundation::PWSTR
    property lpWord : Win32cr::Foundation::PWSTR
    def initialize(@lpReading : Win32cr::Foundation::PWSTR, @lpWord : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct RECONVERTSTRING
    property dwSize : UInt32
    property dwVersion : UInt32
    property dwStrLen : UInt32
    property dwStrOffset : UInt32
    property dwCompStrLen : UInt32
    property dwCompStrOffset : UInt32
    property dwTargetStrLen : UInt32
    property dwTargetStrOffset : UInt32
    def initialize(@dwSize : UInt32, @dwVersion : UInt32, @dwStrLen : UInt32, @dwStrOffset : UInt32, @dwCompStrLen : UInt32, @dwCompStrOffset : UInt32, @dwTargetStrLen : UInt32, @dwTargetStrOffset : UInt32)
    end
  end

  @[Extern]
  struct STYLEBUFA
    property dwStyle : UInt32
    property szDescription : Win32cr::Foundation::CHAR[32]
    def initialize(@dwStyle : UInt32, @szDescription : Win32cr::Foundation::CHAR[32])
    end
  end

  @[Extern]
  struct STYLEBUFW
    property dwStyle : UInt32
    property szDescription : UInt16[32]
    def initialize(@dwStyle : UInt32, @szDescription : UInt16[32])
    end
  end

  @[Extern]
  struct IMEMENUITEMINFOA
    property cbSize : UInt32
    property fType : UInt32
    property fState : UInt32
    property wID : UInt32
    property hbmpChecked : Win32cr::Graphics::Gdi::HBITMAP
    property hbmpUnchecked : Win32cr::Graphics::Gdi::HBITMAP
    property dwItemData : UInt32
    property szString : Win32cr::Foundation::CHAR[80]
    property hbmpItem : Win32cr::Graphics::Gdi::HBITMAP
    def initialize(@cbSize : UInt32, @fType : UInt32, @fState : UInt32, @wID : UInt32, @hbmpChecked : Win32cr::Graphics::Gdi::HBITMAP, @hbmpUnchecked : Win32cr::Graphics::Gdi::HBITMAP, @dwItemData : UInt32, @szString : Win32cr::Foundation::CHAR[80], @hbmpItem : Win32cr::Graphics::Gdi::HBITMAP)
    end
  end

  @[Extern]
  struct IMEMENUITEMINFOW
    property cbSize : UInt32
    property fType : UInt32
    property fState : UInt32
    property wID : UInt32
    property hbmpChecked : Win32cr::Graphics::Gdi::HBITMAP
    property hbmpUnchecked : Win32cr::Graphics::Gdi::HBITMAP
    property dwItemData : UInt32
    property szString : UInt16[80]
    property hbmpItem : Win32cr::Graphics::Gdi::HBITMAP
    def initialize(@cbSize : UInt32, @fType : UInt32, @fState : UInt32, @wID : UInt32, @hbmpChecked : Win32cr::Graphics::Gdi::HBITMAP, @hbmpUnchecked : Win32cr::Graphics::Gdi::HBITMAP, @dwItemData : UInt32, @szString : UInt16[80], @hbmpItem : Win32cr::Graphics::Gdi::HBITMAP)
    end
  end

  @[Extern]
  struct IMECHARPOSITION
    property dwSize : UInt32
    property dwCharPos : UInt32
    property pt : Win32cr::Foundation::POINT
    property cLineHeight : UInt32
    property rcDocument : Win32cr::Foundation::RECT
    def initialize(@dwSize : UInt32, @dwCharPos : UInt32, @pt : Win32cr::Foundation::POINT, @cLineHeight : UInt32, @rcDocument : Win32cr::Foundation::RECT)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEDLG
    property cbIMEDLG : Int32
    property hwnd : Win32cr::Foundation::HWND
    property lpwstrWord : Win32cr::Foundation::PWSTR
    property nTabId : Int32
    def initialize(@cbIMEDLG : Int32, @hwnd : Win32cr::Foundation::HWND, @lpwstrWord : Win32cr::Foundation::PWSTR, @nTabId : Int32)
    end
  end

  @[Extern]
  @[Packed]
  struct WDD
    property wDispPos : UInt16
    property anonymous1 : Anonymous1_e__Union_
    property cchDisp : UInt16
    property anonymous2 : Anonymous2_e__Union_
    property wdd_n_reserve1 : UInt32
    property nPos : UInt16
    property _bitfield : UInt16
    property pReserved : Void*

    # Nested Type Anonymous1_e__Union_
    @[Extern(union: true)]
    struct Anonymous1_e__Union_
    property wReadPos : UInt16
    property wCompPos : UInt16
    def initialize(@wReadPos : UInt16, @wCompPos : UInt16)
    end
    end


    # Nested Type Anonymous2_e__Union_
    @[Extern(union: true)]
    struct Anonymous2_e__Union_
    property cchRead : UInt16
    property cchComp : UInt16
    def initialize(@cchRead : UInt16, @cchComp : UInt16)
    end
    end

    def initialize(@wDispPos : UInt16, @anonymous1 : Anonymous1_e__Union_, @cchDisp : UInt16, @anonymous2 : Anonymous2_e__Union_, @wdd_n_reserve1 : UInt32, @nPos : UInt16, @_bitfield : UInt16, @pReserved : Void*)
    end
  end

  @[Extern]
  @[Packed]
  struct MORRSLT
    property dwSize : UInt32
    property pwchOutput : Win32cr::Foundation::PWSTR
    property cchOutput : UInt16
    property anonymous1 : Anonymous1_e__Union_
    property anonymous2 : Anonymous2_e__Union_
    property pchInputPos : UInt16*
    property pchOutputIdxWDD : UInt16*
    property anonymous3 : Anonymous3_e__Union_
    property paMonoRubyPos : UInt16*
    property pWDD : Win32cr::UI::Input::Ime::WDD*
    property cWDD : Int32
    property pPrivate : Void*
    property blk_buff : UInt16[1]

    # Nested Type Anonymous1_e__Union_
    @[Extern(union: true)]
    struct Anonymous1_e__Union_
    property pwchRead : Win32cr::Foundation::PWSTR
    property pwchComp : Win32cr::Foundation::PWSTR
    def initialize(@pwchRead : Win32cr::Foundation::PWSTR, @pwchComp : Win32cr::Foundation::PWSTR)
    end
    end


    # Nested Type Anonymous2_e__Union_
    @[Extern(union: true)]
    struct Anonymous2_e__Union_
    property cchRead : UInt16
    property cchComp : UInt16
    def initialize(@cchRead : UInt16, @cchComp : UInt16)
    end
    end


    # Nested Type Anonymous3_e__Union_
    @[Extern(union: true)]
    struct Anonymous3_e__Union_
    property pchReadIdxWDD : UInt16*
    property pchCompIdxWDD : UInt16*
    def initialize(@pchReadIdxWDD : UInt16*, @pchCompIdxWDD : UInt16*)
    end
    end

    def initialize(@dwSize : UInt32, @pwchOutput : Win32cr::Foundation::PWSTR, @cchOutput : UInt16, @anonymous1 : Anonymous1_e__Union_, @anonymous2 : Anonymous2_e__Union_, @pchInputPos : UInt16*, @pchOutputIdxWDD : UInt16*, @anonymous3 : Anonymous3_e__Union_, @paMonoRubyPos : UInt16*, @pWDD : Win32cr::UI::Input::Ime::WDD*, @cWDD : Int32, @pPrivate : Void*, @blk_buff : UInt16[1])
    end
  end

  @[Extern]
  @[Packed]
  struct IMEWRD
    property pwchReading : Win32cr::Foundation::PWSTR
    property pwchDisplay : Win32cr::Foundation::PWSTR
    property anonymous : Anonymous_e__Union_
    property rgulAttrs : UInt32[2]
    property cbComment : Int32
    property uct : Win32cr::UI::Input::Ime::IMEUCT
    property pvComment : Void*

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property ulPos : UInt32
    property anonymous : Anonymous_e__Struct_

      # Nested Type Anonymous_e__Struct_
      @[Extern]
      @[Packed]
      struct Anonymous_e__Struct_
    property nPos1 : UInt16
    property nPos2 : UInt16
    def initialize(@nPos1 : UInt16, @nPos2 : UInt16)
    end
      end

    def initialize(@ulPos : UInt32, @anonymous : Anonymous_e__Struct_)
    end
    end

    def initialize(@pwchReading : Win32cr::Foundation::PWSTR, @pwchDisplay : Win32cr::Foundation::PWSTR, @anonymous : Anonymous_e__Union_, @rgulAttrs : UInt32[2], @cbComment : Int32, @uct : Win32cr::UI::Input::Ime::IMEUCT, @pvComment : Void*)
    end
  end

  @[Extern]
  @[Packed]
  struct IMESHF
    property cbShf : UInt16
    property verDic : UInt16
    property szTitle : Win32cr::Foundation::CHAR[48]
    property szDescription : Win32cr::Foundation::CHAR[256]
    property szCopyright : Win32cr::Foundation::CHAR[128]
    def initialize(@cbShf : UInt16, @verDic : UInt16, @szTitle : Win32cr::Foundation::CHAR[48], @szDescription : Win32cr::Foundation::CHAR[256], @szCopyright : Win32cr::Foundation::CHAR[128])
    end
  end

  @[Extern]
  @[Packed]
  struct POSTBL
    property nPos : UInt16
    property szName : UInt8*
    def initialize(@nPos : UInt16, @szName : UInt8*)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEDP
    property wrdModifier : Win32cr::UI::Input::Ime::IMEWRD
    property wrdModifiee : Win32cr::UI::Input::Ime::IMEWRD
    property relID : Win32cr::UI::Input::Ime::IMEREL
    def initialize(@wrdModifier : Win32cr::UI::Input::Ime::IMEWRD, @wrdModifiee : Win32cr::UI::Input::Ime::IMEWRD, @relID : Win32cr::UI::Input::Ime::IMEREL)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEKMSINIT
    property cbSize : Int32
    property hWnd : Win32cr::Foundation::HWND
    def initialize(@cbSize : Int32, @hWnd : Win32cr::Foundation::HWND)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEKMSKEY
    property dwStatus : UInt32
    property dwCompStatus : UInt32
    property dwVKEY : UInt32
    property anonymous1 : Anonymous1_e__Union_
    property anonymous2 : Anonymous2_e__Union_

    # Nested Type Anonymous1_e__Union_
    @[Extern(union: true)]
    struct Anonymous1_e__Union_
    property dwControl : UInt32
    property dwNotUsed : UInt32
    def initialize(@dwControl : UInt32, @dwNotUsed : UInt32)
    end
    end


    # Nested Type Anonymous2_e__Union_
    @[Extern(union: true)]
    struct Anonymous2_e__Union_
    property pwszDscr : UInt16[31]
    property pwszNoUse : UInt16[31]
    def initialize(@pwszDscr : UInt16[31], @pwszNoUse : UInt16[31])
    end
    end

    def initialize(@dwStatus : UInt32, @dwCompStatus : UInt32, @dwVKEY : UInt32, @anonymous1 : Anonymous1_e__Union_, @anonymous2 : Anonymous2_e__Union_)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEKMS
    property cbSize : Int32
    property hIMC : Win32cr::UI::Input::Ime::HIMC
    property cKeyList : UInt32
    property pKeyList : Win32cr::UI::Input::Ime::IMEKMSKEY*
    def initialize(@cbSize : Int32, @hIMC : Win32cr::UI::Input::Ime::HIMC, @cKeyList : UInt32, @pKeyList : Win32cr::UI::Input::Ime::IMEKMSKEY*)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEKMSNTFY
    property cbSize : Int32
    property hIMC : Win32cr::UI::Input::Ime::HIMC
    property fSelect : Win32cr::Foundation::BOOL
    def initialize(@cbSize : Int32, @hIMC : Win32cr::UI::Input::Ime::HIMC, @fSelect : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEKMSKMP
    property cbSize : Int32
    property hIMC : Win32cr::UI::Input::Ime::HIMC
    property idLang : UInt16
    property wVKStart : UInt16
    property wVKEnd : UInt16
    property cKeyList : Int32
    property pKeyList : Win32cr::UI::Input::Ime::IMEKMSKEY*
    def initialize(@cbSize : Int32, @hIMC : Win32cr::UI::Input::Ime::HIMC, @idLang : UInt16, @wVKStart : UInt16, @wVKEnd : UInt16, @cKeyList : Int32, @pKeyList : Win32cr::UI::Input::Ime::IMEKMSKEY*)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEKMSINVK
    property cbSize : Int32
    property hIMC : Win32cr::UI::Input::Ime::HIMC
    property dwControl : UInt32
    def initialize(@cbSize : Int32, @hIMC : Win32cr::UI::Input::Ime::HIMC, @dwControl : UInt32)
    end
  end

  @[Extern]
  @[Packed]
  struct IMEKMSFUNCDESC
    property cbSize : Int32
    property idLang : UInt16
    property dwControl : UInt32
    property pwszDescription : UInt16[128]
    def initialize(@cbSize : Int32, @idLang : UInt16, @dwControl : UInt32, @pwszDescription : UInt16[128])
    end
  end

  @[Extern]
  struct COMPOSITIONSTRING
    property dwSize : UInt32
    property dwCompReadAttrLen : UInt32
    property dwCompReadAttrOffset : UInt32
    property dwCompReadClauseLen : UInt32
    property dwCompReadClauseOffset : UInt32
    property dwCompReadStrLen : UInt32
    property dwCompReadStrOffset : UInt32
    property dwCompAttrLen : UInt32
    property dwCompAttrOffset : UInt32
    property dwCompClauseLen : UInt32
    property dwCompClauseOffset : UInt32
    property dwCompStrLen : UInt32
    property dwCompStrOffset : UInt32
    property dwCursorPos : UInt32
    property dwDeltaStart : UInt32
    property dwResultReadClauseLen : UInt32
    property dwResultReadClauseOffset : UInt32
    property dwResultReadStrLen : UInt32
    property dwResultReadStrOffset : UInt32
    property dwResultClauseLen : UInt32
    property dwResultClauseOffset : UInt32
    property dwResultStrLen : UInt32
    property dwResultStrOffset : UInt32
    property dwPrivateSize : UInt32
    property dwPrivateOffset : UInt32
    def initialize(@dwSize : UInt32, @dwCompReadAttrLen : UInt32, @dwCompReadAttrOffset : UInt32, @dwCompReadClauseLen : UInt32, @dwCompReadClauseOffset : UInt32, @dwCompReadStrLen : UInt32, @dwCompReadStrOffset : UInt32, @dwCompAttrLen : UInt32, @dwCompAttrOffset : UInt32, @dwCompClauseLen : UInt32, @dwCompClauseOffset : UInt32, @dwCompStrLen : UInt32, @dwCompStrOffset : UInt32, @dwCursorPos : UInt32, @dwDeltaStart : UInt32, @dwResultReadClauseLen : UInt32, @dwResultReadClauseOffset : UInt32, @dwResultReadStrLen : UInt32, @dwResultReadStrOffset : UInt32, @dwResultClauseLen : UInt32, @dwResultClauseOffset : UInt32, @dwResultStrLen : UInt32, @dwResultStrOffset : UInt32, @dwPrivateSize : UInt32, @dwPrivateOffset : UInt32)
    end
  end

  @[Extern]
  struct GUIDELINE
    property dwSize : UInt32
    property dwLevel : UInt32
    property dwIndex : UInt32
    property dwStrLen : UInt32
    property dwStrOffset : UInt32
    property dwPrivateSize : UInt32
    property dwPrivateOffset : UInt32
    def initialize(@dwSize : UInt32, @dwLevel : UInt32, @dwIndex : UInt32, @dwStrLen : UInt32, @dwStrOffset : UInt32, @dwPrivateSize : UInt32, @dwPrivateOffset : UInt32)
    end
  end

  @[Extern]
  struct TRANSMSG
    property message : UInt32
    property wParam : Win32cr::Foundation::WPARAM
    property lParam : Win32cr::Foundation::LPARAM
    def initialize(@message : UInt32, @wParam : Win32cr::Foundation::WPARAM, @lParam : Win32cr::Foundation::LPARAM)
    end
  end

  @[Extern]
  struct TRANSMSGLIST
    property uMsgCount : UInt32
    property trans_msg : Win32cr::UI::Input::Ime::TRANSMSG[1]
    def initialize(@uMsgCount : UInt32, @trans_msg : Win32cr::UI::Input::Ime::TRANSMSG[1])
    end
  end

  @[Extern]
  struct CANDIDATEINFO
    property dwSize : UInt32
    property dwCount : UInt32
    property dwOffset : UInt32[32]
    property dwPrivateSize : UInt32
    property dwPrivateOffset : UInt32
    def initialize(@dwSize : UInt32, @dwCount : UInt32, @dwOffset : UInt32[32], @dwPrivateSize : UInt32, @dwPrivateOffset : UInt32)
    end
  end

  @[Extern]
  struct INPUTCONTEXT
    property hWnd : Win32cr::Foundation::HWND
    property fOpen : Win32cr::Foundation::BOOL
    property ptStatusWndPos : Win32cr::Foundation::POINT
    property ptSoftKbdPos : Win32cr::Foundation::POINT
    property fdwConversion : UInt32
    property fdwSentence : UInt32
    property lfFont : Lffont_e__union_
    property cfCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM
    property cfCandForm : Win32cr::UI::Input::Ime::CANDIDATEFORM[4]
    property hCompStr : Win32cr::UI::Input::Ime::HIMCC
    property hCandInfo : Win32cr::UI::Input::Ime::HIMCC
    property hGuideLine : Win32cr::UI::Input::Ime::HIMCC
    property hPrivate : Win32cr::UI::Input::Ime::HIMCC
    property dwNumMsgBuf : UInt32
    property hMsgBuf : Win32cr::UI::Input::Ime::HIMCC
    property fdwInit : UInt32
    property dwReserve : UInt32[3]

    # Nested Type Lffont_e__union_
    @[Extern(union: true)]
    struct Lffont_e__union_
    property a : Win32cr::Graphics::Gdi::LOGFONTA
    property w : Win32cr::Graphics::Gdi::LOGFONTW
    def initialize(@a : Win32cr::Graphics::Gdi::LOGFONTA, @w : Win32cr::Graphics::Gdi::LOGFONTW)
    end
    end

    def initialize(@hWnd : Win32cr::Foundation::HWND, @fOpen : Win32cr::Foundation::BOOL, @ptStatusWndPos : Win32cr::Foundation::POINT, @ptSoftKbdPos : Win32cr::Foundation::POINT, @fdwConversion : UInt32, @fdwSentence : UInt32, @lfFont : Lffont_e__union_, @cfCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM, @cfCandForm : Win32cr::UI::Input::Ime::CANDIDATEFORM[4], @hCompStr : Win32cr::UI::Input::Ime::HIMCC, @hCandInfo : Win32cr::UI::Input::Ime::HIMCC, @hGuideLine : Win32cr::UI::Input::Ime::HIMCC, @hPrivate : Win32cr::UI::Input::Ime::HIMCC, @dwNumMsgBuf : UInt32, @hMsgBuf : Win32cr::UI::Input::Ime::HIMCC, @fdwInit : UInt32, @dwReserve : UInt32[3])
    end
  end

  @[Extern]
  struct IMEINFO
    property dwPrivateDataSize : UInt32
    property fdwProperty : UInt32
    property fdwConversionCaps : UInt32
    property fdwSentenceCaps : UInt32
    property fdwUICaps : UInt32
    property fdwSCSCaps : UInt32
    property fdwSelectCaps : UInt32
    def initialize(@dwPrivateDataSize : UInt32, @fdwProperty : UInt32, @fdwConversionCaps : UInt32, @fdwSentenceCaps : UInt32, @fdwUICaps : UInt32, @fdwSCSCaps : UInt32, @fdwSelectCaps : UInt32)
    end
  end

  @[Extern]
  struct SOFTKBDDATA
    property uCount : UInt32
    property wCode : UInt16[256]
    def initialize(@uCount : UInt32, @wCode : UInt16[256])
    end
  end

  @[Extern]
  struct APPLETIDLIST
    property count : Int32
    property pIIDList : LibC::GUID*
    def initialize(@count : Int32, @pIIDList : LibC::GUID*)
    end
  end

  @[Extern]
  struct IMESTRINGCANDIDATE
    property uCount : UInt32
    property lpwstr : Win32cr::Foundation::PWSTR[1]
    def initialize(@uCount : UInt32, @lpwstr : Win32cr::Foundation::PWSTR[1])
    end
  end

  @[Extern]
  struct IMEITEM
    property cbSize : Int32
    property iType : Int32
    property lpItemData : Void*
    def initialize(@cbSize : Int32, @iType : Int32, @lpItemData : Void*)
    end
  end

  @[Extern]
  struct IMEITEMCANDIDATE
    property uCount : UInt32
    property imeItem : Win32cr::UI::Input::Ime::IMEITEM[1]
    def initialize(@uCount : UInt32, @imeItem : Win32cr::UI::Input::Ime::IMEITEM[1])
    end
  end

  @[Extern]
  struct IMESTRINGINFO
    property dwFarEastId : UInt32
    property lpwstr : Win32cr::Foundation::PWSTR
    def initialize(@dwFarEastId : UInt32, @lpwstr : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct IMEFAREASTINFO
    property dwSize : UInt32
    property dwType : UInt32
    property dwData : UInt32[1]
    def initialize(@dwSize : UInt32, @dwType : UInt32, @dwData : UInt32[1])
    end
  end

  @[Extern]
  struct IMESTRINGCANDIDATEINFO
    property dwFarEastId : UInt32
    property lpFarEastInfo : Win32cr::UI::Input::Ime::IMEFAREASTINFO*
    property fInfoMask : UInt32
    property iSelIndex : Int32
    property uCount : UInt32
    property lpwstr : Win32cr::Foundation::PWSTR[1]
    def initialize(@dwFarEastId : UInt32, @lpFarEastInfo : Win32cr::UI::Input::Ime::IMEFAREASTINFO*, @fInfoMask : UInt32, @iSelIndex : Int32, @uCount : UInt32, @lpwstr : Win32cr::Foundation::PWSTR[1])
    end
  end

  @[Extern]
  struct IMECOMPOSITIONSTRINGINFO
    property iCompStrLen : Int32
    property iCaretPos : Int32
    property iEditStart : Int32
    property iEditLen : Int32
    property iTargetStart : Int32
    property iTargetLen : Int32
    def initialize(@iCompStrLen : Int32, @iCaretPos : Int32, @iEditStart : Int32, @iEditLen : Int32, @iTargetStart : Int32, @iTargetLen : Int32)
    end
  end

  @[Extern]
  struct IMECHARINFO
    property wch : UInt16
    property dwCharInfo : UInt32
    def initialize(@wch : UInt16, @dwCharInfo : UInt32)
    end
  end

  @[Extern]
  struct IMEAPPLETCFG
    property dwConfig : UInt32
    property wchTitle : UInt16[64]
    property wchTitleFontFace : UInt16[32]
    property dwCharSet : UInt32
    property iCategory : Int32
    property hIcon : Win32cr::UI::WindowsAndMessaging::HICON
    property langID : UInt16
    property dummy : UInt16
    property lReserved1 : Win32cr::Foundation::LPARAM
    def initialize(@dwConfig : UInt32, @wchTitle : UInt16[64], @wchTitleFontFace : UInt16[32], @dwCharSet : UInt32, @iCategory : Int32, @hIcon : Win32cr::UI::WindowsAndMessaging::HICON, @langID : UInt16, @dummy : UInt16, @lReserved1 : Win32cr::Foundation::LPARAM)
    end
  end

  @[Extern]
  struct IMEAPPLETUI
    property hwnd : Win32cr::Foundation::HWND
    property dwStyle : UInt32
    property width : Int32
    property height : Int32
    property minWidth : Int32
    property minHeight : Int32
    property maxWidth : Int32
    property maxHeight : Int32
    property lReserved1 : Win32cr::Foundation::LPARAM
    property lReserved2 : Win32cr::Foundation::LPARAM
    def initialize(@hwnd : Win32cr::Foundation::HWND, @dwStyle : UInt32, @width : Int32, @height : Int32, @minWidth : Int32, @minHeight : Int32, @maxWidth : Int32, @maxHeight : Int32, @lReserved1 : Win32cr::Foundation::LPARAM, @lReserved2 : Win32cr::Foundation::LPARAM)
    end
  end

  @[Extern]
  struct APPLYCANDEXPARAM
    property dwSize : UInt32
    property lpwstrDisplay : Win32cr::Foundation::PWSTR
    property lpwstrReading : Win32cr::Foundation::PWSTR
    property dwReserved : UInt32
    def initialize(@dwSize : UInt32, @lpwstrDisplay : Win32cr::Foundation::PWSTR, @lpwstrReading : Win32cr::Foundation::PWSTR, @dwReserved : UInt32)
    end
  end

  @[Extern]
  struct IFEClassFactoryVtable
    getter query_interface : Proc(IFEClassFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFEClassFactory*, UInt32)
    getter release : Proc(IFEClassFactory*, UInt32)
    getter create_instance : Proc(IFEClassFactory*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter lock_server : Proc(IFEClassFactory*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_instance, @lock_server)
    end
  end

  @[Extern]
  struct IFEClassFactory
    GUID = LibC::GUID.new(0x0_u32, 0x0_u16, 0x0_u16, StaticArray[0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IFEClassFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFEClassFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFEClassFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFEClassFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_instance(this : IFEClassFactory*, pUnkOuter : Void*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, pUnkOuter, riid, ppvObject)
    end
    def lock_server(this : IFEClassFactory*, fLock : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_server.call(this, fLock)
    end

  end

  @[Extern]
  struct IFECommonVtable
    getter query_interface : Proc(IFECommon*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFECommon*, UInt32)
    getter release : Proc(IFECommon*, UInt32)
    getter is_default_ime : Proc(IFECommon*, Win32cr::Foundation::PSTR, Int32, Win32cr::Foundation::HRESULT)
    getter set_default_ime : Proc(IFECommon*, Win32cr::Foundation::HRESULT)
    getter invoke_word_reg_dialog : Proc(IFECommon*, Win32cr::UI::Input::Ime::IMEDLG*, Win32cr::Foundation::HRESULT)
    getter invoke_dict_tool_dialog : Proc(IFECommon*, Win32cr::UI::Input::Ime::IMEDLG*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @is_default_ime, @set_default_ime, @invoke_word_reg_dialog, @invoke_dict_tool_dialog)
    end
  end

  @[Extern]
  struct IFECommon
    GUID = LibC::GUID.new(0x19f7151_u32, 0xe6db_u16, 0x11d0_u16, StaticArray[0x83_u8, 0xc3_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xdd_u8, 0xb8_u8, 0x2e_u8])
    getter lpVtbl : IFECommonVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFECommon*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFECommon*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFECommon*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def is_default_ime(this : IFECommon*, szName : Win32cr::Foundation::PSTR, cszName : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_default_ime.call(this, szName, cszName)
    end
    def set_default_ime(this : IFECommon*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_default_ime.call(this)
    end
    def invoke_word_reg_dialog(this : IFECommon*, pimedlg : Win32cr::UI::Input::Ime::IMEDLG*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke_word_reg_dialog.call(this, pimedlg)
    end
    def invoke_dict_tool_dialog(this : IFECommon*, pimedlg : Win32cr::UI::Input::Ime::IMEDLG*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke_dict_tool_dialog.call(this, pimedlg)
    end

  end

  @[Extern]
  struct IFELanguageVtable
    getter query_interface : Proc(IFELanguage*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFELanguage*, UInt32)
    getter release : Proc(IFELanguage*, UInt32)
    getter open : Proc(IFELanguage*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IFELanguage*, Win32cr::Foundation::HRESULT)
    getter get_j_morph_result : Proc(IFELanguage*, UInt32, UInt32, Int32, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::UI::Input::Ime::MORRSLT**, Win32cr::Foundation::HRESULT)
    getter get_conversion_mode_caps : Proc(IFELanguage*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_phonetic : Proc(IFELanguage*, Win32cr::Foundation::BSTR, Int32, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter get_conversion : Proc(IFELanguage*, Win32cr::Foundation::BSTR, Int32, Int32, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @open, @close, @get_j_morph_result, @get_conversion_mode_caps, @get_phonetic, @get_conversion)
    end
  end

  @[Extern]
  struct IFELanguage
    GUID = LibC::GUID.new(0x19f7152_u32, 0xe6db_u16, 0x11d0_u16, StaticArray[0x83_u8, 0xc3_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xdd_u8, 0xb8_u8, 0x2e_u8])
    getter lpVtbl : IFELanguageVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFELanguage*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFELanguage*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFELanguage*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def open(this : IFELanguage*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open.call(this)
    end
    def close(this : IFELanguage*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end
    def get_j_morph_result(this : IFELanguage*, dwRequest : UInt32, dwCMode : UInt32, cwchInput : Int32, pwchInput : Win32cr::Foundation::PWSTR, pfCInfo : UInt32*, ppResult : Win32cr::UI::Input::Ime::MORRSLT**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_j_morph_result.call(this, dwRequest, dwCMode, cwchInput, pwchInput, pfCInfo, ppResult)
    end
    def get_conversion_mode_caps(this : IFELanguage*, pdwCaps : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_conversion_mode_caps.call(this, pdwCaps)
    end
    def get_phonetic(this : IFELanguage*, string : Win32cr::Foundation::BSTR, start : Int32, length : Int32, phonetic : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_phonetic.call(this, string, start, length, phonetic)
    end
    def get_conversion(this : IFELanguage*, string : Win32cr::Foundation::BSTR, start : Int32, length : Int32, result : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_conversion.call(this, string, start, length, result)
    end

  end

  @[Extern]
  struct IFEDictionaryVtable
    getter query_interface : Proc(IFEDictionary*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFEDictionary*, UInt32)
    getter release : Proc(IFEDictionary*, UInt32)
    getter open : Proc(IFEDictionary*, Win32cr::Foundation::PSTR, Win32cr::UI::Input::Ime::IMESHF*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IFEDictionary*, Win32cr::Foundation::HRESULT)
    getter get_header : Proc(IFEDictionary*, Win32cr::Foundation::PSTR, Win32cr::UI::Input::Ime::IMESHF*, Win32cr::UI::Input::Ime::IMEFMT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter display_property : Proc(IFEDictionary*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter get_pos_table : Proc(IFEDictionary*, Win32cr::UI::Input::Ime::POSTBL**, Int32*, Win32cr::Foundation::HRESULT)
    getter get_words : Proc(IFEDictionary*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, UInt32, UInt32, UInt8*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter next_words : Proc(IFEDictionary*, UInt8*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter create : Proc(IFEDictionary*, Win32cr::Foundation::PSTR, Win32cr::UI::Input::Ime::IMESHF*, Win32cr::Foundation::HRESULT)
    getter set_header : Proc(IFEDictionary*, Win32cr::UI::Input::Ime::IMESHF*, Win32cr::Foundation::HRESULT)
    getter exist_word : Proc(IFEDictionary*, Win32cr::UI::Input::Ime::IMEWRD*, Win32cr::Foundation::HRESULT)
    getter exist_dependency : Proc(IFEDictionary*, Win32cr::UI::Input::Ime::IMEDP*, Win32cr::Foundation::HRESULT)
    getter register_word : Proc(IFEDictionary*, Win32cr::UI::Input::Ime::IMEREG, Win32cr::UI::Input::Ime::IMEWRD*, Win32cr::Foundation::HRESULT)
    getter register_dependency : Proc(IFEDictionary*, Win32cr::UI::Input::Ime::IMEREG, Win32cr::UI::Input::Ime::IMEDP*, Win32cr::Foundation::HRESULT)
    getter get_dependencies : Proc(IFEDictionary*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::UI::Input::Ime::IMEREL, UInt32, UInt8*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter next_dependencies : Proc(IFEDictionary*, UInt8*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter convert_from_old_msime : Proc(IFEDictionary*, Win32cr::Foundation::PSTR, Void*, Win32cr::UI::Input::Ime::IMEREG, Win32cr::Foundation::HRESULT)
    getter convert_from_user_to_sys : Proc(IFEDictionary*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @open, @close, @get_header, @display_property, @get_pos_table, @get_words, @next_words, @create, @set_header, @exist_word, @exist_dependency, @register_word, @register_dependency, @get_dependencies, @next_dependencies, @convert_from_old_msime, @convert_from_user_to_sys)
    end
  end

  @[Extern]
  struct IFEDictionary
    GUID = LibC::GUID.new(0x19f7153_u32, 0xe6db_u16, 0x11d0_u16, StaticArray[0x83_u8, 0xc3_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xdd_u8, 0xb8_u8, 0x2e_u8])
    getter lpVtbl : IFEDictionaryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFEDictionary*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFEDictionary*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFEDictionary*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def open(this : IFEDictionary*, pchDictPath : Win32cr::Foundation::PSTR, pshf : Win32cr::UI::Input::Ime::IMESHF*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open.call(this, pchDictPath, pshf)
    end
    def close(this : IFEDictionary*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end
    def get_header(this : IFEDictionary*, pchDictPath : Win32cr::Foundation::PSTR, pshf : Win32cr::UI::Input::Ime::IMESHF*, pjfmt : Win32cr::UI::Input::Ime::IMEFMT*, pulType : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_header.call(this, pchDictPath, pshf, pjfmt, pulType)
    end
    def display_property(this : IFEDictionary*, hwnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_property.call(this, hwnd)
    end
    def get_pos_table(this : IFEDictionary*, prgPosTbl : Win32cr::UI::Input::Ime::POSTBL**, pcPosTbl : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_pos_table.call(this, prgPosTbl, pcPosTbl)
    end
    def get_words(this : IFEDictionary*, pwchFirst : Win32cr::Foundation::PWSTR, pwchLast : Win32cr::Foundation::PWSTR, pwchDisplay : Win32cr::Foundation::PWSTR, ulPos : UInt32, ulSelect : UInt32, ulWordSrc : UInt32, pchBuffer : UInt8*, cbBuffer : UInt32, pcWrd : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_words.call(this, pwchFirst, pwchLast, pwchDisplay, ulPos, ulSelect, ulWordSrc, pchBuffer, cbBuffer, pcWrd)
    end
    def next_words(this : IFEDictionary*, pchBuffer : UInt8*, cbBuffer : UInt32, pcWrd : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next_words.call(this, pchBuffer, cbBuffer, pcWrd)
    end
    def create(this : IFEDictionary*, pchDictPath : Win32cr::Foundation::PSTR, pshf : Win32cr::UI::Input::Ime::IMESHF*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create.call(this, pchDictPath, pshf)
    end
    def set_header(this : IFEDictionary*, pshf : Win32cr::UI::Input::Ime::IMESHF*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_header.call(this, pshf)
    end
    def exist_word(this : IFEDictionary*, pwrd : Win32cr::UI::Input::Ime::IMEWRD*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.exist_word.call(this, pwrd)
    end
    def exist_dependency(this : IFEDictionary*, pdp : Win32cr::UI::Input::Ime::IMEDP*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.exist_dependency.call(this, pdp)
    end
    def register_word(this : IFEDictionary*, reg : Win32cr::UI::Input::Ime::IMEREG, pwrd : Win32cr::UI::Input::Ime::IMEWRD*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_word.call(this, reg, pwrd)
    end
    def register_dependency(this : IFEDictionary*, reg : Win32cr::UI::Input::Ime::IMEREG, pdp : Win32cr::UI::Input::Ime::IMEDP*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_dependency.call(this, reg, pdp)
    end
    def get_dependencies(this : IFEDictionary*, pwchKakariReading : Win32cr::Foundation::PWSTR, pwchKakariDisplay : Win32cr::Foundation::PWSTR, ulKakariPos : UInt32, pwchUkeReading : Win32cr::Foundation::PWSTR, pwchUkeDisplay : Win32cr::Foundation::PWSTR, ulUkePos : UInt32, jrel : Win32cr::UI::Input::Ime::IMEREL, ulWordSrc : UInt32, pchBuffer : UInt8*, cbBuffer : UInt32, pcdp : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dependencies.call(this, pwchKakariReading, pwchKakariDisplay, ulKakariPos, pwchUkeReading, pwchUkeDisplay, ulUkePos, jrel, ulWordSrc, pchBuffer, cbBuffer, pcdp)
    end
    def next_dependencies(this : IFEDictionary*, pchBuffer : UInt8*, cbBuffer : UInt32, pcDp : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next_dependencies.call(this, pchBuffer, cbBuffer, pcDp)
    end
    def convert_from_old_msime(this : IFEDictionary*, pchDic : Win32cr::Foundation::PSTR, pfnLog : Win32cr::UI::Input::Ime::PFNLOG, reg : Win32cr::UI::Input::Ime::IMEREG) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.convert_from_old_msime.call(this, pchDic, Win32cr::LibCBridge.arg(pfnLog, ::Pointer(Void)), reg)
    end
    def convert_from_user_to_sys(this : IFEDictionary*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.convert_from_user_to_sys.call(this)
    end

  end

  @[Extern]
  struct IImeSpecifyAppletsVtable
    getter query_interface : Proc(IImeSpecifyApplets*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IImeSpecifyApplets*, UInt32)
    getter release : Proc(IImeSpecifyApplets*, UInt32)
    getter get_applet_iid_list : Proc(IImeSpecifyApplets*, LibC::GUID*, Win32cr::UI::Input::Ime::APPLETIDLIST*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_applet_iid_list)
    end
  end

  @[Extern]
  struct IImeSpecifyApplets
    GUID = LibC::GUID.new(0x5d8e643c_u32, 0xc3a9_u16, 0x11d1_u16, StaticArray[0xaf_u8, 0xef_u8, 0x0_u8, 0x80_u8, 0x5f_u8, 0xc_u8, 0x8b_u8, 0x6d_u8])
    getter lpVtbl : IImeSpecifyAppletsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IImeSpecifyApplets*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IImeSpecifyApplets*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IImeSpecifyApplets*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_applet_iid_list(this : IImeSpecifyApplets*, refiid : LibC::GUID*, lpIIDList : Win32cr::UI::Input::Ime::APPLETIDLIST*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_applet_iid_list.call(this, refiid, lpIIDList)
    end

  end

  @[Extern]
  struct IImePadAppletVtable
    getter query_interface : Proc(IImePadApplet*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IImePadApplet*, UInt32)
    getter release : Proc(IImePadApplet*, UInt32)
    getter initialize__ : Proc(IImePadApplet*, Void*, Win32cr::Foundation::HRESULT)
    getter terminate : Proc(IImePadApplet*, Win32cr::Foundation::HRESULT)
    getter get_applet_config : Proc(IImePadApplet*, Win32cr::UI::Input::Ime::IMEAPPLETCFG*, Win32cr::Foundation::HRESULT)
    getter create_ui : Proc(IImePadApplet*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::IMEAPPLETUI*, Win32cr::Foundation::HRESULT)
    getter notify : Proc(IImePadApplet*, Void*, Int32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @terminate, @get_applet_config, @create_ui, @notify)
    end
  end

  @[Extern]
  struct IImePadApplet
    GUID = LibC::GUID.new(0x5d8e643b_u32, 0xc3a9_u16, 0x11d1_u16, StaticArray[0xaf_u8, 0xef_u8, 0x0_u8, 0x80_u8, 0x5f_u8, 0xc_u8, 0x8b_u8, 0x6d_u8])
    getter lpVtbl : IImePadAppletVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IImePadApplet*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IImePadApplet*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IImePadApplet*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IImePadApplet*, lpIImePad : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, lpIImePad)
    end
    def terminate(this : IImePadApplet*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.terminate.call(this)
    end
    def get_applet_config(this : IImePadApplet*, lpAppletCfg : Win32cr::UI::Input::Ime::IMEAPPLETCFG*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_applet_config.call(this, lpAppletCfg)
    end
    def create_ui(this : IImePadApplet*, hwndParent : Win32cr::Foundation::HWND, lpImeAppletUI : Win32cr::UI::Input::Ime::IMEAPPLETUI*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_ui.call(this, hwndParent, lpImeAppletUI)
    end
    def notify(this : IImePadApplet*, lpImePad : Void*, notify : Int32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify.call(this, lpImePad, notify, wParam, lParam)
    end

  end

  @[Extern]
  struct IImePadVtable
    getter query_interface : Proc(IImePad*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IImePad*, UInt32)
    getter release : Proc(IImePad*, UInt32)
    getter request : Proc(IImePad*, Void*, Win32cr::UI::Input::Ime::IME_PAD_REQUEST_FLAGS, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @request)
    end
  end

  @[Extern]
  struct IImePad
    GUID = LibC::GUID.new(0x5d8e643a_u32, 0xc3a9_u16, 0x11d1_u16, StaticArray[0xaf_u8, 0xef_u8, 0x0_u8, 0x80_u8, 0x5f_u8, 0xc_u8, 0x8b_u8, 0x6d_u8])
    getter lpVtbl : IImePadVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IImePad*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IImePad*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IImePad*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def request(this : IImePad*, pIImePadApplet : Void*, reqId : Win32cr::UI::Input::Ime::IME_PAD_REQUEST_FLAGS, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.request.call(this, pIImePadApplet, reqId, wParam, lParam)
    end

  end

  @[Extern]
  struct IImePlugInDictDictionaryListVtable
    getter query_interface : Proc(IImePlugInDictDictionaryList*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IImePlugInDictDictionaryList*, UInt32)
    getter release : Proc(IImePlugInDictDictionaryList*, UInt32)
    getter get_dictionaries_in_use : Proc(IImePlugInDictDictionaryList*, Win32cr::System::Com::SAFEARRAY**, Win32cr::System::Com::SAFEARRAY**, Win32cr::System::Com::SAFEARRAY**, Win32cr::Foundation::HRESULT)
    getter delete_dictionary : Proc(IImePlugInDictDictionaryList*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_dictionaries_in_use, @delete_dictionary)
    end
  end

  @[Extern]
  struct IImePlugInDictDictionaryList
    GUID = LibC::GUID.new(0x98752974_u32, 0xb0a6_u16, 0x489b_u16, StaticArray[0x8f_u8, 0x6f_u8, 0xbf_u8, 0xf3_u8, 0x76_u8, 0x9c_u8, 0x8e_u8, 0xeb_u8])
    getter lpVtbl : IImePlugInDictDictionaryListVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IImePlugInDictDictionaryList*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IImePlugInDictDictionaryList*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IImePlugInDictDictionaryList*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_dictionaries_in_use(this : IImePlugInDictDictionaryList*, prgDictionaryGUID : Win32cr::System::Com::SAFEARRAY**, prgDateCreated : Win32cr::System::Com::SAFEARRAY**, prgfEncrypted : Win32cr::System::Com::SAFEARRAY**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dictionaries_in_use.call(this, prgDictionaryGUID, prgDateCreated, prgfEncrypted)
    end
    def delete_dictionary(this : IImePlugInDictDictionaryList*, bstrDictionaryGUID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_dictionary.call(this, bstrDictionaryGUID)
    end

  end

  @[Extern]
  struct IEnumRegisterWordAVtable
    getter query_interface : Proc(IEnumRegisterWordA*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumRegisterWordA*, UInt32)
    getter release : Proc(IEnumRegisterWordA*, UInt32)
    getter clone : Proc(IEnumRegisterWordA*, Void**, Win32cr::Foundation::HRESULT)
    getter next__ : Proc(IEnumRegisterWordA*, UInt32, Win32cr::UI::Input::Ime::REGISTERWORDA*, UInt32*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumRegisterWordA*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumRegisterWordA*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @clone, @next__, @reset, @skip)
    end
  end

  @[Extern]
  struct IEnumRegisterWordA
    GUID = LibC::GUID.new(0x8c03412_u32, 0xf96b_u16, 0x11d0_u16, StaticArray[0xa4_u8, 0x75_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6b_u8, 0xcc_u8, 0x59_u8])
    getter lpVtbl : IEnumRegisterWordAVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumRegisterWordA*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumRegisterWordA*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumRegisterWordA*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def clone(this : IEnumRegisterWordA*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnum)
    end
    def next__(this : IEnumRegisterWordA*, ulCount : UInt32, rgRegisterWord : Win32cr::UI::Input::Ime::REGISTERWORDA*, pcFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, ulCount, rgRegisterWord, pcFetched)
    end
    def reset(this : IEnumRegisterWordA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def skip(this : IEnumRegisterWordA*, ulCount : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, ulCount)
    end

  end

  @[Extern]
  struct IEnumRegisterWordWVtable
    getter query_interface : Proc(IEnumRegisterWordW*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumRegisterWordW*, UInt32)
    getter release : Proc(IEnumRegisterWordW*, UInt32)
    getter clone : Proc(IEnumRegisterWordW*, Void**, Win32cr::Foundation::HRESULT)
    getter next__ : Proc(IEnumRegisterWordW*, UInt32, Win32cr::UI::Input::Ime::REGISTERWORDW*, UInt32*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumRegisterWordW*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumRegisterWordW*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @clone, @next__, @reset, @skip)
    end
  end

  @[Extern]
  struct IEnumRegisterWordW
    GUID = LibC::GUID.new(0x4955dd31_u32, 0xb159_u16, 0x11d0_u16, StaticArray[0x8f_u8, 0xcf_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6b_u8, 0xcc_u8, 0x59_u8])
    getter lpVtbl : IEnumRegisterWordWVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumRegisterWordW*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumRegisterWordW*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumRegisterWordW*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def clone(this : IEnumRegisterWordW*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnum)
    end
    def next__(this : IEnumRegisterWordW*, ulCount : UInt32, rgRegisterWord : Win32cr::UI::Input::Ime::REGISTERWORDW*, pcFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, ulCount, rgRegisterWord, pcFetched)
    end
    def reset(this : IEnumRegisterWordW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def skip(this : IEnumRegisterWordW*, ulCount : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, ulCount)
    end

  end

  @[Extern]
  struct IEnumInputContextVtable
    getter query_interface : Proc(IEnumInputContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumInputContext*, UInt32)
    getter release : Proc(IEnumInputContext*, UInt32)
    getter clone : Proc(IEnumInputContext*, Void**, Win32cr::Foundation::HRESULT)
    getter next__ : Proc(IEnumInputContext*, UInt32, Win32cr::UI::Input::Ime::HIMC*, UInt32*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumInputContext*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumInputContext*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @clone, @next__, @reset, @skip)
    end
  end

  @[Extern]
  struct IEnumInputContext
    GUID = LibC::GUID.new(0x9b5eab0_u32, 0xf997_u16, 0x11d1_u16, StaticArray[0x93_u8, 0xd4_u8, 0x0_u8, 0x60_u8, 0xb0_u8, 0x67_u8, 0xb8_u8, 0x6e_u8])
    getter lpVtbl : IEnumInputContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumInputContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumInputContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumInputContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def clone(this : IEnumInputContext*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppEnum)
    end
    def next__(this : IEnumInputContext*, ulCount : UInt32, rgInputContext : Win32cr::UI::Input::Ime::HIMC*, pcFetched : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, ulCount, rgInputContext, pcFetched)
    end
    def reset(this : IEnumInputContext*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def skip(this : IEnumInputContext*, ulCount : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, ulCount)
    end

  end

  @[Extern]
  struct IActiveIMMRegistrarVtable
    getter query_interface : Proc(IActiveIMMRegistrar*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IActiveIMMRegistrar*, UInt32)
    getter release : Proc(IActiveIMMRegistrar*, UInt32)
    getter register_ime : Proc(IActiveIMMRegistrar*, LibC::GUID*, UInt16, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter unregister_ime : Proc(IActiveIMMRegistrar*, LibC::GUID*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register_ime, @unregister_ime)
    end
  end

  @[Extern]
  struct IActiveIMMRegistrar
    GUID = LibC::GUID.new(0xb3458082_u32, 0xbd00_u16, 0x11d1_u16, StaticArray[0x93_u8, 0x9b_u8, 0x0_u8, 0x60_u8, 0xb0_u8, 0x67_u8, 0xb8_u8, 0x6e_u8])
    getter lpVtbl : IActiveIMMRegistrarVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IActiveIMMRegistrar*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IActiveIMMRegistrar*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IActiveIMMRegistrar*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register_ime(this : IActiveIMMRegistrar*, rclsid : LibC::GUID*, lgid : UInt16, pszIconFile : Win32cr::Foundation::PWSTR, pszDesc : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_ime.call(this, rclsid, lgid, pszIconFile, pszDesc)
    end
    def unregister_ime(this : IActiveIMMRegistrar*, rclsid : LibC::GUID*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unregister_ime.call(this, rclsid)
    end

  end

  @[Extern]
  struct IActiveIMMMessagePumpOwnerVtable
    getter query_interface : Proc(IActiveIMMMessagePumpOwner*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IActiveIMMMessagePumpOwner*, UInt32)
    getter release : Proc(IActiveIMMMessagePumpOwner*, UInt32)
    getter start : Proc(IActiveIMMMessagePumpOwner*, Win32cr::Foundation::HRESULT)
    getter end__ : Proc(IActiveIMMMessagePumpOwner*, Win32cr::Foundation::HRESULT)
    getter on_translate_message : Proc(IActiveIMMMessagePumpOwner*, Win32cr::UI::WindowsAndMessaging::MSG*, Win32cr::Foundation::HRESULT)
    getter pause : Proc(IActiveIMMMessagePumpOwner*, UInt32*, Win32cr::Foundation::HRESULT)
    getter resume : Proc(IActiveIMMMessagePumpOwner*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @start, @end__, @on_translate_message, @pause, @resume)
    end
  end

  @[Extern]
  struct IActiveIMMMessagePumpOwner
    GUID = LibC::GUID.new(0xb5cf2cfa_u32, 0x8aeb_u16, 0x11d1_u16, StaticArray[0x93_u8, 0x64_u8, 0x0_u8, 0x60_u8, 0xb0_u8, 0x67_u8, 0xb8_u8, 0x6e_u8])
    getter lpVtbl : IActiveIMMMessagePumpOwnerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IActiveIMMMessagePumpOwner*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IActiveIMMMessagePumpOwner*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IActiveIMMMessagePumpOwner*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def start(this : IActiveIMMMessagePumpOwner*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start.call(this)
    end
    def end__(this : IActiveIMMMessagePumpOwner*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end__.call(this)
    end
    def on_translate_message(this : IActiveIMMMessagePumpOwner*, pMsg : Win32cr::UI::WindowsAndMessaging::MSG*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_translate_message.call(this, pMsg)
    end
    def pause(this : IActiveIMMMessagePumpOwner*, pdwCookie : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.pause.call(this, pdwCookie)
    end
    def resume(this : IActiveIMMMessagePumpOwner*, dwCookie : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume.call(this, dwCookie)
    end

  end

  @[Extern]
  struct IActiveIMMAppVtable
    getter query_interface : Proc(IActiveIMMApp*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IActiveIMMApp*, UInt32)
    getter release : Proc(IActiveIMMApp*, UInt32)
    getter associate_context : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::HIMC*, Win32cr::Foundation::HRESULT)
    getter configure_imea : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HWND, UInt32, Win32cr::UI::Input::Ime::REGISTERWORDA*, Win32cr::Foundation::HRESULT)
    getter configure_imew : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HWND, UInt32, Win32cr::UI::Input::Ime::REGISTERWORDW*, Win32cr::Foundation::HRESULT)
    getter create_context : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC*, Win32cr::Foundation::HRESULT)
    getter destroy_context : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::HRESULT)
    getter enum_register_word_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PSTR, UInt32, Win32cr::Foundation::PSTR, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter enum_register_word_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter escape_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter escape_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter get_candidate_list_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_candidate_list_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_candidate_list_count_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_candidate_list_count_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_candidate_window : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, Win32cr::UI::Input::Ime::CANDIDATEFORM*, Win32cr::Foundation::HRESULT)
    getter get_composition_font_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Graphics::Gdi::LOGFONTA*, Win32cr::Foundation::HRESULT)
    getter get_composition_font_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Graphics::Gdi::LOGFONTW*, Win32cr::Foundation::HRESULT)
    getter get_composition_string_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Int32*, Void*, Win32cr::Foundation::HRESULT)
    getter get_composition_string_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Int32*, Void*, Win32cr::Foundation::HRESULT)
    getter get_composition_window : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::COMPOSITIONFORM*, Win32cr::Foundation::HRESULT)
    getter get_context : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::HIMC*, Win32cr::Foundation::HRESULT)
    getter get_conversion_list_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::PSTR, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_conversion_list_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::PWSTR, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_conversion_status : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_default_ime_wnd : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, Win32cr::Foundation::HWND*, Win32cr::Foundation::HRESULT)
    getter get_description_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::Foundation::PSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_description_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_guide_line_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::Foundation::PSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_guide_line_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_ime_file_name_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::Foundation::PSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_ime_file_name_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_open_status : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::HRESULT)
    getter get_property : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_register_word_style_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::UI::Input::Ime::STYLEBUFA*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_register_word_style_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::UI::Input::Ime::STYLEBUFW*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_status_window_pos : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter get_virtual_key : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, UInt32*, Win32cr::Foundation::HRESULT)
    getter install_imea : Proc(IActiveIMMApp*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::UI::Input::KeyboardAndMouse::HKL*, Win32cr::Foundation::HRESULT)
    getter install_imew : Proc(IActiveIMMApp*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::UI::Input::KeyboardAndMouse::HKL*, Win32cr::Foundation::HRESULT)
    getter is_ime : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HRESULT)
    getter is_ui_message_a : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter is_ui_message_w : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter notify_ime : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter register_word_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PSTR, UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter register_word_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter release_context : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::HRESULT)
    getter set_candidate_window : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::CANDIDATEFORM*, Win32cr::Foundation::HRESULT)
    getter set_composition_font_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Graphics::Gdi::LOGFONTA*, Win32cr::Foundation::HRESULT)
    getter set_composition_font_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Graphics::Gdi::LOGFONTW*, Win32cr::Foundation::HRESULT)
    getter set_composition_string_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_composition_string_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_composition_window : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::COMPOSITIONFORM*, Win32cr::Foundation::HRESULT)
    getter set_conversion_status : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter set_open_status : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_status_window_pos : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter simulate_hot_key : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::HRESULT)
    getter unregister_word_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PSTR, UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter unregister_word_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter activate : Proc(IActiveIMMApp*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter deactivate : Proc(IActiveIMMApp*, Win32cr::Foundation::HRESULT)
    getter on_def_window_proc : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter filter_client_windows : Proc(IActiveIMMApp*, UInt16*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_code_page_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_lang_id : Proc(IActiveIMMApp*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt16*, Win32cr::Foundation::HRESULT)
    getter associate_context_ex : Proc(IActiveIMMApp*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::HIMC, UInt32, Win32cr::Foundation::HRESULT)
    getter disable_ime : Proc(IActiveIMMApp*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_ime_menu_items_a : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_ime_menu_items_w : Proc(IActiveIMMApp*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter enum_input_context : Proc(IActiveIMMApp*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @associate_context, @configure_imea, @configure_imew, @create_context, @destroy_context, @enum_register_word_a, @enum_register_word_w, @escape_a, @escape_w, @get_candidate_list_a, @get_candidate_list_w, @get_candidate_list_count_a, @get_candidate_list_count_w, @get_candidate_window, @get_composition_font_a, @get_composition_font_w, @get_composition_string_a, @get_composition_string_w, @get_composition_window, @get_context, @get_conversion_list_a, @get_conversion_list_w, @get_conversion_status, @get_default_ime_wnd, @get_description_a, @get_description_w, @get_guide_line_a, @get_guide_line_w, @get_ime_file_name_a, @get_ime_file_name_w, @get_open_status, @get_property, @get_register_word_style_a, @get_register_word_style_w, @get_status_window_pos, @get_virtual_key, @install_imea, @install_imew, @is_ime, @is_ui_message_a, @is_ui_message_w, @notify_ime, @register_word_a, @register_word_w, @release_context, @set_candidate_window, @set_composition_font_a, @set_composition_font_w, @set_composition_string_a, @set_composition_string_w, @set_composition_window, @set_conversion_status, @set_open_status, @set_status_window_pos, @simulate_hot_key, @unregister_word_a, @unregister_word_w, @activate, @deactivate, @on_def_window_proc, @filter_client_windows, @get_code_page_a, @get_lang_id, @associate_context_ex, @disable_ime, @get_ime_menu_items_a, @get_ime_menu_items_w, @enum_input_context)
    end
  end

  @[Extern]
  struct IActiveIMMApp
    GUID = LibC::GUID.new(0x8c0e040_u32, 0x62d1_u16, 0x11d1_u16, StaticArray[0x93_u8, 0x26_u8, 0x0_u8, 0x60_u8, 0xb0_u8, 0x67_u8, 0xb8_u8, 0x6e_u8])
    getter lpVtbl : IActiveIMMAppVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IActiveIMMApp*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IActiveIMMApp*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IActiveIMMApp*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def associate_context(this : IActiveIMMApp*, hWnd : Win32cr::Foundation::HWND, hIME : Win32cr::UI::Input::Ime::HIMC, phPrev : Win32cr::UI::Input::Ime::HIMC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.associate_context.call(this, hWnd, hIME, phPrev)
    end
    def configure_imea(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hWnd : Win32cr::Foundation::HWND, dwMode : UInt32, pData : Win32cr::UI::Input::Ime::REGISTERWORDA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.configure_imea.call(this, hKL, hWnd, dwMode, pData)
    end
    def configure_imew(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hWnd : Win32cr::Foundation::HWND, dwMode : UInt32, pData : Win32cr::UI::Input::Ime::REGISTERWORDW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.configure_imew.call(this, hKL, hWnd, dwMode, pData)
    end
    def create_context(this : IActiveIMMApp*, phIMC : Win32cr::UI::Input::Ime::HIMC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_context.call(this, phIMC)
    end
    def destroy_context(this : IActiveIMMApp*, hIME : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.destroy_context.call(this, hIME)
    end
    def enum_register_word_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PSTR, pData : Void*, pEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_register_word_a.call(this, hKL, szReading, dwStyle, szRegister, pData, pEnum)
    end
    def enum_register_word_w(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PWSTR, pData : Void*, pEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_register_word_w.call(this, hKL, szReading, dwStyle, szRegister, pData, pEnum)
    end
    def escape_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hIMC : Win32cr::UI::Input::Ime::HIMC, uEscape : UInt32, pData : Void*, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.escape_a.call(this, hKL, hIMC, uEscape, pData, plResult)
    end
    def escape_w(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hIMC : Win32cr::UI::Input::Ime::HIMC, uEscape : UInt32, pData : Void*, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.escape_w.call(this, hKL, hIMC, uEscape, pData, plResult)
    end
    def get_candidate_list_a(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, uBufLen : UInt32, pCandList : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_list_a.call(this, hIMC, dwIndex, uBufLen, pCandList, puCopied)
    end
    def get_candidate_list_w(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, uBufLen : UInt32, pCandList : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_list_w.call(this, hIMC, dwIndex, uBufLen, pCandList, puCopied)
    end
    def get_candidate_list_count_a(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, pdwListSize : UInt32*, pdwBufLen : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_list_count_a.call(this, hIMC, pdwListSize, pdwBufLen)
    end
    def get_candidate_list_count_w(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, pdwListSize : UInt32*, pdwBufLen : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_list_count_w.call(this, hIMC, pdwListSize, pdwBufLen)
    end
    def get_candidate_window(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, pCandidate : Win32cr::UI::Input::Ime::CANDIDATEFORM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_window.call(this, hIMC, dwIndex, pCandidate)
    end
    def get_composition_font_a(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, plf : Win32cr::Graphics::Gdi::LOGFONTA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_font_a.call(this, hIMC, plf)
    end
    def get_composition_font_w(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, plf : Win32cr::Graphics::Gdi::LOGFONTW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_font_w.call(this, hIMC, plf)
    end
    def get_composition_string_a(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, dwBufLen : UInt32, plCopied : Int32*, pBuf : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_string_a.call(this, hIMC, dwIndex, dwBufLen, plCopied, pBuf)
    end
    def get_composition_string_w(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, dwBufLen : UInt32, plCopied : Int32*, pBuf : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_string_w.call(this, hIMC, dwIndex, dwBufLen, plCopied, pBuf)
    end
    def get_composition_window(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, pCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_window.call(this, hIMC, pCompForm)
    end
    def get_context(this : IActiveIMMApp*, hWnd : Win32cr::Foundation::HWND, phIMC : Win32cr::UI::Input::Ime::HIMC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_context.call(this, hWnd, phIMC)
    end
    def get_conversion_list_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hIMC : Win32cr::UI::Input::Ime::HIMC, pSrc : Win32cr::Foundation::PSTR, uBufLen : UInt32, uFlag : UInt32, pDst : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_conversion_list_a.call(this, hKL, hIMC, pSrc, uBufLen, uFlag, pDst, puCopied)
    end
    def get_conversion_list_w(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hIMC : Win32cr::UI::Input::Ime::HIMC, pSrc : Win32cr::Foundation::PWSTR, uBufLen : UInt32, uFlag : UInt32, pDst : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_conversion_list_w.call(this, hKL, hIMC, pSrc, uBufLen, uFlag, pDst, puCopied)
    end
    def get_conversion_status(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, pfdwConversion : UInt32*, pfdwSentence : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_conversion_status.call(this, hIMC, pfdwConversion, pfdwSentence)
    end
    def get_default_ime_wnd(this : IActiveIMMApp*, hWnd : Win32cr::Foundation::HWND, phDefWnd : Win32cr::Foundation::HWND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_default_ime_wnd.call(this, hWnd, phDefWnd)
    end
    def get_description_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uBufLen : UInt32, szDescription : Win32cr::Foundation::PSTR, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_description_a.call(this, hKL, uBufLen, szDescription, puCopied)
    end
    def get_description_w(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uBufLen : UInt32, szDescription : Win32cr::Foundation::PWSTR, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_description_w.call(this, hKL, uBufLen, szDescription, puCopied)
    end
    def get_guide_line_a(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, dwBufLen : UInt32, pBuf : Win32cr::Foundation::PSTR, pdwResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_guide_line_a.call(this, hIMC, dwIndex, dwBufLen, pBuf, pdwResult)
    end
    def get_guide_line_w(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, dwBufLen : UInt32, pBuf : Win32cr::Foundation::PWSTR, pdwResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_guide_line_w.call(this, hIMC, dwIndex, dwBufLen, pBuf, pdwResult)
    end
    def get_ime_file_name_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uBufLen : UInt32, szFileName : Win32cr::Foundation::PSTR, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ime_file_name_a.call(this, hKL, uBufLen, szFileName, puCopied)
    end
    def get_ime_file_name_w(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uBufLen : UInt32, szFileName : Win32cr::Foundation::PWSTR, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ime_file_name_w.call(this, hKL, uBufLen, szFileName, puCopied)
    end
    def get_open_status(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_open_status.call(this, hIMC)
    end
    def get_property(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, fdwIndex : UInt32, pdwProperty : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property.call(this, hKL, fdwIndex, pdwProperty)
    end
    def get_register_word_style_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, nItem : UInt32, pStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFA*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_register_word_style_a.call(this, hKL, nItem, pStyleBuf, puCopied)
    end
    def get_register_word_style_w(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, nItem : UInt32, pStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFW*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_register_word_style_w.call(this, hKL, nItem, pStyleBuf, puCopied)
    end
    def get_status_window_pos(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, pptPos : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status_window_pos.call(this, hIMC, pptPos)
    end
    def get_virtual_key(this : IActiveIMMApp*, hWnd : Win32cr::Foundation::HWND, puVirtualKey : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_virtual_key.call(this, hWnd, puVirtualKey)
    end
    def install_imea(this : IActiveIMMApp*, szIMEFileName : Win32cr::Foundation::PSTR, szLayoutText : Win32cr::Foundation::PSTR, phKL : Win32cr::UI::Input::KeyboardAndMouse::HKL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.install_imea.call(this, szIMEFileName, szLayoutText, phKL)
    end
    def install_imew(this : IActiveIMMApp*, szIMEFileName : Win32cr::Foundation::PWSTR, szLayoutText : Win32cr::Foundation::PWSTR, phKL : Win32cr::UI::Input::KeyboardAndMouse::HKL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.install_imew.call(this, szIMEFileName, szLayoutText, phKL)
    end
    def is_ime(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ime.call(this, hKL)
    end
    def is_ui_message_a(this : IActiveIMMApp*, hWndIME : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_message_a.call(this, hWndIME, msg, wParam, lParam)
    end
    def is_ui_message_w(this : IActiveIMMApp*, hWndIME : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_message_w.call(this, hWndIME, msg, wParam, lParam)
    end
    def notify_ime(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwAction : UInt32, dwIndex : UInt32, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_ime.call(this, hIMC, dwAction, dwIndex, dwValue)
    end
    def register_word_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_word_a.call(this, hKL, szReading, dwStyle, szRegister)
    end
    def register_word_w(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_word_w.call(this, hKL, szReading, dwStyle, szRegister)
    end
    def release_context(this : IActiveIMMApp*, hWnd : Win32cr::Foundation::HWND, hIMC : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_context.call(this, hWnd, hIMC)
    end
    def set_candidate_window(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, pCandidate : Win32cr::UI::Input::Ime::CANDIDATEFORM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_candidate_window.call(this, hIMC, pCandidate)
    end
    def set_composition_font_a(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, plf : Win32cr::Graphics::Gdi::LOGFONTA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_font_a.call(this, hIMC, plf)
    end
    def set_composition_font_w(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, plf : Win32cr::Graphics::Gdi::LOGFONTW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_font_w.call(this, hIMC, plf)
    end
    def set_composition_string_a(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, pComp : Void*, dwCompLen : UInt32, pRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_string_a.call(this, hIMC, dwIndex, pComp, dwCompLen, pRead, dwReadLen)
    end
    def set_composition_string_w(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, pComp : Void*, dwCompLen : UInt32, pRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_string_w.call(this, hIMC, dwIndex, pComp, dwCompLen, pRead, dwReadLen)
    end
    def set_composition_window(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, pCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_window.call(this, hIMC, pCompForm)
    end
    def set_conversion_status(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, fdwConversion : UInt32, fdwSentence : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_conversion_status.call(this, hIMC, fdwConversion, fdwSentence)
    end
    def set_open_status(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, fOpen : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_open_status.call(this, hIMC, fOpen)
    end
    def set_status_window_pos(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, pptPos : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_status_window_pos.call(this, hIMC, pptPos)
    end
    def simulate_hot_key(this : IActiveIMMApp*, hWnd : Win32cr::Foundation::HWND, dwHotKeyID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.simulate_hot_key.call(this, hWnd, dwHotKeyID)
    end
    def unregister_word_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PSTR, dwStyle : UInt32, szUnregister : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unregister_word_a.call(this, hKL, szReading, dwStyle, szUnregister)
    end
    def unregister_word_w(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szUnregister : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unregister_word_w.call(this, hKL, szReading, dwStyle, szUnregister)
    end
    def activate(this : IActiveIMMApp*, fRestoreLayout : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.activate.call(this, fRestoreLayout)
    end
    def deactivate(this : IActiveIMMApp*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.deactivate.call(this)
    end
    def on_def_window_proc(this : IActiveIMMApp*, hWnd : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_def_window_proc.call(this, hWnd, msg, wParam, lParam, plResult)
    end
    def filter_client_windows(this : IActiveIMMApp*, aaClassList : UInt16*, uSize : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.filter_client_windows.call(this, aaClassList, uSize)
    end
    def get_code_page_a(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uCodePage : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_code_page_a.call(this, hKL, uCodePage)
    end
    def get_lang_id(this : IActiveIMMApp*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, plid : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lang_id.call(this, hKL, plid)
    end
    def associate_context_ex(this : IActiveIMMApp*, hWnd : Win32cr::Foundation::HWND, hIMC : Win32cr::UI::Input::Ime::HIMC, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.associate_context_ex.call(this, hWnd, hIMC, dwFlags)
    end
    def disable_ime(this : IActiveIMMApp*, idThread : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disable_ime.call(this, idThread)
    end
    def get_ime_menu_items_a(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwFlags : UInt32, dwType : UInt32, pImeParentMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, pImeMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, dwSize : UInt32, pdwResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ime_menu_items_a.call(this, hIMC, dwFlags, dwType, pImeParentMenu, pImeMenu, dwSize, pdwResult)
    end
    def get_ime_menu_items_w(this : IActiveIMMApp*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwFlags : UInt32, dwType : UInt32, pImeParentMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, pImeMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, dwSize : UInt32, pdwResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ime_menu_items_w.call(this, hIMC, dwFlags, dwType, pImeParentMenu, pImeMenu, dwSize, pdwResult)
    end
    def enum_input_context(this : IActiveIMMApp*, idThread : UInt32, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_input_context.call(this, idThread, ppEnum)
    end

  end

  @[Extern]
  struct IActiveIMMIMEVtable
    getter query_interface : Proc(IActiveIMMIME*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IActiveIMMIME*, UInt32)
    getter release : Proc(IActiveIMMIME*, UInt32)
    getter associate_context : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::HIMC*, Win32cr::Foundation::HRESULT)
    getter configure_imea : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HWND, UInt32, Win32cr::UI::Input::Ime::REGISTERWORDA*, Win32cr::Foundation::HRESULT)
    getter configure_imew : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HWND, UInt32, Win32cr::UI::Input::Ime::REGISTERWORDW*, Win32cr::Foundation::HRESULT)
    getter create_context : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC*, Win32cr::Foundation::HRESULT)
    getter destroy_context : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::HRESULT)
    getter enum_register_word_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PSTR, UInt32, Win32cr::Foundation::PSTR, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter enum_register_word_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter escape_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter escape_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter get_candidate_list_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_candidate_list_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_candidate_list_count_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_candidate_list_count_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_candidate_window : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, Win32cr::UI::Input::Ime::CANDIDATEFORM*, Win32cr::Foundation::HRESULT)
    getter get_composition_font_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Graphics::Gdi::LOGFONTA*, Win32cr::Foundation::HRESULT)
    getter get_composition_font_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Graphics::Gdi::LOGFONTW*, Win32cr::Foundation::HRESULT)
    getter get_composition_string_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Int32*, Void*, Win32cr::Foundation::HRESULT)
    getter get_composition_string_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Int32*, Void*, Win32cr::Foundation::HRESULT)
    getter get_composition_window : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::COMPOSITIONFORM*, Win32cr::Foundation::HRESULT)
    getter get_context : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::HIMC*, Win32cr::Foundation::HRESULT)
    getter get_conversion_list_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::PSTR, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_conversion_list_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::PWSTR, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_conversion_status : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_default_ime_wnd : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, Win32cr::Foundation::HWND*, Win32cr::Foundation::HRESULT)
    getter get_description_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::Foundation::PSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_description_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_guide_line_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::Foundation::PSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_guide_line_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_ime_file_name_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::Foundation::PSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_ime_file_name_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_open_status : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::HRESULT)
    getter get_property : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_register_word_style_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::UI::Input::Ime::STYLEBUFA*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_register_word_style_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32, Win32cr::UI::Input::Ime::STYLEBUFW*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_status_window_pos : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter get_virtual_key : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, UInt32*, Win32cr::Foundation::HRESULT)
    getter install_imea : Proc(IActiveIMMIME*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::UI::Input::KeyboardAndMouse::HKL*, Win32cr::Foundation::HRESULT)
    getter install_imew : Proc(IActiveIMMIME*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::UI::Input::KeyboardAndMouse::HKL*, Win32cr::Foundation::HRESULT)
    getter is_ime : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HRESULT)
    getter is_ui_message_a : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter is_ui_message_w : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)
    getter notify_ime : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter register_word_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PSTR, UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter register_word_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter release_context : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::HRESULT)
    getter set_candidate_window : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::CANDIDATEFORM*, Win32cr::Foundation::HRESULT)
    getter set_composition_font_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Graphics::Gdi::LOGFONTA*, Win32cr::Foundation::HRESULT)
    getter set_composition_font_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Graphics::Gdi::LOGFONTW*, Win32cr::Foundation::HRESULT)
    getter set_composition_string_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_composition_string_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_composition_window : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::COMPOSITIONFORM*, Win32cr::Foundation::HRESULT)
    getter set_conversion_status : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter set_open_status : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_status_window_pos : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter simulate_hot_key : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::HRESULT)
    getter unregister_word_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PSTR, UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter unregister_word_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter generate_message : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::HRESULT)
    getter lock_imc : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::UI::Input::Ime::INPUTCONTEXT**, Win32cr::Foundation::HRESULT)
    getter unlock_imc : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::HRESULT)
    getter get_imc_lock_count : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32*, Win32cr::Foundation::HRESULT)
    getter create_imcc : Proc(IActiveIMMIME*, UInt32, Win32cr::UI::Input::Ime::HIMCC*, Win32cr::Foundation::HRESULT)
    getter destroy_imcc : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMCC, Win32cr::Foundation::HRESULT)
    getter lock_imcc : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMCC, Void**, Win32cr::Foundation::HRESULT)
    getter unlock_imcc : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMCC, Win32cr::Foundation::HRESULT)
    getter re_size_imcc : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMCC, UInt32, Win32cr::UI::Input::Ime::HIMCC*, Win32cr::Foundation::HRESULT)
    getter get_imcc_size : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMCC, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_imcc_lock_count : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMCC, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_hot_key : Proc(IActiveIMMIME*, UInt32, UInt32*, UInt32*, Win32cr::UI::Input::KeyboardAndMouse::HKL*, Win32cr::Foundation::HRESULT)
    getter set_hot_key : Proc(IActiveIMMIME*, UInt32, UInt32, UInt32, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HRESULT)
    getter create_soft_keyboard : Proc(IActiveIMMIME*, UInt32, Win32cr::Foundation::HWND, Int32, Int32, Win32cr::Foundation::HWND*, Win32cr::Foundation::HRESULT)
    getter destroy_soft_keyboard : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter show_soft_keyboard : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, Int32, Win32cr::Foundation::HRESULT)
    getter get_code_page_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_lang_id : Proc(IActiveIMMIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, UInt16*, Win32cr::Foundation::HRESULT)
    getter keybd_event : Proc(IActiveIMMIME*, UInt16, UInt8, UInt8, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter lock_modal : Proc(IActiveIMMIME*, Win32cr::Foundation::HRESULT)
    getter unlock_modal : Proc(IActiveIMMIME*, Win32cr::Foundation::HRESULT)
    getter associate_context_ex : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, Win32cr::UI::Input::Ime::HIMC, UInt32, Win32cr::Foundation::HRESULT)
    getter disable_ime : Proc(IActiveIMMIME*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_ime_menu_items_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_ime_menu_items_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter enum_input_context : Proc(IActiveIMMIME*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter request_message_a : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter request_message_w : Proc(IActiveIMMIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter send_imca : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter send_imcw : Proc(IActiveIMMIME*, Win32cr::Foundation::HWND, UInt32, Win32cr::Foundation::WPARAM, Win32cr::Foundation::LPARAM, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter is_sleeping : Proc(IActiveIMMIME*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @associate_context, @configure_imea, @configure_imew, @create_context, @destroy_context, @enum_register_word_a, @enum_register_word_w, @escape_a, @escape_w, @get_candidate_list_a, @get_candidate_list_w, @get_candidate_list_count_a, @get_candidate_list_count_w, @get_candidate_window, @get_composition_font_a, @get_composition_font_w, @get_composition_string_a, @get_composition_string_w, @get_composition_window, @get_context, @get_conversion_list_a, @get_conversion_list_w, @get_conversion_status, @get_default_ime_wnd, @get_description_a, @get_description_w, @get_guide_line_a, @get_guide_line_w, @get_ime_file_name_a, @get_ime_file_name_w, @get_open_status, @get_property, @get_register_word_style_a, @get_register_word_style_w, @get_status_window_pos, @get_virtual_key, @install_imea, @install_imew, @is_ime, @is_ui_message_a, @is_ui_message_w, @notify_ime, @register_word_a, @register_word_w, @release_context, @set_candidate_window, @set_composition_font_a, @set_composition_font_w, @set_composition_string_a, @set_composition_string_w, @set_composition_window, @set_conversion_status, @set_open_status, @set_status_window_pos, @simulate_hot_key, @unregister_word_a, @unregister_word_w, @generate_message, @lock_imc, @unlock_imc, @get_imc_lock_count, @create_imcc, @destroy_imcc, @lock_imcc, @unlock_imcc, @re_size_imcc, @get_imcc_size, @get_imcc_lock_count, @get_hot_key, @set_hot_key, @create_soft_keyboard, @destroy_soft_keyboard, @show_soft_keyboard, @get_code_page_a, @get_lang_id, @keybd_event, @lock_modal, @unlock_modal, @associate_context_ex, @disable_ime, @get_ime_menu_items_a, @get_ime_menu_items_w, @enum_input_context, @request_message_a, @request_message_w, @send_imca, @send_imcw, @is_sleeping)
    end
  end

  @[Extern]
  struct IActiveIMMIME
    GUID = LibC::GUID.new(0x8c03411_u32, 0xf96b_u16, 0x11d0_u16, StaticArray[0xa4_u8, 0x75_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6b_u8, 0xcc_u8, 0x59_u8])
    getter lpVtbl : IActiveIMMIMEVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IActiveIMMIME*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IActiveIMMIME*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IActiveIMMIME*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def associate_context(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, hIME : Win32cr::UI::Input::Ime::HIMC, phPrev : Win32cr::UI::Input::Ime::HIMC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.associate_context.call(this, hWnd, hIME, phPrev)
    end
    def configure_imea(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hWnd : Win32cr::Foundation::HWND, dwMode : UInt32, pData : Win32cr::UI::Input::Ime::REGISTERWORDA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.configure_imea.call(this, hKL, hWnd, dwMode, pData)
    end
    def configure_imew(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hWnd : Win32cr::Foundation::HWND, dwMode : UInt32, pData : Win32cr::UI::Input::Ime::REGISTERWORDW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.configure_imew.call(this, hKL, hWnd, dwMode, pData)
    end
    def create_context(this : IActiveIMMIME*, phIMC : Win32cr::UI::Input::Ime::HIMC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_context.call(this, phIMC)
    end
    def destroy_context(this : IActiveIMMIME*, hIME : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.destroy_context.call(this, hIME)
    end
    def enum_register_word_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PSTR, pData : Void*, pEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_register_word_a.call(this, hKL, szReading, dwStyle, szRegister, pData, pEnum)
    end
    def enum_register_word_w(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PWSTR, pData : Void*, pEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_register_word_w.call(this, hKL, szReading, dwStyle, szRegister, pData, pEnum)
    end
    def escape_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hIMC : Win32cr::UI::Input::Ime::HIMC, uEscape : UInt32, pData : Void*, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.escape_a.call(this, hKL, hIMC, uEscape, pData, plResult)
    end
    def escape_w(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hIMC : Win32cr::UI::Input::Ime::HIMC, uEscape : UInt32, pData : Void*, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.escape_w.call(this, hKL, hIMC, uEscape, pData, plResult)
    end
    def get_candidate_list_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, uBufLen : UInt32, pCandList : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_list_a.call(this, hIMC, dwIndex, uBufLen, pCandList, puCopied)
    end
    def get_candidate_list_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, uBufLen : UInt32, pCandList : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_list_w.call(this, hIMC, dwIndex, uBufLen, pCandList, puCopied)
    end
    def get_candidate_list_count_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pdwListSize : UInt32*, pdwBufLen : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_list_count_a.call(this, hIMC, pdwListSize, pdwBufLen)
    end
    def get_candidate_list_count_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pdwListSize : UInt32*, pdwBufLen : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_list_count_w.call(this, hIMC, pdwListSize, pdwBufLen)
    end
    def get_candidate_window(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, pCandidate : Win32cr::UI::Input::Ime::CANDIDATEFORM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_candidate_window.call(this, hIMC, dwIndex, pCandidate)
    end
    def get_composition_font_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, plf : Win32cr::Graphics::Gdi::LOGFONTA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_font_a.call(this, hIMC, plf)
    end
    def get_composition_font_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, plf : Win32cr::Graphics::Gdi::LOGFONTW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_font_w.call(this, hIMC, plf)
    end
    def get_composition_string_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, dwBufLen : UInt32, plCopied : Int32*, pBuf : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_string_a.call(this, hIMC, dwIndex, dwBufLen, plCopied, pBuf)
    end
    def get_composition_string_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, dwBufLen : UInt32, plCopied : Int32*, pBuf : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_string_w.call(this, hIMC, dwIndex, dwBufLen, plCopied, pBuf)
    end
    def get_composition_window(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_composition_window.call(this, hIMC, pCompForm)
    end
    def get_context(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, phIMC : Win32cr::UI::Input::Ime::HIMC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_context.call(this, hWnd, phIMC)
    end
    def get_conversion_list_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hIMC : Win32cr::UI::Input::Ime::HIMC, pSrc : Win32cr::Foundation::PSTR, uBufLen : UInt32, uFlag : UInt32, pDst : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_conversion_list_a.call(this, hKL, hIMC, pSrc, uBufLen, uFlag, pDst, puCopied)
    end
    def get_conversion_list_w(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hIMC : Win32cr::UI::Input::Ime::HIMC, pSrc : Win32cr::Foundation::PWSTR, uBufLen : UInt32, uFlag : UInt32, pDst : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_conversion_list_w.call(this, hKL, hIMC, pSrc, uBufLen, uFlag, pDst, puCopied)
    end
    def get_conversion_status(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pfdwConversion : UInt32*, pfdwSentence : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_conversion_status.call(this, hIMC, pfdwConversion, pfdwSentence)
    end
    def get_default_ime_wnd(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, phDefWnd : Win32cr::Foundation::HWND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_default_ime_wnd.call(this, hWnd, phDefWnd)
    end
    def get_description_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uBufLen : UInt32, szDescription : Win32cr::Foundation::PSTR, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_description_a.call(this, hKL, uBufLen, szDescription, puCopied)
    end
    def get_description_w(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uBufLen : UInt32, szDescription : Win32cr::Foundation::PWSTR, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_description_w.call(this, hKL, uBufLen, szDescription, puCopied)
    end
    def get_guide_line_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, dwBufLen : UInt32, pBuf : Win32cr::Foundation::PSTR, pdwResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_guide_line_a.call(this, hIMC, dwIndex, dwBufLen, pBuf, pdwResult)
    end
    def get_guide_line_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, dwBufLen : UInt32, pBuf : Win32cr::Foundation::PWSTR, pdwResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_guide_line_w.call(this, hIMC, dwIndex, dwBufLen, pBuf, pdwResult)
    end
    def get_ime_file_name_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uBufLen : UInt32, szFileName : Win32cr::Foundation::PSTR, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ime_file_name_a.call(this, hKL, uBufLen, szFileName, puCopied)
    end
    def get_ime_file_name_w(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uBufLen : UInt32, szFileName : Win32cr::Foundation::PWSTR, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ime_file_name_w.call(this, hKL, uBufLen, szFileName, puCopied)
    end
    def get_open_status(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_open_status.call(this, hIMC)
    end
    def get_property(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, fdwIndex : UInt32, pdwProperty : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property.call(this, hKL, fdwIndex, pdwProperty)
    end
    def get_register_word_style_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, nItem : UInt32, pStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFA*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_register_word_style_a.call(this, hKL, nItem, pStyleBuf, puCopied)
    end
    def get_register_word_style_w(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, nItem : UInt32, pStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFW*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_register_word_style_w.call(this, hKL, nItem, pStyleBuf, puCopied)
    end
    def get_status_window_pos(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pptPos : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_status_window_pos.call(this, hIMC, pptPos)
    end
    def get_virtual_key(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, puVirtualKey : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_virtual_key.call(this, hWnd, puVirtualKey)
    end
    def install_imea(this : IActiveIMMIME*, szIMEFileName : Win32cr::Foundation::PSTR, szLayoutText : Win32cr::Foundation::PSTR, phKL : Win32cr::UI::Input::KeyboardAndMouse::HKL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.install_imea.call(this, szIMEFileName, szLayoutText, phKL)
    end
    def install_imew(this : IActiveIMMIME*, szIMEFileName : Win32cr::Foundation::PWSTR, szLayoutText : Win32cr::Foundation::PWSTR, phKL : Win32cr::UI::Input::KeyboardAndMouse::HKL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.install_imew.call(this, szIMEFileName, szLayoutText, phKL)
    end
    def is_ime(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ime.call(this, hKL)
    end
    def is_ui_message_a(this : IActiveIMMIME*, hWndIME : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_message_a.call(this, hWndIME, msg, wParam, lParam)
    end
    def is_ui_message_w(this : IActiveIMMIME*, hWndIME : Win32cr::Foundation::HWND, msg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_ui_message_w.call(this, hWndIME, msg, wParam, lParam)
    end
    def notify_ime(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwAction : UInt32, dwIndex : UInt32, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify_ime.call(this, hIMC, dwAction, dwIndex, dwValue)
    end
    def register_word_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_word_a.call(this, hKL, szReading, dwStyle, szRegister)
    end
    def register_word_w(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_word_w.call(this, hKL, szReading, dwStyle, szRegister)
    end
    def release_context(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, hIMC : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.release_context.call(this, hWnd, hIMC)
    end
    def set_candidate_window(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pCandidate : Win32cr::UI::Input::Ime::CANDIDATEFORM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_candidate_window.call(this, hIMC, pCandidate)
    end
    def set_composition_font_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, plf : Win32cr::Graphics::Gdi::LOGFONTA*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_font_a.call(this, hIMC, plf)
    end
    def set_composition_font_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, plf : Win32cr::Graphics::Gdi::LOGFONTW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_font_w.call(this, hIMC, plf)
    end
    def set_composition_string_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, pComp : Void*, dwCompLen : UInt32, pRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_string_a.call(this, hIMC, dwIndex, pComp, dwCompLen, pRead, dwReadLen)
    end
    def set_composition_string_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, pComp : Void*, dwCompLen : UInt32, pRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_string_w.call(this, hIMC, dwIndex, pComp, dwCompLen, pRead, dwReadLen)
    end
    def set_composition_window(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_window.call(this, hIMC, pCompForm)
    end
    def set_conversion_status(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, fdwConversion : UInt32, fdwSentence : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_conversion_status.call(this, hIMC, fdwConversion, fdwSentence)
    end
    def set_open_status(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, fOpen : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_open_status.call(this, hIMC, fOpen)
    end
    def set_status_window_pos(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pptPos : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_status_window_pos.call(this, hIMC, pptPos)
    end
    def simulate_hot_key(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, dwHotKeyID : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.simulate_hot_key.call(this, hWnd, dwHotKeyID)
    end
    def unregister_word_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PSTR, dwStyle : UInt32, szUnregister : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unregister_word_a.call(this, hKL, szReading, dwStyle, szUnregister)
    end
    def unregister_word_w(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szUnregister : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unregister_word_w.call(this, hKL, szReading, dwStyle, szUnregister)
    end
    def generate_message(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.generate_message.call(this, hIMC)
    end
    def lock_imc(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, ppIMC : Win32cr::UI::Input::Ime::INPUTCONTEXT**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_imc.call(this, hIMC, ppIMC)
    end
    def unlock_imc(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_imc.call(this, hIMC)
    end
    def get_imc_lock_count(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, pdwLockCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_imc_lock_count.call(this, hIMC, pdwLockCount)
    end
    def create_imcc(this : IActiveIMMIME*, dwSize : UInt32, phIMCC : Win32cr::UI::Input::Ime::HIMCC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_imcc.call(this, dwSize, phIMCC)
    end
    def destroy_imcc(this : IActiveIMMIME*, hIMCC : Win32cr::UI::Input::Ime::HIMCC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.destroy_imcc.call(this, hIMCC)
    end
    def lock_imcc(this : IActiveIMMIME*, hIMCC : Win32cr::UI::Input::Ime::HIMCC, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_imcc.call(this, hIMCC, ppv)
    end
    def unlock_imcc(this : IActiveIMMIME*, hIMCC : Win32cr::UI::Input::Ime::HIMCC) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_imcc.call(this, hIMCC)
    end
    def re_size_imcc(this : IActiveIMMIME*, hIMCC : Win32cr::UI::Input::Ime::HIMCC, dwSize : UInt32, phIMCC : Win32cr::UI::Input::Ime::HIMCC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.re_size_imcc.call(this, hIMCC, dwSize, phIMCC)
    end
    def get_imcc_size(this : IActiveIMMIME*, hIMCC : Win32cr::UI::Input::Ime::HIMCC, pdwSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_imcc_size.call(this, hIMCC, pdwSize)
    end
    def get_imcc_lock_count(this : IActiveIMMIME*, hIMCC : Win32cr::UI::Input::Ime::HIMCC, pdwLockCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_imcc_lock_count.call(this, hIMCC, pdwLockCount)
    end
    def get_hot_key(this : IActiveIMMIME*, dwHotKeyID : UInt32, puModifiers : UInt32*, puVKey : UInt32*, phKL : Win32cr::UI::Input::KeyboardAndMouse::HKL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hot_key.call(this, dwHotKeyID, puModifiers, puVKey, phKL)
    end
    def set_hot_key(this : IActiveIMMIME*, dwHotKeyID : UInt32, uModifiers : UInt32, uVKey : UInt32, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_hot_key.call(this, dwHotKeyID, uModifiers, uVKey, hKL)
    end
    def create_soft_keyboard(this : IActiveIMMIME*, uType : UInt32, hOwner : Win32cr::Foundation::HWND, x : Int32, y : Int32, phSoftKbdWnd : Win32cr::Foundation::HWND*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_soft_keyboard.call(this, uType, hOwner, x, y, phSoftKbdWnd)
    end
    def destroy_soft_keyboard(this : IActiveIMMIME*, hSoftKbdWnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.destroy_soft_keyboard.call(this, hSoftKbdWnd)
    end
    def show_soft_keyboard(this : IActiveIMMIME*, hSoftKbdWnd : Win32cr::Foundation::HWND, nCmdShow : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.show_soft_keyboard.call(this, hSoftKbdWnd, nCmdShow)
    end
    def get_code_page_a(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, uCodePage : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_code_page_a.call(this, hKL, uCodePage)
    end
    def get_lang_id(this : IActiveIMMIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, plid : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lang_id.call(this, hKL, plid)
    end
    def keybd_event(this : IActiveIMMIME*, lgidIME : UInt16, bVk : UInt8, bScan : UInt8, dwFlags : UInt32, dwExtraInfo : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.keybd_event.call(this, lgidIME, bVk, bScan, dwFlags, dwExtraInfo)
    end
    def lock_modal(this : IActiveIMMIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.lock_modal.call(this)
    end
    def unlock_modal(this : IActiveIMMIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unlock_modal.call(this)
    end
    def associate_context_ex(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, hIMC : Win32cr::UI::Input::Ime::HIMC, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.associate_context_ex.call(this, hWnd, hIMC, dwFlags)
    end
    def disable_ime(this : IActiveIMMIME*, idThread : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disable_ime.call(this, idThread)
    end
    def get_ime_menu_items_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwFlags : UInt32, dwType : UInt32, pImeParentMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, pImeMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, dwSize : UInt32, pdwResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ime_menu_items_a.call(this, hIMC, dwFlags, dwType, pImeParentMenu, pImeMenu, dwSize, pdwResult)
    end
    def get_ime_menu_items_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwFlags : UInt32, dwType : UInt32, pImeParentMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, pImeMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, dwSize : UInt32, pdwResult : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ime_menu_items_w.call(this, hIMC, dwFlags, dwType, pImeParentMenu, pImeMenu, dwSize, pdwResult)
    end
    def enum_input_context(this : IActiveIMMIME*, idThread : UInt32, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_input_context.call(this, idThread, ppEnum)
    end
    def request_message_a(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.request_message_a.call(this, hIMC, wParam, lParam, plResult)
    end
    def request_message_w(this : IActiveIMMIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.request_message_w.call(this, hIMC, wParam, lParam, plResult)
    end
    def send_imca(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, uMsg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_imca.call(this, hWnd, uMsg, wParam, lParam, plResult)
    end
    def send_imcw(this : IActiveIMMIME*, hWnd : Win32cr::Foundation::HWND, uMsg : UInt32, wParam : Win32cr::Foundation::WPARAM, lParam : Win32cr::Foundation::LPARAM, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.send_imcw.call(this, hWnd, uMsg, wParam, lParam, plResult)
    end
    def is_sleeping(this : IActiveIMMIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_sleeping.call(this)
    end

  end

  @[Extern]
  struct IActiveIMEVtable
    getter query_interface : Proc(IActiveIME*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IActiveIME*, UInt32)
    getter release : Proc(IActiveIME*, UInt32)
    getter inquire : Proc(IActiveIME*, UInt32, Win32cr::UI::Input::Ime::IMEINFO*, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter conversion_list : Proc(IActiveIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::PWSTR, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter configure : Proc(IActiveIME*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HWND, UInt32, Win32cr::UI::Input::Ime::REGISTERWORDW*, Win32cr::Foundation::HRESULT)
    getter destroy : Proc(IActiveIME*, UInt32, Win32cr::Foundation::HRESULT)
    getter escape : Proc(IActiveIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter set_active_context : Proc(IActiveIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter process_key : Proc(IActiveIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter notify : Proc(IActiveIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter select__ : Proc(IActiveIME*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_composition_string : Proc(IActiveIME*, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter to_ascii_ex : Proc(IActiveIME*, UInt32, UInt32, UInt8*, UInt32, Win32cr::UI::Input::Ime::HIMC, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter register_word : Proc(IActiveIME*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter unregister_word : Proc(IActiveIME*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_register_word_style : Proc(IActiveIME*, UInt32, Win32cr::UI::Input::Ime::STYLEBUFW*, UInt32*, Win32cr::Foundation::HRESULT)
    getter enum_register_word : Proc(IActiveIME*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter get_code_page_a : Proc(IActiveIME*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_lang_id : Proc(IActiveIME*, UInt16*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @inquire, @conversion_list, @configure, @destroy, @escape, @set_active_context, @process_key, @notify, @select__, @set_composition_string, @to_ascii_ex, @register_word, @unregister_word, @get_register_word_style, @enum_register_word, @get_code_page_a, @get_lang_id)
    end
  end

  @[Extern]
  struct IActiveIME
    GUID = LibC::GUID.new(0x6fe20962_u32, 0xd077_u16, 0x11d0_u16, StaticArray[0x8f_u8, 0xe7_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6b_u8, 0xcc_u8, 0x59_u8])
    getter lpVtbl : IActiveIMEVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IActiveIME*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IActiveIME*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IActiveIME*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def inquire(this : IActiveIME*, dwSystemInfoFlags : UInt32, pIMEInfo : Win32cr::UI::Input::Ime::IMEINFO*, szWndClass : Win32cr::Foundation::PWSTR, pdwPrivate : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.inquire.call(this, dwSystemInfoFlags, pIMEInfo, szWndClass, pdwPrivate)
    end
    def conversion_list(this : IActiveIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, szSource : Win32cr::Foundation::PWSTR, uFlag : UInt32, uBufLen : UInt32, pDest : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.conversion_list.call(this, hIMC, szSource, uFlag, uBufLen, pDest, puCopied)
    end
    def configure(this : IActiveIME*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hWnd : Win32cr::Foundation::HWND, dwMode : UInt32, pRegisterWord : Win32cr::UI::Input::Ime::REGISTERWORDW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.configure.call(this, hKL, hWnd, dwMode, pRegisterWord)
    end
    def destroy(this : IActiveIME*, uReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.destroy.call(this, uReserved)
    end
    def escape(this : IActiveIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, uEscape : UInt32, pData : Void*, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.escape.call(this, hIMC, uEscape, pData, plResult)
    end
    def set_active_context(this : IActiveIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, fFlag : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_active_context.call(this, hIMC, fFlag)
    end
    def process_key(this : IActiveIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, uVirKey : UInt32, lParam : UInt32, pbKeyState : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.process_key.call(this, hIMC, uVirKey, lParam, pbKeyState)
    end
    def notify(this : IActiveIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwAction : UInt32, dwIndex : UInt32, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify.call(this, hIMC, dwAction, dwIndex, dwValue)
    end
    def select__(this : IActiveIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, fSelect : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.select__.call(this, hIMC, fSelect)
    end
    def set_composition_string(this : IActiveIME*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, pComp : Void*, dwCompLen : UInt32, pRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_string.call(this, hIMC, dwIndex, pComp, dwCompLen, pRead, dwReadLen)
    end
    def to_ascii_ex(this : IActiveIME*, uVirKey : UInt32, uScanCode : UInt32, pbKeyState : UInt8*, fuState : UInt32, hIMC : Win32cr::UI::Input::Ime::HIMC, pdwTransBuf : UInt32*, puSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.to_ascii_ex.call(this, uVirKey, uScanCode, pbKeyState, fuState, hIMC, pdwTransBuf, puSize)
    end
    def register_word(this : IActiveIME*, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szString : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_word.call(this, szReading, dwStyle, szString)
    end
    def unregister_word(this : IActiveIME*, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szString : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unregister_word.call(this, szReading, dwStyle, szString)
    end
    def get_register_word_style(this : IActiveIME*, nItem : UInt32, pStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFW*, puBufSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_register_word_style.call(this, nItem, pStyleBuf, puBufSize)
    end
    def enum_register_word(this : IActiveIME*, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PWSTR, pData : Void*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_register_word.call(this, szReading, dwStyle, szRegister, pData, ppEnum)
    end
    def get_code_page_a(this : IActiveIME*, uCodePage : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_code_page_a.call(this, uCodePage)
    end
    def get_lang_id(this : IActiveIME*, plid : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lang_id.call(this, plid)
    end

  end

  @[Extern]
  struct IActiveIME2Vtable
    getter query_interface : Proc(IActiveIME2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IActiveIME2*, UInt32)
    getter release : Proc(IActiveIME2*, UInt32)
    getter inquire : Proc(IActiveIME2*, UInt32, Win32cr::UI::Input::Ime::IMEINFO*, Win32cr::Foundation::PWSTR, UInt32*, Win32cr::Foundation::HRESULT)
    getter conversion_list : Proc(IActiveIME2*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::PWSTR, UInt32, UInt32, Win32cr::UI::Input::Ime::CANDIDATELIST*, UInt32*, Win32cr::Foundation::HRESULT)
    getter configure : Proc(IActiveIME2*, Win32cr::UI::Input::KeyboardAndMouse::HKL, Win32cr::Foundation::HWND, UInt32, Win32cr::UI::Input::Ime::REGISTERWORDW*, Win32cr::Foundation::HRESULT)
    getter destroy : Proc(IActiveIME2*, UInt32, Win32cr::Foundation::HRESULT)
    getter escape : Proc(IActiveIME2*, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, Win32cr::Foundation::LRESULT*, Win32cr::Foundation::HRESULT)
    getter set_active_context : Proc(IActiveIME2*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter process_key : Proc(IActiveIME2*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter notify : Proc(IActiveIME2*, Win32cr::UI::Input::Ime::HIMC, UInt32, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter select__ : Proc(IActiveIME2*, Win32cr::UI::Input::Ime::HIMC, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_composition_string : Proc(IActiveIME2*, Win32cr::UI::Input::Ime::HIMC, UInt32, Void*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter to_ascii_ex : Proc(IActiveIME2*, UInt32, UInt32, UInt8*, UInt32, Win32cr::UI::Input::Ime::HIMC, UInt32*, UInt32*, Win32cr::Foundation::HRESULT)
    getter register_word : Proc(IActiveIME2*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter unregister_word : Proc(IActiveIME2*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_register_word_style : Proc(IActiveIME2*, UInt32, Win32cr::UI::Input::Ime::STYLEBUFW*, UInt32*, Win32cr::Foundation::HRESULT)
    getter enum_register_word : Proc(IActiveIME2*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter get_code_page_a : Proc(IActiveIME2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_lang_id : Proc(IActiveIME2*, UInt16*, Win32cr::Foundation::HRESULT)
    getter sleep : Proc(IActiveIME2*, Win32cr::Foundation::HRESULT)
    getter unsleep : Proc(IActiveIME2*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @inquire, @conversion_list, @configure, @destroy, @escape, @set_active_context, @process_key, @notify, @select__, @set_composition_string, @to_ascii_ex, @register_word, @unregister_word, @get_register_word_style, @enum_register_word, @get_code_page_a, @get_lang_id, @sleep, @unsleep)
    end
  end

  @[Extern]
  struct IActiveIME2
    GUID = LibC::GUID.new(0xe1c4bf0e_u32, 0x2d53_u16, 0x11d2_u16, StaticArray[0x93_u8, 0xe1_u8, 0x0_u8, 0x60_u8, 0xb0_u8, 0x67_u8, 0xb8_u8, 0x6e_u8])
    getter lpVtbl : IActiveIME2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IActiveIME2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IActiveIME2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IActiveIME2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def inquire(this : IActiveIME2*, dwSystemInfoFlags : UInt32, pIMEInfo : Win32cr::UI::Input::Ime::IMEINFO*, szWndClass : Win32cr::Foundation::PWSTR, pdwPrivate : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.inquire.call(this, dwSystemInfoFlags, pIMEInfo, szWndClass, pdwPrivate)
    end
    def conversion_list(this : IActiveIME2*, hIMC : Win32cr::UI::Input::Ime::HIMC, szSource : Win32cr::Foundation::PWSTR, uFlag : UInt32, uBufLen : UInt32, pDest : Win32cr::UI::Input::Ime::CANDIDATELIST*, puCopied : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.conversion_list.call(this, hIMC, szSource, uFlag, uBufLen, pDest, puCopied)
    end
    def configure(this : IActiveIME2*, hKL : Win32cr::UI::Input::KeyboardAndMouse::HKL, hWnd : Win32cr::Foundation::HWND, dwMode : UInt32, pRegisterWord : Win32cr::UI::Input::Ime::REGISTERWORDW*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.configure.call(this, hKL, hWnd, dwMode, pRegisterWord)
    end
    def destroy(this : IActiveIME2*, uReserved : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.destroy.call(this, uReserved)
    end
    def escape(this : IActiveIME2*, hIMC : Win32cr::UI::Input::Ime::HIMC, uEscape : UInt32, pData : Void*, plResult : Win32cr::Foundation::LRESULT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.escape.call(this, hIMC, uEscape, pData, plResult)
    end
    def set_active_context(this : IActiveIME2*, hIMC : Win32cr::UI::Input::Ime::HIMC, fFlag : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_active_context.call(this, hIMC, fFlag)
    end
    def process_key(this : IActiveIME2*, hIMC : Win32cr::UI::Input::Ime::HIMC, uVirKey : UInt32, lParam : UInt32, pbKeyState : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.process_key.call(this, hIMC, uVirKey, lParam, pbKeyState)
    end
    def notify(this : IActiveIME2*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwAction : UInt32, dwIndex : UInt32, dwValue : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.notify.call(this, hIMC, dwAction, dwIndex, dwValue)
    end
    def select__(this : IActiveIME2*, hIMC : Win32cr::UI::Input::Ime::HIMC, fSelect : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.select__.call(this, hIMC, fSelect)
    end
    def set_composition_string(this : IActiveIME2*, hIMC : Win32cr::UI::Input::Ime::HIMC, dwIndex : UInt32, pComp : Void*, dwCompLen : UInt32, pRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composition_string.call(this, hIMC, dwIndex, pComp, dwCompLen, pRead, dwReadLen)
    end
    def to_ascii_ex(this : IActiveIME2*, uVirKey : UInt32, uScanCode : UInt32, pbKeyState : UInt8*, fuState : UInt32, hIMC : Win32cr::UI::Input::Ime::HIMC, pdwTransBuf : UInt32*, puSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.to_ascii_ex.call(this, uVirKey, uScanCode, pbKeyState, fuState, hIMC, pdwTransBuf, puSize)
    end
    def register_word(this : IActiveIME2*, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szString : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_word.call(this, szReading, dwStyle, szString)
    end
    def unregister_word(this : IActiveIME2*, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szString : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unregister_word.call(this, szReading, dwStyle, szString)
    end
    def get_register_word_style(this : IActiveIME2*, nItem : UInt32, pStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFW*, puBufSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_register_word_style.call(this, nItem, pStyleBuf, puBufSize)
    end
    def enum_register_word(this : IActiveIME2*, szReading : Win32cr::Foundation::PWSTR, dwStyle : UInt32, szRegister : Win32cr::Foundation::PWSTR, pData : Void*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enum_register_word.call(this, szReading, dwStyle, szRegister, pData, ppEnum)
    end
    def get_code_page_a(this : IActiveIME2*, uCodePage : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_code_page_a.call(this, uCodePage)
    end
    def get_lang_id(this : IActiveIME2*, plid : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_lang_id.call(this, plid)
    end
    def sleep(this : IActiveIME2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.sleep.call(this)
    end
    def unsleep(this : IActiveIME2*, fDead : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unsleep.call(this, fDead)
    end

  end

  def immInstallIMEA(lpszIMEFileName : Win32cr::Foundation::PSTR, lpszLayoutText : Win32cr::Foundation::PSTR) : Win32cr::UI::Input::KeyboardAndMouse::HKL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmInstallIMEA(lpszIMEFileName, lpszLayoutText), "imm32.dll"
    {% end %}
  end

  def immInstallIMEW(lpszIMEFileName : Win32cr::Foundation::PWSTR, lpszLayoutText : Win32cr::Foundation::PWSTR) : Win32cr::UI::Input::KeyboardAndMouse::HKL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmInstallIMEW(lpszIMEFileName, lpszLayoutText), "imm32.dll"
    {% end %}
  end

  def immGetDefaultIMEWnd(param0 : Win32cr::Foundation::HWND) : Win32cr::Foundation::HWND
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetDefaultIMEWnd(param0), "imm32.dll"
    {% end %}
  end

  def immGetDescriptionA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszDescription : Win32cr::Foundation::PSTR, uBufLen : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetDescriptionA(param0, lpszDescription, uBufLen), "imm32.dll"
    {% end %}
  end

  def immGetDescriptionW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszDescription : Win32cr::Foundation::PWSTR, uBufLen : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetDescriptionW(param0, lpszDescription, uBufLen), "imm32.dll"
    {% end %}
  end

  def immGetIMEFileNameA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszFileName : Win32cr::Foundation::PSTR, uBufLen : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetIMEFileNameA(param0, lpszFileName, uBufLen), "imm32.dll"
    {% end %}
  end

  def immGetIMEFileNameW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszFileName : Win32cr::Foundation::PWSTR, uBufLen : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetIMEFileNameW(param0, lpszFileName, uBufLen), "imm32.dll"
    {% end %}
  end

  def immGetProperty(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetProperty(param0, param1), "imm32.dll"
    {% end %}
  end

  def immIsIME(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmIsIME(param0), "imm32.dll"
    {% end %}
  end

  def immSimulateHotKey(param0 : Win32cr::Foundation::HWND, param1 : Win32cr::UI::Input::Ime::IME_HOTKEY_IDENTIFIER) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSimulateHotKey(param0, param1), "imm32.dll"
    {% end %}
  end

  def immCreateContext : Win32cr::UI::Input::Ime::HIMC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmCreateContext, "imm32.dll"
    {% end %}
  end

  def immDestroyContext(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmDestroyContext(param0), "imm32.dll"
    {% end %}
  end

  def immGetContext(param0 : Win32cr::Foundation::HWND) : Win32cr::UI::Input::Ime::HIMC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetContext(param0), "imm32.dll"
    {% end %}
  end

  def immReleaseContext(param0 : Win32cr::Foundation::HWND, param1 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmReleaseContext(param0, param1), "imm32.dll"
    {% end %}
  end

  def immAssociateContext(param0 : Win32cr::Foundation::HWND, param1 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::UI::Input::Ime::HIMC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmAssociateContext(param0, param1), "imm32.dll"
    {% end %}
  end

  def immAssociateContextEx(param0 : Win32cr::Foundation::HWND, param1 : Win32cr::UI::Input::Ime::HIMC, param2 : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmAssociateContextEx(param0, param1, param2), "imm32.dll"
    {% end %}
  end

  def immGetCompositionStringA(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::UI::Input::Ime::IME_COMPOSITION_STRING, lpBuf : Void*, dwBufLen : UInt32) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCompositionStringA(param0, param1, lpBuf, dwBufLen), "imm32.dll"
    {% end %}
  end

  def immGetCompositionStringW(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::UI::Input::Ime::IME_COMPOSITION_STRING, lpBuf : Void*, dwBufLen : UInt32) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCompositionStringW(param0, param1, lpBuf, dwBufLen), "imm32.dll"
    {% end %}
  end

  def immSetCompositionStringA(param0 : Win32cr::UI::Input::Ime::HIMC, dwIndex : Win32cr::UI::Input::Ime::SET_COMPOSITION_STRING_TYPE, lpComp : Void*, dwCompLen : UInt32, lpRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetCompositionStringA(param0, dwIndex, lpComp, dwCompLen, lpRead, dwReadLen), "imm32.dll"
    {% end %}
  end

  def immSetCompositionStringW(param0 : Win32cr::UI::Input::Ime::HIMC, dwIndex : Win32cr::UI::Input::Ime::SET_COMPOSITION_STRING_TYPE, lpComp : Void*, dwCompLen : UInt32, lpRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetCompositionStringW(param0, dwIndex, lpComp, dwCompLen, lpRead, dwReadLen), "imm32.dll"
    {% end %}
  end

  def immGetCandidateListCountA(param0 : Win32cr::UI::Input::Ime::HIMC, lpdwListCount : UInt32*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCandidateListCountA(param0, lpdwListCount), "imm32.dll"
    {% end %}
  end

  def immGetCandidateListCountW(param0 : Win32cr::UI::Input::Ime::HIMC, lpdwListCount : UInt32*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCandidateListCountW(param0, lpdwListCount), "imm32.dll"
    {% end %}
  end

  def immGetCandidateListA(param0 : Win32cr::UI::Input::Ime::HIMC, deIndex : UInt32, lpCandList : Win32cr::UI::Input::Ime::CANDIDATELIST*, dwBufLen : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCandidateListA(param0, deIndex, lpCandList, dwBufLen), "imm32.dll"
    {% end %}
  end

  def immGetCandidateListW(param0 : Win32cr::UI::Input::Ime::HIMC, deIndex : UInt32, lpCandList : Win32cr::UI::Input::Ime::CANDIDATELIST*, dwBufLen : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCandidateListW(param0, deIndex, lpCandList, dwBufLen), "imm32.dll"
    {% end %}
  end

  def immGetGuideLineA(param0 : Win32cr::UI::Input::Ime::HIMC, dwIndex : Win32cr::UI::Input::Ime::GET_GUIDE_LINE_TYPE, lpBuf : Win32cr::Foundation::PSTR, dwBufLen : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetGuideLineA(param0, dwIndex, lpBuf, dwBufLen), "imm32.dll"
    {% end %}
  end

  def immGetGuideLineW(param0 : Win32cr::UI::Input::Ime::HIMC, dwIndex : Win32cr::UI::Input::Ime::GET_GUIDE_LINE_TYPE, lpBuf : Win32cr::Foundation::PWSTR, dwBufLen : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetGuideLineW(param0, dwIndex, lpBuf, dwBufLen), "imm32.dll"
    {% end %}
  end

  def immGetConversionStatus(param0 : Win32cr::UI::Input::Ime::HIMC, lpfdwConversion : Win32cr::UI::Input::Ime::IME_CONVERSION_MODE*, lpfdwSentence : Win32cr::UI::Input::Ime::IME_SENTENCE_MODE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetConversionStatus(param0, lpfdwConversion, lpfdwSentence), "imm32.dll"
    {% end %}
  end

  def immSetConversionStatus(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::UI::Input::Ime::IME_CONVERSION_MODE, param2 : Win32cr::UI::Input::Ime::IME_SENTENCE_MODE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetConversionStatus(param0, param1, param2), "imm32.dll"
    {% end %}
  end

  def immGetOpenStatus(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetOpenStatus(param0), "imm32.dll"
    {% end %}
  end

  def immSetOpenStatus(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetOpenStatus(param0, param1), "imm32.dll"
    {% end %}
  end

  def immGetCompositionFontA(param0 : Win32cr::UI::Input::Ime::HIMC, lplf : Win32cr::Graphics::Gdi::LOGFONTA*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCompositionFontA(param0, lplf), "imm32.dll"
    {% end %}
  end

  def immGetCompositionFontW(param0 : Win32cr::UI::Input::Ime::HIMC, lplf : Win32cr::Graphics::Gdi::LOGFONTW*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCompositionFontW(param0, lplf), "imm32.dll"
    {% end %}
  end

  def immSetCompositionFontA(param0 : Win32cr::UI::Input::Ime::HIMC, lplf : Win32cr::Graphics::Gdi::LOGFONTA*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetCompositionFontA(param0, lplf), "imm32.dll"
    {% end %}
  end

  def immSetCompositionFontW(param0 : Win32cr::UI::Input::Ime::HIMC, lplf : Win32cr::Graphics::Gdi::LOGFONTW*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetCompositionFontW(param0, lplf), "imm32.dll"
    {% end %}
  end

  def immConfigureIMEA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::Foundation::HWND, param2 : UInt32, param3 : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmConfigureIMEA(param0, param1, param2, param3), "imm32.dll"
    {% end %}
  end

  def immConfigureIMEW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::Foundation::HWND, param2 : UInt32, param3 : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmConfigureIMEW(param0, param1, param2, param3), "imm32.dll"
    {% end %}
  end

  def immEscapeA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::HIMC, param2 : Win32cr::UI::Input::Ime::IME_ESCAPE, param3 : Void*) : Win32cr::Foundation::LRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmEscapeA(param0, param1, param2, param3), "imm32.dll"
    {% end %}
  end

  def immEscapeW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::HIMC, param2 : Win32cr::UI::Input::Ime::IME_ESCAPE, param3 : Void*) : Win32cr::Foundation::LRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmEscapeW(param0, param1, param2, param3), "imm32.dll"
    {% end %}
  end

  def immGetConversionListA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::HIMC, lpSrc : Win32cr::Foundation::PSTR, lpDst : Win32cr::UI::Input::Ime::CANDIDATELIST*, dwBufLen : UInt32, uFlag : Win32cr::UI::Input::Ime::GET_CONVERSION_LIST_FLAG) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetConversionListA(param0, param1, lpSrc, lpDst, dwBufLen, uFlag), "imm32.dll"
    {% end %}
  end

  def immGetConversionListW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::HIMC, lpSrc : Win32cr::Foundation::PWSTR, lpDst : Win32cr::UI::Input::Ime::CANDIDATELIST*, dwBufLen : UInt32, uFlag : Win32cr::UI::Input::Ime::GET_CONVERSION_LIST_FLAG) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetConversionListW(param0, param1, lpSrc, lpDst, dwBufLen, uFlag), "imm32.dll"
    {% end %}
  end

  def immNotifyIME(param0 : Win32cr::UI::Input::Ime::HIMC, dwAction : Win32cr::UI::Input::Ime::NOTIFY_IME_ACTION, dwIndex : Win32cr::UI::Input::Ime::NOTIFY_IME_INDEX, dwValue : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmNotifyIME(param0, dwAction, dwIndex, dwValue), "imm32.dll"
    {% end %}
  end

  def immGetStatusWindowPos(param0 : Win32cr::UI::Input::Ime::HIMC, lpptPos : Win32cr::Foundation::POINT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetStatusWindowPos(param0, lpptPos), "imm32.dll"
    {% end %}
  end

  def immSetStatusWindowPos(param0 : Win32cr::UI::Input::Ime::HIMC, lpptPos : Win32cr::Foundation::POINT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetStatusWindowPos(param0, lpptPos), "imm32.dll"
    {% end %}
  end

  def immGetCompositionWindow(param0 : Win32cr::UI::Input::Ime::HIMC, lpCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCompositionWindow(param0, lpCompForm), "imm32.dll"
    {% end %}
  end

  def immSetCompositionWindow(param0 : Win32cr::UI::Input::Ime::HIMC, lpCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetCompositionWindow(param0, lpCompForm), "imm32.dll"
    {% end %}
  end

  def immGetCandidateWindow(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : UInt32, lpCandidate : Win32cr::UI::Input::Ime::CANDIDATEFORM*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetCandidateWindow(param0, param1, lpCandidate), "imm32.dll"
    {% end %}
  end

  def immSetCandidateWindow(param0 : Win32cr::UI::Input::Ime::HIMC, lpCandidate : Win32cr::UI::Input::Ime::CANDIDATEFORM*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetCandidateWindow(param0, lpCandidate), "imm32.dll"
    {% end %}
  end

  def immIsUIMessageA(param0 : Win32cr::Foundation::HWND, param1 : UInt32, param2 : Win32cr::Foundation::WPARAM, param3 : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmIsUIMessageA(param0, param1, param2, param3), "imm32.dll"
    {% end %}
  end

  def immIsUIMessageW(param0 : Win32cr::Foundation::HWND, param1 : UInt32, param2 : Win32cr::Foundation::WPARAM, param3 : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmIsUIMessageW(param0, param1, param2, param3), "imm32.dll"
    {% end %}
  end

  def immGetVirtualKey(param0 : Win32cr::Foundation::HWND) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetVirtualKey(param0), "imm32.dll"
    {% end %}
  end

  def immRegisterWordA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszReading : Win32cr::Foundation::PSTR, param2 : UInt32, lpszRegister : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmRegisterWordA(param0, lpszReading, param2, lpszRegister), "imm32.dll"
    {% end %}
  end

  def immRegisterWordW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszReading : Win32cr::Foundation::PWSTR, param2 : UInt32, lpszRegister : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmRegisterWordW(param0, lpszReading, param2, lpszRegister), "imm32.dll"
    {% end %}
  end

  def immUnregisterWordA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszReading : Win32cr::Foundation::PSTR, param2 : UInt32, lpszUnregister : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmUnregisterWordA(param0, lpszReading, param2, lpszUnregister), "imm32.dll"
    {% end %}
  end

  def immUnregisterWordW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszReading : Win32cr::Foundation::PWSTR, param2 : UInt32, lpszUnregister : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmUnregisterWordW(param0, lpszReading, param2, lpszUnregister), "imm32.dll"
    {% end %}
  end

  def immGetRegisterWordStyleA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, nItem : UInt32, lpStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFA*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetRegisterWordStyleA(param0, nItem, lpStyleBuf), "imm32.dll"
    {% end %}
  end

  def immGetRegisterWordStyleW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, nItem : UInt32, lpStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFW*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetRegisterWordStyleW(param0, nItem, lpStyleBuf), "imm32.dll"
    {% end %}
  end

  def immEnumRegisterWordA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::REGISTERWORDENUMPROCA, lpszReading : Win32cr::Foundation::PSTR, param3 : UInt32, lpszRegister : Win32cr::Foundation::PSTR, param5 : Void*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmEnumRegisterWordA(param0, param1, lpszReading, param3, lpszRegister, param5), "imm32.dll"
    {% end %}
  end

  def immEnumRegisterWordW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::REGISTERWORDENUMPROCW, lpszReading : Win32cr::Foundation::PWSTR, param3 : UInt32, lpszRegister : Win32cr::Foundation::PWSTR, param5 : Void*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmEnumRegisterWordW(param0, param1, lpszReading, param3, lpszRegister, param5), "imm32.dll"
    {% end %}
  end

  def immDisableIME(param0 : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmDisableIME(param0), "imm32.dll"
    {% end %}
  end

  def immEnumInputContext(idThread : UInt32, lpfn : Win32cr::UI::Input::Ime::IMCENUMPROC, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmEnumInputContext(idThread, lpfn, lParam), "imm32.dll"
    {% end %}
  end

  def immGetImeMenuItemsA(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : UInt32, param2 : UInt32, lpImeParentMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, lpImeMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, dwSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetImeMenuItemsA(param0, param1, param2, lpImeParentMenu, lpImeMenu, dwSize), "imm32.dll"
    {% end %}
  end

  def immGetImeMenuItemsW(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : UInt32, param2 : UInt32, lpImeParentMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, lpImeMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, dwSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetImeMenuItemsW(param0, param1, param2, lpImeParentMenu, lpImeMenu, dwSize), "imm32.dll"
    {% end %}
  end

  def immDisableTextFrameService(idThread : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmDisableTextFrameService(idThread), "imm32.dll"
    {% end %}
  end

  def immDisableLegacyIME : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmDisableLegacyIME, "imm32.dll"
    {% end %}
  end

  def immGetHotKey(param0 : UInt32, lpuModifiers : UInt32*, lpuVKey : UInt32*, phKL : Win32cr::UI::Input::KeyboardAndMouse::HKL*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetHotKey(param0, lpuModifiers, lpuVKey, phKL), "imm32.dll"
    {% end %}
  end

  def immSetHotKey(param0 : UInt32, param1 : UInt32, param2 : UInt32, param3 : Win32cr::UI::Input::KeyboardAndMouse::HKL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmSetHotKey(param0, param1, param2, param3), "imm32.dll"
    {% end %}
  end

  def immGenerateMessage(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGenerateMessage(param0), "imm32.dll"
    {% end %}
  end

  def immRequestMessageA(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::Foundation::WPARAM, param2 : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::LRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmRequestMessageA(param0, param1, param2), "imm32.dll"
    {% end %}
  end

  def immRequestMessageW(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::Foundation::WPARAM, param2 : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::LRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmRequestMessageW(param0, param1, param2), "imm32.dll"
    {% end %}
  end

  def immCreateSoftKeyboard(param0 : UInt32, param1 : Win32cr::Foundation::HWND, param2 : Int32, param3 : Int32) : Win32cr::Foundation::HWND
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmCreateSoftKeyboard(param0, param1, param2, param3), "imm32.dll"
    {% end %}
  end

  def immDestroySoftKeyboard(param0 : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmDestroySoftKeyboard(param0), "imm32.dll"
    {% end %}
  end

  def immShowSoftKeyboard(param0 : Win32cr::Foundation::HWND, param1 : Int32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmShowSoftKeyboard(param0, param1), "imm32.dll"
    {% end %}
  end

  def immLockIMC(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::UI::Input::Ime::INPUTCONTEXT*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmLockIMC(param0), "imm32.dll"
    {% end %}
  end

  def immUnlockIMC(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmUnlockIMC(param0), "imm32.dll"
    {% end %}
  end

  def immGetIMCLockCount(param0 : Win32cr::UI::Input::Ime::HIMC) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetIMCLockCount(param0), "imm32.dll"
    {% end %}
  end

  def immCreateIMCC(param0 : UInt32) : Win32cr::UI::Input::Ime::HIMCC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmCreateIMCC(param0), "imm32.dll"
    {% end %}
  end

  def immDestroyIMCC(param0 : Win32cr::UI::Input::Ime::HIMCC) : Win32cr::UI::Input::Ime::HIMCC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmDestroyIMCC(param0), "imm32.dll"
    {% end %}
  end

  def immLockIMCC(param0 : Win32cr::UI::Input::Ime::HIMCC) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmLockIMCC(param0), "imm32.dll"
    {% end %}
  end

  def immUnlockIMCC(param0 : Win32cr::UI::Input::Ime::HIMCC) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmUnlockIMCC(param0), "imm32.dll"
    {% end %}
  end

  def immGetIMCCLockCount(param0 : Win32cr::UI::Input::Ime::HIMCC) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetIMCCLockCount(param0), "imm32.dll"
    {% end %}
  end

  def immReSizeIMCC(param0 : Win32cr::UI::Input::Ime::HIMCC, param1 : UInt32) : Win32cr::UI::Input::Ime::HIMCC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmReSizeIMCC(param0, param1), "imm32.dll"
    {% end %}
  end

  def immGetIMCCSize(param0 : Win32cr::UI::Input::Ime::HIMCC) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImmGetIMCCSize(param0), "imm32.dll"
    {% end %}
  end

  @[Link("imm32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun ImmInstallIMEA(lpszIMEFileName : Win32cr::Foundation::PSTR, lpszLayoutText : Win32cr::Foundation::PSTR) : Win32cr::UI::Input::KeyboardAndMouse::HKL

    # :nodoc:
    fun ImmInstallIMEW(lpszIMEFileName : Win32cr::Foundation::PWSTR, lpszLayoutText : Win32cr::Foundation::PWSTR) : Win32cr::UI::Input::KeyboardAndMouse::HKL

    # :nodoc:
    fun ImmGetDefaultIMEWnd(param0 : Win32cr::Foundation::HWND) : Win32cr::Foundation::HWND

    # :nodoc:
    fun ImmGetDescriptionA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszDescription : Win32cr::Foundation::PSTR, uBufLen : UInt32) : UInt32

    # :nodoc:
    fun ImmGetDescriptionW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszDescription : Win32cr::Foundation::PWSTR, uBufLen : UInt32) : UInt32

    # :nodoc:
    fun ImmGetIMEFileNameA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszFileName : Win32cr::Foundation::PSTR, uBufLen : UInt32) : UInt32

    # :nodoc:
    fun ImmGetIMEFileNameW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszFileName : Win32cr::Foundation::PWSTR, uBufLen : UInt32) : UInt32

    # :nodoc:
    fun ImmGetProperty(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : UInt32) : UInt32

    # :nodoc:
    fun ImmIsIME(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSimulateHotKey(param0 : Win32cr::Foundation::HWND, param1 : Win32cr::UI::Input::Ime::IME_HOTKEY_IDENTIFIER) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmCreateContext : Win32cr::UI::Input::Ime::HIMC

    # :nodoc:
    fun ImmDestroyContext(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetContext(param0 : Win32cr::Foundation::HWND) : Win32cr::UI::Input::Ime::HIMC

    # :nodoc:
    fun ImmReleaseContext(param0 : Win32cr::Foundation::HWND, param1 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmAssociateContext(param0 : Win32cr::Foundation::HWND, param1 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::UI::Input::Ime::HIMC

    # :nodoc:
    fun ImmAssociateContextEx(param0 : Win32cr::Foundation::HWND, param1 : Win32cr::UI::Input::Ime::HIMC, param2 : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetCompositionStringA(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::UI::Input::Ime::IME_COMPOSITION_STRING, lpBuf : Void*, dwBufLen : UInt32) : Int32

    # :nodoc:
    fun ImmGetCompositionStringW(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::UI::Input::Ime::IME_COMPOSITION_STRING, lpBuf : Void*, dwBufLen : UInt32) : Int32

    # :nodoc:
    fun ImmSetCompositionStringA(param0 : Win32cr::UI::Input::Ime::HIMC, dwIndex : Win32cr::UI::Input::Ime::SET_COMPOSITION_STRING_TYPE, lpComp : Void*, dwCompLen : UInt32, lpRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetCompositionStringW(param0 : Win32cr::UI::Input::Ime::HIMC, dwIndex : Win32cr::UI::Input::Ime::SET_COMPOSITION_STRING_TYPE, lpComp : Void*, dwCompLen : UInt32, lpRead : Void*, dwReadLen : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetCandidateListCountA(param0 : Win32cr::UI::Input::Ime::HIMC, lpdwListCount : UInt32*) : UInt32

    # :nodoc:
    fun ImmGetCandidateListCountW(param0 : Win32cr::UI::Input::Ime::HIMC, lpdwListCount : UInt32*) : UInt32

    # :nodoc:
    fun ImmGetCandidateListA(param0 : Win32cr::UI::Input::Ime::HIMC, deIndex : UInt32, lpCandList : Win32cr::UI::Input::Ime::CANDIDATELIST*, dwBufLen : UInt32) : UInt32

    # :nodoc:
    fun ImmGetCandidateListW(param0 : Win32cr::UI::Input::Ime::HIMC, deIndex : UInt32, lpCandList : Win32cr::UI::Input::Ime::CANDIDATELIST*, dwBufLen : UInt32) : UInt32

    # :nodoc:
    fun ImmGetGuideLineA(param0 : Win32cr::UI::Input::Ime::HIMC, dwIndex : Win32cr::UI::Input::Ime::GET_GUIDE_LINE_TYPE, lpBuf : Win32cr::Foundation::PSTR, dwBufLen : UInt32) : UInt32

    # :nodoc:
    fun ImmGetGuideLineW(param0 : Win32cr::UI::Input::Ime::HIMC, dwIndex : Win32cr::UI::Input::Ime::GET_GUIDE_LINE_TYPE, lpBuf : Win32cr::Foundation::PWSTR, dwBufLen : UInt32) : UInt32

    # :nodoc:
    fun ImmGetConversionStatus(param0 : Win32cr::UI::Input::Ime::HIMC, lpfdwConversion : Win32cr::UI::Input::Ime::IME_CONVERSION_MODE*, lpfdwSentence : Win32cr::UI::Input::Ime::IME_SENTENCE_MODE*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetConversionStatus(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::UI::Input::Ime::IME_CONVERSION_MODE, param2 : Win32cr::UI::Input::Ime::IME_SENTENCE_MODE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetOpenStatus(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetOpenStatus(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetCompositionFontA(param0 : Win32cr::UI::Input::Ime::HIMC, lplf : Win32cr::Graphics::Gdi::LOGFONTA*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetCompositionFontW(param0 : Win32cr::UI::Input::Ime::HIMC, lplf : Win32cr::Graphics::Gdi::LOGFONTW*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetCompositionFontA(param0 : Win32cr::UI::Input::Ime::HIMC, lplf : Win32cr::Graphics::Gdi::LOGFONTA*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetCompositionFontW(param0 : Win32cr::UI::Input::Ime::HIMC, lplf : Win32cr::Graphics::Gdi::LOGFONTW*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmConfigureIMEA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::Foundation::HWND, param2 : UInt32, param3 : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmConfigureIMEW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::Foundation::HWND, param2 : UInt32, param3 : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmEscapeA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::HIMC, param2 : Win32cr::UI::Input::Ime::IME_ESCAPE, param3 : Void*) : Win32cr::Foundation::LRESULT

    # :nodoc:
    fun ImmEscapeW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::HIMC, param2 : Win32cr::UI::Input::Ime::IME_ESCAPE, param3 : Void*) : Win32cr::Foundation::LRESULT

    # :nodoc:
    fun ImmGetConversionListA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::HIMC, lpSrc : Win32cr::Foundation::PSTR, lpDst : Win32cr::UI::Input::Ime::CANDIDATELIST*, dwBufLen : UInt32, uFlag : Win32cr::UI::Input::Ime::GET_CONVERSION_LIST_FLAG) : UInt32

    # :nodoc:
    fun ImmGetConversionListW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::HIMC, lpSrc : Win32cr::Foundation::PWSTR, lpDst : Win32cr::UI::Input::Ime::CANDIDATELIST*, dwBufLen : UInt32, uFlag : Win32cr::UI::Input::Ime::GET_CONVERSION_LIST_FLAG) : UInt32

    # :nodoc:
    fun ImmNotifyIME(param0 : Win32cr::UI::Input::Ime::HIMC, dwAction : Win32cr::UI::Input::Ime::NOTIFY_IME_ACTION, dwIndex : Win32cr::UI::Input::Ime::NOTIFY_IME_INDEX, dwValue : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetStatusWindowPos(param0 : Win32cr::UI::Input::Ime::HIMC, lpptPos : Win32cr::Foundation::POINT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetStatusWindowPos(param0 : Win32cr::UI::Input::Ime::HIMC, lpptPos : Win32cr::Foundation::POINT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetCompositionWindow(param0 : Win32cr::UI::Input::Ime::HIMC, lpCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetCompositionWindow(param0 : Win32cr::UI::Input::Ime::HIMC, lpCompForm : Win32cr::UI::Input::Ime::COMPOSITIONFORM*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetCandidateWindow(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : UInt32, lpCandidate : Win32cr::UI::Input::Ime::CANDIDATEFORM*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetCandidateWindow(param0 : Win32cr::UI::Input::Ime::HIMC, lpCandidate : Win32cr::UI::Input::Ime::CANDIDATEFORM*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmIsUIMessageA(param0 : Win32cr::Foundation::HWND, param1 : UInt32, param2 : Win32cr::Foundation::WPARAM, param3 : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmIsUIMessageW(param0 : Win32cr::Foundation::HWND, param1 : UInt32, param2 : Win32cr::Foundation::WPARAM, param3 : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetVirtualKey(param0 : Win32cr::Foundation::HWND) : UInt32

    # :nodoc:
    fun ImmRegisterWordA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszReading : Win32cr::Foundation::PSTR, param2 : UInt32, lpszRegister : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmRegisterWordW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszReading : Win32cr::Foundation::PWSTR, param2 : UInt32, lpszRegister : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmUnregisterWordA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszReading : Win32cr::Foundation::PSTR, param2 : UInt32, lpszUnregister : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmUnregisterWordW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, lpszReading : Win32cr::Foundation::PWSTR, param2 : UInt32, lpszUnregister : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetRegisterWordStyleA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, nItem : UInt32, lpStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFA*) : UInt32

    # :nodoc:
    fun ImmGetRegisterWordStyleW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, nItem : UInt32, lpStyleBuf : Win32cr::UI::Input::Ime::STYLEBUFW*) : UInt32

    # :nodoc:
    fun ImmEnumRegisterWordA(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::REGISTERWORDENUMPROCA, lpszReading : Win32cr::Foundation::PSTR, param3 : UInt32, lpszRegister : Win32cr::Foundation::PSTR, param5 : Void*) : UInt32

    # :nodoc:
    fun ImmEnumRegisterWordW(param0 : Win32cr::UI::Input::KeyboardAndMouse::HKL, param1 : Win32cr::UI::Input::Ime::REGISTERWORDENUMPROCW, lpszReading : Win32cr::Foundation::PWSTR, param3 : UInt32, lpszRegister : Win32cr::Foundation::PWSTR, param5 : Void*) : UInt32

    # :nodoc:
    fun ImmDisableIME(param0 : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmEnumInputContext(idThread : UInt32, lpfn : Win32cr::UI::Input::Ime::IMCENUMPROC, lParam : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetImeMenuItemsA(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : UInt32, param2 : UInt32, lpImeParentMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, lpImeMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOA*, dwSize : UInt32) : UInt32

    # :nodoc:
    fun ImmGetImeMenuItemsW(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : UInt32, param2 : UInt32, lpImeParentMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, lpImeMenu : Win32cr::UI::Input::Ime::IMEMENUITEMINFOW*, dwSize : UInt32) : UInt32

    # :nodoc:
    fun ImmDisableTextFrameService(idThread : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmDisableLegacyIME : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetHotKey(param0 : UInt32, lpuModifiers : UInt32*, lpuVKey : UInt32*, phKL : Win32cr::UI::Input::KeyboardAndMouse::HKL*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmSetHotKey(param0 : UInt32, param1 : UInt32, param2 : UInt32, param3 : Win32cr::UI::Input::KeyboardAndMouse::HKL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGenerateMessage(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmRequestMessageA(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::Foundation::WPARAM, param2 : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::LRESULT

    # :nodoc:
    fun ImmRequestMessageW(param0 : Win32cr::UI::Input::Ime::HIMC, param1 : Win32cr::Foundation::WPARAM, param2 : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::LRESULT

    # :nodoc:
    fun ImmCreateSoftKeyboard(param0 : UInt32, param1 : Win32cr::Foundation::HWND, param2 : Int32, param3 : Int32) : Win32cr::Foundation::HWND

    # :nodoc:
    fun ImmDestroySoftKeyboard(param0 : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmShowSoftKeyboard(param0 : Win32cr::Foundation::HWND, param1 : Int32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmLockIMC(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::UI::Input::Ime::INPUTCONTEXT*

    # :nodoc:
    fun ImmUnlockIMC(param0 : Win32cr::UI::Input::Ime::HIMC) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetIMCLockCount(param0 : Win32cr::UI::Input::Ime::HIMC) : UInt32

    # :nodoc:
    fun ImmCreateIMCC(param0 : UInt32) : Win32cr::UI::Input::Ime::HIMCC

    # :nodoc:
    fun ImmDestroyIMCC(param0 : Win32cr::UI::Input::Ime::HIMCC) : Win32cr::UI::Input::Ime::HIMCC

    # :nodoc:
    fun ImmLockIMCC(param0 : Win32cr::UI::Input::Ime::HIMCC) : Void*

    # :nodoc:
    fun ImmUnlockIMCC(param0 : Win32cr::UI::Input::Ime::HIMCC) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImmGetIMCCLockCount(param0 : Win32cr::UI::Input::Ime::HIMCC) : UInt32

    # :nodoc:
    fun ImmReSizeIMCC(param0 : Win32cr::UI::Input::Ime::HIMCC, param1 : UInt32) : Win32cr::UI::Input::Ime::HIMCC

    # :nodoc:
    fun ImmGetIMCCSize(param0 : Win32cr::UI::Input::Ime::HIMCC) : UInt32

  end
  {% end %}
end