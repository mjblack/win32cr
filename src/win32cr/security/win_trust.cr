require "./../foundation.cr"
require "./cryptography.cr"
require "./cryptography/sip.cr"
require "./../libc_bridge.cr"

module Win32cr::Security::WinTrust
  extend self
  alias PFN_CPD_MEM_ALLOC = Proc(UInt32, Void*)

  alias PFN_CPD_MEM_FREE = Proc(Void*, Nil)

  alias PFN_CPD_ADD_STORE = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Security::Cryptography::HCERTSTORE, Win32cr::Foundation::BOOL)

  alias PFN_CPD_ADD_SGNR = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::BOOL, UInt32, Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*, Win32cr::Foundation::BOOL)

  alias PFN_CPD_ADD_CERT = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, UInt32, Win32cr::Foundation::BOOL, UInt32, Win32cr::Security::Cryptography::CERT_CONTEXT*, Win32cr::Foundation::BOOL)

  alias PFN_CPD_ADD_PRIVDATA = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Security::WinTrust::CRYPT_PROVIDER_PRIVDATA*, Win32cr::Foundation::BOOL)

  alias PFN_PROVIDER_INIT_CALL = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::HRESULT)

  alias PFN_PROVIDER_OBJTRUST_CALL = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::HRESULT)

  alias PFN_PROVIDER_SIGTRUST_CALL = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::HRESULT)

  alias PFN_PROVIDER_CERTTRUST_CALL = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::HRESULT)

  alias PFN_PROVIDER_FINALPOLICY_CALL = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::HRESULT)

  alias PFN_PROVIDER_TESTFINALPOLICY_CALL = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::HRESULT)

  alias PFN_PROVIDER_CLEANUP_CALL = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::HRESULT)

  alias PFN_PROVIDER_CERTCHKPOLICY_CALL = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, UInt32, Win32cr::Foundation::BOOL, UInt32, Win32cr::Foundation::BOOL)

  alias PFN_PROVUI_CALL = Proc(Win32cr::Foundation::HWND, Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, Win32cr::Foundation::BOOL)

  alias PFN_ALLOCANDFILLDEFUSAGE = Proc(Win32cr::Foundation::PSTR, Win32cr::Security::WinTrust::CRYPT_PROVIDER_DEFUSAGE*, Win32cr::Foundation::BOOL)

  alias PFN_FREEDEFUSAGE = Proc(Win32cr::Foundation::PSTR, Win32cr::Security::WinTrust::CRYPT_PROVIDER_DEFUSAGE*, Win32cr::Foundation::BOOL)

  alias PFN_WTD_GENERIC_CHAIN_POLICY_CALLBACK = Proc(Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, UInt32, UInt32, UInt32, Win32cr::Security::WinTrust::WTD_GENERIC_CHAIN_POLICY_SIGNER_INFO**, Void*, Win32cr::Foundation::HRESULT)

  WINTRUST_CONFIG_REGPATH = "Software\\Microsoft\\Cryptography\\Wintrust\\Config"
  WINTRUST_MAX_HEADER_BYTES_TO_MAP_VALUE_NAME = "MaxHeaderBytesToMap"
  WINTRUST_MAX_HEADER_BYTES_TO_MAP_DEFAULT = 10485760_u32
  WINTRUST_MAX_HASH_BYTES_TO_MAP_VALUE_NAME = "MaxHashBytesToMap"
  WINTRUST_MAX_HASH_BYTES_TO_MAP_DEFAULT = 1048576_u32
  WTD_CHOICE_DETACHED_SIG = 6_u32
  WTD_PROV_FLAGS_MASK = 65535_u32
  WTD_USE_LOCAL_MACHINE_CERTS = 8_u32
  WTD_CODE_INTEGRITY_DRIVER_MODE = 32768_u32
  WSS_VERIFY_SEALING = 4_u32
  WSS_INPUT_FLAG_MASK = 7_u32
  WSS_OUT_SEALING_STATUS_VERIFIED = 2147483648_u32
  WSS_OUT_HAS_SEALING_INTENT = 1073741824_u32
  WSS_OUT_FILE_SUPPORTS_SEAL = 536870912_u32
  WSS_OUTPUT_FLAG_MASK = 3758096384_u32
  WINTRUST_DETACHED_SIG_CHOICE_HANDLE = 1_u32
  WINTRUST_DETACHED_SIG_CHOICE_BLOB = 2_u32
  WTCI_DONT_OPEN_STORES = 1_u32
  WTCI_OPEN_ONLY_ROOT = 2_u32
  WTCI_USE_LOCAL_MACHINE = 4_u32
  TRUSTERROR_STEP_WVTPARAMS = 0_u32
  TRUSTERROR_STEP_FILEIO = 2_u32
  TRUSTERROR_STEP_SIP = 3_u32
  TRUSTERROR_STEP_SIPSUBJINFO = 5_u32
  TRUSTERROR_STEP_CATALOGFILE = 6_u32
  TRUSTERROR_STEP_CERTSTORE = 7_u32
  TRUSTERROR_STEP_MESSAGE = 8_u32
  TRUSTERROR_STEP_MSG_SIGNERCOUNT = 9_u32
  TRUSTERROR_STEP_MSG_INNERCNTTYPE = 10_u32
  TRUSTERROR_STEP_MSG_INNERCNT = 11_u32
  TRUSTERROR_STEP_MSG_STORE = 12_u32
  TRUSTERROR_STEP_MSG_SIGNERINFO = 13_u32
  TRUSTERROR_STEP_MSG_SIGNERCERT = 14_u32
  TRUSTERROR_STEP_MSG_CERTCHAIN = 15_u32
  TRUSTERROR_STEP_MSG_COUNTERSIGINFO = 16_u32
  TRUSTERROR_STEP_MSG_COUNTERSIGCERT = 17_u32
  TRUSTERROR_STEP_VERIFY_MSGHASH = 18_u32
  TRUSTERROR_STEP_VERIFY_MSGINDIRECTDATA = 19_u32
  TRUSTERROR_STEP_FINAL_WVTINIT = 30_u32
  TRUSTERROR_STEP_FINAL_INITPROV = 31_u32
  TRUSTERROR_STEP_FINAL_OBJPROV = 32_u32
  TRUSTERROR_STEP_FINAL_SIGPROV = 33_u32
  TRUSTERROR_STEP_FINAL_CERTPROV = 34_u32
  TRUSTERROR_STEP_FINAL_CERTCHKPROV = 35_u32
  TRUSTERROR_STEP_FINAL_POLICYPROV = 36_u32
  TRUSTERROR_STEP_FINAL_UIPROV = 37_u32
  TRUSTERROR_MAX_STEPS = 38_u32
  CPD_CHOICE_SIP = 1_u32
  CPD_USE_NT5_CHAIN_FLAG = 2147483648_u32
  CPD_REVOCATION_CHECK_NONE = 65536_u32
  CPD_REVOCATION_CHECK_END_CERT = 131072_u32
  CPD_REVOCATION_CHECK_CHAIN = 262144_u32
  CPD_REVOCATION_CHECK_CHAIN_EXCLUDE_ROOT = 524288_u32
  CPD_RETURN_LOWER_QUALITY_CHAINS = 1048576_u32
  CPD_RFC3161v21 = 2097152_u32
  CPD_UISTATE_MODE_PROMPT = 0_u32
  CPD_UISTATE_MODE_BLOCK = 1_u32
  CPD_UISTATE_MODE_ALLOW = 2_u32
  CPD_UISTATE_MODE_MASK = 3_u32
  WSS_OBJTRUST_SUPPORT = 1_u32
  WSS_SIGTRUST_SUPPORT = 2_u32
  WSS_CERTTRUST_SUPPORT = 4_u32
  SGNR_TYPE_TIMESTAMP = 16_u32
  CERT_CONFIDENCE_SIG = 268435456_u32
  CERT_CONFIDENCE_TIME = 16777216_u32
  CERT_CONFIDENCE_TIMENEST = 1048576_u32
  CERT_CONFIDENCE_AUTHIDEXT = 65536_u32
  CERT_CONFIDENCE_HYGIENE = 4096_u32
  CERT_CONFIDENCE_HIGHEST = 286330880_u32
  WT_CURRENT_VERSION = 512_u32
  WT_PROVIDER_DLL_NAME = "WINTRUST.DLL"
  WT_PROVIDER_CERTTRUST_FUNCTION = "WintrustCertificateTrust"
  WT_ADD_ACTION_ID_RET_RESULT_FLAG = 1_u32
  Szoid_trusted_codesigning_ca_list = "1.3.6.1.4.1.311.2.2.1"
  Szoid_trusted_client_auth_ca_list = "1.3.6.1.4.1.311.2.2.2"
  Szoid_trusted_server_auth_ca_list = "1.3.6.1.4.1.311.2.2.3"
  SPC_COMMON_NAME_OBJID = "2.5.4.3"
  SPC_TIME_STAMP_REQUEST_OBJID = "1.3.6.1.4.1.311.3.2.1"
  SPC_INDIRECT_DATA_OBJID = "1.3.6.1.4.1.311.2.1.4"
  SPC_SP_AGENCY_INFO_OBJID = "1.3.6.1.4.1.311.2.1.10"
  SPC_STATEMENT_TYPE_OBJID = "1.3.6.1.4.1.311.2.1.11"
  SPC_SP_OPUS_INFO_OBJID = "1.3.6.1.4.1.311.2.1.12"
  SPC_CERT_EXTENSIONS_OBJID = "1.3.6.1.4.1.311.2.1.14"
  SPC_PE_IMAGE_DATA_OBJID = "1.3.6.1.4.1.311.2.1.15"
  SPC_RAW_FILE_DATA_OBJID = "1.3.6.1.4.1.311.2.1.18"
  SPC_STRUCTURED_STORAGE_DATA_OBJID = "1.3.6.1.4.1.311.2.1.19"
  SPC_JAVA_CLASS_DATA_OBJID = "1.3.6.1.4.1.311.2.1.20"
  SPC_INDIVIDUAL_SP_KEY_PURPOSE_OBJID = "1.3.6.1.4.1.311.2.1.21"
  SPC_COMMERCIAL_SP_KEY_PURPOSE_OBJID = "1.3.6.1.4.1.311.2.1.22"
  SPC_CAB_DATA_OBJID = "1.3.6.1.4.1.311.2.1.25"
  SPC_GLUE_RDN_OBJID = "1.3.6.1.4.1.311.2.1.25"
  SPC_MINIMAL_CRITERIA_OBJID = "1.3.6.1.4.1.311.2.1.26"
  SPC_FINANCIAL_CRITERIA_OBJID = "1.3.6.1.4.1.311.2.1.27"
  SPC_LINK_OBJID = "1.3.6.1.4.1.311.2.1.28"
  SPC_SIGINFO_OBJID = "1.3.6.1.4.1.311.2.1.30"
  SPC_PE_IMAGE_PAGE_HASHES_V1_OBJID = "1.3.6.1.4.1.311.2.3.1"
  SPC_PE_IMAGE_PAGE_HASHES_V2_OBJID = "1.3.6.1.4.1.311.2.3.2"
  Szoid_nested_signature = "1.3.6.1.4.1.311.2.4.1"
  Szoid_intent_to_seal = "1.3.6.1.4.1.311.2.4.2"
  Szoid_sealing_signature = "1.3.6.1.4.1.311.2.4.3"
  Szoid_sealing_timestamp = "1.3.6.1.4.1.311.2.4.4"
  Szoid_enhanced_hash = "1.3.6.1.4.1.311.2.5.1"
  SPC_RELAXED_PE_MARKER_CHECK_OBJID = "1.3.6.1.4.1.311.2.6.1"
  SPC_ENCRYPTED_DIGEST_RETRY_COUNT_OBJID = "1.3.6.1.4.1.311.2.6.2"
  Szoid_signed_attribute_internal_name = "1.3.6.1.4.1.311.2.7.1"
  Szoid_signed_attribute_file_version = "1.3.6.1.4.1.311.2.7.2"
  Szoid_signed_attribute_file_description = "1.3.6.1.4.1.311.2.7.3"
  Szoid_signed_attribute_product = "1.3.6.1.4.1.311.2.7.4"
  Szoid_signed_attribute_product_version = "1.3.6.1.4.1.311.2.7.5"
  Szoid_signed_attribute_original_filename = "1.3.6.1.4.1.311.2.7.6"
  Szoid_signed_attribute_language = "1.3.6.1.4.1.311.2.7.7"
  Szoid_signed_attribute_author = "1.3.6.1.4.1.311.2.7.8"
  Szoid_signed_attribute_publish_time = "1.3.6.1.4.1.311.2.7.9"
  Szoid_signed_attribute_source_url = "1.3.6.1.4.1.311.2.7.10"
  Szoid_pkcs_9_sequence_number = "1.2.840.113549.1.9.25.4"
  CAT_NAMEVALUE_OBJID = "1.3.6.1.4.1.311.12.2.1"
  CAT_MEMBERINFO_OBJID = "1.3.6.1.4.1.311.12.2.2"
  CAT_MEMBERINFO2_OBJID = "1.3.6.1.4.1.311.12.2.3"
  SPC_WINDOWS_HELLO_COMPATIBILITY_OBJID = "1.3.6.1.4.1.311.10.41.1"
  SPC_NATURAL_AUTH_PLUGIN_OBJID = "1.3.6.1.4.1.311.96.1.1"
  SPC_SP_AGENCY_INFO_STRUCT = Win32cr::Foundation::PSTR.new(0x7d0_u64)
  SPC_MINIMAL_CRITERIA_STRUCT = Win32cr::Foundation::PSTR.new(0x7d1_u64)
  SPC_FINANCIAL_CRITERIA_STRUCT = Win32cr::Foundation::PSTR.new(0x7d2_u64)
  SPC_INDIRECT_DATA_CONTENT_STRUCT = Win32cr::Foundation::PSTR.new(0x7d3_u64)
  SPC_PE_IMAGE_DATA_STRUCT = Win32cr::Foundation::PSTR.new(0x7d4_u64)
  SPC_LINK_STRUCT = Win32cr::Foundation::PSTR.new(0x7d5_u64)
  SPC_STATEMENT_TYPE_STRUCT = Win32cr::Foundation::PSTR.new(0x7d6_u64)
  SPC_SP_OPUS_INFO_STRUCT = Win32cr::Foundation::PSTR.new(0x7d7_u64)
  SPC_CAB_DATA_STRUCT = Win32cr::Foundation::PSTR.new(0x7d8_u64)
  SPC_JAVA_CLASS_DATA_STRUCT = Win32cr::Foundation::PSTR.new(0x7d9_u64)
  INTENT_TO_SEAL_ATTRIBUTE_STRUCT = Win32cr::Foundation::PSTR.new(0x7da_u64)
  SEALING_SIGNATURE_ATTRIBUTE_STRUCT = Win32cr::Foundation::PSTR.new(0x7db_u64)
  SEALING_TIMESTAMP_ATTRIBUTE_STRUCT = Win32cr::Foundation::PSTR.new(0x7dc_u64)
  SPC_SIGINFO_STRUCT = Win32cr::Foundation::PSTR.new(0x852_u64)
  CAT_NAMEVALUE_STRUCT = Win32cr::Foundation::PSTR.new(0x8ad_u64)
  CAT_MEMBERINFO_STRUCT = Win32cr::Foundation::PSTR.new(0x8ae_u64)
  CAT_MEMBERINFO2_STRUCT = Win32cr::Foundation::PSTR.new(0x8af_u64)
  SPC_UUID_LENGTH = 16_u32
  SPC_URL_LINK_CHOICE = 1_u32
  SPC_MONIKER_LINK_CHOICE = 2_u32
  SPC_FILE_LINK_CHOICE = 3_u32
  WIN_CERT_REVISION_1_0 = 256_u32
  WIN_CERT_REVISION_2_0 = 512_u32
  WIN_CERT_TYPE_X509 = 1_u32
  WIN_CERT_TYPE_PKCS_SIGNED_DATA = 2_u32
  WIN_CERT_TYPE_RESERVED_1 = 3_u32
  WIN_CERT_TYPE_TS_STACK_SIGNED = 4_u32
  WIN_TRUST_SUBJTYPE_RAW_FILE = LibC::GUID.new(0x959dc450_u32, 0x8d9e_u16, 0x11cf_u16, StaticArray[0x87_u8, 0x36_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xa4_u8, 0x85_u8, 0xeb_u8])
  WIN_TRUST_SUBJTYPE_PE_IMAGE = LibC::GUID.new(0x43c9a1e0_u32, 0x8da0_u16, 0x11cf_u16, StaticArray[0x87_u8, 0x36_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xa4_u8, 0x85_u8, 0xeb_u8])
  WIN_TRUST_SUBJTYPE_JAVA_CLASS = LibC::GUID.new(0x8ad3990_u32, 0x8da1_u16, 0x11cf_u16, StaticArray[0x87_u8, 0x36_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xa4_u8, 0x85_u8, 0xeb_u8])
  WIN_TRUST_SUBJTYPE_CABINET = LibC::GUID.new(0xd17c5374_u32, 0xa392_u16, 0x11cf_u16, StaticArray[0x9d_u8, 0xf5_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xc1_u8, 0x84_u8, 0xe0_u8])
  WIN_TRUST_SUBJTYPE_RAW_FILEEX = LibC::GUID.new(0x6f458110_u32, 0xc2f1_u16, 0x11cf_u16, StaticArray[0x8a_u8, 0x69_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6c_u8, 0x37_u8, 0x6_u8])
  WIN_TRUST_SUBJTYPE_PE_IMAGEEX = LibC::GUID.new(0x6f458111_u32, 0xc2f1_u16, 0x11cf_u16, StaticArray[0x8a_u8, 0x69_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6c_u8, 0x37_u8, 0x6_u8])
  WIN_TRUST_SUBJTYPE_JAVA_CLASSEX = LibC::GUID.new(0x6f458113_u32, 0xc2f1_u16, 0x11cf_u16, StaticArray[0x8a_u8, 0x69_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6c_u8, 0x37_u8, 0x6_u8])
  WIN_TRUST_SUBJTYPE_CABINETEX = LibC::GUID.new(0x6f458114_u32, 0xc2f1_u16, 0x11cf_u16, StaticArray[0x8a_u8, 0x69_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x6c_u8, 0x37_u8, 0x6_u8])
  WIN_TRUST_SUBJTYPE_OLE_STORAGE = LibC::GUID.new(0xc257e740_u32, 0x8da0_u16, 0x11cf_u16, StaticArray[0x87_u8, 0x36_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xa4_u8, 0x85_u8, 0xeb_u8])
  WIN_SPUB_ACTION_TRUSTED_PUBLISHER = LibC::GUID.new(0x66426730_u32, 0x8da1_u16, 0x11cf_u16, StaticArray[0x87_u8, 0x36_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xa4_u8, 0x85_u8, 0xeb_u8])
  WIN_SPUB_ACTION_NT_ACTIVATE_IMAGE = LibC::GUID.new(0x8bc96b00_u32, 0x8da1_u16, 0x11cf_u16, StaticArray[0x87_u8, 0x36_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xa4_u8, 0x85_u8, 0xeb_u8])
  WIN_SPUB_ACTION_PUBLISHED_SOFTWARE = LibC::GUID.new(0x64b9d180_u32, 0x8da2_u16, 0x11cf_u16, StaticArray[0x87_u8, 0x36_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0xa4_u8, 0x85_u8, 0xeb_u8])
  WT_TRUSTDBDIALOG_NO_UI_FLAG = 1_u32
  WT_TRUSTDBDIALOG_ONLY_PUB_TAB_FLAG = 2_u32
  WT_TRUSTDBDIALOG_WRITE_LEGACY_REG_FLAG = 256_u32
  WT_TRUSTDBDIALOG_WRITE_IEAK_STORE_FLAG = 512_u32
  SP_POLICY_PROVIDER_DLL_NAME = "WINTRUST.DLL"
  WINTRUST_ACTION_GENERIC_VERIFY_V2 = LibC::GUID.new(0xaac56b_u32, 0xcd44_u16, 0x11d0_u16, StaticArray[0x8c_u8, 0xc2_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0x95_u8, 0xee_u8])
  SP_INIT_FUNCTION = "SoftpubInitialize"
  SP_OBJTRUST_FUNCTION = "SoftpubLoadMessage"
  SP_SIGTRUST_FUNCTION = "SoftpubLoadSignature"
  SP_CHKCERT_FUNCTION = "SoftpubCheckCert"
  SP_FINALPOLICY_FUNCTION = "SoftpubAuthenticode"
  SP_CLEANUPPOLICY_FUNCTION = "SoftpubCleanup"
  WINTRUST_ACTION_TRUSTPROVIDER_TEST = LibC::GUID.new(0x573e31f8_u32, 0xddba_u16, 0x11d0_u16, StaticArray[0x8c_u8, 0xcb_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0x95_u8, 0xee_u8])
  SP_TESTDUMPPOLICY_FUNCTION_TEST = "SoftpubDumpStructure"
  WINTRUST_ACTION_GENERIC_CERT_VERIFY = LibC::GUID.new(0x189a3842_u32, 0x3041_u16, 0x11d1_u16, StaticArray[0x85_u8, 0xe1_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0x95_u8, 0xee_u8])
  SP_GENERIC_CERT_INIT_FUNCTION = "SoftpubDefCertInit"
  WINTRUST_ACTION_GENERIC_CHAIN_VERIFY = LibC::GUID.new(0xfc451c16_u32, 0xac75_u16, 0x11d1_u16, StaticArray[0xb4_u8, 0xb8_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb6_u8, 0x6e_u8, 0xa0_u8])
  GENERIC_CHAIN_FINALPOLICY_FUNCTION = "GenericChainFinalProv"
  GENERIC_CHAIN_CERTTRUST_FUNCTION = "GenericChainCertificateTrust"
  HTTPSPROV_ACTION = LibC::GUID.new(0x573e31f8_u32, 0xaaba_u16, 0x11d0_u16, StaticArray[0x8c_u8, 0xcb_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0x95_u8, 0xee_u8])
  HTTPS_FINALPOLICY_FUNCTION = "HTTPSFinalProv"
  HTTPS_CHKCERT_FUNCTION = "HTTPSCheckCertProv"
  HTTPS_CERTTRUST_FUNCTION = "HTTPSCertificateTrust"
  OFFICESIGN_ACTION_VERIFY = LibC::GUID.new(0x5555c2cd_u32, 0x17fb_u16, 0x11d1_u16, StaticArray[0x85_u8, 0xc4_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0x95_u8, 0xee_u8])
  OFFICE_POLICY_PROVIDER_DLL_NAME = "WINTRUST.DLL"
  OFFICE_INITPROV_FUNCTION = "OfficeInitializePolicy"
  OFFICE_CLEANUPPOLICY_FUNCTION = "OfficeCleanupPolicy"
  DRIVER_ACTION_VERIFY = LibC::GUID.new(0xf750e6c3_u32, 0x38ee_u16, 0x11d1_u16, StaticArray[0x85_u8, 0xe5_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0x95_u8, 0xee_u8])
  DRIVER_INITPROV_FUNCTION = "DriverInitializePolicy"
  DRIVER_FINALPOLPROV_FUNCTION = "DriverFinalPolicy"
  DRIVER_CLEANUPPOLICY_FUNCTION = "DriverCleanupPolicy"
  CONFIG_CI_ACTION_VERIFY = LibC::GUID.new(0x6078065b_u32, 0x8f22_u16, 0x4b13_u16, StaticArray[0xbd_u8, 0x9b_u8, 0x5b_u8, 0x76_u8, 0x27_u8, 0x76_u8, 0xf3_u8, 0x86_u8])
  CCPI_RESULT_ALLOW = 1_u32
  CCPI_RESULT_DENY = 2_u32
  CCPI_RESULT_AUDIT = 3_u32

  enum WINTRUST_GET_DEFAULT_FOR_USAGE_ACTION : UInt32
    DWACTION_ALLOCANDFILL = 1_u32
    DWACTION_FREE = 2_u32
  end
  @[Flags]
  enum WINTRUST_POLICY_FLAGS : UInt32
    WTPF_TRUSTTEST = 32_u32
    WTPF_TESTCANBEVALID = 128_u32
    WTPF_IGNOREEXPIRATION = 256_u32
    WTPF_IGNOREREVOKATION = 512_u32
    WTPF_OFFLINEOK_IND = 1024_u32
    WTPF_OFFLINEOK_COM = 2048_u32
    WTPF_OFFLINEOKNBU_IND = 4096_u32
    WTPF_OFFLINEOKNBU_COM = 8192_u32
    WTPF_VERIFY_V1_OFF = 65536_u32
    WTPF_IGNOREREVOCATIONONTS = 131072_u32
    WTPF_ALLOWONLYPERTRUST = 262144_u32
  end
  @[Flags]
  enum WINTRUST_DATA_PROVIDER_FLAGS : UInt32
    WTD_USE_IE4_TRUST_FLAG = 1_u32
    WTD_NO_IE4_CHAIN_FLAG = 2_u32
    WTD_NO_POLICY_USAGE_FLAG = 4_u32
    WTD_REVOCATION_CHECK_NONE = 16_u32
    WTD_REVOCATION_CHECK_END_CERT = 32_u32
    WTD_REVOCATION_CHECK_CHAIN = 64_u32
    WTD_REVOCATION_CHECK_CHAIN_EXCLUDE_ROOT = 128_u32
    WTD_SAFER_FLAG = 256_u32
    WTD_HASH_ONLY_FLAG = 512_u32
    WTD_USE_DEFAULT_OSVER_CHECK = 1024_u32
    WTD_LIFETIME_SIGNING_FLAG = 2048_u32
    WTD_CACHE_ONLY_URL_RETRIEVAL = 4096_u32
    WTD_DISABLE_MD2_MD4 = 8192_u32
    WTD_MOTW = 16384_u32
  end
  enum WINTRUST_DATA_UICHOICE : UInt32
    WTD_UI_ALL = 1_u32
    WTD_UI_NONE = 2_u32
    WTD_UI_NOBAD = 3_u32
    WTD_UI_NOGOOD = 4_u32
  end
  @[Flags]
  enum WINTRUST_SIGNATURE_SETTINGS_FLAGS : UInt32
    WSS_VERIFY_SPECIFIC = 1_u32
    WSS_GET_SECONDARY_SIG_COUNT = 2_u32
  end
  enum WINTRUST_DATA_STATE_ACTION : UInt32
    WTD_STATEACTION_IGNORE = 0_u32
    WTD_STATEACTION_VERIFY = 1_u32
    WTD_STATEACTION_CLOSE = 2_u32
    WTD_STATEACTION_AUTO_CACHE = 3_u32
    WTD_STATEACTION_AUTO_CACHE_FLUSH = 4_u32
  end
  enum WINTRUST_DATA_UNION_CHOICE : UInt32
    WTD_CHOICE_FILE = 1_u32
    WTD_CHOICE_CATALOG = 2_u32
    WTD_CHOICE_BLOB = 3_u32
    WTD_CHOICE_SIGNER = 4_u32
    WTD_CHOICE_CERT = 5_u32
  end
  enum WINTRUST_DATA_REVOCATION_CHECKS : UInt32
    WTD_REVOKE_NONE = 0_u32
    WTD_REVOKE_WHOLECHAIN = 1_u32
  end
  enum WINTRUST_DATA_UICONTEXT : UInt32
    WTD_UICONTEXT_EXECUTE = 0_u32
    WTD_UICONTEXT_INSTALL = 1_u32
  end

  @[Extern]
  struct WINTRUST_DATA
    property cbStruct : UInt32
    property pPolicyCallbackData : Void*
    property pSIPClientData : Void*
    property dwUIChoice : Win32cr::Security::WinTrust::WINTRUST_DATA_UICHOICE
    property fdwRevocationChecks : Win32cr::Security::WinTrust::WINTRUST_DATA_REVOCATION_CHECKS
    property dwUnionChoice : Win32cr::Security::WinTrust::WINTRUST_DATA_UNION_CHOICE
    property anonymous : Anonymous_e__Union_
    property dwStateAction : Win32cr::Security::WinTrust::WINTRUST_DATA_STATE_ACTION
    property hWVTStateData : Win32cr::Foundation::HANDLE
    property pwszURLReference : Win32cr::Foundation::PWSTR
    property dwProvFlags : Win32cr::Security::WinTrust::WINTRUST_DATA_PROVIDER_FLAGS
    property dwUIContext : Win32cr::Security::WinTrust::WINTRUST_DATA_UICONTEXT
    property pSignatureSettings : Win32cr::Security::WinTrust::WINTRUST_SIGNATURE_SETTINGS*

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property pFile : Win32cr::Security::WinTrust::WINTRUST_FILE_INFO*
    property pCatalog : Win32cr::Security::WinTrust::WINTRUST_CATALOG_INFO*
    property pBlob : Win32cr::Security::WinTrust::WINTRUST_BLOB_INFO*
    property pSgnr : Win32cr::Security::WinTrust::WINTRUST_SGNR_INFO*
    property pCert : Win32cr::Security::WinTrust::WINTRUST_CERT_INFO*
    property pDetachedSig : Win32cr::Security::WinTrust::WINTRUST_DETACHED_SIG_INFO*
    def initialize(@pFile : Win32cr::Security::WinTrust::WINTRUST_FILE_INFO*, @pCatalog : Win32cr::Security::WinTrust::WINTRUST_CATALOG_INFO*, @pBlob : Win32cr::Security::WinTrust::WINTRUST_BLOB_INFO*, @pSgnr : Win32cr::Security::WinTrust::WINTRUST_SGNR_INFO*, @pCert : Win32cr::Security::WinTrust::WINTRUST_CERT_INFO*, @pDetachedSig : Win32cr::Security::WinTrust::WINTRUST_DETACHED_SIG_INFO*)
    end
    end

    def initialize(@cbStruct : UInt32, @pPolicyCallbackData : Void*, @pSIPClientData : Void*, @dwUIChoice : Win32cr::Security::WinTrust::WINTRUST_DATA_UICHOICE, @fdwRevocationChecks : Win32cr::Security::WinTrust::WINTRUST_DATA_REVOCATION_CHECKS, @dwUnionChoice : Win32cr::Security::WinTrust::WINTRUST_DATA_UNION_CHOICE, @anonymous : Anonymous_e__Union_, @dwStateAction : Win32cr::Security::WinTrust::WINTRUST_DATA_STATE_ACTION, @hWVTStateData : Win32cr::Foundation::HANDLE, @pwszURLReference : Win32cr::Foundation::PWSTR, @dwProvFlags : Win32cr::Security::WinTrust::WINTRUST_DATA_PROVIDER_FLAGS, @dwUIContext : Win32cr::Security::WinTrust::WINTRUST_DATA_UICONTEXT, @pSignatureSettings : Win32cr::Security::WinTrust::WINTRUST_SIGNATURE_SETTINGS*)
    end
  end

  @[Extern]
  struct WINTRUST_SIGNATURE_SETTINGS
    property cbStruct : UInt32
    property dwIndex : UInt32
    property dwFlags : Win32cr::Security::WinTrust::WINTRUST_SIGNATURE_SETTINGS_FLAGS
    property cSecondarySigs : UInt32
    property dwVerifiedSigIndex : UInt32
    property pCryptoPolicy : Win32cr::Security::Cryptography::CERT_STRONG_SIGN_PARA*
    def initialize(@cbStruct : UInt32, @dwIndex : UInt32, @dwFlags : Win32cr::Security::WinTrust::WINTRUST_SIGNATURE_SETTINGS_FLAGS, @cSecondarySigs : UInt32, @dwVerifiedSigIndex : UInt32, @pCryptoPolicy : Win32cr::Security::Cryptography::CERT_STRONG_SIGN_PARA*)
    end
  end

  @[Extern]
  struct WINTRUST_FILE_INFO
    property cbStruct : UInt32
    property pcwszFilePath : Win32cr::Foundation::PWSTR
    property hFile : Win32cr::Foundation::HANDLE
    property pgKnownSubject : LibC::GUID*
    def initialize(@cbStruct : UInt32, @pcwszFilePath : Win32cr::Foundation::PWSTR, @hFile : Win32cr::Foundation::HANDLE, @pgKnownSubject : LibC::GUID*)
    end
  end

  @[Extern]
  struct WINTRUST_DETACHED_SIG_FILE_HANDLES
    property hContentFile : Win32cr::Foundation::HANDLE
    property hSignatureFile : Win32cr::Foundation::HANDLE
    def initialize(@hContentFile : Win32cr::Foundation::HANDLE, @hSignatureFile : Win32cr::Foundation::HANDLE)
    end
  end

  @[Extern]
  struct WINTRUST_DETACHED_SIG_BLOBS
    property cbContentObject : Int64
    property pbContentObject : UInt8*
    property cbSignatureObject : UInt32
    property pbSignatureObject : UInt8*
    def initialize(@cbContentObject : Int64, @pbContentObject : UInt8*, @cbSignatureObject : UInt32, @pbSignatureObject : UInt8*)
    end
  end

  @[Extern]
  struct WINTRUST_DETACHED_SIG_INFO
    property cbStruct : UInt32
    property dwUnionChoice : UInt32
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property pDetachedSigHandles : Win32cr::Security::WinTrust::WINTRUST_DETACHED_SIG_FILE_HANDLES*
    property pDetachedSigBlobs : Win32cr::Security::WinTrust::WINTRUST_DETACHED_SIG_BLOBS*
    def initialize(@pDetachedSigHandles : Win32cr::Security::WinTrust::WINTRUST_DETACHED_SIG_FILE_HANDLES*, @pDetachedSigBlobs : Win32cr::Security::WinTrust::WINTRUST_DETACHED_SIG_BLOBS*)
    end
    end

    def initialize(@cbStruct : UInt32, @dwUnionChoice : UInt32, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct WINTRUST_CATALOG_INFO
    property cbStruct : UInt32
    property dwCatalogVersion : UInt32
    property pcwszCatalogFilePath : Win32cr::Foundation::PWSTR
    property pcwszMemberTag : Win32cr::Foundation::PWSTR
    property pcwszMemberFilePath : Win32cr::Foundation::PWSTR
    property hMemberFile : Win32cr::Foundation::HANDLE
    property pbCalculatedFileHash : UInt8*
    property cbCalculatedFileHash : UInt32
    property pcCatalogContext : Win32cr::Security::Cryptography::CTL_CONTEXT*
    property hCatAdmin : LibC::IntPtrT
    def initialize(@cbStruct : UInt32, @dwCatalogVersion : UInt32, @pcwszCatalogFilePath : Win32cr::Foundation::PWSTR, @pcwszMemberTag : Win32cr::Foundation::PWSTR, @pcwszMemberFilePath : Win32cr::Foundation::PWSTR, @hMemberFile : Win32cr::Foundation::HANDLE, @pbCalculatedFileHash : UInt8*, @cbCalculatedFileHash : UInt32, @pcCatalogContext : Win32cr::Security::Cryptography::CTL_CONTEXT*, @hCatAdmin : LibC::IntPtrT)
    end
  end

  @[Extern]
  struct WINTRUST_BLOB_INFO
    property cbStruct : UInt32
    property gSubject : LibC::GUID
    property pcwszDisplayName : Win32cr::Foundation::PWSTR
    property cbMemObject : UInt32
    property pbMemObject : UInt8*
    property cbMemSignedMsg : UInt32
    property pbMemSignedMsg : UInt8*
    def initialize(@cbStruct : UInt32, @gSubject : LibC::GUID, @pcwszDisplayName : Win32cr::Foundation::PWSTR, @cbMemObject : UInt32, @pbMemObject : UInt8*, @cbMemSignedMsg : UInt32, @pbMemSignedMsg : UInt8*)
    end
  end

  @[Extern]
  struct WINTRUST_SGNR_INFO
    property cbStruct : UInt32
    property pcwszDisplayName : Win32cr::Foundation::PWSTR
    property psSignerInfo : Win32cr::Security::Cryptography::CMSG_SIGNER_INFO*
    property chStores : UInt32
    property pahStores : Win32cr::Security::Cryptography::HCERTSTORE*
    def initialize(@cbStruct : UInt32, @pcwszDisplayName : Win32cr::Foundation::PWSTR, @psSignerInfo : Win32cr::Security::Cryptography::CMSG_SIGNER_INFO*, @chStores : UInt32, @pahStores : Win32cr::Security::Cryptography::HCERTSTORE*)
    end
  end

  @[Extern]
  struct WINTRUST_CERT_INFO
    property cbStruct : UInt32
    property pcwszDisplayName : Win32cr::Foundation::PWSTR
    property psCertContext : Win32cr::Security::Cryptography::CERT_CONTEXT*
    property chStores : UInt32
    property pahStores : Win32cr::Security::Cryptography::HCERTSTORE*
    property dwFlags : UInt32
    property psftVerifyAsOf : Win32cr::Foundation::FILETIME*
    def initialize(@cbStruct : UInt32, @pcwszDisplayName : Win32cr::Foundation::PWSTR, @psCertContext : Win32cr::Security::Cryptography::CERT_CONTEXT*, @chStores : UInt32, @pahStores : Win32cr::Security::Cryptography::HCERTSTORE*, @dwFlags : UInt32, @psftVerifyAsOf : Win32cr::Foundation::FILETIME*)
    end
  end

  @[Extern]
  struct CRYPT_PROVIDER_DATA
    property cbStruct : UInt32
    property pWintrustData : Win32cr::Security::WinTrust::WINTRUST_DATA*
    property fOpenedFile : Win32cr::Foundation::BOOL
    property hWndParent : Win32cr::Foundation::HWND
    property pgActionID : LibC::GUID*
    property hProv : LibC::UIntPtrT
    property dwError : UInt32
    property dwRegSecuritySettings : UInt32
    property dwRegPolicySettings : UInt32
    property psPfns : Win32cr::Security::WinTrust::CRYPT_PROVIDER_FUNCTIONS*
    property cdwTrustStepErrors : UInt32
    property padwTrustStepErrors : UInt32*
    property chStores : UInt32
    property pahStores : Win32cr::Security::Cryptography::HCERTSTORE*
    property dwEncoding : UInt32
    property hMsg : Void*
    property csSigners : UInt32
    property pasSigners : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*
    property csProvPrivData : UInt32
    property pasProvPrivData : Win32cr::Security::WinTrust::CRYPT_PROVIDER_PRIVDATA*
    property dwSubjectChoice : UInt32
    property anonymous : Anonymous_e__Union_
    property pszUsageOID : Win32cr::Foundation::PSTR
    property fRecallWithState : Win32cr::Foundation::BOOL
    property sftSystemTime : Win32cr::Foundation::FILETIME
    property pszCTLSignerUsageOID : Win32cr::Foundation::PSTR
    property dwProvFlags : UInt32
    property dwFinalError : UInt32
    property pRequestUsage : Win32cr::Security::Cryptography::CERT_USAGE_MATCH*
    property dwTrustPubSettings : UInt32
    property dwUIStateFlags : UInt32
    property pSigState : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SIGSTATE*
    property pSigSettings : Win32cr::Security::WinTrust::WINTRUST_SIGNATURE_SETTINGS*

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property pPDSip : Win32cr::Security::WinTrust::PROVDATA_SIP*
    def initialize(@pPDSip : Win32cr::Security::WinTrust::PROVDATA_SIP*)
    end
    end

    def initialize(@cbStruct : UInt32, @pWintrustData : Win32cr::Security::WinTrust::WINTRUST_DATA*, @fOpenedFile : Win32cr::Foundation::BOOL, @hWndParent : Win32cr::Foundation::HWND, @pgActionID : LibC::GUID*, @hProv : LibC::UIntPtrT, @dwError : UInt32, @dwRegSecuritySettings : UInt32, @dwRegPolicySettings : UInt32, @psPfns : Win32cr::Security::WinTrust::CRYPT_PROVIDER_FUNCTIONS*, @cdwTrustStepErrors : UInt32, @padwTrustStepErrors : UInt32*, @chStores : UInt32, @pahStores : Win32cr::Security::Cryptography::HCERTSTORE*, @dwEncoding : UInt32, @hMsg : Void*, @csSigners : UInt32, @pasSigners : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*, @csProvPrivData : UInt32, @pasProvPrivData : Win32cr::Security::WinTrust::CRYPT_PROVIDER_PRIVDATA*, @dwSubjectChoice : UInt32, @anonymous : Anonymous_e__Union_, @pszUsageOID : Win32cr::Foundation::PSTR, @fRecallWithState : Win32cr::Foundation::BOOL, @sftSystemTime : Win32cr::Foundation::FILETIME, @pszCTLSignerUsageOID : Win32cr::Foundation::PSTR, @dwProvFlags : UInt32, @dwFinalError : UInt32, @pRequestUsage : Win32cr::Security::Cryptography::CERT_USAGE_MATCH*, @dwTrustPubSettings : UInt32, @dwUIStateFlags : UInt32, @pSigState : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SIGSTATE*, @pSigSettings : Win32cr::Security::WinTrust::WINTRUST_SIGNATURE_SETTINGS*)
    end
  end

  @[Extern]
  struct CRYPT_PROVIDER_SIGSTATE
    property cbStruct : UInt32
    property rhSecondarySigs : Void**
    property hPrimarySig : Void*
    property fFirstAttemptMade : Win32cr::Foundation::BOOL
    property fNoMoreSigs : Win32cr::Foundation::BOOL
    property cSecondarySigs : UInt32
    property dwCurrentIndex : UInt32
    property fSupportMultiSig : Win32cr::Foundation::BOOL
    property dwCryptoPolicySupport : UInt32
    property iAttemptCount : UInt32
    property fCheckedSealing : Win32cr::Foundation::BOOL
    property pSealingSignature : Win32cr::Security::WinTrust::SEALING_SIGNATURE_ATTRIBUTE*
    def initialize(@cbStruct : UInt32, @rhSecondarySigs : Void**, @hPrimarySig : Void*, @fFirstAttemptMade : Win32cr::Foundation::BOOL, @fNoMoreSigs : Win32cr::Foundation::BOOL, @cSecondarySigs : UInt32, @dwCurrentIndex : UInt32, @fSupportMultiSig : Win32cr::Foundation::BOOL, @dwCryptoPolicySupport : UInt32, @iAttemptCount : UInt32, @fCheckedSealing : Win32cr::Foundation::BOOL, @pSealingSignature : Win32cr::Security::WinTrust::SEALING_SIGNATURE_ATTRIBUTE*)
    end
  end

  @[Extern]
  struct CRYPT_PROVIDER_FUNCTIONS
    property cbStruct : UInt32
    property pfnAlloc : Win32cr::Security::WinTrust::PFN_CPD_MEM_ALLOC
    property pfnFree : Win32cr::Security::WinTrust::PFN_CPD_MEM_FREE
    property pfnAddStore2Chain : Win32cr::Security::WinTrust::PFN_CPD_ADD_STORE
    property pfnAddSgnr2Chain : Win32cr::Security::WinTrust::PFN_CPD_ADD_SGNR
    property pfnAddCert2Chain : Win32cr::Security::WinTrust::PFN_CPD_ADD_CERT
    property pfnAddPrivData2Chain : Win32cr::Security::WinTrust::PFN_CPD_ADD_PRIVDATA
    property pfnInitialize : Win32cr::Security::WinTrust::PFN_PROVIDER_INIT_CALL
    property pfnObjectTrust : Win32cr::Security::WinTrust::PFN_PROVIDER_OBJTRUST_CALL
    property pfnSignatureTrust : Win32cr::Security::WinTrust::PFN_PROVIDER_SIGTRUST_CALL
    property pfnCertificateTrust : Win32cr::Security::WinTrust::PFN_PROVIDER_CERTTRUST_CALL
    property pfnFinalPolicy : Win32cr::Security::WinTrust::PFN_PROVIDER_FINALPOLICY_CALL
    property pfnCertCheckPolicy : Win32cr::Security::WinTrust::PFN_PROVIDER_CERTCHKPOLICY_CALL
    property pfnTestFinalPolicy : Win32cr::Security::WinTrust::PFN_PROVIDER_TESTFINALPOLICY_CALL
    property psUIpfns : Win32cr::Security::WinTrust::CRYPT_PROVUI_FUNCS*
    property pfnCleanupPolicy : Win32cr::Security::WinTrust::PFN_PROVIDER_CLEANUP_CALL
    def initialize(@cbStruct : UInt32, @pfnAlloc : Win32cr::Security::WinTrust::PFN_CPD_MEM_ALLOC, @pfnFree : Win32cr::Security::WinTrust::PFN_CPD_MEM_FREE, @pfnAddStore2Chain : Win32cr::Security::WinTrust::PFN_CPD_ADD_STORE, @pfnAddSgnr2Chain : Win32cr::Security::WinTrust::PFN_CPD_ADD_SGNR, @pfnAddCert2Chain : Win32cr::Security::WinTrust::PFN_CPD_ADD_CERT, @pfnAddPrivData2Chain : Win32cr::Security::WinTrust::PFN_CPD_ADD_PRIVDATA, @pfnInitialize : Win32cr::Security::WinTrust::PFN_PROVIDER_INIT_CALL, @pfnObjectTrust : Win32cr::Security::WinTrust::PFN_PROVIDER_OBJTRUST_CALL, @pfnSignatureTrust : Win32cr::Security::WinTrust::PFN_PROVIDER_SIGTRUST_CALL, @pfnCertificateTrust : Win32cr::Security::WinTrust::PFN_PROVIDER_CERTTRUST_CALL, @pfnFinalPolicy : Win32cr::Security::WinTrust::PFN_PROVIDER_FINALPOLICY_CALL, @pfnCertCheckPolicy : Win32cr::Security::WinTrust::PFN_PROVIDER_CERTCHKPOLICY_CALL, @pfnTestFinalPolicy : Win32cr::Security::WinTrust::PFN_PROVIDER_TESTFINALPOLICY_CALL, @psUIpfns : Win32cr::Security::WinTrust::CRYPT_PROVUI_FUNCS*, @pfnCleanupPolicy : Win32cr::Security::WinTrust::PFN_PROVIDER_CLEANUP_CALL)
    end
  end

  @[Extern]
  struct CRYPT_PROVUI_FUNCS
    property cbStruct : UInt32
    property psUIData : Win32cr::Security::WinTrust::CRYPT_PROVUI_DATA*
    property pfnOnMoreInfoClick : Win32cr::Security::WinTrust::PFN_PROVUI_CALL
    property pfnOnMoreInfoClickDefault : Win32cr::Security::WinTrust::PFN_PROVUI_CALL
    property pfnOnAdvancedClick : Win32cr::Security::WinTrust::PFN_PROVUI_CALL
    property pfnOnAdvancedClickDefault : Win32cr::Security::WinTrust::PFN_PROVUI_CALL
    def initialize(@cbStruct : UInt32, @psUIData : Win32cr::Security::WinTrust::CRYPT_PROVUI_DATA*, @pfnOnMoreInfoClick : Win32cr::Security::WinTrust::PFN_PROVUI_CALL, @pfnOnMoreInfoClickDefault : Win32cr::Security::WinTrust::PFN_PROVUI_CALL, @pfnOnAdvancedClick : Win32cr::Security::WinTrust::PFN_PROVUI_CALL, @pfnOnAdvancedClickDefault : Win32cr::Security::WinTrust::PFN_PROVUI_CALL)
    end
  end

  @[Extern]
  struct CRYPT_PROVUI_DATA
    property cbStruct : UInt32
    property dwFinalError : UInt32
    property pYesButtonText : Win32cr::Foundation::PWSTR
    property pNoButtonText : Win32cr::Foundation::PWSTR
    property pMoreInfoButtonText : Win32cr::Foundation::PWSTR
    property pAdvancedLinkText : Win32cr::Foundation::PWSTR
    property pCopyActionText : Win32cr::Foundation::PWSTR
    property pCopyActionTextNoTS : Win32cr::Foundation::PWSTR
    property pCopyActionTextNotSigned : Win32cr::Foundation::PWSTR
    def initialize(@cbStruct : UInt32, @dwFinalError : UInt32, @pYesButtonText : Win32cr::Foundation::PWSTR, @pNoButtonText : Win32cr::Foundation::PWSTR, @pMoreInfoButtonText : Win32cr::Foundation::PWSTR, @pAdvancedLinkText : Win32cr::Foundation::PWSTR, @pCopyActionText : Win32cr::Foundation::PWSTR, @pCopyActionTextNoTS : Win32cr::Foundation::PWSTR, @pCopyActionTextNotSigned : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct CRYPT_PROVIDER_SGNR
    property cbStruct : UInt32
    property sftVerifyAsOf : Win32cr::Foundation::FILETIME
    property csCertChain : UInt32
    property pasCertChain : Win32cr::Security::WinTrust::CRYPT_PROVIDER_CERT*
    property dwSignerType : UInt32
    property psSigner : Win32cr::Security::Cryptography::CMSG_SIGNER_INFO*
    property dwError : UInt32
    property csCounterSigners : UInt32
    property pasCounterSigners : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*
    property pChainContext : Win32cr::Security::Cryptography::CERT_CHAIN_CONTEXT*
    def initialize(@cbStruct : UInt32, @sftVerifyAsOf : Win32cr::Foundation::FILETIME, @csCertChain : UInt32, @pasCertChain : Win32cr::Security::WinTrust::CRYPT_PROVIDER_CERT*, @dwSignerType : UInt32, @psSigner : Win32cr::Security::Cryptography::CMSG_SIGNER_INFO*, @dwError : UInt32, @csCounterSigners : UInt32, @pasCounterSigners : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*, @pChainContext : Win32cr::Security::Cryptography::CERT_CHAIN_CONTEXT*)
    end
  end

  @[Extern]
  struct CRYPT_PROVIDER_CERT
    property cbStruct : UInt32
    property pCert : Win32cr::Security::Cryptography::CERT_CONTEXT*
    property fCommercial : Win32cr::Foundation::BOOL
    property fTrustedRoot : Win32cr::Foundation::BOOL
    property fSelfSigned : Win32cr::Foundation::BOOL
    property fTestCert : Win32cr::Foundation::BOOL
    property dwRevokedReason : UInt32
    property dwConfidence : UInt32
    property dwError : UInt32
    property pTrustListContext : Win32cr::Security::Cryptography::CTL_CONTEXT*
    property fTrustListSignerCert : Win32cr::Foundation::BOOL
    property pCtlContext : Win32cr::Security::Cryptography::CTL_CONTEXT*
    property dwCtlError : UInt32
    property fIsCyclic : Win32cr::Foundation::BOOL
    property pChainElement : Win32cr::Security::Cryptography::CERT_CHAIN_ELEMENT*
    def initialize(@cbStruct : UInt32, @pCert : Win32cr::Security::Cryptography::CERT_CONTEXT*, @fCommercial : Win32cr::Foundation::BOOL, @fTrustedRoot : Win32cr::Foundation::BOOL, @fSelfSigned : Win32cr::Foundation::BOOL, @fTestCert : Win32cr::Foundation::BOOL, @dwRevokedReason : UInt32, @dwConfidence : UInt32, @dwError : UInt32, @pTrustListContext : Win32cr::Security::Cryptography::CTL_CONTEXT*, @fTrustListSignerCert : Win32cr::Foundation::BOOL, @pCtlContext : Win32cr::Security::Cryptography::CTL_CONTEXT*, @dwCtlError : UInt32, @fIsCyclic : Win32cr::Foundation::BOOL, @pChainElement : Win32cr::Security::Cryptography::CERT_CHAIN_ELEMENT*)
    end
  end

  @[Extern]
  struct CRYPT_PROVIDER_PRIVDATA
    property cbStruct : UInt32
    property gProviderID : LibC::GUID
    property cbProvData : UInt32
    property pvProvData : Void*
    def initialize(@cbStruct : UInt32, @gProviderID : LibC::GUID, @cbProvData : UInt32, @pvProvData : Void*)
    end
  end

  @[Extern]
  struct PROVDATA_SIP
    property cbStruct : UInt32
    property gSubject : LibC::GUID
    property pSip : Win32cr::Security::Cryptography::Sip::SIP_DISPATCH_INFO*
    property pCATSip : Win32cr::Security::Cryptography::Sip::SIP_DISPATCH_INFO*
    property psSipSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*
    property psSipCATSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*
    property psIndirectData : Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*
    def initialize(@cbStruct : UInt32, @gSubject : LibC::GUID, @pSip : Win32cr::Security::Cryptography::Sip::SIP_DISPATCH_INFO*, @pCATSip : Win32cr::Security::Cryptography::Sip::SIP_DISPATCH_INFO*, @psSipSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, @psSipCATSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, @psIndirectData : Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*)
    end
  end

  @[Extern]
  struct CRYPT_TRUST_REG_ENTRY
    property cbStruct : UInt32
    property pwszDLLName : Win32cr::Foundation::PWSTR
    property pwszFunctionName : Win32cr::Foundation::PWSTR
    def initialize(@cbStruct : UInt32, @pwszDLLName : Win32cr::Foundation::PWSTR, @pwszFunctionName : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct CRYPT_REGISTER_ACTIONID
    property cbStruct : UInt32
    property sInitProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY
    property sObjectProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY
    property sSignatureProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY
    property sCertificateProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY
    property sCertificatePolicyProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY
    property sFinalPolicyProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY
    property sTestPolicyProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY
    property sCleanupProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY
    def initialize(@cbStruct : UInt32, @sInitProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY, @sObjectProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY, @sSignatureProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY, @sCertificateProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY, @sCertificatePolicyProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY, @sFinalPolicyProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY, @sTestPolicyProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY, @sCleanupProvider : Win32cr::Security::WinTrust::CRYPT_TRUST_REG_ENTRY)
    end
  end

  @[Extern]
  struct CRYPT_PROVIDER_REGDEFUSAGE
    property cbStruct : UInt32
    property pgActionID : LibC::GUID*
    property pwszDllName : Win32cr::Foundation::PWSTR
    property pwszLoadCallbackDataFunctionName : Win32cr::Foundation::PSTR
    property pwszFreeCallbackDataFunctionName : Win32cr::Foundation::PSTR
    def initialize(@cbStruct : UInt32, @pgActionID : LibC::GUID*, @pwszDllName : Win32cr::Foundation::PWSTR, @pwszLoadCallbackDataFunctionName : Win32cr::Foundation::PSTR, @pwszFreeCallbackDataFunctionName : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct CRYPT_PROVIDER_DEFUSAGE
    property cbStruct : UInt32
    property gActionID : LibC::GUID
    property pDefPolicyCallbackData : Void*
    property pDefSIPClientData : Void*
    def initialize(@cbStruct : UInt32, @gActionID : LibC::GUID, @pDefPolicyCallbackData : Void*, @pDefSIPClientData : Void*)
    end
  end

  @[Extern]
  struct SPC_SERIALIZED_OBJECT
    property class_id : UInt8[16]
    property serialized_data : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    def initialize(@class_id : UInt8[16], @serialized_data : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB)
    end
  end

  @[Extern]
  struct SPC_SIGINFO
    property dwSipVersion : UInt32
    property gSIPGuid : LibC::GUID
    property dwReserved1 : UInt32
    property dwReserved2 : UInt32
    property dwReserved3 : UInt32
    property dwReserved4 : UInt32
    property dwReserved5 : UInt32
    def initialize(@dwSipVersion : UInt32, @gSIPGuid : LibC::GUID, @dwReserved1 : UInt32, @dwReserved2 : UInt32, @dwReserved3 : UInt32, @dwReserved4 : UInt32, @dwReserved5 : UInt32)
    end
  end

  @[Extern]
  struct SPC_LINK
    property dwLinkChoice : UInt32
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property pwszUrl : Win32cr::Foundation::PWSTR
    property moniker : Win32cr::Security::WinTrust::SPC_SERIALIZED_OBJECT
    property pwszFile : Win32cr::Foundation::PWSTR
    def initialize(@pwszUrl : Win32cr::Foundation::PWSTR, @moniker : Win32cr::Security::WinTrust::SPC_SERIALIZED_OBJECT, @pwszFile : Win32cr::Foundation::PWSTR)
    end
    end

    def initialize(@dwLinkChoice : UInt32, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct SPC_PE_IMAGE_DATA
    property flags : Win32cr::Security::Cryptography::CRYPT_BIT_BLOB
    property pFile : Win32cr::Security::WinTrust::SPC_LINK*
    def initialize(@flags : Win32cr::Security::Cryptography::CRYPT_BIT_BLOB, @pFile : Win32cr::Security::WinTrust::SPC_LINK*)
    end
  end

  @[Extern]
  struct SPC_INDIRECT_DATA_CONTENT
    property data : Win32cr::Security::Cryptography::CRYPT_ATTRIBUTE_TYPE_VALUE
    property digest_algorithm : Win32cr::Security::Cryptography::CRYPT_ALGORITHM_IDENTIFIER
    property digest : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    def initialize(@data : Win32cr::Security::Cryptography::CRYPT_ATTRIBUTE_TYPE_VALUE, @digest_algorithm : Win32cr::Security::Cryptography::CRYPT_ALGORITHM_IDENTIFIER, @digest : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB)
    end
  end

  @[Extern]
  struct SPC_FINANCIAL_CRITERIA
    property fFinancialInfoAvailable : Win32cr::Foundation::BOOL
    property fMeetsCriteria : Win32cr::Foundation::BOOL
    def initialize(@fFinancialInfoAvailable : Win32cr::Foundation::BOOL, @fMeetsCriteria : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  struct SPC_IMAGE
    property pImageLink : Win32cr::Security::WinTrust::SPC_LINK*
    property bitmap : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    property metafile : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    property enhanced_metafile : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    property gif_file : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    def initialize(@pImageLink : Win32cr::Security::WinTrust::SPC_LINK*, @bitmap : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB, @metafile : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB, @enhanced_metafile : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB, @gif_file : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB)
    end
  end

  @[Extern]
  struct SPC_SP_AGENCY_INFO
    property pPolicyInformation : Win32cr::Security::WinTrust::SPC_LINK*
    property pwszPolicyDisplayText : Win32cr::Foundation::PWSTR
    property pLogoImage : Win32cr::Security::WinTrust::SPC_IMAGE*
    property pLogoLink : Win32cr::Security::WinTrust::SPC_LINK*
    def initialize(@pPolicyInformation : Win32cr::Security::WinTrust::SPC_LINK*, @pwszPolicyDisplayText : Win32cr::Foundation::PWSTR, @pLogoImage : Win32cr::Security::WinTrust::SPC_IMAGE*, @pLogoLink : Win32cr::Security::WinTrust::SPC_LINK*)
    end
  end

  @[Extern]
  struct SPC_STATEMENT_TYPE
    property cKeyPurposeId : UInt32
    property rgpszKeyPurposeId : Win32cr::Foundation::PSTR*
    def initialize(@cKeyPurposeId : UInt32, @rgpszKeyPurposeId : Win32cr::Foundation::PSTR*)
    end
  end

  @[Extern]
  struct SPC_SP_OPUS_INFO
    property pwszProgramName : Win32cr::Foundation::PWSTR
    property pMoreInfo : Win32cr::Security::WinTrust::SPC_LINK*
    property pPublisherInfo : Win32cr::Security::WinTrust::SPC_LINK*
    def initialize(@pwszProgramName : Win32cr::Foundation::PWSTR, @pMoreInfo : Win32cr::Security::WinTrust::SPC_LINK*, @pPublisherInfo : Win32cr::Security::WinTrust::SPC_LINK*)
    end
  end

  @[Extern]
  struct CAT_NAMEVALUE
    property pwszTag : Win32cr::Foundation::PWSTR
    property fdwFlags : UInt32
    property value : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    def initialize(@pwszTag : Win32cr::Foundation::PWSTR, @fdwFlags : UInt32, @value : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB)
    end
  end

  @[Extern]
  struct CAT_MEMBERINFO
    property pwszSubjGuid : Win32cr::Foundation::PWSTR
    property dwCertVersion : UInt32
    def initialize(@pwszSubjGuid : Win32cr::Foundation::PWSTR, @dwCertVersion : UInt32)
    end
  end

  @[Extern]
  struct CAT_MEMBERINFO2
    property subject_guid : LibC::GUID
    property dwCertVersion : UInt32
    def initialize(@subject_guid : LibC::GUID, @dwCertVersion : UInt32)
    end
  end

  @[Extern]
  struct INTENT_TO_SEAL_ATTRIBUTE
    property version : UInt32
    property seal : Win32cr::Foundation::BOOLEAN
    def initialize(@version : UInt32, @seal : Win32cr::Foundation::BOOLEAN)
    end
  end

  @[Extern]
  struct SEALING_SIGNATURE_ATTRIBUTE
    property version : UInt32
    property signerIndex : UInt32
    property signatureAlgorithm : Win32cr::Security::Cryptography::CRYPT_ALGORITHM_IDENTIFIER
    property encryptedDigest : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    def initialize(@version : UInt32, @signerIndex : UInt32, @signatureAlgorithm : Win32cr::Security::Cryptography::CRYPT_ALGORITHM_IDENTIFIER, @encryptedDigest : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB)
    end
  end

  @[Extern]
  struct SEALING_TIMESTAMP_ATTRIBUTE
    property version : UInt32
    property signerIndex : UInt32
    property sealTimeStampToken : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    def initialize(@version : UInt32, @signerIndex : UInt32, @sealTimeStampToken : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB)
    end
  end

  @[Extern]
  struct WIN_CERTIFICATE
    property dwLength : UInt32
    property wRevision : UInt16
    property wCertificateType : UInt16
    property bCertificate : UInt8[1]
    def initialize(@dwLength : UInt32, @wRevision : UInt16, @wCertificateType : UInt16, @bCertificate : UInt8[1])
    end
  end

  @[Extern]
  struct WIN_TRUST_ACTDATA_CONTEXT_WITH_SUBJECT
    property hClientToken : Win32cr::Foundation::HANDLE
    property subject_type : LibC::GUID*
    property subject : Void*
    def initialize(@hClientToken : Win32cr::Foundation::HANDLE, @subject_type : LibC::GUID*, @subject : Void*)
    end
  end

  @[Extern]
  struct WIN_TRUST_ACTDATA_SUBJECT_ONLY
    property subject_type : LibC::GUID*
    property subject : Void*
    def initialize(@subject_type : LibC::GUID*, @subject : Void*)
    end
  end

  @[Extern]
  struct WIN_TRUST_SUBJECT_FILE
    property hFile : Win32cr::Foundation::HANDLE
    property lpPath : Win32cr::Foundation::PWSTR
    def initialize(@hFile : Win32cr::Foundation::HANDLE, @lpPath : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct WIN_TRUST_SUBJECT_FILE_AND_DISPLAY
    property hFile : Win32cr::Foundation::HANDLE
    property lpPath : Win32cr::Foundation::PWSTR
    property lpDisplayName : Win32cr::Foundation::PWSTR
    def initialize(@hFile : Win32cr::Foundation::HANDLE, @lpPath : Win32cr::Foundation::PWSTR, @lpDisplayName : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct WIN_SPUB_TRUSTED_PUBLISHER_DATA
    property hClientToken : Win32cr::Foundation::HANDLE
    property lpCertificate : Win32cr::Security::WinTrust::WIN_CERTIFICATE*
    def initialize(@hClientToken : Win32cr::Foundation::HANDLE, @lpCertificate : Win32cr::Security::WinTrust::WIN_CERTIFICATE*)
    end
  end

  @[Extern]
  struct WTD_GENERIC_CHAIN_POLICY_SIGNER_INFO
    property anonymous : Anonymous_e__Union_
    property pChainContext : Win32cr::Security::Cryptography::CERT_CHAIN_CONTEXT*
    property dwSignerType : UInt32
    property pMsgSignerInfo : Win32cr::Security::Cryptography::CMSG_SIGNER_INFO*
    property dwError : UInt32
    property cCounterSigner : UInt32
    property rgpCounterSigner : Win32cr::Security::WinTrust::WTD_GENERIC_CHAIN_POLICY_SIGNER_INFO**

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property cbStruct : UInt32
    property cbSize : UInt32
    def initialize(@cbStruct : UInt32, @cbSize : UInt32)
    end
    end

    def initialize(@anonymous : Anonymous_e__Union_, @pChainContext : Win32cr::Security::Cryptography::CERT_CHAIN_CONTEXT*, @dwSignerType : UInt32, @pMsgSignerInfo : Win32cr::Security::Cryptography::CMSG_SIGNER_INFO*, @dwError : UInt32, @cCounterSigner : UInt32, @rgpCounterSigner : Win32cr::Security::WinTrust::WTD_GENERIC_CHAIN_POLICY_SIGNER_INFO**)
    end
  end

  @[Extern]
  struct WTD_GENERIC_CHAIN_POLICY_CREATE_INFO
    property anonymous : Anonymous_e__Union_
    property hChainEngine : Win32cr::Security::Cryptography::HCERTCHAINENGINE
    property pChainPara : Win32cr::Security::Cryptography::CERT_CHAIN_PARA*
    property dwFlags : UInt32
    property pvReserved : Void*

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property cbStruct : UInt32
    property cbSize : UInt32
    def initialize(@cbStruct : UInt32, @cbSize : UInt32)
    end
    end

    def initialize(@anonymous : Anonymous_e__Union_, @hChainEngine : Win32cr::Security::Cryptography::HCERTCHAINENGINE, @pChainPara : Win32cr::Security::Cryptography::CERT_CHAIN_PARA*, @dwFlags : UInt32, @pvReserved : Void*)
    end
  end

  @[Extern]
  struct WTD_GENERIC_CHAIN_POLICY_DATA
    property anonymous : Anonymous_e__Union_
    property pSignerChainInfo : Win32cr::Security::WinTrust::WTD_GENERIC_CHAIN_POLICY_CREATE_INFO*
    property pCounterSignerChainInfo : Win32cr::Security::WinTrust::WTD_GENERIC_CHAIN_POLICY_CREATE_INFO*
    property pfnPolicyCallback : Win32cr::Security::WinTrust::PFN_WTD_GENERIC_CHAIN_POLICY_CALLBACK
    property pvPolicyArg : Void*

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property cbStruct : UInt32
    property cbSize : UInt32
    def initialize(@cbStruct : UInt32, @cbSize : UInt32)
    end
    end

    def initialize(@anonymous : Anonymous_e__Union_, @pSignerChainInfo : Win32cr::Security::WinTrust::WTD_GENERIC_CHAIN_POLICY_CREATE_INFO*, @pCounterSignerChainInfo : Win32cr::Security::WinTrust::WTD_GENERIC_CHAIN_POLICY_CREATE_INFO*, @pfnPolicyCallback : Win32cr::Security::WinTrust::PFN_WTD_GENERIC_CHAIN_POLICY_CALLBACK, @pvPolicyArg : Void*)
    end
  end

  @[Extern]
  struct DRIVER_VER_MAJORMINOR
    property dwMajor : UInt32
    property dwMinor : UInt32
    def initialize(@dwMajor : UInt32, @dwMinor : UInt32)
    end
  end

  @[Extern]
  struct DRIVER_VER_INFO
    property cbStruct : UInt32
    property dwReserved1 : LibC::UIntPtrT
    property dwReserved2 : LibC::UIntPtrT
    property dwPlatform : UInt32
    property dwVersion : UInt32
    property wszVersion : UInt16[260]
    property wszSignedBy : UInt16[260]
    property pcSignerCertContext : Win32cr::Security::Cryptography::CERT_CONTEXT*
    property sOSVersionLow : Win32cr::Security::WinTrust::DRIVER_VER_MAJORMINOR
    property sOSVersionHigh : Win32cr::Security::WinTrust::DRIVER_VER_MAJORMINOR
    property dwBuildNumberLow : UInt32
    property dwBuildNumberHigh : UInt32
    def initialize(@cbStruct : UInt32, @dwReserved1 : LibC::UIntPtrT, @dwReserved2 : LibC::UIntPtrT, @dwPlatform : UInt32, @dwVersion : UInt32, @wszVersion : UInt16[260], @wszSignedBy : UInt16[260], @pcSignerCertContext : Win32cr::Security::Cryptography::CERT_CONTEXT*, @sOSVersionLow : Win32cr::Security::WinTrust::DRIVER_VER_MAJORMINOR, @sOSVersionHigh : Win32cr::Security::WinTrust::DRIVER_VER_MAJORMINOR, @dwBuildNumberLow : UInt32, @dwBuildNumberHigh : UInt32)
    end
  end

  @[Extern]
  struct CONFIG_CI_PROV_INFO_RESULT
    property hr : Win32cr::Foundation::HRESULT
    property dwResult : UInt32
    property dwPolicyIndex : UInt32
    property fIsExplicitDeny : Win32cr::Foundation::BOOLEAN
    def initialize(@hr : Win32cr::Foundation::HRESULT, @dwResult : UInt32, @dwPolicyIndex : UInt32, @fIsExplicitDeny : Win32cr::Foundation::BOOLEAN)
    end
  end

  @[Extern]
  struct CONFIG_CI_PROV_INFO_RESULT2
    property cbSize : UInt32
    property hr : Win32cr::Foundation::HRESULT
    property dwResult : UInt32
    property dwPolicyIndex : UInt32
    property fIsExplicitDeny : Win32cr::Foundation::BOOLEAN
    property cbCalculatedFileHash : UInt32
    property pbCalculatedFileHash : UInt8*
    def initialize(@cbSize : UInt32, @hr : Win32cr::Foundation::HRESULT, @dwResult : UInt32, @dwPolicyIndex : UInt32, @fIsExplicitDeny : Win32cr::Foundation::BOOLEAN, @cbCalculatedFileHash : UInt32, @pbCalculatedFileHash : UInt8*)
    end
  end

  @[Extern]
  struct CONFIG_CI_PROV_INFO
    property cbSize : UInt32
    property dwPolicies : UInt32
    property pPolicies : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB*
    property result : Win32cr::Security::WinTrust::CONFIG_CI_PROV_INFO_RESULT
    property dwScenario : UInt32
    property result2 : Win32cr::Security::WinTrust::CONFIG_CI_PROV_INFO_RESULT2*
    def initialize(@cbSize : UInt32, @dwPolicies : UInt32, @pPolicies : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB*, @result : Win32cr::Security::WinTrust::CONFIG_CI_PROV_INFO_RESULT, @dwScenario : UInt32, @result2 : Win32cr::Security::WinTrust::CONFIG_CI_PROV_INFO_RESULT2*)
    end
  end

  def winVerifyTrust(hwnd : Win32cr::Foundation::HWND, pgActionID : LibC::GUID*, pWVTData : Void*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WinVerifyTrust(hwnd, pgActionID, pWVTData), "wintrust.dll"
    {% end %}
  end

  def winVerifyTrustEx(hwnd : Win32cr::Foundation::HWND, pgActionID : LibC::GUID*, pWinTrustData : Win32cr::Security::WinTrust::WINTRUST_DATA*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WinVerifyTrustEx(hwnd, pgActionID, pWinTrustData), "wintrust.dll"
    {% end %}
  end

  def wintrustGetRegPolicyFlags(pdwPolicyFlags : Win32cr::Security::WinTrust::WINTRUST_POLICY_FLAGS*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WintrustGetRegPolicyFlags(pdwPolicyFlags), "wintrust.dll"
    {% end %}
  end

  def wintrustSetRegPolicyFlags(dwPolicyFlags : Win32cr::Security::WinTrust::WINTRUST_POLICY_FLAGS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WintrustSetRegPolicyFlags(dwPolicyFlags), "wintrust.dll"
    {% end %}
  end

  def wintrustAddActionID(pgActionID : LibC::GUID*, fdwFlags : UInt32, psProvInfo : Win32cr::Security::WinTrust::CRYPT_REGISTER_ACTIONID*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WintrustAddActionID(pgActionID, fdwFlags, psProvInfo), "wintrust.dll"
    {% end %}
  end

  def wintrustRemoveActionID(pgActionID : LibC::GUID*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WintrustRemoveActionID(pgActionID), "wintrust.dll"
    {% end %}
  end

  def wintrustLoadFunctionPointers(pgActionID : LibC::GUID*, pPfns : Win32cr::Security::WinTrust::CRYPT_PROVIDER_FUNCTIONS*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WintrustLoadFunctionPointers(pgActionID, pPfns), "wintrust.dll"
    {% end %}
  end

  def wintrustAddDefaultForUsage(pszUsageOID : Win32cr::Foundation::PSTR, psDefUsage : Win32cr::Security::WinTrust::CRYPT_PROVIDER_REGDEFUSAGE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WintrustAddDefaultForUsage(pszUsageOID, psDefUsage), "wintrust.dll"
    {% end %}
  end

  def wintrustGetDefaultForUsage(dwAction : Win32cr::Security::WinTrust::WINTRUST_GET_DEFAULT_FOR_USAGE_ACTION, pszUsageOID : Win32cr::Foundation::PSTR, psUsage : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DEFUSAGE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WintrustGetDefaultForUsage(dwAction, pszUsageOID, psUsage), "wintrust.dll"
    {% end %}
  end

  def wTHelperGetProvSignerFromChain(pProvData : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, idxSigner : UInt32, fCounterSigner : Win32cr::Foundation::BOOL, idxCounterSigner : UInt32) : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTHelperGetProvSignerFromChain(pProvData, idxSigner, fCounterSigner, idxCounterSigner), "wintrust.dll"
    {% end %}
  end

  def wTHelperGetProvCertFromChain(pSgnr : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*, idxCert : UInt32) : Win32cr::Security::WinTrust::CRYPT_PROVIDER_CERT*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTHelperGetProvCertFromChain(pSgnr, idxCert), "wintrust.dll"
    {% end %}
  end

  def wTHelperProvDataFromStateData(hStateData : Win32cr::Foundation::HANDLE) : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTHelperProvDataFromStateData(hStateData), "wintrust.dll"
    {% end %}
  end

  def wTHelperGetProvPrivateDataFromChain(pProvData : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, pgProviderID : LibC::GUID*) : Win32cr::Security::WinTrust::CRYPT_PROVIDER_PRIVDATA*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTHelperGetProvPrivateDataFromChain(pProvData, pgProviderID), "wintrust.dll"
    {% end %}
  end

  def wTHelperCertIsSelfSigned(dwEncoding : UInt32, pCert : Win32cr::Security::Cryptography::CERT_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTHelperCertIsSelfSigned(dwEncoding, pCert), "wintrust.dll"
    {% end %}
  end

  def wTHelperCertCheckValidSignature(pProvData : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WTHelperCertCheckValidSignature(pProvData), "wintrust.dll"
    {% end %}
  end

  def openPersonalTrustDBDialogEx(hwndParent : Win32cr::Foundation::HWND, dwFlags : UInt32, pvReserved : Void**) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenPersonalTrustDBDialogEx(hwndParent, dwFlags, pvReserved), "wintrust.dll"
    {% end %}
  end

  def openPersonalTrustDBDialog(hwndParent : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenPersonalTrustDBDialog(hwndParent), "wintrust.dll"
    {% end %}
  end

  def wintrustSetDefaultIncludePEPageHashes(fIncludePEPageHashes : Win32cr::Foundation::BOOL) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WintrustSetDefaultIncludePEPageHashes(fIncludePEPageHashes), "wintrust.dll"
    {% end %}
  end

  @[Link("wintrust")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun WinVerifyTrust(hwnd : Win32cr::Foundation::HWND, pgActionID : LibC::GUID*, pWVTData : Void*) : Int32

    # :nodoc:
    fun WinVerifyTrustEx(hwnd : Win32cr::Foundation::HWND, pgActionID : LibC::GUID*, pWinTrustData : Win32cr::Security::WinTrust::WINTRUST_DATA*) : Int32

    # :nodoc:
    fun WintrustGetRegPolicyFlags(pdwPolicyFlags : Win32cr::Security::WinTrust::WINTRUST_POLICY_FLAGS*) : Void

    # :nodoc:
    fun WintrustSetRegPolicyFlags(dwPolicyFlags : Win32cr::Security::WinTrust::WINTRUST_POLICY_FLAGS) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WintrustAddActionID(pgActionID : LibC::GUID*, fdwFlags : UInt32, psProvInfo : Win32cr::Security::WinTrust::CRYPT_REGISTER_ACTIONID*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WintrustRemoveActionID(pgActionID : LibC::GUID*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WintrustLoadFunctionPointers(pgActionID : LibC::GUID*, pPfns : Win32cr::Security::WinTrust::CRYPT_PROVIDER_FUNCTIONS*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WintrustAddDefaultForUsage(pszUsageOID : Win32cr::Foundation::PSTR, psDefUsage : Win32cr::Security::WinTrust::CRYPT_PROVIDER_REGDEFUSAGE*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WintrustGetDefaultForUsage(dwAction : Win32cr::Security::WinTrust::WINTRUST_GET_DEFAULT_FOR_USAGE_ACTION, pszUsageOID : Win32cr::Foundation::PSTR, psUsage : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DEFUSAGE*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTHelperGetProvSignerFromChain(pProvData : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, idxSigner : UInt32, fCounterSigner : Win32cr::Foundation::BOOL, idxCounterSigner : UInt32) : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*

    # :nodoc:
    fun WTHelperGetProvCertFromChain(pSgnr : Win32cr::Security::WinTrust::CRYPT_PROVIDER_SGNR*, idxCert : UInt32) : Win32cr::Security::WinTrust::CRYPT_PROVIDER_CERT*

    # :nodoc:
    fun WTHelperProvDataFromStateData(hStateData : Win32cr::Foundation::HANDLE) : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*

    # :nodoc:
    fun WTHelperGetProvPrivateDataFromChain(pProvData : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*, pgProviderID : LibC::GUID*) : Win32cr::Security::WinTrust::CRYPT_PROVIDER_PRIVDATA*

    # :nodoc:
    fun WTHelperCertIsSelfSigned(dwEncoding : UInt32, pCert : Win32cr::Security::Cryptography::CERT_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WTHelperCertCheckValidSignature(pProvData : Win32cr::Security::WinTrust::CRYPT_PROVIDER_DATA*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun OpenPersonalTrustDBDialogEx(hwndParent : Win32cr::Foundation::HWND, dwFlags : UInt32, pvReserved : Void**) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun OpenPersonalTrustDBDialog(hwndParent : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WintrustSetDefaultIncludePEPageHashes(fIncludePEPageHashes : Win32cr::Foundation::BOOL) : Void

  end
  {% end %}
end