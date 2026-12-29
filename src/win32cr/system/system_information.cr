require "./system_services.cr"
require "./../foundation.cr"
require "c/sysinfoapi"
require "./../libc_bridge.cr"

module Win32cr::System::SystemInformation
  extend self
  alias PGET_SYSTEM_WOW64_DIRECTORY_A = Proc(Win32cr::Foundation::PSTR, UInt32, UInt32)

  alias PGET_SYSTEM_WOW64_DIRECTORY_W = Proc(Win32cr::Foundation::PWSTR, UInt32, UInt32)

  NTDDI_WIN2K = 83886080_u32
  NTDDI_WINXP = 83951616_u32
  NTDDI_WINXPSP2 = 83952128_u32
  NTDDI_WS03SP1 = 84017408_u32
  NTDDI_VISTA = 100663296_u32
  NTDDI_VISTASP1 = 100663552_u32
  NTDDI_WIN7 = 100728832_u32
  NTDDI_WIN8 = 100794368_u32
  NTDDI_WINBLUE = 100859904_u32
  NTDDI_WINTHRESHOLD = 167772160_u32
  SYSTEM_CPU_SET_INFORMATION_PARKED = 1_u32
  SYSTEM_CPU_SET_INFORMATION_ALLOCATED = 2_u32
  SYSTEM_CPU_SET_INFORMATION_ALLOCATED_TO_TARGET_PROCESS = 4_u32
  SYSTEM_CPU_SET_INFORMATION_REALTIME = 8_u32
  WIN32_WINNT_NT4_ = 1024_u32
  WIN32_WINNT_WIN2K_ = 1280_u32
  WIN32_WINNT_WINXP_ = 1281_u32
  WIN32_WINNT_WS03_ = 1282_u32
  WIN32_WINNT_WIN6_ = 1536_u32
  WIN32_WINNT_VISTA_ = 1536_u32
  WIN32_WINNT_WS08_ = 1536_u32
  WIN32_WINNT_LONGHORN_ = 1536_u32
  WIN32_WINNT_WIN7_ = 1537_u32
  WIN32_WINNT_WIN8_ = 1538_u32
  WIN32_WINNT_WINBLUE_ = 1539_u32
  WIN32_WINNT_WINTHRESHOLD_ = 2560_u32
  WIN32_WINNT_WIN10_ = 2560_u32
  WIN32_IE_IE20_ = 512_u32
  WIN32_IE_IE30_ = 768_u32
  WIN32_IE_IE302_ = 770_u32
  WIN32_IE_IE40_ = 1024_u32
  WIN32_IE_IE401_ = 1025_u32
  WIN32_IE_IE50_ = 1280_u32
  WIN32_IE_IE501_ = 1281_u32
  WIN32_IE_IE55_ = 1360_u32
  WIN32_IE_IE60_ = 1536_u32
  WIN32_IE_IE60SP1_ = 1537_u32
  WIN32_IE_IE60SP2_ = 1539_u32
  WIN32_IE_IE70_ = 1792_u32
  WIN32_IE_IE80_ = 2048_u32
  WIN32_IE_IE90_ = 2304_u32
  WIN32_IE_IE100_ = 2560_u32
  WIN32_IE_IE110_ = 2560_u32
  WIN32_IE_NT4_ = 512_u32
  WIN32_IE_NT4SP1_ = 512_u32
  WIN32_IE_NT4SP2_ = 512_u32
  WIN32_IE_NT4SP3_ = 770_u32
  WIN32_IE_NT4SP4_ = 1025_u32
  WIN32_IE_NT4SP5_ = 1025_u32
  WIN32_IE_NT4SP6_ = 1280_u32
  WIN32_IE_WIN98_ = 1025_u32
  WIN32_IE_WIN98SE_ = 1280_u32
  WIN32_IE_WINME_ = 1360_u32
  WIN32_IE_WIN2K_ = 1281_u32
  WIN32_IE_WIN2KSP1_ = 1281_u32
  WIN32_IE_WIN2KSP2_ = 1281_u32
  WIN32_IE_WIN2KSP3_ = 1281_u32
  WIN32_IE_WIN2KSP4_ = 1281_u32
  WIN32_IE_XP_ = 1536_u32
  WIN32_IE_XPSP1_ = 1537_u32
  WIN32_IE_XPSP2_ = 1539_u32
  WIN32_IE_WS03_ = 1538_u32
  WIN32_IE_WS03SP1_ = 1539_u32
  WIN32_IE_WIN6_ = 1792_u32
  WIN32_IE_LONGHORN_ = 1792_u32
  WIN32_IE_WIN7_ = 2048_u32
  WIN32_IE_WIN8_ = 2560_u32
  WIN32_IE_WINBLUE_ = 2560_u32
  WIN32_IE_WINTHRESHOLD_ = 2560_u32
  WIN32_IE_WIN10_ = 2560_u32
  NTDDI_WIN4 = 67108864_u32
  NTDDI_WIN2KSP1 = 83886336_u32
  NTDDI_WIN2KSP2 = 83886592_u32
  NTDDI_WIN2KSP3 = 83886848_u32
  NTDDI_WIN2KSP4 = 83887104_u32
  NTDDI_WINXPSP1 = 83951872_u32
  NTDDI_WINXPSP3 = 83952384_u32
  NTDDI_WINXPSP4 = 83952640_u32
  NTDDI_WS03 = 84017152_u32
  NTDDI_WS03SP2 = 84017664_u32
  NTDDI_WS03SP3 = 84017920_u32
  NTDDI_WS03SP4 = 84018176_u32
  NTDDI_WIN6 = 100663296_u32
  NTDDI_WIN6SP1 = 100663552_u32
  NTDDI_WIN6SP2 = 100663808_u32
  NTDDI_WIN6SP3 = 100664064_u32
  NTDDI_WIN6SP4 = 100664320_u32
  NTDDI_VISTASP2 = 100663808_u32
  NTDDI_VISTASP3 = 100664064_u32
  NTDDI_VISTASP4 = 100664320_u32
  NTDDI_LONGHORN = 100663296_u32
  NTDDI_WS08 = 100663552_u32
  NTDDI_WS08SP2 = 100663808_u32
  NTDDI_WS08SP3 = 100664064_u32
  NTDDI_WS08SP4 = 100664320_u32
  NTDDI_WIN10 = 167772160_u32
  NTDDI_WIN10_TH2 = 167772161_u32
  NTDDI_WIN10_RS1 = 167772162_u32
  NTDDI_WIN10_RS2 = 167772163_u32
  NTDDI_WIN10_RS3 = 167772164_u32
  NTDDI_WIN10_RS4 = 167772165_u32
  NTDDI_WIN10_RS5 = 167772166_u32
  NTDDI_WIN10_19H1 = 167772167_u32
  NTDDI_WIN10_VB = 167772168_u32
  NTDDI_WIN10_MN = 167772169_u32
  NTDDI_WIN10_FE = 167772170_u32
  NTDDI_WIN10_CO = 167772171_u32
  NTDDI_WIN10_NI = 167772172_u32
  NTDDI_WIN10_CU = 167772173_u32
  NTDDI_WIN11_ZN = 167772174_u32
  NTDDI_WIN11_GA = 167772175_u32
  NTDDI_WIN11_GE = 167772176_u32
  NTDDI_WIN11_DT = 167772177_u32
  NTDDI_WIN11_BR = 167772178_u32
  WDK_NTDDI_VERSION = 167772178_u32
  OSVERSION_MASK = 4294901760_u32
  SPVERSION_MASK = 65280_u32
  SUBVERSION_MASK = 255_u32
  NTDDI_VERSION = 167772178_u32
  SCEX2_ALT_NETBIOS_NAME = 1_u32

  @[Flags]
  enum VER_FLAGS : UInt32
    VER_MINORVERSION = 1_u32
    VER_MAJORVERSION = 2_u32
    VER_BUILDNUMBER = 4_u32
    VER_PLATFORMID = 8_u32
    VER_SERVICEPACKMINOR = 16_u32
    VER_SERVICEPACKMAJOR = 32_u32
    VER_SUITENAME = 64_u32
    VER_PRODUCT_TYPE = 128_u32
  end
  enum IMAGE_FILE_MACHINE : UInt16
    IMAGE_FILE_MACHINE_AXP64 = 644_u16
    IMAGE_FILE_MACHINE_I386 = 332_u16
    IMAGE_FILE_MACHINE_IA64 = 512_u16
    IMAGE_FILE_MACHINE_AMD64 = 34404_u16
    IMAGE_FILE_MACHINE_UNKNOWN = 0_u16
    IMAGE_FILE_MACHINE_TARGET_HOST = 1_u16
    IMAGE_FILE_MACHINE_R3000 = 354_u16
    IMAGE_FILE_MACHINE_R4000 = 358_u16
    IMAGE_FILE_MACHINE_R10000 = 360_u16
    IMAGE_FILE_MACHINE_WCEMIPSV2 = 361_u16
    IMAGE_FILE_MACHINE_ALPHA = 388_u16
    IMAGE_FILE_MACHINE_SH3 = 418_u16
    IMAGE_FILE_MACHINE_SH3DSP = 419_u16
    IMAGE_FILE_MACHINE_SH3E = 420_u16
    IMAGE_FILE_MACHINE_SH4 = 422_u16
    IMAGE_FILE_MACHINE_SH5 = 424_u16
    IMAGE_FILE_MACHINE_ARM = 448_u16
    IMAGE_FILE_MACHINE_THUMB = 450_u16
    IMAGE_FILE_MACHINE_ARMNT = 452_u16
    IMAGE_FILE_MACHINE_AM33 = 467_u16
    IMAGE_FILE_MACHINE_POWERPC = 496_u16
    IMAGE_FILE_MACHINE_POWERPCFP = 497_u16
    IMAGE_FILE_MACHINE_MIPS16 = 614_u16
    IMAGE_FILE_MACHINE_ALPHA64 = 644_u16
    IMAGE_FILE_MACHINE_MIPSFPU = 870_u16
    IMAGE_FILE_MACHINE_MIPSFPU16 = 1126_u16
    IMAGE_FILE_MACHINE_TRICORE = 1312_u16
    IMAGE_FILE_MACHINE_CEF = 3311_u16
    IMAGE_FILE_MACHINE_EBC = 3772_u16
    IMAGE_FILE_MACHINE_M32R = 36929_u16
    IMAGE_FILE_MACHINE_ARM64 = 43620_u16
    IMAGE_FILE_MACHINE_CEE = 49390_u16
  end
  enum PROCESSOR_ARCHITECTURE : UInt16
    PROCESSOR_ARCHITECTURE_INTEL = 0_u16
    PROCESSOR_ARCHITECTURE_MIPS = 1_u16
    PROCESSOR_ARCHITECTURE_ALPHA = 2_u16
    PROCESSOR_ARCHITECTURE_PPC = 3_u16
    PROCESSOR_ARCHITECTURE_SHX = 4_u16
    PROCESSOR_ARCHITECTURE_ARM = 5_u16
    PROCESSOR_ARCHITECTURE_IA64 = 6_u16
    PROCESSOR_ARCHITECTURE_ALPHA64 = 7_u16
    PROCESSOR_ARCHITECTURE_MSIL = 8_u16
    PROCESSOR_ARCHITECTURE_AMD64 = 9_u16
    PROCESSOR_ARCHITECTURE_IA32_ON_WIN64 = 10_u16
    PROCESSOR_ARCHITECTURE_NEUTRAL = 11_u16
    PROCESSOR_ARCHITECTURE_ARM64 = 12_u16
    PROCESSOR_ARCHITECTURE_ARM32_ON_WIN64 = 13_u16
    PROCESSOR_ARCHITECTURE_IA32_ON_ARM64 = 14_u16
    PROCESSOR_ARCHITECTURE_UNKNOWN = 65535_u16
  end
  enum FIRMWARE_TABLE_PROVIDER : UInt32
    ACPI = 1094930505_u32
    FIRM = 1179210317_u32
    RSMB = 1381190978_u32
  end
  enum USER_CET_ENVIRONMENT : UInt32
    USER_CET_ENVIRONMENT_WIN32_PROCESS = 0_u32
    USER_CET_ENVIRONMENT_SGX2_ENCLAVE = 2_u32
    USER_CET_ENVIRONMENT_VBS_ENCLAVE = 16_u32
    USER_CET_ENVIRONMENT_VBS_BASIC_ENCLAVE = 17_u32
  end
  enum OS_PRODUCT_TYPE : UInt32
    PRODUCT_UNDEFINED = 0_u32
    PRODUCT_ULTIMATE = 1_u32
    PRODUCT_HOME_BASIC = 2_u32
    PRODUCT_HOME_PREMIUM = 3_u32
    PRODUCT_ENTERPRISE = 4_u32
    PRODUCT_HOME_BASIC_N = 5_u32
    PRODUCT_BUSINESS = 6_u32
    PRODUCT_STANDARD_SERVER = 7_u32
    PRODUCT_DATACENTER_SERVER = 8_u32
    PRODUCT_SMALLBUSINESS_SERVER = 9_u32
    PRODUCT_ENTERPRISE_SERVER = 10_u32
    PRODUCT_STARTER = 11_u32
    PRODUCT_DATACENTER_SERVER_CORE = 12_u32
    PRODUCT_STANDARD_SERVER_CORE = 13_u32
    PRODUCT_ENTERPRISE_SERVER_CORE = 14_u32
    PRODUCT_ENTERPRISE_SERVER_IA64 = 15_u32
    PRODUCT_BUSINESS_N = 16_u32
    PRODUCT_WEB_SERVER = 17_u32
    PRODUCT_CLUSTER_SERVER = 18_u32
    PRODUCT_HOME_SERVER = 19_u32
    PRODUCT_STORAGE_EXPRESS_SERVER = 20_u32
    PRODUCT_STORAGE_STANDARD_SERVER = 21_u32
    PRODUCT_STORAGE_WORKGROUP_SERVER = 22_u32
    PRODUCT_STORAGE_ENTERPRISE_SERVER = 23_u32
    PRODUCT_SERVER_FOR_SMALLBUSINESS = 24_u32
    PRODUCT_SMALLBUSINESS_SERVER_PREMIUM = 25_u32
    PRODUCT_HOME_PREMIUM_N = 26_u32
    PRODUCT_ENTERPRISE_N = 27_u32
    PRODUCT_ULTIMATE_N = 28_u32
    PRODUCT_WEB_SERVER_CORE = 29_u32
    PRODUCT_MEDIUMBUSINESS_SERVER_MANAGEMENT = 30_u32
    PRODUCT_MEDIUMBUSINESS_SERVER_SECURITY = 31_u32
    PRODUCT_MEDIUMBUSINESS_SERVER_MESSAGING = 32_u32
    PRODUCT_SERVER_FOUNDATION = 33_u32
    PRODUCT_HOME_PREMIUM_SERVER = 34_u32
    PRODUCT_SERVER_FOR_SMALLBUSINESS_V = 35_u32
    PRODUCT_STANDARD_SERVER_V = 36_u32
    PRODUCT_DATACENTER_SERVER_V = 37_u32
    PRODUCT_ENTERPRISE_SERVER_V = 38_u32
    PRODUCT_DATACENTER_SERVER_CORE_V = 39_u32
    PRODUCT_STANDARD_SERVER_CORE_V = 40_u32
    PRODUCT_ENTERPRISE_SERVER_CORE_V = 41_u32
    PRODUCT_HYPERV = 42_u32
    PRODUCT_STORAGE_EXPRESS_SERVER_CORE = 43_u32
    PRODUCT_STORAGE_STANDARD_SERVER_CORE = 44_u32
    PRODUCT_STORAGE_WORKGROUP_SERVER_CORE = 45_u32
    PRODUCT_STORAGE_ENTERPRISE_SERVER_CORE = 46_u32
    PRODUCT_STARTER_N = 47_u32
    PRODUCT_PROFESSIONAL = 48_u32
    PRODUCT_PROFESSIONAL_N = 49_u32
    PRODUCT_SB_SOLUTION_SERVER = 50_u32
    PRODUCT_SERVER_FOR_SB_SOLUTIONS = 51_u32
    PRODUCT_STANDARD_SERVER_SOLUTIONS = 52_u32
    PRODUCT_STANDARD_SERVER_SOLUTIONS_CORE = 53_u32
    PRODUCT_SB_SOLUTION_SERVER_EM = 54_u32
    PRODUCT_SERVER_FOR_SB_SOLUTIONS_EM = 55_u32
    PRODUCT_SOLUTION_EMBEDDEDSERVER = 56_u32
    PRODUCT_SOLUTION_EMBEDDEDSERVER_CORE = 57_u32
    PRODUCT_PROFESSIONAL_EMBEDDED = 58_u32
    PRODUCT_ESSENTIALBUSINESS_SERVER_MGMT = 59_u32
    PRODUCT_ESSENTIALBUSINESS_SERVER_ADDL = 60_u32
    PRODUCT_ESSENTIALBUSINESS_SERVER_MGMTSVC = 61_u32
    PRODUCT_ESSENTIALBUSINESS_SERVER_ADDLSVC = 62_u32
    PRODUCT_SMALLBUSINESS_SERVER_PREMIUM_CORE = 63_u32
    PRODUCT_CLUSTER_SERVER_V = 64_u32
    PRODUCT_EMBEDDED = 65_u32
    PRODUCT_STARTER_E = 66_u32
    PRODUCT_HOME_BASIC_E = 67_u32
    PRODUCT_HOME_PREMIUM_E = 68_u32
    PRODUCT_PROFESSIONAL_E = 69_u32
    PRODUCT_ENTERPRISE_E = 70_u32
    PRODUCT_ULTIMATE_E = 71_u32
    PRODUCT_ENTERPRISE_EVALUATION = 72_u32
    PRODUCT_MULTIPOINT_STANDARD_SERVER = 76_u32
    PRODUCT_MULTIPOINT_PREMIUM_SERVER = 77_u32
    PRODUCT_STANDARD_EVALUATION_SERVER = 79_u32
    PRODUCT_DATACENTER_EVALUATION_SERVER = 80_u32
    PRODUCT_ENTERPRISE_N_EVALUATION = 84_u32
    PRODUCT_EMBEDDED_AUTOMOTIVE = 85_u32
    PRODUCT_EMBEDDED_INDUSTRY_A = 86_u32
    PRODUCT_THINPC = 87_u32
    PRODUCT_EMBEDDED_A = 88_u32
    PRODUCT_EMBEDDED_INDUSTRY = 89_u32
    PRODUCT_EMBEDDED_E = 90_u32
    PRODUCT_EMBEDDED_INDUSTRY_E = 91_u32
    PRODUCT_EMBEDDED_INDUSTRY_A_E = 92_u32
    PRODUCT_STORAGE_WORKGROUP_EVALUATION_SERVER = 95_u32
    PRODUCT_STORAGE_STANDARD_EVALUATION_SERVER = 96_u32
    PRODUCT_CORE_ARM = 97_u32
    PRODUCT_CORE_N = 98_u32
    PRODUCT_CORE_COUNTRYSPECIFIC = 99_u32
    PRODUCT_CORE_SINGLELANGUAGE = 100_u32
    PRODUCT_CORE = 101_u32
    PRODUCT_PROFESSIONAL_WMC = 103_u32
    PRODUCT_EMBEDDED_INDUSTRY_EVAL = 105_u32
    PRODUCT_EMBEDDED_INDUSTRY_E_EVAL = 106_u32
    PRODUCT_EMBEDDED_EVAL = 107_u32
    PRODUCT_EMBEDDED_E_EVAL = 108_u32
    PRODUCT_NANO_SERVER = 109_u32
    PRODUCT_CLOUD_STORAGE_SERVER = 110_u32
    PRODUCT_CORE_CONNECTED = 111_u32
    PRODUCT_PROFESSIONAL_STUDENT = 112_u32
    PRODUCT_CORE_CONNECTED_N = 113_u32
    PRODUCT_PROFESSIONAL_STUDENT_N = 114_u32
    PRODUCT_CORE_CONNECTED_SINGLELANGUAGE = 115_u32
    PRODUCT_CORE_CONNECTED_COUNTRYSPECIFIC = 116_u32
    PRODUCT_CONNECTED_CAR = 117_u32
    PRODUCT_INDUSTRY_HANDHELD = 118_u32
    PRODUCT_PPI_PRO = 119_u32
    PRODUCT_ARM64_SERVER = 120_u32
    PRODUCT_EDUCATION = 121_u32
    PRODUCT_EDUCATION_N = 122_u32
    PRODUCT_IOTUAP = 123_u32
    PRODUCT_CLOUD_HOST_INFRASTRUCTURE_SERVER = 124_u32
    PRODUCT_ENTERPRISE_S = 125_u32
    PRODUCT_ENTERPRISE_S_N = 126_u32
    PRODUCT_PROFESSIONAL_S = 127_u32
    PRODUCT_PROFESSIONAL_S_N = 128_u32
    PRODUCT_ENTERPRISE_S_EVALUATION = 129_u32
    PRODUCT_ENTERPRISE_S_N_EVALUATION = 130_u32
    PRODUCT_HOLOGRAPHIC = 135_u32
    PRODUCT_HOLOGRAPHIC_BUSINESS = 136_u32
    PRODUCT_PRO_SINGLE_LANGUAGE = 138_u32
    PRODUCT_PRO_CHINA = 139_u32
    PRODUCT_ENTERPRISE_SUBSCRIPTION = 140_u32
    PRODUCT_ENTERPRISE_SUBSCRIPTION_N = 141_u32
    PRODUCT_DATACENTER_NANO_SERVER = 143_u32
    PRODUCT_STANDARD_NANO_SERVER = 144_u32
    PRODUCT_DATACENTER_A_SERVER_CORE = 145_u32
    PRODUCT_STANDARD_A_SERVER_CORE = 146_u32
    PRODUCT_DATACENTER_WS_SERVER_CORE = 147_u32
    PRODUCT_STANDARD_WS_SERVER_CORE = 148_u32
    PRODUCT_UTILITY_VM = 149_u32
    PRODUCT_DATACENTER_EVALUATION_SERVER_CORE = 159_u32
    PRODUCT_STANDARD_EVALUATION_SERVER_CORE = 160_u32
    PRODUCT_PRO_WORKSTATION = 161_u32
    PRODUCT_PRO_WORKSTATION_N = 162_u32
    PRODUCT_PRO_FOR_EDUCATION = 164_u32
    PRODUCT_PRO_FOR_EDUCATION_N = 165_u32
    PRODUCT_AZURE_SERVER_CORE = 168_u32
    PRODUCT_AZURE_NANO_SERVER = 169_u32
    PRODUCT_ENTERPRISEG = 171_u32
    PRODUCT_ENTERPRISEGN = 172_u32
    PRODUCT_SERVERRDSH = 175_u32
    PRODUCT_CLOUD = 178_u32
    PRODUCT_CLOUDN = 179_u32
    PRODUCT_HUBOS = 180_u32
    PRODUCT_ONECOREUPDATEOS = 182_u32
    PRODUCT_CLOUDE = 183_u32
    PRODUCT_IOTOS = 185_u32
    PRODUCT_CLOUDEN = 186_u32
    PRODUCT_IOTEDGEOS = 187_u32
    PRODUCT_IOTENTERPRISE = 188_u32
    PRODUCT_LITE = 189_u32
    PRODUCT_IOTENTERPRISES = 191_u32
    PRODUCT_XBOX_SYSTEMOS = 192_u32
    PRODUCT_XBOX_GAMEOS = 194_u32
    PRODUCT_XBOX_ERAOS = 195_u32
    PRODUCT_XBOX_DURANGOHOSTOS = 196_u32
    PRODUCT_XBOX_SCARLETTHOSTOS = 197_u32
    PRODUCT_XBOX_KEYSTONE = 198_u32
    PRODUCT_AZURE_SERVER_CLOUDHOST = 199_u32
    PRODUCT_AZURE_SERVER_CLOUDMOS = 200_u32
    PRODUCT_CLOUDEDITIONN = 202_u32
    PRODUCT_CLOUDEDITION = 203_u32
    PRODUCT_VALIDATION = 204_u32
    PRODUCT_IOTENTERPRISESK = 205_u32
    PRODUCT_IOTENTERPRISEK = 206_u32
    PRODUCT_IOTENTERPRISESEVAL = 207_u32
    PRODUCT_AZURE_SERVER_AGENTBRIDGE = 208_u32
    PRODUCT_AZURE_SERVER_NANOHOST = 209_u32
    PRODUCT_WNC = 210_u32
    PRODUCT_AZURESTACKHCI_SERVER_CORE = 406_u32
    PRODUCT_DATACENTER_SERVER_AZURE_EDITION = 407_u32
    PRODUCT_DATACENTER_SERVER_CORE_AZURE_EDITION = 408_u32
    PRODUCT_DATACENTER_WS_SERVER_CORE_AZURE_EDITION = 409_u32
    PRODUCT_UNLICENSED = 2882382797_u32
  end
  enum DEVICEFAMILYINFOENUM : UInt32
    DEVICEFAMILYINFOENUM_UAP = 0_u32
    DEVICEFAMILYINFOENUM_WINDOWS_8X = 1_u32
    DEVICEFAMILYINFOENUM_WINDOWS_PHONE_8X = 2_u32
    DEVICEFAMILYINFOENUM_DESKTOP = 3_u32
    DEVICEFAMILYINFOENUM_MOBILE = 4_u32
    DEVICEFAMILYINFOENUM_XBOX = 5_u32
    DEVICEFAMILYINFOENUM_TEAM = 6_u32
    DEVICEFAMILYINFOENUM_IOT = 7_u32
    DEVICEFAMILYINFOENUM_IOT_HEADLESS = 8_u32
    DEVICEFAMILYINFOENUM_SERVER = 9_u32
    DEVICEFAMILYINFOENUM_HOLOGRAPHIC = 10_u32
    DEVICEFAMILYINFOENUM_XBOXSRA = 11_u32
    DEVICEFAMILYINFOENUM_XBOXERA = 12_u32
    DEVICEFAMILYINFOENUM_SERVER_NANO = 13_u32
    DEVICEFAMILYINFOENUM_8828080 = 14_u32
    DEVICEFAMILYINFOENUM_7067329 = 15_u32
    DEVICEFAMILYINFOENUM_WINDOWS_CORE = 16_u32
    DEVICEFAMILYINFOENUM_WINDOWS_CORE_HEADLESS = 17_u32
    DEVICEFAMILYINFOENUM_MAX = 17_u32
  end
  enum DEVICEFAMILYDEVICEFORM : UInt32
    DEVICEFAMILYDEVICEFORM_UNKNOWN = 0_u32
    DEVICEFAMILYDEVICEFORM_PHONE = 1_u32
    DEVICEFAMILYDEVICEFORM_TABLET = 2_u32
    DEVICEFAMILYDEVICEFORM_DESKTOP = 3_u32
    DEVICEFAMILYDEVICEFORM_NOTEBOOK = 4_u32
    DEVICEFAMILYDEVICEFORM_CONVERTIBLE = 5_u32
    DEVICEFAMILYDEVICEFORM_DETACHABLE = 6_u32
    DEVICEFAMILYDEVICEFORM_ALLINONE = 7_u32
    DEVICEFAMILYDEVICEFORM_STICKPC = 8_u32
    DEVICEFAMILYDEVICEFORM_PUCK = 9_u32
    DEVICEFAMILYDEVICEFORM_LARGESCREEN = 10_u32
    DEVICEFAMILYDEVICEFORM_HMD = 11_u32
    DEVICEFAMILYDEVICEFORM_INDUSTRY_HANDHELD = 12_u32
    DEVICEFAMILYDEVICEFORM_INDUSTRY_TABLET = 13_u32
    DEVICEFAMILYDEVICEFORM_BANKING = 14_u32
    DEVICEFAMILYDEVICEFORM_BUILDING_AUTOMATION = 15_u32
    DEVICEFAMILYDEVICEFORM_DIGITAL_SIGNAGE = 16_u32
    DEVICEFAMILYDEVICEFORM_GAMING = 17_u32
    DEVICEFAMILYDEVICEFORM_HOME_AUTOMATION = 18_u32
    DEVICEFAMILYDEVICEFORM_INDUSTRIAL_AUTOMATION = 19_u32
    DEVICEFAMILYDEVICEFORM_KIOSK = 20_u32
    DEVICEFAMILYDEVICEFORM_MAKER_BOARD = 21_u32
    DEVICEFAMILYDEVICEFORM_MEDICAL = 22_u32
    DEVICEFAMILYDEVICEFORM_NETWORKING = 23_u32
    DEVICEFAMILYDEVICEFORM_POINT_OF_SERVICE = 24_u32
    DEVICEFAMILYDEVICEFORM_PRINTING = 25_u32
    DEVICEFAMILYDEVICEFORM_THIN_CLIENT = 26_u32
    DEVICEFAMILYDEVICEFORM_TOY = 27_u32
    DEVICEFAMILYDEVICEFORM_VENDING = 28_u32
    DEVICEFAMILYDEVICEFORM_INDUSTRY_OTHER = 29_u32
    DEVICEFAMILYDEVICEFORM_XBOX_ONE = 30_u32
    DEVICEFAMILYDEVICEFORM_XBOX_ONE_S = 31_u32
    DEVICEFAMILYDEVICEFORM_XBOX_ONE_X = 32_u32
    DEVICEFAMILYDEVICEFORM_XBOX_ONE_X_DEVKIT = 33_u32
    DEVICEFAMILYDEVICEFORM_XBOX_SERIES_X = 34_u32
    DEVICEFAMILYDEVICEFORM_XBOX_SERIES_X_DEVKIT = 35_u32
    DEVICEFAMILYDEVICEFORM_XBOX_SERIES_S = 36_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_01 = 37_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_02 = 38_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_03 = 39_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_04 = 40_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_05 = 41_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_06 = 42_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_07 = 43_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_08 = 44_u32
    DEVICEFAMILYDEVICEFORM_XBOX_RESERVED_09 = 45_u32
    DEVICEFAMILYDEVICEFORM_GAMING_HANDHELD = 46_u32
    DEVICEFAMILYDEVICEFORM_GAMING_CONSOLE = 47_u32
    DEVICEFAMILYDEVICEFORM_MAX = 47_u32
  end
  enum COMPUTER_NAME_FORMAT
    ComputerNameNetBIOS = 0_i32
    ComputerNameDnsHostname = 1_i32
    ComputerNameDnsDomain = 2_i32
    ComputerNameDnsFullyQualified = 3_i32
    ComputerNamePhysicalNetBIOS = 4_i32
    ComputerNamePhysicalDnsHostname = 5_i32
    ComputerNamePhysicalDnsDomain = 6_i32
    ComputerNamePhysicalDnsFullyQualified = 7_i32
    ComputerNameMax = 8_i32
  end
  enum DEVELOPER_DRIVE_ENABLEMENT_STATE
    DeveloperDriveEnablementStateError = 0_i32
    DeveloperDriveEnabled = 1_i32
    DeveloperDriveDisabledBySystemPolicy = 2_i32
    DeveloperDriveDisabledByGroupPolicy = 3_i32
  end
  enum FIRMWARE_TYPE
    FirmwareTypeUnknown = 0_i32
    FirmwareTypeBios = 1_i32
    FirmwareTypeUefi = 2_i32
    FirmwareTypeMax = 3_i32
  end
  enum LOGICAL_PROCESSOR_RELATIONSHIP
    RelationProcessorCore = 0_i32
    RelationNumaNode = 1_i32
    RelationCache = 2_i32
    RelationProcessorPackage = 3_i32
    RelationGroup = 4_i32
    RelationProcessorDie = 5_i32
    RelationNumaNodeEx = 6_i32
    RelationProcessorModule = 7_i32
    RelationProcessorSharedComputeUnit = 8_i32
    RelationAll = 65535_i32
  end
  enum PROCESSOR_CACHE_TYPE
    CacheUnified = 0_i32
    CacheInstruction = 1_i32
    CacheData = 2_i32
    CacheTrace = 3_i32
    CacheUnknown = 4_i32
  end
  enum CPU_SET_INFORMATION_TYPE
    CpuSetInformation = 0_i32
  end
  enum OS_DEPLOYEMENT_STATE_VALUES
    OS_DEPLOYMENT_STANDARD = 1_i32
    OS_DEPLOYMENT_COMPACT = 2_i32
  end
  enum RTL_SYSTEM_GLOBAL_DATA_ID
    GlobalDataIdUnknown = 0_i32
    GlobalDataIdRngSeedVersion = 1_i32
    GlobalDataIdInterruptTime = 2_i32
    GlobalDataIdTimeZoneBias = 3_i32
    GlobalDataIdImageNumberLow = 4_i32
    GlobalDataIdImageNumberHigh = 5_i32
    GlobalDataIdTimeZoneId = 6_i32
    GlobalDataIdNtMajorVersion = 7_i32
    GlobalDataIdNtMinorVersion = 8_i32
    GlobalDataIdSystemExpirationDate = 9_i32
    GlobalDataIdKdDebuggerEnabled = 10_i32
    GlobalDataIdCyclesPerYield = 11_i32
    GlobalDataIdSafeBootMode = 12_i32
    GlobalDataIdLastSystemRITEventTickCount = 13_i32
    GlobalDataIdConsoleSharedDataFlags = 14_i32
    GlobalDataIdNtSystemRootDrive = 15_i32
    GlobalDataIdQpcBypassEnabled = 16_i32
    GlobalDataIdQpcData = 17_i32
    GlobalDataIdQpcBias = 18_i32
  end
  enum DEP_SYSTEM_POLICY_TYPE
    DEPPolicyAlwaysOff = 0_i32
    DEPPolicyAlwaysOn = 1_i32
    DEPPolicyOptIn = 2_i32
    DEPPolicyOptOut = 3_i32
    DEPTotalPolicyCount = 4_i32
  end

  @[Extern]
  struct GROUP_AFFINITY
    property mask : LibC::UIntPtrT
    property group : UInt16
    property reserved : UInt16[3]
    def initialize(@mask : LibC::UIntPtrT, @group : UInt16, @reserved : UInt16[3])
    end
  end

  @[Extern]
  struct GROUP_AFFINITY32
    property mask : UInt32
    property group : UInt16
    property reserved : UInt16[3]
    def initialize(@mask : UInt32, @group : UInt16, @reserved : UInt16[3])
    end
  end

  @[Extern]
  struct GROUP_AFFINITY64
    property mask : UInt64
    property group : UInt16
    property reserved : UInt16[3]
    def initialize(@mask : UInt64, @group : UInt16, @reserved : UInt16[3])
    end
  end

  @[Extern]
  struct SYSTEM_INFO
    property anonymous : Anonymous_e__Union_
    property dwPageSize : UInt32
    property lpMinimumApplicationAddress : Void*
    property lpMaximumApplicationAddress : Void*
    property dwActiveProcessorMask : LibC::UIntPtrT
    property dwNumberOfProcessors : UInt32
    property dwProcessorType : UInt32
    property dwAllocationGranularity : UInt32
    property wProcessorLevel : UInt16
    property wProcessorRevision : UInt16

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property dwOemId : UInt32
    property anonymous : Anonymous_e__Struct_

      # Nested Type Anonymous_e__Struct_
      @[Extern]
      struct Anonymous_e__Struct_
    property wProcessorArchitecture : Win32cr::System::SystemInformation::PROCESSOR_ARCHITECTURE
    property wReserved : UInt16
    def initialize(@wProcessorArchitecture : Win32cr::System::SystemInformation::PROCESSOR_ARCHITECTURE, @wReserved : UInt16)
    end
      end

    def initialize(@dwOemId : UInt32, @anonymous : Anonymous_e__Struct_)
    end
    end

    def initialize(@anonymous : Anonymous_e__Union_, @dwPageSize : UInt32, @lpMinimumApplicationAddress : Void*, @lpMaximumApplicationAddress : Void*, @dwActiveProcessorMask : LibC::UIntPtrT, @dwNumberOfProcessors : UInt32, @dwProcessorType : UInt32, @dwAllocationGranularity : UInt32, @wProcessorLevel : UInt16, @wProcessorRevision : UInt16)
    end
  end

  @[Extern]
  struct MEMORYSTATUSEX
    property dwLength : UInt32
    property dwMemoryLoad : UInt32
    property ullTotalPhys : UInt64
    property ullAvailPhys : UInt64
    property ullTotalPageFile : UInt64
    property ullAvailPageFile : UInt64
    property ullTotalVirtual : UInt64
    property ullAvailVirtual : UInt64
    property ullAvailExtendedVirtual : UInt64
    def initialize(@dwLength : UInt32, @dwMemoryLoad : UInt32, @ullTotalPhys : UInt64, @ullAvailPhys : UInt64, @ullTotalPageFile : UInt64, @ullAvailPageFile : UInt64, @ullTotalVirtual : UInt64, @ullAvailVirtual : UInt64, @ullAvailExtendedVirtual : UInt64)
    end
  end

  @[Extern]
  struct CACHE_DESCRIPTOR
    property level : UInt8
    property associativity : UInt8
    property line_size : UInt16
    property size : UInt32
    property type__ : Win32cr::System::SystemInformation::PROCESSOR_CACHE_TYPE
    def initialize(@level : UInt8, @associativity : UInt8, @line_size : UInt16, @size : UInt32, @type__ : Win32cr::System::SystemInformation::PROCESSOR_CACHE_TYPE)
    end
  end

  @[Extern]
  struct SYSTEM_LOGICAL_PROCESSOR_INFORMATION
    property processor_mask : LibC::UIntPtrT
    property relationship : Win32cr::System::SystemInformation::LOGICAL_PROCESSOR_RELATIONSHIP
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property processor_core : ProcessorCore_e__Struct_
    property numa_node : NumaNode_e__Struct_
    property cache : Win32cr::System::SystemInformation::CACHE_DESCRIPTOR
    property reserved : UInt64[2]

      # Nested Type ProcessorCore_e__Struct_
      @[Extern]
      struct ProcessorCore_e__Struct_
    property flags : UInt8
    def initialize(@flags : UInt8)
    end
      end


      # Nested Type NumaNode_e__Struct_
      @[Extern]
      struct NumaNode_e__Struct_
    property node_number : UInt32
    def initialize(@node_number : UInt32)
    end
      end

    def initialize(@processor_core : ProcessorCore_e__Struct_, @numa_node : NumaNode_e__Struct_, @cache : Win32cr::System::SystemInformation::CACHE_DESCRIPTOR, @reserved : UInt64[2])
    end
    end

    def initialize(@processor_mask : LibC::UIntPtrT, @relationship : Win32cr::System::SystemInformation::LOGICAL_PROCESSOR_RELATIONSHIP, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct PROCESSOR_RELATIONSHIP
    property flags : UInt8
    property efficiency_class : UInt8
    property reserved : UInt8[20]
    property group_count : UInt16
    property group_mask : Win32cr::System::SystemInformation::GROUP_AFFINITY[1]
    def initialize(@flags : UInt8, @efficiency_class : UInt8, @reserved : UInt8[20], @group_count : UInt16, @group_mask : Win32cr::System::SystemInformation::GROUP_AFFINITY[1])
    end
  end

  @[Extern]
  struct NUMA_NODE_RELATIONSHIP
    property node_number : UInt32
    property reserved : UInt8[18]
    property group_count : UInt16
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property group_mask : Win32cr::System::SystemInformation::GROUP_AFFINITY
    property group_masks : Win32cr::System::SystemInformation::GROUP_AFFINITY[1]
    def initialize(@group_mask : Win32cr::System::SystemInformation::GROUP_AFFINITY, @group_masks : Win32cr::System::SystemInformation::GROUP_AFFINITY[1])
    end
    end

    def initialize(@node_number : UInt32, @reserved : UInt8[18], @group_count : UInt16, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct CACHE_RELATIONSHIP
    property level : UInt8
    property associativity : UInt8
    property line_size : UInt16
    property cache_size : UInt32
    property type__ : Win32cr::System::SystemInformation::PROCESSOR_CACHE_TYPE
    property reserved : UInt8[18]
    property group_count : UInt16
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property group_mask : Win32cr::System::SystemInformation::GROUP_AFFINITY
    property group_masks : Win32cr::System::SystemInformation::GROUP_AFFINITY[1]
    def initialize(@group_mask : Win32cr::System::SystemInformation::GROUP_AFFINITY, @group_masks : Win32cr::System::SystemInformation::GROUP_AFFINITY[1])
    end
    end

    def initialize(@level : UInt8, @associativity : UInt8, @line_size : UInt16, @cache_size : UInt32, @type__ : Win32cr::System::SystemInformation::PROCESSOR_CACHE_TYPE, @reserved : UInt8[18], @group_count : UInt16, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct PROCESSOR_GROUP_INFO
    property maximum_processor_count : UInt8
    property active_processor_count : UInt8
    property reserved : UInt8[38]
    property active_processor_mask : LibC::UIntPtrT
    def initialize(@maximum_processor_count : UInt8, @active_processor_count : UInt8, @reserved : UInt8[38], @active_processor_mask : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct GROUP_RELATIONSHIP
    property maximum_group_count : UInt16
    property active_group_count : UInt16
    property reserved : UInt8[20]
    property group_info : Win32cr::System::SystemInformation::PROCESSOR_GROUP_INFO[1]
    def initialize(@maximum_group_count : UInt16, @active_group_count : UInt16, @reserved : UInt8[20], @group_info : Win32cr::System::SystemInformation::PROCESSOR_GROUP_INFO[1])
    end
  end

  @[Extern]
  struct SYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX
    property relationship : Win32cr::System::SystemInformation::LOGICAL_PROCESSOR_RELATIONSHIP
    property size : UInt32
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property processor : Win32cr::System::SystemInformation::PROCESSOR_RELATIONSHIP
    property numa_node : Win32cr::System::SystemInformation::NUMA_NODE_RELATIONSHIP
    property cache : Win32cr::System::SystemInformation::CACHE_RELATIONSHIP
    property group : Win32cr::System::SystemInformation::GROUP_RELATIONSHIP
    property shared_compute_unit : Win32cr::System::SystemServices::SHARED_COMPUTE_UNIT_RELATIONSHIP
    def initialize(@processor : Win32cr::System::SystemInformation::PROCESSOR_RELATIONSHIP, @numa_node : Win32cr::System::SystemInformation::NUMA_NODE_RELATIONSHIP, @cache : Win32cr::System::SystemInformation::CACHE_RELATIONSHIP, @group : Win32cr::System::SystemInformation::GROUP_RELATIONSHIP, @shared_compute_unit : Win32cr::System::SystemServices::SHARED_COMPUTE_UNIT_RELATIONSHIP)
    end
    end

    def initialize(@relationship : Win32cr::System::SystemInformation::LOGICAL_PROCESSOR_RELATIONSHIP, @size : UInt32, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct SYSTEM_CPU_SET_INFORMATION
    property size : UInt32
    property type__ : Win32cr::System::SystemInformation::CPU_SET_INFORMATION_TYPE
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property cpu_set : CpuSet_e__Struct_

      # Nested Type CpuSet_e__Struct_
      @[Extern]
      struct CpuSet_e__Struct_
    property id : UInt32
    property group : UInt16
    property logical_processor_index : UInt8
    property core_index : UInt8
    property last_level_cache_index : UInt8
    property numa_node_index : UInt8
    property efficiency_class : UInt8
    property anonymous1 : Anonymous1_e__Union_
    property anonymous2 : Anonymous2_e__Union_
    property allocation_tag : UInt64

        # Nested Type Anonymous1_e__Union_
        @[Extern(union: true)]
        struct Anonymous1_e__Union_
    property all_flags : UInt8
    property anonymous : Anonymous_e__Struct_

          # Nested Type Anonymous_e__Struct_
          @[Extern]
          struct Anonymous_e__Struct_
    property _bitfield : UInt8
    def initialize(@_bitfield : UInt8)
    end
          end

    def initialize(@all_flags : UInt8, @anonymous : Anonymous_e__Struct_)
    end
        end


        # Nested Type Anonymous2_e__Union_
        @[Extern(union: true)]
        struct Anonymous2_e__Union_
    property reserved : UInt32
    property scheduling_class : UInt8
    def initialize(@reserved : UInt32, @scheduling_class : UInt8)
    end
        end

    def initialize(@id : UInt32, @group : UInt16, @logical_processor_index : UInt8, @core_index : UInt8, @last_level_cache_index : UInt8, @numa_node_index : UInt8, @efficiency_class : UInt8, @anonymous1 : Anonymous1_e__Union_, @anonymous2 : Anonymous2_e__Union_, @allocation_tag : UInt64)
    end
      end

    def initialize(@cpu_set : CpuSet_e__Struct_)
    end
    end

    def initialize(@size : UInt32, @type__ : Win32cr::System::SystemInformation::CPU_SET_INFORMATION_TYPE, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct SYSTEM_POOL_ZEROING_INFORMATION
    property pool_zeroing_support_present : Win32cr::Foundation::BOOLEAN
    def initialize(@pool_zeroing_support_present : Win32cr::Foundation::BOOLEAN)
    end
  end

  @[Extern]
  struct SYSTEM_PROCESSOR_CYCLE_TIME_INFORMATION
    property cycle_time : UInt64
    def initialize(@cycle_time : UInt64)
    end
  end

  @[Extern]
  struct SYSTEM_SUPPORTED_PROCESSOR_ARCHITECTURES_INFORMATION
    property _bitfield : UInt32
    def initialize(@_bitfield : UInt32)
    end
  end

  @[Extern]
  struct OSVERSIONINFOA
    property dwOSVersionInfoSize : UInt32
    property dwMajorVersion : UInt32
    property dwMinorVersion : UInt32
    property dwBuildNumber : UInt32
    property dwPlatformId : UInt32
    property szCSDVersion : Win32cr::Foundation::CHAR[128]
    def initialize(@dwOSVersionInfoSize : UInt32, @dwMajorVersion : UInt32, @dwMinorVersion : UInt32, @dwBuildNumber : UInt32, @dwPlatformId : UInt32, @szCSDVersion : Win32cr::Foundation::CHAR[128])
    end
  end

  @[Extern]
  struct OSVERSIONINFOW
    property dwOSVersionInfoSize : UInt32
    property dwMajorVersion : UInt32
    property dwMinorVersion : UInt32
    property dwBuildNumber : UInt32
    property dwPlatformId : UInt32
    property szCSDVersion : UInt16[128]
    def initialize(@dwOSVersionInfoSize : UInt32, @dwMajorVersion : UInt32, @dwMinorVersion : UInt32, @dwBuildNumber : UInt32, @dwPlatformId : UInt32, @szCSDVersion : UInt16[128])
    end
  end

  @[Extern]
  struct OSVERSIONINFOEXA
    property dwOSVersionInfoSize : UInt32
    property dwMajorVersion : UInt32
    property dwMinorVersion : UInt32
    property dwBuildNumber : UInt32
    property dwPlatformId : UInt32
    property szCSDVersion : Win32cr::Foundation::CHAR[128]
    property wServicePackMajor : UInt16
    property wServicePackMinor : UInt16
    property wSuiteMask : UInt16
    property wProductType : UInt8
    property wReserved : UInt8
    def initialize(@dwOSVersionInfoSize : UInt32, @dwMajorVersion : UInt32, @dwMinorVersion : UInt32, @dwBuildNumber : UInt32, @dwPlatformId : UInt32, @szCSDVersion : Win32cr::Foundation::CHAR[128], @wServicePackMajor : UInt16, @wServicePackMinor : UInt16, @wSuiteMask : UInt16, @wProductType : UInt8, @wReserved : UInt8)
    end
  end

  @[Extern]
  struct OSVERSIONINFOEXW
    property dwOSVersionInfoSize : UInt32
    property dwMajorVersion : UInt32
    property dwMinorVersion : UInt32
    property dwBuildNumber : UInt32
    property dwPlatformId : UInt32
    property szCSDVersion : UInt16[128]
    property wServicePackMajor : UInt16
    property wServicePackMinor : UInt16
    property wSuiteMask : UInt16
    property wProductType : UInt8
    property wReserved : UInt8
    def initialize(@dwOSVersionInfoSize : UInt32, @dwMajorVersion : UInt32, @dwMinorVersion : UInt32, @dwBuildNumber : UInt32, @dwPlatformId : UInt32, @szCSDVersion : UInt16[128], @wServicePackMajor : UInt16, @wServicePackMinor : UInt16, @wSuiteMask : UInt16, @wProductType : UInt8, @wReserved : UInt8)
    end
  end

  @[Extern]
  struct MEMORYSTATUS
    property dwLength : UInt32
    property dwMemoryLoad : UInt32
    property dwTotalPhys : LibC::UIntPtrT
    property dwAvailPhys : LibC::UIntPtrT
    property dwTotalPageFile : LibC::UIntPtrT
    property dwAvailPageFile : LibC::UIntPtrT
    property dwTotalVirtual : LibC::UIntPtrT
    property dwAvailVirtual : LibC::UIntPtrT
    def initialize(@dwLength : UInt32, @dwMemoryLoad : UInt32, @dwTotalPhys : LibC::UIntPtrT, @dwAvailPhys : LibC::UIntPtrT, @dwTotalPageFile : LibC::UIntPtrT, @dwAvailPageFile : LibC::UIntPtrT, @dwTotalVirtual : LibC::UIntPtrT, @dwAvailVirtual : LibC::UIntPtrT)
    end
  end

  def globalMemoryStatusEx(lpBuffer : Win32cr::System::SystemInformation::MEMORYSTATUSEX*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalMemoryStatusEx(lpBuffer), "kernel32.dll"
    {% end %}
  end

  def getSystemInfo(lpSystemInfo : Win32cr::System::SystemInformation::SYSTEM_INFO*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemInfo(lpSystemInfo), "kernel32.dll"
    {% end %}
  end

  def getSystemTime(lpSystemTime : Win32cr::Foundation::SYSTEMTIME*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemTime(lpSystemTime), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetSystemTimeAsFileTime`, which Crystal's standard library declares in `c/sysinfoapi`.
  def getSystemTimeAsFileTime(lpSystemTimeAsFileTime : Win32cr::Foundation::FILETIME*) : Void
    {% if !flag?(:docs) %}
    ::LibC.GetSystemTimeAsFileTime(Win32cr::LibCBridge.arg(lpSystemTimeAsFileTime, Pointer(::LibC::FILETIME)))
    {% end %}
  end

  def getLocalTime(lpSystemTime : Win32cr::Foundation::SYSTEMTIME*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetLocalTime(lpSystemTime), "kernel32.dll"
    {% end %}
  end

  def isUserCetAvailableInEnvironment(user_cet_environment : Win32cr::System::SystemInformation::USER_CET_ENVIRONMENT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsUserCetAvailableInEnvironment(user_cet_environment), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-sysinfo-l1-2-5.dll` at runtime: there is no import library for it.
  def getSystemLeapSecondInformation(enabled : Win32cr::Foundation::BOOL*, flags : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemLeapSecondInformation(enabled, flags), "api-ms-win-core-sysinfo-l1-2-5.dll", link: false
    {% end %}
  end

  def getVersion : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetVersion, "kernel32.dll"
    {% end %}
  end

  def setLocalTime(lpSystemTime : Win32cr::Foundation::SYSTEMTIME*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetLocalTime(lpSystemTime), "kernel32.dll"
    {% end %}
  end

  def getTickCount : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetTickCount, "kernel32.dll"
    {% end %}
  end

  def getTickCount64 : UInt64
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetTickCount64, "kernel32.dll"
    {% end %}
  end

  def getSystemTimeAdjustment(lpTimeAdjustment : UInt32*, lpTimeIncrement : UInt32*, lpTimeAdjustmentDisabled : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemTimeAdjustment(lpTimeAdjustment, lpTimeIncrement, lpTimeAdjustmentDisabled), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-sysinfo-l1-2-4.dll` at runtime: there is no import library for it.
  def getSystemTimeAdjustmentPrecise(lpTimeAdjustment : UInt64*, lpTimeIncrement : UInt64*, lpTimeAdjustmentDisabled : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemTimeAdjustmentPrecise(lpTimeAdjustment, lpTimeIncrement, lpTimeAdjustmentDisabled), "api-ms-win-core-sysinfo-l1-2-4.dll", link: false
    {% end %}
  end

  def getSystemDirectoryA(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemDirectoryA(lpBuffer, uSize), "kernel32.dll"
    {% end %}
  end

  def getSystemDirectoryW(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemDirectoryW(lpBuffer, uSize), "kernel32.dll"
    {% end %}
  end

  def getWindowsDirectoryA(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetWindowsDirectoryA(lpBuffer, uSize), "kernel32.dll"
    {% end %}
  end

  def getWindowsDirectoryW(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetWindowsDirectoryW(lpBuffer, uSize), "kernel32.dll"
    {% end %}
  end

  def getSystemWindowsDirectoryA(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemWindowsDirectoryA(lpBuffer, uSize), "kernel32.dll"
    {% end %}
  end

  def getSystemWindowsDirectoryW(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemWindowsDirectoryW(lpBuffer, uSize), "kernel32.dll"
    {% end %}
  end

  def getComputerNameExA(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, lpBuffer : Win32cr::Foundation::PSTR, nSize : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetComputerNameExA(name_type, lpBuffer, nSize), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetComputerNameExW`, which Crystal's standard library declares in `c/sysinfoapi`.
  def getComputerNameExW(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, lpBuffer : Win32cr::Foundation::PWSTR, nSize : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.GetComputerNameExW(Win32cr::LibCBridge.arg(name_type, ::LibC::COMPUTER_NAME_FORMAT), Win32cr::LibCBridge.arg(lpBuffer, ::LibC::LPWSTR), Win32cr::LibCBridge.arg(nSize, Pointer(::LibC::DWORD))), Win32cr::Foundation::BOOL)
    {% end %}
  end

  def setComputerNameExW(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, lpBuffer : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetComputerNameExW(name_type, lpBuffer), "kernel32.dll"
    {% end %}
  end

  def setSystemTime(lpSystemTime : Win32cr::Foundation::SYSTEMTIME*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetSystemTime(lpSystemTime), "kernel32.dll"
    {% end %}
  end

  def getVersionExA(lpVersionInformation : Win32cr::System::SystemInformation::OSVERSIONINFOA*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetVersionExA(lpVersionInformation), "kernel32.dll"
    {% end %}
  end

  def getVersionExW(lpVersionInformation : Win32cr::System::SystemInformation::OSVERSIONINFOW*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetVersionExW(lpVersionInformation), "kernel32.dll"
    {% end %}
  end

  def getLogicalProcessorInformation(buffer : Win32cr::System::SystemInformation::SYSTEM_LOGICAL_PROCESSOR_INFORMATION*, returned_length : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetLogicalProcessorInformation(buffer, returned_length), "kernel32.dll"
    {% end %}
  end

  def getLogicalProcessorInformationEx(relationship_type : Win32cr::System::SystemInformation::LOGICAL_PROCESSOR_RELATIONSHIP, buffer : Win32cr::System::SystemInformation::SYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX*, returned_length : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetLogicalProcessorInformationEx(relationship_type, buffer, returned_length), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetNativeSystemInfo`, which Crystal's standard library declares in `c/sysinfoapi`.
  def getNativeSystemInfo(lpSystemInfo : Win32cr::System::SystemInformation::SYSTEM_INFO*) : Void
    {% if !flag?(:docs) %}
    ::LibC.GetNativeSystemInfo(Win32cr::LibCBridge.arg(lpSystemInfo, Pointer(::LibC::SYSTEM_INFO)))
    {% end %}
  end

  # Forwards to `LibC.GetSystemTimePreciseAsFileTime`, which Crystal's standard library declares in `c/sysinfoapi`.
  def getSystemTimePreciseAsFileTime(lpSystemTimeAsFileTime : Win32cr::Foundation::FILETIME*) : Void
    {% if !flag?(:docs) %}
    ::LibC.GetSystemTimePreciseAsFileTime(Win32cr::LibCBridge.arg(lpSystemTimeAsFileTime, Pointer(::LibC::FILETIME)))
    {% end %}
  end

  def getProductInfo(dwOSMajorVersion : UInt32, dwOSMinorVersion : UInt32, dwSpMajorVersion : UInt32, dwSpMinorVersion : UInt32, pdwReturnedProductType : Win32cr::System::SystemInformation::OS_PRODUCT_TYPE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProductInfo(dwOSMajorVersion, dwOSMinorVersion, dwSpMajorVersion, dwSpMinorVersion, pdwReturnedProductType), "kernel32.dll"
    {% end %}
  end

  def verSetConditionMask(condition_mask : UInt64, type_mask : Win32cr::System::SystemInformation::VER_FLAGS, condition : UInt8) : UInt64
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VerSetConditionMask(condition_mask, type_mask, condition), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-sysinfo-l1-2-0.dll` at runtime: there is no import library for it.
  def getOsSafeBootMode(flags : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetOsSafeBootMode(flags), "api-ms-win-core-sysinfo-l1-2-0.dll", link: false
    {% end %}
  end

  def enumSystemFirmwareTables(firmware_table_provider_signature : Win32cr::System::SystemInformation::FIRMWARE_TABLE_PROVIDER, pFirmwareTableEnumBuffer : UInt8*, buffer_size : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumSystemFirmwareTables(firmware_table_provider_signature, pFirmwareTableEnumBuffer, buffer_size), "kernel32.dll"
    {% end %}
  end

  def getSystemFirmwareTable(firmware_table_provider_signature : Win32cr::System::SystemInformation::FIRMWARE_TABLE_PROVIDER, firmware_table_id : UInt32, pFirmwareTableBuffer : UInt8*, buffer_size : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemFirmwareTable(firmware_table_provider_signature, firmware_table_id, pFirmwareTableBuffer, buffer_size), "kernel32.dll"
    {% end %}
  end

  def dnsHostnameToComputerNameExW(hostname : Win32cr::Foundation::PWSTR, computer_name : Win32cr::Foundation::PWSTR, nSize : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DnsHostnameToComputerNameExW(hostname, computer_name, nSize), "kernel32.dll"
    {% end %}
  end

  def getPhysicallyInstalledSystemMemory(total_memory_in_kilobytes : UInt64*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPhysicallyInstalledSystemMemory(total_memory_in_kilobytes), "kernel32.dll"
    {% end %}
  end

  def setComputerNameEx2W(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, flags : UInt32, lpBuffer : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetComputerNameEx2W(name_type, flags, lpBuffer), "kernel32.dll"
    {% end %}
  end

  def setSystemTimeAdjustment(dwTimeAdjustment : UInt32, bTimeAdjustmentDisabled : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetSystemTimeAdjustment(dwTimeAdjustment, bTimeAdjustmentDisabled), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-sysinfo-l1-2-4.dll` at runtime: there is no import library for it.
  def setSystemTimeAdjustmentPrecise(dwTimeAdjustment : UInt64, bTimeAdjustmentDisabled : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetSystemTimeAdjustmentPrecise(dwTimeAdjustment, bTimeAdjustmentDisabled), "api-ms-win-core-sysinfo-l1-2-4.dll", link: false
    {% end %}
  end

  def getProcessorSystemCycleTime(group : UInt16, buffer : Win32cr::System::SystemInformation::SYSTEM_PROCESSOR_CYCLE_TIME_INFORMATION*, returned_length : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessorSystemCycleTime(group, buffer, returned_length), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-sysinfo-l1-2-3.dll` at runtime: there is no import library for it.
  def getOsManufacturingMode(pbEnabled : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetOsManufacturingMode(pbEnabled), "api-ms-win-core-sysinfo-l1-2-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-sysinfo-l1-2-3.dll` at runtime: there is no import library for it.
  def getIntegratedDisplaySize(sizeInInches : Float64*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetIntegratedDisplaySize(sizeInInches), "api-ms-win-core-sysinfo-l1-2-3.dll", link: false
    {% end %}
  end

  def setComputerNameA(lpComputerName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetComputerNameA(lpComputerName), "kernel32.dll"
    {% end %}
  end

  def setComputerNameW(lpComputerName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetComputerNameW(lpComputerName), "kernel32.dll"
    {% end %}
  end

  def setComputerNameExA(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, lpBuffer : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetComputerNameExA(name_type, lpBuffer), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-sysinfo-l1-2-6.dll` at runtime: there is no import library for it.
  def getDeveloperDriveEnablementState : Win32cr::System::SystemInformation::DEVELOPER_DRIVE_ENABLEMENT_STATE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDeveloperDriveEnablementState, "api-ms-win-core-sysinfo-l1-2-6.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-sysinfo-l1-2-8.dll` at runtime: there is no import library for it.
  def getRuntimeAttestationReport(nonce : UInt8*, package_version : UInt16, report_types_bitmap : UInt64, report_buffer : Void*, report_buffer_size : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetRuntimeAttestationReport(nonce, package_version, report_types_bitmap, report_buffer, report_buffer_size), "api-ms-win-core-sysinfo-l1-2-8.dll", link: false
    {% end %}
  end

  def getSystemCpuSetInformation(information : Win32cr::System::SystemInformation::SYSTEM_CPU_SET_INFORMATION*, buffer_length : UInt32, returned_length : UInt32*, process : Win32cr::Foundation::HANDLE, flags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemCpuSetInformation(information, buffer_length, returned_length, process, flags), "kernel32.dll"
    {% end %}
  end

  def getSystemWow64DirectoryA(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemWow64DirectoryA(lpBuffer, uSize), "kernel32.dll"
    {% end %}
  end

  def getSystemWow64DirectoryW(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemWow64DirectoryW(lpBuffer, uSize), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-wow64-l1-1-1.dll` at runtime: there is no import library for it.
  def getSystemWow64Directory2A(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32, image_file_machine_type : Win32cr::System::SystemInformation::IMAGE_FILE_MACHINE) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemWow64Directory2A(lpBuffer, uSize, image_file_machine_type), "api-ms-win-core-wow64-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-wow64-l1-1-1.dll` at runtime: there is no import library for it.
  def getSystemWow64Directory2W(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32, image_file_machine_type : Win32cr::System::SystemInformation::IMAGE_FILE_MACHINE) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemWow64Directory2W(lpBuffer, uSize, image_file_machine_type), "api-ms-win-core-wow64-l1-1-1.dll", link: false
    {% end %}
  end

  def isWow64GuestMachineSupported(wow_guest_machine : Win32cr::System::SystemInformation::IMAGE_FILE_MACHINE, machine_is_supported : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsWow64GuestMachineSupported(wow_guest_machine, machine_is_supported), "kernel32.dll"
    {% end %}
  end

  def rtlGetProductInfo(os_major_version : UInt32, os_minor_version : UInt32, sp_major_version : UInt32, sp_minor_version : UInt32, returned_product_type : UInt32*) : Win32cr::Foundation::BOOLEAN
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlGetProductInfo(os_major_version, os_minor_version, sp_major_version, sp_minor_version, returned_product_type), "ntdll.dll"
    {% end %}
  end

  def rtlOsDeploymentState(flags : UInt32) : Win32cr::System::SystemInformation::OS_DEPLOYEMENT_STATE_VALUES
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlOsDeploymentState(flags), "ntdll.dll"
    {% end %}
  end

  def rtlGetDeviceFamilyInfoEnum(pullUAPInfo : UInt64*, pulDeviceFamily : Win32cr::System::SystemInformation::DEVICEFAMILYINFOENUM*, pulDeviceForm : Win32cr::System::SystemInformation::DEVICEFAMILYDEVICEFORM*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlGetDeviceFamilyInfoEnum(pullUAPInfo, pulDeviceFamily, pulDeviceForm), "ntdll.dll"
    {% end %}
  end

  def rtlConvertDeviceFamilyInfoToString(pulDeviceFamilyBufferSize : UInt32*, pulDeviceFormBufferSize : UInt32*, device_family : Win32cr::Foundation::PWSTR, device_form : Win32cr::Foundation::PWSTR) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlConvertDeviceFamilyInfoToString(pulDeviceFamilyBufferSize, pulDeviceFormBufferSize, device_family, device_form), "ntdll.dll"
    {% end %}
  end

  def rtlSwitchedVVI(version_info : Win32cr::System::SystemInformation::OSVERSIONINFOEXW*, type_mask : UInt32, condition_mask : UInt64) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlSwitchedVVI(version_info, type_mask, condition_mask), "ntdll.dll"
    {% end %}
  end

  def globalMemoryStatus(lpBuffer : Win32cr::System::SystemInformation::MEMORYSTATUS*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalMemoryStatus(lpBuffer), "kernel32.dll"
    {% end %}
  end

  def getSystemDEPPolicy : Win32cr::System::SystemInformation::DEP_SYSTEM_POLICY_TYPE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemDEPPolicy, "kernel32.dll"
    {% end %}
  end

  def getFirmwareType(firmware_type : Win32cr::System::SystemInformation::FIRMWARE_TYPE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetFirmwareType(firmware_type), "kernel32.dll"
    {% end %}
  end

  def verifyVersionInfoA(lpVersionInformation : Win32cr::System::SystemInformation::OSVERSIONINFOEXA*, dwTypeMask : Win32cr::System::SystemInformation::VER_FLAGS, dwlConditionMask : UInt64) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VerifyVersionInfoA(lpVersionInformation, dwTypeMask, dwlConditionMask), "kernel32.dll"
    {% end %}
  end

  def verifyVersionInfoW(lpVersionInformation : Win32cr::System::SystemInformation::OSVERSIONINFOEXW*, dwTypeMask : Win32cr::System::SystemInformation::VER_FLAGS, dwlConditionMask : UInt64) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VerifyVersionInfoW(lpVersionInformation, dwTypeMask, dwlConditionMask), "kernel32.dll"
    {% end %}
  end

  @[Link("kernel32")]
  @[Link("ntdll")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun GlobalMemoryStatusEx(lpBuffer : Win32cr::System::SystemInformation::MEMORYSTATUSEX*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetSystemInfo(lpSystemInfo : Win32cr::System::SystemInformation::SYSTEM_INFO*) : Void

    # :nodoc:
    fun GetSystemTime(lpSystemTime : Win32cr::Foundation::SYSTEMTIME*) : Void

    # Commented out due to being part of LibC (declared in c/sysinfoapi)
    # :nodoc:
    #fun GetSystemTimeAsFileTime(lpSystemTimeAsFileTime : Win32cr::Foundation::FILETIME*) : Void

    # :nodoc:
    fun GetLocalTime(lpSystemTime : Win32cr::Foundation::SYSTEMTIME*) : Void

    # :nodoc:
    fun IsUserCetAvailableInEnvironment(user_cet_environment : Win32cr::System::SystemInformation::USER_CET_ENVIRONMENT) : Win32cr::Foundation::BOOL

    # GetSystemLeapSecondInformation is loaded from api-ms-win-core-sysinfo-l1-2-5.dll at runtime; there is no import library for it.

    # :nodoc:
    fun GetVersion : UInt32

    # :nodoc:
    fun SetLocalTime(lpSystemTime : Win32cr::Foundation::SYSTEMTIME*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetTickCount : UInt32

    # :nodoc:
    fun GetTickCount64 : UInt64

    # :nodoc:
    fun GetSystemTimeAdjustment(lpTimeAdjustment : UInt32*, lpTimeIncrement : UInt32*, lpTimeAdjustmentDisabled : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL

    # GetSystemTimeAdjustmentPrecise is loaded from api-ms-win-core-sysinfo-l1-2-4.dll at runtime; there is no import library for it.

    # :nodoc:
    fun GetSystemDirectoryA(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32) : UInt32

    # :nodoc:
    fun GetSystemDirectoryW(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32) : UInt32

    # :nodoc:
    fun GetWindowsDirectoryA(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32) : UInt32

    # :nodoc:
    fun GetWindowsDirectoryW(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32) : UInt32

    # :nodoc:
    fun GetSystemWindowsDirectoryA(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32) : UInt32

    # :nodoc:
    fun GetSystemWindowsDirectoryW(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32) : UInt32

    # :nodoc:
    fun GetComputerNameExA(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, lpBuffer : Win32cr::Foundation::PSTR, nSize : UInt32*) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/sysinfoapi)
    # :nodoc:
    #fun GetComputerNameExW(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, lpBuffer : Win32cr::Foundation::PWSTR, nSize : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetComputerNameExW(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, lpBuffer : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetSystemTime(lpSystemTime : Win32cr::Foundation::SYSTEMTIME*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetVersionExA(lpVersionInformation : Win32cr::System::SystemInformation::OSVERSIONINFOA*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetVersionExW(lpVersionInformation : Win32cr::System::SystemInformation::OSVERSIONINFOW*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetLogicalProcessorInformation(buffer : Win32cr::System::SystemInformation::SYSTEM_LOGICAL_PROCESSOR_INFORMATION*, returned_length : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetLogicalProcessorInformationEx(relationship_type : Win32cr::System::SystemInformation::LOGICAL_PROCESSOR_RELATIONSHIP, buffer : Win32cr::System::SystemInformation::SYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX*, returned_length : UInt32*) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/sysinfoapi)
    # :nodoc:
    #fun GetNativeSystemInfo(lpSystemInfo : Win32cr::System::SystemInformation::SYSTEM_INFO*) : Void

    # Commented out due to being part of LibC (declared in c/sysinfoapi)
    # :nodoc:
    #fun GetSystemTimePreciseAsFileTime(lpSystemTimeAsFileTime : Win32cr::Foundation::FILETIME*) : Void

    # :nodoc:
    fun GetProductInfo(dwOSMajorVersion : UInt32, dwOSMinorVersion : UInt32, dwSpMajorVersion : UInt32, dwSpMinorVersion : UInt32, pdwReturnedProductType : Win32cr::System::SystemInformation::OS_PRODUCT_TYPE*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun VerSetConditionMask(condition_mask : UInt64, type_mask : Win32cr::System::SystemInformation::VER_FLAGS, condition : UInt8) : UInt64

    # GetOsSafeBootMode is loaded from api-ms-win-core-sysinfo-l1-2-0.dll at runtime; there is no import library for it.

    # :nodoc:
    fun EnumSystemFirmwareTables(firmware_table_provider_signature : Win32cr::System::SystemInformation::FIRMWARE_TABLE_PROVIDER, pFirmwareTableEnumBuffer : UInt8*, buffer_size : UInt32) : UInt32

    # :nodoc:
    fun GetSystemFirmwareTable(firmware_table_provider_signature : Win32cr::System::SystemInformation::FIRMWARE_TABLE_PROVIDER, firmware_table_id : UInt32, pFirmwareTableBuffer : UInt8*, buffer_size : UInt32) : UInt32

    # :nodoc:
    fun DnsHostnameToComputerNameExW(hostname : Win32cr::Foundation::PWSTR, computer_name : Win32cr::Foundation::PWSTR, nSize : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPhysicallyInstalledSystemMemory(total_memory_in_kilobytes : UInt64*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetComputerNameEx2W(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, flags : UInt32, lpBuffer : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetSystemTimeAdjustment(dwTimeAdjustment : UInt32, bTimeAdjustmentDisabled : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # SetSystemTimeAdjustmentPrecise is loaded from api-ms-win-core-sysinfo-l1-2-4.dll at runtime; there is no import library for it.

    # :nodoc:
    fun GetProcessorSystemCycleTime(group : UInt16, buffer : Win32cr::System::SystemInformation::SYSTEM_PROCESSOR_CYCLE_TIME_INFORMATION*, returned_length : UInt32*) : Win32cr::Foundation::BOOL

    # GetOsManufacturingMode is loaded from api-ms-win-core-sysinfo-l1-2-3.dll at runtime; there is no import library for it.

    # GetIntegratedDisplaySize is loaded from api-ms-win-core-sysinfo-l1-2-3.dll at runtime; there is no import library for it.

    # :nodoc:
    fun SetComputerNameA(lpComputerName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetComputerNameW(lpComputerName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetComputerNameExA(name_type : Win32cr::System::SystemInformation::COMPUTER_NAME_FORMAT, lpBuffer : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # GetDeveloperDriveEnablementState is loaded from api-ms-win-core-sysinfo-l1-2-6.dll at runtime; there is no import library for it.

    # GetRuntimeAttestationReport is loaded from api-ms-win-core-sysinfo-l1-2-8.dll at runtime; there is no import library for it.

    # :nodoc:
    fun GetSystemCpuSetInformation(information : Win32cr::System::SystemInformation::SYSTEM_CPU_SET_INFORMATION*, buffer_length : UInt32, returned_length : UInt32*, process : Win32cr::Foundation::HANDLE, flags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetSystemWow64DirectoryA(lpBuffer : Win32cr::Foundation::PSTR, uSize : UInt32) : UInt32

    # :nodoc:
    fun GetSystemWow64DirectoryW(lpBuffer : Win32cr::Foundation::PWSTR, uSize : UInt32) : UInt32

    # GetSystemWow64Directory2A is loaded from api-ms-win-core-wow64-l1-1-1.dll at runtime; there is no import library for it.

    # GetSystemWow64Directory2W is loaded from api-ms-win-core-wow64-l1-1-1.dll at runtime; there is no import library for it.

    # :nodoc:
    fun IsWow64GuestMachineSupported(wow_guest_machine : Win32cr::System::SystemInformation::IMAGE_FILE_MACHINE, machine_is_supported : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun RtlGetProductInfo(os_major_version : UInt32, os_minor_version : UInt32, sp_major_version : UInt32, sp_minor_version : UInt32, returned_product_type : UInt32*) : Win32cr::Foundation::BOOLEAN

    # :nodoc:
    fun RtlOsDeploymentState(flags : UInt32) : Win32cr::System::SystemInformation::OS_DEPLOYEMENT_STATE_VALUES

    # :nodoc:
    fun RtlGetDeviceFamilyInfoEnum(pullUAPInfo : UInt64*, pulDeviceFamily : Win32cr::System::SystemInformation::DEVICEFAMILYINFOENUM*, pulDeviceForm : Win32cr::System::SystemInformation::DEVICEFAMILYDEVICEFORM*) : Void

    # :nodoc:
    fun RtlConvertDeviceFamilyInfoToString(pulDeviceFamilyBufferSize : UInt32*, pulDeviceFormBufferSize : UInt32*, device_family : Win32cr::Foundation::PWSTR, device_form : Win32cr::Foundation::PWSTR) : UInt32

    # :nodoc:
    fun RtlSwitchedVVI(version_info : Win32cr::System::SystemInformation::OSVERSIONINFOEXW*, type_mask : UInt32, condition_mask : UInt64) : UInt32

    # :nodoc:
    fun GlobalMemoryStatus(lpBuffer : Win32cr::System::SystemInformation::MEMORYSTATUS*) : Void

    # :nodoc:
    fun GetSystemDEPPolicy : Win32cr::System::SystemInformation::DEP_SYSTEM_POLICY_TYPE

    # :nodoc:
    fun GetFirmwareType(firmware_type : Win32cr::System::SystemInformation::FIRMWARE_TYPE*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun VerifyVersionInfoA(lpVersionInformation : Win32cr::System::SystemInformation::OSVERSIONINFOEXA*, dwTypeMask : Win32cr::System::SystemInformation::VER_FLAGS, dwlConditionMask : UInt64) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun VerifyVersionInfoW(lpVersionInformation : Win32cr::System::SystemInformation::OSVERSIONINFOEXW*, dwTypeMask : Win32cr::System::SystemInformation::VER_FLAGS, dwlConditionMask : UInt64) : Win32cr::Foundation::BOOL

  end
  {% end %}
end