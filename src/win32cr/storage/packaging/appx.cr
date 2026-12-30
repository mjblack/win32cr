require "./../../foundation.cr"
require "./../../system/com.cr"
require "./../../data/xml/ms_xml.cr"
require "./../../security.cr"
require "./../../libc_bridge.cr"

module Win32cr::Storage::Packaging::Appx
  extend self
  alias PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE = Void*
  alias PACKAGEDEPENDENCY_CONTEXT = Void*
  PACKAGE_FULL_NAME_MIN_LENGTH = 30_u32
  PACKAGE_FULL_NAME_MAX_LENGTH = 127_u32
  PACKAGE_FAMILY_NAME_MIN_LENGTH = 17_u32
  PACKAGE_FAMILY_NAME_MAX_LENGTH = 64_u32
  PACKAGE_GRAPH_MAX_SIZE = 641_u32
  APPLICATION_USER_MODEL_ID_MIN_LENGTH = 20_u32
  APPLICATION_USER_MODEL_ID_MAX_LENGTH = 130_u32
  PACKAGE_PROPERTY_FRAMEWORK = 1_u32
  PACKAGE_PROPERTY_RESOURCE = 2_u32
  PACKAGE_PROPERTY_BUNDLE = 4_u32
  PACKAGE_PROPERTY_OPTIONAL = 8_u32
  PACKAGE_FILTER_HEAD = 16_u32
  PACKAGE_FILTER_DIRECT = 32_u32
  PACKAGE_FILTER_RESOURCE = 64_u32
  PACKAGE_FILTER_BUNDLE = 128_u32
  PACKAGE_INFORMATION_BASIC = 0_u32
  PACKAGE_INFORMATION_FULL = 256_u32
  PACKAGE_PROPERTY_DEVELOPMENT_MODE = 65536_u32
  PACKAGE_FILTER_OPTIONAL = 131072_u32
  PACKAGE_PROPERTY_IS_IN_RELATED_SET = 262144_u32
  PACKAGE_FILTER_IS_IN_RELATED_SET = 262144_u32
  PACKAGE_PROPERTY_STATIC = 524288_u32
  PACKAGE_FILTER_STATIC = 524288_u32
  PACKAGE_PROPERTY_DYNAMIC = 1048576_u32
  PACKAGE_FILTER_DYNAMIC = 1048576_u32
  PACKAGE_PROPERTY_HOSTRUNTIME = 2097152_u32
  PACKAGE_FILTER_HOSTRUNTIME = 2097152_u32
  PACKAGE_FILTER_ALL_LOADED = 0_u32
  PACKAGE_DEPENDENCY_RANK_DEFAULT = 0_u32
  PACKAGE_ARCHITECTURE_MIN_LENGTH = 3_u32
  PACKAGE_ARCHITECTURE_MAX_LENGTH = 7_u32
  PACKAGE_VERSION_MIN_LENGTH = 7_u32
  PACKAGE_VERSION_MAX_LENGTH = 23_u32
  PACKAGE_NAME_MIN_LENGTH = 3_u32
  PACKAGE_NAME_MAX_LENGTH = 50_u32
  PACKAGE_PUBLISHER_MIN_LENGTH = 3_u32
  PACKAGE_PUBLISHER_MAX_LENGTH = 8192_u32
  PACKAGE_PUBLISHERID_MIN_LENGTH = 13_u32
  PACKAGE_PUBLISHERID_MAX_LENGTH = 13_u32
  PACKAGE_RESOURCEID_MIN_LENGTH = 0_u32
  PACKAGE_RESOURCEID_MAX_LENGTH = 30_u32
  PACKAGE_MIN_DEPENDENCIES = 0_u32
  PACKAGE_MAX_DEPENDENCIES = 128_u32
  PACKAGE_FAMILY_MIN_RESOURCE_PACKAGES = 0_u32
  PACKAGE_FAMILY_MAX_RESOURCE_PACKAGES = 512_u32
  PACKAGE_GRAPH_MIN_SIZE = 1_u32
  PACKAGE_APPLICATIONS_MIN_COUNT = 0_u32
  PACKAGE_APPLICATIONS_MAX_COUNT = 100_u32
  PACKAGE_RELATIVE_APPLICATION_ID_MIN_LENGTH = 2_u32
  PACKAGE_RELATIVE_APPLICATION_ID_MAX_LENGTH = 65_u32

  CLSID_AppxFactory = LibC::GUID.new(0x5842a140_u32, 0xff9f_u16, 0x4166_u16, StaticArray[0x8f_u8, 0x5c_u8, 0x62_u8, 0xf5_u8, 0xb7_u8, 0xb0_u8, 0xc7_u8, 0x81_u8])

  CLSID_AppxBundleFactory = LibC::GUID.new(0x378e0446_u32, 0x5384_u16, 0x43b7_u16, StaticArray[0x88_u8, 0x77_u8, 0xe7_u8, 0xdb_u8, 0xdd_u8, 0x88_u8, 0x34_u8, 0x46_u8])

  CLSID_AppxPackagingDiagnosticEventSinkManager = LibC::GUID.new(0x50ca0a46_u32, 0x1588_u16, 0x4161_u16, StaticArray[0x8e_u8, 0xd2_u8, 0xef_u8, 0x9e_u8, 0x46_u8, 0x9c_u8, 0xed_u8, 0x5d_u8])

  CLSID_AppxPackagingServiceProvider = LibC::GUID.new(0xfb1b3839_u32, 0x9da_u16, 0x404f_u16, StaticArray[0xb0_u8, 0x2_u8, 0x9c_u8, 0xbb_u8, 0x8d_u8, 0xa5_u8, 0xca_u8, 0x4f_u8])

  CLSID_AppxEncryptionFactory = LibC::GUID.new(0xdc664fdd_u32, 0xd868_u16, 0x46ee_u16, StaticArray[0x87_u8, 0x80_u8, 0x8d_u8, 0x19_u8, 0x6c_u8, 0xb7_u8, 0x39_u8, 0xf7_u8])

  CLSID_AppxPackageEditor = LibC::GUID.new(0xf004f2ca_u32, 0xaebc_u16, 0x4b0d_u16, StaticArray[0xbf_u8, 0x58_u8, 0xe5_u8, 0x16_u8, 0xd5_u8, 0xbc_u8, 0xc0_u8, 0xab_u8])

  enum APPX_COMPRESSION_OPTION
    APPX_COMPRESSION_OPTION_NONE = 0_i32
    APPX_COMPRESSION_OPTION_NORMAL = 1_i32
    APPX_COMPRESSION_OPTION_MAXIMUM = 2_i32
    APPX_COMPRESSION_OPTION_FAST = 3_i32
    APPX_COMPRESSION_OPTION_SUPERFAST = 4_i32
  end
  enum APPX_FOOTPRINT_FILE_TYPE
    APPX_FOOTPRINT_FILE_TYPE_MANIFEST = 0_i32
    APPX_FOOTPRINT_FILE_TYPE_BLOCKMAP = 1_i32
    APPX_FOOTPRINT_FILE_TYPE_SIGNATURE = 2_i32
    APPX_FOOTPRINT_FILE_TYPE_CODEINTEGRITY = 3_i32
    APPX_FOOTPRINT_FILE_TYPE_CONTENTGROUPMAP = 4_i32
  end
  enum APPX_BUNDLE_FOOTPRINT_FILE_TYPE
    APPX_BUNDLE_FOOTPRINT_FILE_TYPE_FIRST = 0_i32
    APPX_BUNDLE_FOOTPRINT_FILE_TYPE_MANIFEST = 0_i32
    APPX_BUNDLE_FOOTPRINT_FILE_TYPE_BLOCKMAP = 1_i32
    APPX_BUNDLE_FOOTPRINT_FILE_TYPE_SIGNATURE = 2_i32
    APPX_BUNDLE_FOOTPRINT_FILE_TYPE_LAST = 2_i32
  end
  @[Flags]
  enum APPX_CAPABILITIES
    APPX_CAPABILITY_INTERNET_CLIENT = 1_i32
    APPX_CAPABILITY_INTERNET_CLIENT_SERVER = 2_i32
    APPX_CAPABILITY_PRIVATE_NETWORK_CLIENT_SERVER = 4_i32
    APPX_CAPABILITY_DOCUMENTS_LIBRARY = 8_i32
    APPX_CAPABILITY_PICTURES_LIBRARY = 16_i32
    APPX_CAPABILITY_VIDEOS_LIBRARY = 32_i32
    APPX_CAPABILITY_MUSIC_LIBRARY = 64_i32
    APPX_CAPABILITY_ENTERPRISE_AUTHENTICATION = 128_i32
    APPX_CAPABILITY_SHARED_USER_CERTIFICATES = 256_i32
    APPX_CAPABILITY_REMOVABLE_STORAGE = 512_i32
    APPX_CAPABILITY_APPOINTMENTS = 1024_i32
    APPX_CAPABILITY_CONTACTS = 2048_i32
  end
  enum APPX_PACKAGE_ARCHITECTURE
    APPX_PACKAGE_ARCHITECTURE_X86 = 0_i32
    APPX_PACKAGE_ARCHITECTURE_ARM = 5_i32
    APPX_PACKAGE_ARCHITECTURE_X64 = 9_i32
    APPX_PACKAGE_ARCHITECTURE_NEUTRAL = 11_i32
    APPX_PACKAGE_ARCHITECTURE_ARM64 = 12_i32
  end
  enum APPX_PACKAGE_ARCHITECTURE2
    APPX_PACKAGE_ARCHITECTURE2_X86 = 0_i32
    APPX_PACKAGE_ARCHITECTURE2_ARM = 5_i32
    APPX_PACKAGE_ARCHITECTURE2_X64 = 9_i32
    APPX_PACKAGE_ARCHITECTURE2_NEUTRAL = 11_i32
    APPX_PACKAGE_ARCHITECTURE2_ARM64 = 12_i32
    APPX_PACKAGE_ARCHITECTURE2_X86_ON_ARM64 = 14_i32
    APPX_PACKAGE_ARCHITECTURE2_UNKNOWN = 65535_i32
  end
  enum APPX_BUNDLE_PAYLOAD_PACKAGE_TYPE
    APPX_BUNDLE_PAYLOAD_PACKAGE_TYPE_APPLICATION = 0_i32
    APPX_BUNDLE_PAYLOAD_PACKAGE_TYPE_RESOURCE = 1_i32
  end
  enum DX_FEATURE_LEVEL
    DX_FEATURE_LEVEL_UNSPECIFIED = 0_i32
    DX_FEATURE_LEVEL_9 = 1_i32
    DX_FEATURE_LEVEL_10 = 2_i32
    DX_FEATURE_LEVEL_11 = 3_i32
  end
  enum APPX_CAPABILITY_CLASS_TYPE
    APPX_CAPABILITY_CLASS_DEFAULT = 0_i32
    APPX_CAPABILITY_CLASS_GENERAL = 1_i32
    APPX_CAPABILITY_CLASS_RESTRICTED = 2_i32
    APPX_CAPABILITY_CLASS_WINDOWS = 4_i32
    APPX_CAPABILITY_CLASS_ALL = 7_i32
    APPX_CAPABILITY_CLASS_CUSTOM = 8_i32
  end
  enum APPX_PACKAGING_CONTEXT_CHANGE_TYPE
    APPX_PACKAGING_CONTEXT_CHANGE_TYPE_START = 0_i32
    APPX_PACKAGING_CONTEXT_CHANGE_TYPE_CHANGE = 1_i32
    APPX_PACKAGING_CONTEXT_CHANGE_TYPE_DETAILS = 2_i32
    APPX_PACKAGING_CONTEXT_CHANGE_TYPE_END = 3_i32
  end
  @[Flags]
  enum APPX_ENCRYPTED_PACKAGE_OPTIONS
    APPX_ENCRYPTED_PACKAGE_OPTION_NONE = 0_i32
    APPX_ENCRYPTED_PACKAGE_OPTION_DIFFUSION = 1_i32
    APPX_ENCRYPTED_PACKAGE_OPTION_PAGE_HASHING = 2_i32
  end
  enum APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_OPTION
    APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_OPTION_APPEND_DELTA = 0_i32
  end
  @[Flags]
  enum APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_MANIFEST_OPTIONS
    APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_MANIFEST_OPTION_NONE = 0_i32
    APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_MANIFEST_OPTION_SKIP_VALIDATION = 1_i32
    APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_MANIFEST_OPTION_LOCALIZED = 2_i32
  end
  enum PackagePathType
    PackagePathType_Install = 0_i32
    PackagePathType_Mutable = 1_i32
    PackagePathType_Effective = 2_i32
    PackagePathType_MachineExternal = 3_i32
    PackagePathType_UserExternal = 4_i32
    PackagePathType_EffectiveExternal = 5_i32
  end
  enum PackageOrigin
    PackageOrigin_Unknown = 0_i32
    PackageOrigin_Unsigned = 1_i32
    PackageOrigin_Inbox = 2_i32
    PackageOrigin_Store = 3_i32
    PackageOrigin_DeveloperUnsigned = 4_i32
    PackageOrigin_DeveloperSigned = 5_i32
    PackageOrigin_LineOfBusiness = 6_i32
    PackageOrigin_SignedSBOM = 7_i32
  end
  enum PackageOrigin2
    PackageOrigin2_Unknown = 0_i32
    PackageOrigin2_Unsigned = 1_i32
    PackageOrigin2_Inbox = 2_i32
    PackageOrigin2_Store = 3_i32
    PackageOrigin2_DeveloperUnsigned = 4_i32
    PackageOrigin2_DeveloperSigned = 5_i32
    PackageOrigin2_LineOfBusiness = 6_i32
    PackageOrigin2_SignedSBOM = 7_i32
  end
  enum AppModelPackageFeature
    AppModelPackageFeature_SignedSBOM = 1_i32
  end
  @[Flags]
  enum CreatePackageDependencyOptions
    CreatePackageDependencyOptions_None = 0_i32
    CreatePackageDependencyOptions_DoNotVerifyDependencyResolution = 1_i32
    CreatePackageDependencyOptions_ScopeIsSystem = 2_i32
  end
  enum PackageDependencyLifetimeKind
    PackageDependencyLifetimeKind_Process = 0_i32
    PackageDependencyLifetimeKind_FilePath = 1_i32
    PackageDependencyLifetimeKind_RegistryKey = 2_i32
  end
  @[Flags]
  enum AddPackageDependencyOptions
    AddPackageDependencyOptions_None = 0_i32
    AddPackageDependencyOptions_PrependIfRankCollision = 1_i32
  end
  @[Flags]
  enum AddPackageDependencyOptions2
    AddPackageDependencyOptions2_None = 0_i32
    AddPackageDependencyOptions2_PrependIfRankCollision = 1_i32
    AddPackageDependencyOptions2_SpecifiedPackageFamilyOnly = 2_i32
  end
  @[Flags]
  enum PackageDependencyProcessorArchitectures
    PackageDependencyProcessorArchitectures_None = 0_i32
    PackageDependencyProcessorArchitectures_Neutral = 1_i32
    PackageDependencyProcessorArchitectures_X86 = 2_i32
    PackageDependencyProcessorArchitectures_X64 = 4_i32
    PackageDependencyProcessorArchitectures_Arm = 8_i32
    PackageDependencyProcessorArchitectures_Arm64 = 16_i32
    PackageDependencyProcessorArchitectures_X86A64 = 32_i32
  end
  enum AppPolicyLifecycleManagement
    AppPolicyLifecycleManagement_Unmanaged = 0_i32
    AppPolicyLifecycleManagement_Managed = 1_i32
  end
  enum AppPolicyWindowingModel
    AppPolicyWindowingModel_None = 0_i32
    AppPolicyWindowingModel_Universal = 1_i32
    AppPolicyWindowingModel_ClassicDesktop = 2_i32
    AppPolicyWindowingModel_ClassicPhone = 3_i32
  end
  enum AppPolicyMediaFoundationCodecLoading
    AppPolicyMediaFoundationCodecLoading_All = 0_i32
    AppPolicyMediaFoundationCodecLoading_InboxOnly = 1_i32
  end
  enum AppPolicyClrCompat
    AppPolicyClrCompat_Other = 0_i32
    AppPolicyClrCompat_ClassicDesktop = 1_i32
    AppPolicyClrCompat_Universal = 2_i32
    AppPolicyClrCompat_PackagedDesktop = 3_i32
  end
  enum AppPolicyThreadInitializationType
    AppPolicyThreadInitializationType_None = 0_i32
    AppPolicyThreadInitializationType_InitializeWinRT = 1_i32
  end
  enum AppPolicyShowDeveloperDiagnostic
    AppPolicyShowDeveloperDiagnostic_None = 0_i32
    AppPolicyShowDeveloperDiagnostic_ShowUI = 1_i32
  end
  enum AppPolicyProcessTerminationMethod
    AppPolicyProcessTerminationMethod_ExitProcess = 0_i32
    AppPolicyProcessTerminationMethod_TerminateProcess = 1_i32
  end
  enum AppPolicyCreateFileAccess
    AppPolicyCreateFileAccess_Full = 0_i32
    AppPolicyCreateFileAccess_Limited = 1_i32
  end
  enum PackageInfo3Type
    PackageInfo3Type_PackageInfoGeneration = 16_i32
  end

  {% if flag?(:x86_64) || flag?(:aarch64) %}
  @[Extern]
  @[Packed]
  struct PACKAGE_ID
    property reserved : UInt32
    property processorArchitecture : UInt32
    property version : Win32cr::Storage::Packaging::Appx::PACKAGE_VERSION
    property name : Win32cr::Foundation::PWSTR
    property publisher : Win32cr::Foundation::PWSTR
    property resourceId : Win32cr::Foundation::PWSTR
    property publisherId : Win32cr::Foundation::PWSTR
    def initialize(@reserved : UInt32, @processorArchitecture : UInt32, @version : Win32cr::Storage::Packaging::Appx::PACKAGE_VERSION, @name : Win32cr::Foundation::PWSTR, @publisher : Win32cr::Foundation::PWSTR, @resourceId : Win32cr::Foundation::PWSTR, @publisherId : Win32cr::Foundation::PWSTR)
    end
  end
  {% end %}

  {% if flag?(:x86_64) || flag?(:aarch64) %}
  @[Extern]
  @[Packed]
  struct PACKAGE_INFO
    property reserved : UInt32
    property flags : UInt32
    property path : Win32cr::Foundation::PWSTR
    property packageFullName : Win32cr::Foundation::PWSTR
    property packageFamilyName : Win32cr::Foundation::PWSTR
    property packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID
    def initialize(@reserved : UInt32, @flags : UInt32, @path : Win32cr::Foundation::PWSTR, @packageFullName : Win32cr::Foundation::PWSTR, @packageFamilyName : Win32cr::Foundation::PWSTR, @packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID)
    end
  end
  {% end %}

  @[Extern]
  struct APPX_PACKAGE_SETTINGS
    property forceZip32 : Win32cr::Foundation::BOOL
    property hashMethod : Void*
    def initialize(@forceZip32 : Win32cr::Foundation::BOOL, @hashMethod : Void*)
    end
  end

  @[Extern]
  struct APPX_PACKAGE_WRITER_PAYLOAD_STREAM
    property inputStream : Void*
    property fileName : Win32cr::Foundation::PWSTR
    property contentType : Win32cr::Foundation::PWSTR
    property compressionOption : Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION
    def initialize(@inputStream : Void*, @fileName : Win32cr::Foundation::PWSTR, @contentType : Win32cr::Foundation::PWSTR, @compressionOption : Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION)
    end
  end

  @[Extern]
  struct APPX_ENCRYPTED_PACKAGE_SETTINGS
    property keyLength : UInt32
    property encryptionAlgorithm : Win32cr::Foundation::PWSTR
    property useDiffusion : Win32cr::Foundation::BOOL
    property blockMapHashAlgorithm : Void*
    def initialize(@keyLength : UInt32, @encryptionAlgorithm : Win32cr::Foundation::PWSTR, @useDiffusion : Win32cr::Foundation::BOOL, @blockMapHashAlgorithm : Void*)
    end
  end

  @[Extern]
  struct APPX_ENCRYPTED_PACKAGE_SETTINGS2
    property keyLength : UInt32
    property encryptionAlgorithm : Win32cr::Foundation::PWSTR
    property blockMapHashAlgorithm : Void*
    property options : UInt32
    def initialize(@keyLength : UInt32, @encryptionAlgorithm : Win32cr::Foundation::PWSTR, @blockMapHashAlgorithm : Void*, @options : UInt32)
    end
  end

  @[Extern]
  struct APPX_KEY_INFO
    property keyLength : UInt32
    property keyIdLength : UInt32
    property key : UInt8*
    property keyId : UInt8*
    def initialize(@keyLength : UInt32, @keyIdLength : UInt32, @key : UInt8*, @keyId : UInt8*)
    end
  end

  @[Extern]
  struct APPX_ENCRYPTED_EXEMPTIONS
    property count : UInt32
    property plainTextFiles : Win32cr::Foundation::PWSTR*
    def initialize(@count : UInt32, @plainTextFiles : Win32cr::Foundation::PWSTR*)
    end
  end

  @[Extern]
  @[Packed]
  struct PACKAGE_VERSION
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property version : UInt64
    property anonymous : Anonymous_e__Struct_

      # Nested Type Anonymous_e__Struct_
      @[Extern]
      struct Anonymous_e__Struct_
    property revision : UInt16
    property build : UInt16
    property minor : UInt16
    property major : UInt16
    def initialize(@revision : UInt16, @build : UInt16, @minor : UInt16, @major : UInt16)
    end
      end

    def initialize(@version : UInt64, @anonymous : Anonymous_e__Struct_)
    end
    end

    def initialize(@anonymous : Anonymous_e__Union_)
    end
  end

  {% if flag?(:i386) %}
  @[Extern]
  struct PACKAGE_ID
    property reserved : UInt32
    property processorArchitecture : UInt32
    property version : Win32cr::Storage::Packaging::Appx::PACKAGE_VERSION
    property name : Win32cr::Foundation::PWSTR
    property publisher : Win32cr::Foundation::PWSTR
    property resourceId : Win32cr::Foundation::PWSTR
    property publisherId : Win32cr::Foundation::PWSTR
    def initialize(@reserved : UInt32, @processorArchitecture : UInt32, @version : Win32cr::Storage::Packaging::Appx::PACKAGE_VERSION, @name : Win32cr::Foundation::PWSTR, @publisher : Win32cr::Foundation::PWSTR, @resourceId : Win32cr::Foundation::PWSTR, @publisherId : Win32cr::Foundation::PWSTR)
    end
  end
  {% end %}

  @[Extern]
  struct PACKAGE_INFO_REFERENCE_
    property reserved : Void*
    def initialize(@reserved : Void*)
    end
  end

  {% if flag?(:i386) %}
  @[Extern]
  struct PACKAGE_INFO
    property reserved : UInt32
    property flags : UInt32
    property path : Win32cr::Foundation::PWSTR
    property packageFullName : Win32cr::Foundation::PWSTR
    property packageFamilyName : Win32cr::Foundation::PWSTR
    property packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID
    def initialize(@reserved : UInt32, @flags : UInt32, @path : Win32cr::Foundation::PWSTR, @packageFullName : Win32cr::Foundation::PWSTR, @packageFamilyName : Win32cr::Foundation::PWSTR, @packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID)
    end
  end
  {% end %}

  @[Extern]
  struct FindPackageDependencyCriteria
    property user : Win32cr::Security::PSID
    property scope_is_system : Win32cr::Foundation::BOOL
    property package_family_name : Win32cr::Foundation::PWSTR
    def initialize(@user : Win32cr::Security::PSID, @scope_is_system : Win32cr::Foundation::BOOL, @package_family_name : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct IAppxFactoryVtable
    getter query_interface : Proc(IAppxFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxFactory*, UInt32)
    getter release : Proc(IAppxFactory*, UInt32)
    getter create_package_writer : Proc(IAppxFactory*, Void*, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_SETTINGS*, Void**, Win32cr::Foundation::HRESULT)
    getter create_package_reader : Proc(IAppxFactory*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_manifest_reader : Proc(IAppxFactory*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_block_map_reader : Proc(IAppxFactory*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_validated_block_map_reader : Proc(IAppxFactory*, Void*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_package_writer, @create_package_reader, @create_manifest_reader, @create_block_map_reader, @create_validated_block_map_reader)
    end
  end

  @[Extern]
  struct IAppxFactory
    GUID = LibC::GUID.new(0xbeb94909_u32, 0xe451_u16, 0x438b_u16, StaticArray[0xb5_u8, 0xa7_u8, 0xd7_u8, 0x9e_u8, 0x76_u8, 0x7b_u8, 0x75_u8, 0xd8_u8])
    getter lpVtbl : IAppxFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_package_writer(this : IAppxFactory*, outputStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_SETTINGS*, packageWriter : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_package_writer.call(this, outputStream, settings, packageWriter)
    end
    def create_package_reader(this : IAppxFactory*, inputStream : Void*, packageReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_package_reader.call(this, inputStream, packageReader)
    end
    def create_manifest_reader(this : IAppxFactory*, inputStream : Void*, manifestReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_manifest_reader.call(this, inputStream, manifestReader)
    end
    def create_block_map_reader(this : IAppxFactory*, inputStream : Void*, blockMapReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_block_map_reader.call(this, inputStream, blockMapReader)
    end
    def create_validated_block_map_reader(this : IAppxFactory*, blockMapStream : Void*, signatureFileName : Win32cr::Foundation::PWSTR, blockMapReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_validated_block_map_reader.call(this, blockMapStream, signatureFileName, blockMapReader)
    end

  end

  @[Extern]
  struct IAppxFactory2Vtable
    getter query_interface : Proc(IAppxFactory2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxFactory2*, UInt32)
    getter release : Proc(IAppxFactory2*, UInt32)
    getter create_content_group_map_reader : Proc(IAppxFactory2*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_source_content_group_map_reader : Proc(IAppxFactory2*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_content_group_map_writer : Proc(IAppxFactory2*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_content_group_map_reader, @create_source_content_group_map_reader, @create_content_group_map_writer)
    end
  end

  @[Extern]
  struct IAppxFactory2
    GUID = LibC::GUID.new(0xf1346df2_u32, 0xc282_u16, 0x4e22_u16, StaticArray[0xb9_u8, 0x18_u8, 0x74_u8, 0x3a_u8, 0x92_u8, 0x9a_u8, 0x8d_u8, 0x55_u8])
    getter lpVtbl : IAppxFactory2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxFactory2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxFactory2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxFactory2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_content_group_map_reader(this : IAppxFactory2*, inputStream : Void*, contentGroupMapReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_content_group_map_reader.call(this, inputStream, contentGroupMapReader)
    end
    def create_source_content_group_map_reader(this : IAppxFactory2*, inputStream : Void*, reader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_source_content_group_map_reader.call(this, inputStream, reader)
    end
    def create_content_group_map_writer(this : IAppxFactory2*, stream : Void*, contentGroupMapWriter : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_content_group_map_writer.call(this, stream, contentGroupMapWriter)
    end

  end

  @[Extern]
  struct IAppxFactory3Vtable
    getter query_interface : Proc(IAppxFactory3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxFactory3*, UInt32)
    getter release : Proc(IAppxFactory3*, UInt32)
    getter create_package_reader2 : Proc(IAppxFactory3*, Void*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_manifest_reader2 : Proc(IAppxFactory3*, Void*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_app_installer_reader : Proc(IAppxFactory3*, Void*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_package_reader2, @create_manifest_reader2, @create_app_installer_reader)
    end
  end

  @[Extern]
  struct IAppxFactory3
    GUID = LibC::GUID.new(0x776b2c05_u32, 0xe21d_u16, 0x4e24_u16, StaticArray[0xba_u8, 0x1a_u8, 0xcd_u8, 0x52_u8, 0x9a_u8, 0x8b_u8, 0xfd_u8, 0xbb_u8])
    getter lpVtbl : IAppxFactory3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxFactory3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxFactory3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxFactory3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_package_reader2(this : IAppxFactory3*, inputStream : Void*, expectedDigest : Win32cr::Foundation::PWSTR, packageReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_package_reader2.call(this, inputStream, expectedDigest, packageReader)
    end
    def create_manifest_reader2(this : IAppxFactory3*, inputStream : Void*, expectedDigest : Win32cr::Foundation::PWSTR, manifestReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_manifest_reader2.call(this, inputStream, expectedDigest, manifestReader)
    end
    def create_app_installer_reader(this : IAppxFactory3*, inputStream : Void*, expectedDigest : Win32cr::Foundation::PWSTR, appInstallerReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_app_installer_reader.call(this, inputStream, expectedDigest, appInstallerReader)
    end

  end

  @[Extern]
  struct IAppxFactory4Vtable
    getter query_interface : Proc(IAppxFactory4*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxFactory4*, UInt32)
    getter release : Proc(IAppxFactory4*, UInt32)
    getter create_package_reader_from_source_uri : Proc(IAppxFactory4*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_package_reader_from_source_uri)
    end
  end

  @[Extern]
  struct IAppxFactory4
    GUID = LibC::GUID.new(0x92e50000_u32, 0x6934_u16, 0x4c8d_u16, StaticArray[0xb4_u8, 0x72_u8, 0x22_u8, 0x9d_u8, 0x43_u8, 0x1d_u8, 0xad_u8, 0xdf_u8])
    getter lpVtbl : IAppxFactory4Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxFactory4*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxFactory4*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxFactory4*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_package_reader_from_source_uri(this : IAppxFactory4*, uri : Win32cr::Foundation::PWSTR, expectedDigest : Win32cr::Foundation::PWSTR, packageReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_package_reader_from_source_uri.call(this, uri, expectedDigest, packageReader)
    end

  end

  @[Extern]
  struct IAppxPackageReaderVtable
    getter query_interface : Proc(IAppxPackageReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxPackageReader*, UInt32)
    getter release : Proc(IAppxPackageReader*, UInt32)
    getter get_block_map : Proc(IAppxPackageReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_footprint_file : Proc(IAppxPackageReader*, Win32cr::Storage::Packaging::Appx::APPX_FOOTPRINT_FILE_TYPE, Void**, Win32cr::Foundation::HRESULT)
    getter get_payload_file : Proc(IAppxPackageReader*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter get_payload_files : Proc(IAppxPackageReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_manifest : Proc(IAppxPackageReader*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_block_map, @get_footprint_file, @get_payload_file, @get_payload_files, @get_manifest)
    end
  end

  @[Extern]
  struct IAppxPackageReader
    GUID = LibC::GUID.new(0xb5c49650_u32, 0x99bc_u16, 0x481c_u16, StaticArray[0x9a_u8, 0x34_u8, 0x3d_u8, 0x53_u8, 0xa4_u8, 0x10_u8, 0x67_u8, 0x8_u8])
    getter lpVtbl : IAppxPackageReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxPackageReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxPackageReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxPackageReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_block_map(this : IAppxPackageReader*, blockMapReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_block_map.call(this, blockMapReader)
    end
    def get_footprint_file(this : IAppxPackageReader*, type__ : Win32cr::Storage::Packaging::Appx::APPX_FOOTPRINT_FILE_TYPE, file : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_footprint_file.call(this, type__, file)
    end
    def get_payload_file(this : IAppxPackageReader*, fileName : Win32cr::Foundation::PWSTR, file : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_payload_file.call(this, fileName, file)
    end
    def get_payload_files(this : IAppxPackageReader*, filesEnumerator : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_payload_files.call(this, filesEnumerator)
    end
    def get_manifest(this : IAppxPackageReader*, manifestReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_manifest.call(this, manifestReader)
    end

  end

  @[Extern]
  struct IAppxPackageWriterVtable
    getter query_interface : Proc(IAppxPackageWriter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxPackageWriter*, UInt32)
    getter release : Proc(IAppxPackageWriter*, UInt32)
    getter add_payload_file : Proc(IAppxPackageWriter*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION, Void*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IAppxPackageWriter*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_payload_file, @close)
    end
  end

  @[Extern]
  struct IAppxPackageWriter
    GUID = LibC::GUID.new(0x9099e33b_u32, 0x246f_u16, 0x41e4_u16, StaticArray[0x88_u8, 0x1a_u8, 0x0_u8, 0x8e_u8, 0xb6_u8, 0x13_u8, 0xf8_u8, 0x58_u8])
    getter lpVtbl : IAppxPackageWriterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxPackageWriter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxPackageWriter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxPackageWriter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_payload_file(this : IAppxPackageWriter*, fileName : Win32cr::Foundation::PWSTR, contentType : Win32cr::Foundation::PWSTR, compressionOption : Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION, inputStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_payload_file.call(this, fileName, contentType, compressionOption, inputStream)
    end
    def close(this : IAppxPackageWriter*, manifest : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this, manifest)
    end

  end

  @[Extern]
  struct IAppxPackageWriter2Vtable
    getter query_interface : Proc(IAppxPackageWriter2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxPackageWriter2*, UInt32)
    getter release : Proc(IAppxPackageWriter2*, UInt32)
    getter close : Proc(IAppxPackageWriter2*, Void*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @close)
    end
  end

  @[Extern]
  struct IAppxPackageWriter2
    GUID = LibC::GUID.new(0x2cf5c4fd_u32, 0xe54c_u16, 0x4ea5_u16, StaticArray[0xba_u8, 0x4e_u8, 0xf8_u8, 0xc4_u8, 0xb1_u8, 0x5_u8, 0xa8_u8, 0xc8_u8])
    getter lpVtbl : IAppxPackageWriter2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxPackageWriter2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxPackageWriter2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxPackageWriter2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def close(this : IAppxPackageWriter2*, manifest : Void*, contentGroupMap : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this, manifest, contentGroupMap)
    end

  end

  @[Extern]
  struct IAppxPackageWriter3Vtable
    getter query_interface : Proc(IAppxPackageWriter3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxPackageWriter3*, UInt32)
    getter release : Proc(IAppxPackageWriter3*, UInt32)
    getter add_payload_files : Proc(IAppxPackageWriter3*, UInt32, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_WRITER_PAYLOAD_STREAM*, UInt64, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_payload_files)
    end
  end

  @[Extern]
  struct IAppxPackageWriter3
    GUID = LibC::GUID.new(0xa83aacd3_u32, 0x41c0_u16, 0x4501_u16, StaticArray[0xb8_u8, 0xa3_u8, 0x74_u8, 0x16_u8, 0x4f_u8, 0x50_u8, 0xb2_u8, 0xfd_u8])
    getter lpVtbl : IAppxPackageWriter3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxPackageWriter3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxPackageWriter3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxPackageWriter3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_payload_files(this : IAppxPackageWriter3*, fileCount : UInt32, payloadFiles : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_WRITER_PAYLOAD_STREAM*, memoryLimit : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_payload_files.call(this, fileCount, payloadFiles, memoryLimit)
    end

  end

  @[Extern]
  struct IAppxFileVtable
    getter query_interface : Proc(IAppxFile*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxFile*, UInt32)
    getter release : Proc(IAppxFile*, UInt32)
    getter get_compression_option : Proc(IAppxFile*, Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION*, Win32cr::Foundation::HRESULT)
    getter get_content_type : Proc(IAppxFile*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_name : Proc(IAppxFile*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_size : Proc(IAppxFile*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_stream : Proc(IAppxFile*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_compression_option, @get_content_type, @get_name, @get_size, @get_stream)
    end
  end

  @[Extern]
  struct IAppxFile
    GUID = LibC::GUID.new(0x91df827b_u32, 0x94fd_u16, 0x468f_u16, StaticArray[0x82_u8, 0x7b_u8, 0x57_u8, 0xf4_u8, 0x1b_u8, 0x2f_u8, 0x6f_u8, 0x2e_u8])
    getter lpVtbl : IAppxFileVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxFile*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxFile*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxFile*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_compression_option(this : IAppxFile*, compressionOption : Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_compression_option.call(this, compressionOption)
    end
    def get_content_type(this : IAppxFile*, contentType : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_content_type.call(this, contentType)
    end
    def get_name(this : IAppxFile*, fileName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, fileName)
    end
    def get_size(this : IAppxFile*, size : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_size.call(this, size)
    end
    def get_stream(this : IAppxFile*, stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream.call(this, stream)
    end

  end

  @[Extern]
  struct IAppxFile2Vtable
    getter query_interface : Proc(IAppxFile2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxFile2*, UInt32)
    getter release : Proc(IAppxFile2*, UInt32)
    getter get_compression_option : Proc(IAppxFile2*, Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION*, Win32cr::Foundation::HRESULT)
    getter get_content_type : Proc(IAppxFile2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_name : Proc(IAppxFile2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_size : Proc(IAppxFile2*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_stream : Proc(IAppxFile2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_block_size : Proc(IAppxFile2*, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_compression_option, @get_content_type, @get_name, @get_size, @get_stream, @get_block_size)
    end
  end

  @[Extern]
  struct IAppxFile2
    GUID = LibC::GUID.new(0xc830b3c_u32, 0x40e9_u16, 0x11ee_u16, StaticArray[0xbe_u8, 0x56_u8, 0x2_u8, 0x42_u8, 0xac_u8, 0x12_u8, 0x0_u8, 0x2_u8])
    getter lpVtbl : IAppxFile2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxFile2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxFile2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxFile2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_compression_option(this : IAppxFile2*, compressionOption : Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_compression_option.call(this, compressionOption)
    end
    def get_content_type(this : IAppxFile2*, contentType : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_content_type.call(this, contentType)
    end
    def get_name(this : IAppxFile2*, fileName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, fileName)
    end
    def get_size(this : IAppxFile2*, size : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_size.call(this, size)
    end
    def get_stream(this : IAppxFile2*, stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream.call(this, stream)
    end
    def get_block_size(this : IAppxFile2*, blockSize : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_block_size.call(this, blockSize)
    end

  end

  @[Extern]
  struct IAppxFilesEnumeratorVtable
    getter query_interface : Proc(IAppxFilesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxFilesEnumerator*, UInt32)
    getter release : Proc(IAppxFilesEnumerator*, UInt32)
    getter get_current : Proc(IAppxFilesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxFilesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxFilesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxFilesEnumerator
    GUID = LibC::GUID.new(0xf007eeaf_u32, 0x9831_u16, 0x411c_u16, StaticArray[0x98_u8, 0x47_u8, 0x91_u8, 0x7c_u8, 0xdc_u8, 0x62_u8, 0xd1_u8, 0xfe_u8])
    getter lpVtbl : IAppxFilesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxFilesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxFilesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxFilesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxFilesEnumerator*, file : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, file)
    end
    def get_has_current(this : IAppxFilesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxFilesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxBlockMapReaderVtable
    getter query_interface : Proc(IAppxBlockMapReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBlockMapReader*, UInt32)
    getter release : Proc(IAppxBlockMapReader*, UInt32)
    getter get_file : Proc(IAppxBlockMapReader*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter get_files : Proc(IAppxBlockMapReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_hash_method : Proc(IAppxBlockMapReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_stream : Proc(IAppxBlockMapReader*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_file, @get_files, @get_hash_method, @get_stream)
    end
  end

  @[Extern]
  struct IAppxBlockMapReader
    GUID = LibC::GUID.new(0x5efec991_u32, 0xbca3_u16, 0x42d1_u16, StaticArray[0x9e_u8, 0xc2_u8, 0xe9_u8, 0x2d_u8, 0x60_u8, 0x9e_u8, 0xc2_u8, 0x2a_u8])
    getter lpVtbl : IAppxBlockMapReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBlockMapReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBlockMapReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBlockMapReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_file(this : IAppxBlockMapReader*, filename : Win32cr::Foundation::PWSTR, file : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_file.call(this, filename, file)
    end
    def get_files(this : IAppxBlockMapReader*, enumerator : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_files.call(this, enumerator)
    end
    def get_hash_method(this : IAppxBlockMapReader*, hashMethod : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hash_method.call(this, hashMethod)
    end
    def get_stream(this : IAppxBlockMapReader*, blockMapStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream.call(this, blockMapStream)
    end

  end

  @[Extern]
  struct IAppxBlockMapFileVtable
    getter query_interface : Proc(IAppxBlockMapFile*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBlockMapFile*, UInt32)
    getter release : Proc(IAppxBlockMapFile*, UInt32)
    getter get_blocks : Proc(IAppxBlockMapFile*, Void**, Win32cr::Foundation::HRESULT)
    getter get_local_file_header_size : Proc(IAppxBlockMapFile*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_name : Proc(IAppxBlockMapFile*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_uncompressed_size : Proc(IAppxBlockMapFile*, UInt64*, Win32cr::Foundation::HRESULT)
    getter validate_file_hash : Proc(IAppxBlockMapFile*, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_blocks, @get_local_file_header_size, @get_name, @get_uncompressed_size, @validate_file_hash)
    end
  end

  @[Extern]
  struct IAppxBlockMapFile
    GUID = LibC::GUID.new(0x277672ac_u32, 0x4f63_u16, 0x42c1_u16, StaticArray[0x8a_u8, 0xbc_u8, 0xbe_u8, 0xae_u8, 0x36_u8, 0x0_u8, 0xeb_u8, 0x59_u8])
    getter lpVtbl : IAppxBlockMapFileVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBlockMapFile*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBlockMapFile*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBlockMapFile*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_blocks(this : IAppxBlockMapFile*, blocks : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_blocks.call(this, blocks)
    end
    def get_local_file_header_size(this : IAppxBlockMapFile*, lfhSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_local_file_header_size.call(this, lfhSize)
    end
    def get_name(this : IAppxBlockMapFile*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_uncompressed_size(this : IAppxBlockMapFile*, size : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_uncompressed_size.call(this, size)
    end
    def validate_file_hash(this : IAppxBlockMapFile*, fileStream : Void*, isValid : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.validate_file_hash.call(this, fileStream, isValid)
    end

  end

  @[Extern]
  struct IAppxBlockMapFile2Vtable
    getter query_interface : Proc(IAppxBlockMapFile2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBlockMapFile2*, UInt32)
    getter release : Proc(IAppxBlockMapFile2*, UInt32)
    getter get_blocks : Proc(IAppxBlockMapFile2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_local_file_header_size : Proc(IAppxBlockMapFile2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_name : Proc(IAppxBlockMapFile2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_uncompressed_size : Proc(IAppxBlockMapFile2*, UInt64*, Win32cr::Foundation::HRESULT)
    getter validate_file_hash : Proc(IAppxBlockMapFile2*, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_block_size : Proc(IAppxBlockMapFile2*, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_blocks, @get_local_file_header_size, @get_name, @get_uncompressed_size, @validate_file_hash, @get_block_size)
    end
  end

  @[Extern]
  struct IAppxBlockMapFile2
    GUID = LibC::GUID.new(0x54785f78_u32, 0x40e9_u16, 0x11ee_u16, StaticArray[0xbe_u8, 0x56_u8, 0x2_u8, 0x42_u8, 0xac_u8, 0x12_u8, 0x0_u8, 0x2_u8])
    getter lpVtbl : IAppxBlockMapFile2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBlockMapFile2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBlockMapFile2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBlockMapFile2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_blocks(this : IAppxBlockMapFile2*, blocks : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_blocks.call(this, blocks)
    end
    def get_local_file_header_size(this : IAppxBlockMapFile2*, lfhSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_local_file_header_size.call(this, lfhSize)
    end
    def get_name(this : IAppxBlockMapFile2*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_uncompressed_size(this : IAppxBlockMapFile2*, size : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_uncompressed_size.call(this, size)
    end
    def validate_file_hash(this : IAppxBlockMapFile2*, fileStream : Void*, isValid : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.validate_file_hash.call(this, fileStream, isValid)
    end
    def get_block_size(this : IAppxBlockMapFile2*, blockSize : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_block_size.call(this, blockSize)
    end

  end

  @[Extern]
  struct IAppxBlockMapFilesEnumeratorVtable
    getter query_interface : Proc(IAppxBlockMapFilesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBlockMapFilesEnumerator*, UInt32)
    getter release : Proc(IAppxBlockMapFilesEnumerator*, UInt32)
    getter get_current : Proc(IAppxBlockMapFilesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxBlockMapFilesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxBlockMapFilesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxBlockMapFilesEnumerator
    GUID = LibC::GUID.new(0x2b856a2_u32, 0x4262_u16, 0x4070_u16, StaticArray[0xba_u8, 0xcb_u8, 0x1a_u8, 0x8c_u8, 0xbb_u8, 0xc4_u8, 0x23_u8, 0x5_u8])
    getter lpVtbl : IAppxBlockMapFilesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBlockMapFilesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBlockMapFilesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBlockMapFilesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxBlockMapFilesEnumerator*, file : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, file)
    end
    def get_has_current(this : IAppxBlockMapFilesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxBlockMapFilesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasCurrent)
    end

  end

  @[Extern]
  struct IAppxBlockMapBlockVtable
    getter query_interface : Proc(IAppxBlockMapBlock*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBlockMapBlock*, UInt32)
    getter release : Proc(IAppxBlockMapBlock*, UInt32)
    getter get_hash : Proc(IAppxBlockMapBlock*, UInt32*, UInt8**, Win32cr::Foundation::HRESULT)
    getter get_compressed_size : Proc(IAppxBlockMapBlock*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_hash, @get_compressed_size)
    end
  end

  @[Extern]
  struct IAppxBlockMapBlock
    GUID = LibC::GUID.new(0x75cf3930_u32, 0x3244_u16, 0x4fe0_u16, StaticArray[0xa8_u8, 0xc8_u8, 0xe0_u8, 0xbc_u8, 0xb2_u8, 0x70_u8, 0xb8_u8, 0x89_u8])
    getter lpVtbl : IAppxBlockMapBlockVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBlockMapBlock*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBlockMapBlock*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBlockMapBlock*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_hash(this : IAppxBlockMapBlock*, bufferSize : UInt32*, buffer : UInt8**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_hash.call(this, bufferSize, buffer)
    end
    def get_compressed_size(this : IAppxBlockMapBlock*, size : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_compressed_size.call(this, size)
    end

  end

  @[Extern]
  struct IAppxBlockMapBlocksEnumeratorVtable
    getter query_interface : Proc(IAppxBlockMapBlocksEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBlockMapBlocksEnumerator*, UInt32)
    getter release : Proc(IAppxBlockMapBlocksEnumerator*, UInt32)
    getter get_current : Proc(IAppxBlockMapBlocksEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxBlockMapBlocksEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxBlockMapBlocksEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxBlockMapBlocksEnumerator
    GUID = LibC::GUID.new(0x6b429b5b_u32, 0x36ef_u16, 0x479e_u16, StaticArray[0xb9_u8, 0xeb_u8, 0xc_u8, 0x14_u8, 0x82_u8, 0xb4_u8, 0x9e_u8, 0x16_u8])
    getter lpVtbl : IAppxBlockMapBlocksEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBlockMapBlocksEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBlockMapBlocksEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBlockMapBlocksEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxBlockMapBlocksEnumerator*, block : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, block)
    end
    def get_has_current(this : IAppxBlockMapBlocksEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxBlockMapBlocksEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestReaderVtable
    getter query_interface : Proc(IAppxManifestReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestReader*, UInt32)
    getter release : Proc(IAppxManifestReader*, UInt32)
    getter get_package_id : Proc(IAppxManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_properties : Proc(IAppxManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_package_dependencies : Proc(IAppxManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_capabilities : Proc(IAppxManifestReader*, Win32cr::Storage::Packaging::Appx::APPX_CAPABILITIES*, Win32cr::Foundation::HRESULT)
    getter get_resources : Proc(IAppxManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_device_capabilities : Proc(IAppxManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_prerequisite : Proc(IAppxManifestReader*, Win32cr::Foundation::PWSTR, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_applications : Proc(IAppxManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_stream : Proc(IAppxManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_package_id, @get_properties, @get_package_dependencies, @get_capabilities, @get_resources, @get_device_capabilities, @get_prerequisite, @get_applications, @get_stream)
    end
  end

  @[Extern]
  struct IAppxManifestReader
    GUID = LibC::GUID.new(0x4e1bd148_u32, 0x55a0_u16, 0x4480_u16, StaticArray[0xa3_u8, 0xd1_u8, 0x15_u8, 0x54_u8, 0x47_u8, 0x10_u8, 0x63_u8, 0x7c_u8])
    getter lpVtbl : IAppxManifestReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_package_id(this : IAppxManifestReader*, packageId : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_id.call(this, packageId)
    end
    def get_properties(this : IAppxManifestReader*, packageProperties : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_properties.call(this, packageProperties)
    end
    def get_package_dependencies(this : IAppxManifestReader*, dependencies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_dependencies.call(this, dependencies)
    end
    def get_capabilities(this : IAppxManifestReader*, capabilities : Win32cr::Storage::Packaging::Appx::APPX_CAPABILITIES*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capabilities.call(this, capabilities)
    end
    def get_resources(this : IAppxManifestReader*, resources : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resources.call(this, resources)
    end
    def get_device_capabilities(this : IAppxManifestReader*, deviceCapabilities : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_device_capabilities.call(this, deviceCapabilities)
    end
    def get_prerequisite(this : IAppxManifestReader*, name : Win32cr::Foundation::PWSTR, value : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prerequisite.call(this, name, value)
    end
    def get_applications(this : IAppxManifestReader*, applications : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_applications.call(this, applications)
    end
    def get_stream(this : IAppxManifestReader*, manifestStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream.call(this, manifestStream)
    end

  end

  @[Extern]
  struct IAppxManifestReader2Vtable
    getter query_interface : Proc(IAppxManifestReader2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestReader2*, UInt32)
    getter release : Proc(IAppxManifestReader2*, UInt32)
    getter get_package_id : Proc(IAppxManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_properties : Proc(IAppxManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_package_dependencies : Proc(IAppxManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_capabilities : Proc(IAppxManifestReader2*, Win32cr::Storage::Packaging::Appx::APPX_CAPABILITIES*, Win32cr::Foundation::HRESULT)
    getter get_resources : Proc(IAppxManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_device_capabilities : Proc(IAppxManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_prerequisite : Proc(IAppxManifestReader2*, Win32cr::Foundation::PWSTR, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_applications : Proc(IAppxManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_stream : Proc(IAppxManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    getter get_qualified_resources : Proc(IAppxManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_package_id, @get_properties, @get_package_dependencies, @get_capabilities, @get_resources, @get_device_capabilities, @get_prerequisite, @get_applications, @get_stream, @get_qualified_resources)
    end
  end

  @[Extern]
  struct IAppxManifestReader2
    GUID = LibC::GUID.new(0xd06f67bc_u32, 0xb31d_u16, 0x4eba_u16, StaticArray[0xa8_u8, 0xaf_u8, 0x63_u8, 0x8e_u8, 0x73_u8, 0xe7_u8, 0x7b_u8, 0x4d_u8])
    getter lpVtbl : IAppxManifestReader2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestReader2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestReader2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestReader2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_package_id(this : IAppxManifestReader2*, packageId : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_id.call(this, packageId)
    end
    def get_properties(this : IAppxManifestReader2*, packageProperties : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_properties.call(this, packageProperties)
    end
    def get_package_dependencies(this : IAppxManifestReader2*, dependencies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_dependencies.call(this, dependencies)
    end
    def get_capabilities(this : IAppxManifestReader2*, capabilities : Win32cr::Storage::Packaging::Appx::APPX_CAPABILITIES*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capabilities.call(this, capabilities)
    end
    def get_resources(this : IAppxManifestReader2*, resources : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resources.call(this, resources)
    end
    def get_device_capabilities(this : IAppxManifestReader2*, deviceCapabilities : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_device_capabilities.call(this, deviceCapabilities)
    end
    def get_prerequisite(this : IAppxManifestReader2*, name : Win32cr::Foundation::PWSTR, value : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prerequisite.call(this, name, value)
    end
    def get_applications(this : IAppxManifestReader2*, applications : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_applications.call(this, applications)
    end
    def get_stream(this : IAppxManifestReader2*, manifestStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream.call(this, manifestStream)
    end
    def get_qualified_resources(this : IAppxManifestReader2*, resources : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_qualified_resources.call(this, resources)
    end

  end

  @[Extern]
  struct IAppxManifestReader3Vtable
    getter query_interface : Proc(IAppxManifestReader3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestReader3*, UInt32)
    getter release : Proc(IAppxManifestReader3*, UInt32)
    getter get_package_id : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    getter get_properties : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    getter get_package_dependencies : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    getter get_capabilities : Proc(IAppxManifestReader3*, Win32cr::Storage::Packaging::Appx::APPX_CAPABILITIES*, Win32cr::Foundation::HRESULT)
    getter get_resources : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    getter get_device_capabilities : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    getter get_prerequisite : Proc(IAppxManifestReader3*, Win32cr::Foundation::PWSTR, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_applications : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    getter get_stream : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    getter get_qualified_resources : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    getter get_capabilities_by_capability_class : Proc(IAppxManifestReader3*, Win32cr::Storage::Packaging::Appx::APPX_CAPABILITY_CLASS_TYPE, Void**, Win32cr::Foundation::HRESULT)
    getter get_target_device_families : Proc(IAppxManifestReader3*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_package_id, @get_properties, @get_package_dependencies, @get_capabilities, @get_resources, @get_device_capabilities, @get_prerequisite, @get_applications, @get_stream, @get_qualified_resources, @get_capabilities_by_capability_class, @get_target_device_families)
    end
  end

  @[Extern]
  struct IAppxManifestReader3
    GUID = LibC::GUID.new(0xc43825ab_u32, 0x69b7_u16, 0x400a_u16, StaticArray[0x97_u8, 0x9_u8, 0xcc_u8, 0x37_u8, 0xf5_u8, 0xa7_u8, 0x2d_u8, 0x24_u8])
    getter lpVtbl : IAppxManifestReader3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestReader3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestReader3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestReader3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_package_id(this : IAppxManifestReader3*, packageId : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_id.call(this, packageId)
    end
    def get_properties(this : IAppxManifestReader3*, packageProperties : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_properties.call(this, packageProperties)
    end
    def get_package_dependencies(this : IAppxManifestReader3*, dependencies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_dependencies.call(this, dependencies)
    end
    def get_capabilities(this : IAppxManifestReader3*, capabilities : Win32cr::Storage::Packaging::Appx::APPX_CAPABILITIES*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capabilities.call(this, capabilities)
    end
    def get_resources(this : IAppxManifestReader3*, resources : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resources.call(this, resources)
    end
    def get_device_capabilities(this : IAppxManifestReader3*, deviceCapabilities : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_device_capabilities.call(this, deviceCapabilities)
    end
    def get_prerequisite(this : IAppxManifestReader3*, name : Win32cr::Foundation::PWSTR, value : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prerequisite.call(this, name, value)
    end
    def get_applications(this : IAppxManifestReader3*, applications : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_applications.call(this, applications)
    end
    def get_stream(this : IAppxManifestReader3*, manifestStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream.call(this, manifestStream)
    end
    def get_qualified_resources(this : IAppxManifestReader3*, resources : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_qualified_resources.call(this, resources)
    end
    def get_capabilities_by_capability_class(this : IAppxManifestReader3*, capabilityClass : Win32cr::Storage::Packaging::Appx::APPX_CAPABILITY_CLASS_TYPE, capabilities : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capabilities_by_capability_class.call(this, capabilityClass, capabilities)
    end
    def get_target_device_families(this : IAppxManifestReader3*, targetDeviceFamilies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_target_device_families.call(this, targetDeviceFamilies)
    end

  end

  @[Extern]
  struct IAppxManifestReader4Vtable
    getter query_interface : Proc(IAppxManifestReader4*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestReader4*, UInt32)
    getter release : Proc(IAppxManifestReader4*, UInt32)
    getter get_package_id : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_properties : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_package_dependencies : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_capabilities : Proc(IAppxManifestReader4*, Win32cr::Storage::Packaging::Appx::APPX_CAPABILITIES*, Win32cr::Foundation::HRESULT)
    getter get_resources : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_device_capabilities : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_prerequisite : Proc(IAppxManifestReader4*, Win32cr::Foundation::PWSTR, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_applications : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_stream : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_qualified_resources : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_capabilities_by_capability_class : Proc(IAppxManifestReader4*, Win32cr::Storage::Packaging::Appx::APPX_CAPABILITY_CLASS_TYPE, Void**, Win32cr::Foundation::HRESULT)
    getter get_target_device_families : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    getter get_optional_package_info : Proc(IAppxManifestReader4*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_package_id, @get_properties, @get_package_dependencies, @get_capabilities, @get_resources, @get_device_capabilities, @get_prerequisite, @get_applications, @get_stream, @get_qualified_resources, @get_capabilities_by_capability_class, @get_target_device_families, @get_optional_package_info)
    end
  end

  @[Extern]
  struct IAppxManifestReader4
    GUID = LibC::GUID.new(0x4579bb7c_u32, 0x741d_u16, 0x4161_u16, StaticArray[0xb5_u8, 0xa1_u8, 0x47_u8, 0xbd_u8, 0x3b_u8, 0x78_u8, 0xad_u8, 0x9b_u8])
    getter lpVtbl : IAppxManifestReader4Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestReader4*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestReader4*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestReader4*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_package_id(this : IAppxManifestReader4*, packageId : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_id.call(this, packageId)
    end
    def get_properties(this : IAppxManifestReader4*, packageProperties : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_properties.call(this, packageProperties)
    end
    def get_package_dependencies(this : IAppxManifestReader4*, dependencies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_dependencies.call(this, dependencies)
    end
    def get_capabilities(this : IAppxManifestReader4*, capabilities : Win32cr::Storage::Packaging::Appx::APPX_CAPABILITIES*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capabilities.call(this, capabilities)
    end
    def get_resources(this : IAppxManifestReader4*, resources : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resources.call(this, resources)
    end
    def get_device_capabilities(this : IAppxManifestReader4*, deviceCapabilities : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_device_capabilities.call(this, deviceCapabilities)
    end
    def get_prerequisite(this : IAppxManifestReader4*, name : Win32cr::Foundation::PWSTR, value : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_prerequisite.call(this, name, value)
    end
    def get_applications(this : IAppxManifestReader4*, applications : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_applications.call(this, applications)
    end
    def get_stream(this : IAppxManifestReader4*, manifestStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream.call(this, manifestStream)
    end
    def get_qualified_resources(this : IAppxManifestReader4*, resources : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_qualified_resources.call(this, resources)
    end
    def get_capabilities_by_capability_class(this : IAppxManifestReader4*, capabilityClass : Win32cr::Storage::Packaging::Appx::APPX_CAPABILITY_CLASS_TYPE, capabilities : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capabilities_by_capability_class.call(this, capabilityClass, capabilities)
    end
    def get_target_device_families(this : IAppxManifestReader4*, targetDeviceFamilies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_target_device_families.call(this, targetDeviceFamilies)
    end
    def get_optional_package_info(this : IAppxManifestReader4*, optionalPackageInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_optional_package_info.call(this, optionalPackageInfo)
    end

  end

  @[Extern]
  struct IAppxManifestReader5Vtable
    getter query_interface : Proc(IAppxManifestReader5*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestReader5*, UInt32)
    getter release : Proc(IAppxManifestReader5*, UInt32)
    getter get_main_package_dependencies : Proc(IAppxManifestReader5*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_main_package_dependencies)
    end
  end

  @[Extern]
  struct IAppxManifestReader5
    GUID = LibC::GUID.new(0x8d7ae132_u32, 0xa690_u16, 0x4c00_u16, StaticArray[0xb7_u8, 0x5a_u8, 0x6a_u8, 0xae_u8, 0x1f_u8, 0xea_u8, 0xac_u8, 0x80_u8])
    getter lpVtbl : IAppxManifestReader5Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestReader5*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestReader5*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestReader5*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_main_package_dependencies(this : IAppxManifestReader5*, mainPackageDependencies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_main_package_dependencies.call(this, mainPackageDependencies)
    end

  end

  @[Extern]
  struct IAppxManifestReader6Vtable
    getter query_interface : Proc(IAppxManifestReader6*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestReader6*, UInt32)
    getter release : Proc(IAppxManifestReader6*, UInt32)
    getter get_is_non_qualified_resource_package : Proc(IAppxManifestReader6*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_is_non_qualified_resource_package)
    end
  end

  @[Extern]
  struct IAppxManifestReader6
    GUID = LibC::GUID.new(0x34deaca4_u32, 0xd3c0_u16, 0x4e3e_u16, StaticArray[0xb3_u8, 0x12_u8, 0xe4_u8, 0x26_u8, 0x25_u8, 0xe3_u8, 0x80_u8, 0x7e_u8])
    getter lpVtbl : IAppxManifestReader6Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestReader6*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestReader6*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestReader6*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_is_non_qualified_resource_package(this : IAppxManifestReader6*, isNonQualifiedResourcePackage : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_is_non_qualified_resource_package.call(this, isNonQualifiedResourcePackage)
    end

  end

  @[Extern]
  struct IAppxManifestReader7Vtable
    getter query_interface : Proc(IAppxManifestReader7*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestReader7*, UInt32)
    getter release : Proc(IAppxManifestReader7*, UInt32)
    getter get_driver_dependencies : Proc(IAppxManifestReader7*, Void**, Win32cr::Foundation::HRESULT)
    getter get_os_package_dependencies : Proc(IAppxManifestReader7*, Void**, Win32cr::Foundation::HRESULT)
    getter get_host_runtime_dependencies : Proc(IAppxManifestReader7*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_driver_dependencies, @get_os_package_dependencies, @get_host_runtime_dependencies)
    end
  end

  @[Extern]
  struct IAppxManifestReader7
    GUID = LibC::GUID.new(0x8efe6f27_u32, 0xce0_u16, 0x4988_u16, StaticArray[0xb3_u8, 0x2d_u8, 0x73_u8, 0x8e_u8, 0xb6_u8, 0x3d_u8, 0xb3_u8, 0xb7_u8])
    getter lpVtbl : IAppxManifestReader7Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestReader7*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestReader7*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestReader7*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_driver_dependencies(this : IAppxManifestReader7*, driverDependencies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_driver_dependencies.call(this, driverDependencies)
    end
    def get_os_package_dependencies(this : IAppxManifestReader7*, osPackageDependencies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_os_package_dependencies.call(this, osPackageDependencies)
    end
    def get_host_runtime_dependencies(this : IAppxManifestReader7*, hostRuntimeDependencies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_host_runtime_dependencies.call(this, hostRuntimeDependencies)
    end

  end

  @[Extern]
  struct IAppxManifestDriverDependenciesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestDriverDependenciesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestDriverDependenciesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestDriverDependenciesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestDriverDependenciesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestDriverDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestDriverDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestDriverDependenciesEnumerator
    GUID = LibC::GUID.new(0xfe039db2_u32, 0x467f_u16, 0x4755_u16, StaticArray[0x84_u8, 0x4_u8, 0x8f_u8, 0x5e_u8, 0xb6_u8, 0x86_u8, 0x5b_u8, 0x33_u8])
    getter lpVtbl : IAppxManifestDriverDependenciesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestDriverDependenciesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestDriverDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestDriverDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestDriverDependenciesEnumerator*, driverDependency : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, driverDependency)
    end
    def get_has_current(this : IAppxManifestDriverDependenciesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestDriverDependenciesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestDriverDependencyVtable
    getter query_interface : Proc(IAppxManifestDriverDependency*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestDriverDependency*, UInt32)
    getter release : Proc(IAppxManifestDriverDependency*, UInt32)
    getter get_driver_constraints : Proc(IAppxManifestDriverDependency*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_driver_constraints)
    end
  end

  @[Extern]
  struct IAppxManifestDriverDependency
    GUID = LibC::GUID.new(0x1210cb94_u32, 0x5a92_u16, 0x4602_u16, StaticArray[0xbe_u8, 0x24_u8, 0x79_u8, 0xf3_u8, 0x18_u8, 0xaf_u8, 0x4a_u8, 0xf9_u8])
    getter lpVtbl : IAppxManifestDriverDependencyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestDriverDependency*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestDriverDependency*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestDriverDependency*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_driver_constraints(this : IAppxManifestDriverDependency*, driverConstraints : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_driver_constraints.call(this, driverConstraints)
    end

  end

  @[Extern]
  struct IAppxManifestDriverConstraintsEnumeratorVtable
    getter query_interface : Proc(IAppxManifestDriverConstraintsEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestDriverConstraintsEnumerator*, UInt32)
    getter release : Proc(IAppxManifestDriverConstraintsEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestDriverConstraintsEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestDriverConstraintsEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestDriverConstraintsEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestDriverConstraintsEnumerator
    GUID = LibC::GUID.new(0xd402b2d1_u32, 0xf600_u16, 0x49e0_u16, StaticArray[0x95_u8, 0xe6_u8, 0x97_u8, 0x5d_u8, 0x8d_u8, 0xa1_u8, 0x3d_u8, 0x89_u8])
    getter lpVtbl : IAppxManifestDriverConstraintsEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestDriverConstraintsEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestDriverConstraintsEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestDriverConstraintsEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestDriverConstraintsEnumerator*, driverConstraint : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, driverConstraint)
    end
    def get_has_current(this : IAppxManifestDriverConstraintsEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestDriverConstraintsEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestDriverConstraintVtable
    getter query_interface : Proc(IAppxManifestDriverConstraint*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestDriverConstraint*, UInt32)
    getter release : Proc(IAppxManifestDriverConstraint*, UInt32)
    getter get_name : Proc(IAppxManifestDriverConstraint*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_min_version : Proc(IAppxManifestDriverConstraint*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_min_date : Proc(IAppxManifestDriverConstraint*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_min_version, @get_min_date)
    end
  end

  @[Extern]
  struct IAppxManifestDriverConstraint
    GUID = LibC::GUID.new(0xc031bee4_u32, 0xbbcc_u16, 0x48ea_u16, StaticArray[0xa2_u8, 0x37_u8, 0xc3_u8, 0x40_u8, 0x45_u8, 0xc8_u8, 0xa_u8, 0x7_u8])
    getter lpVtbl : IAppxManifestDriverConstraintVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestDriverConstraint*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestDriverConstraint*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestDriverConstraint*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestDriverConstraint*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_min_version(this : IAppxManifestDriverConstraint*, minVersion : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_min_version.call(this, minVersion)
    end
    def get_min_date(this : IAppxManifestDriverConstraint*, minDate : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_min_date.call(this, minDate)
    end

  end

  @[Extern]
  struct IAppxManifestOSPackageDependenciesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestOSPackageDependenciesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestOSPackageDependenciesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestOSPackageDependenciesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestOSPackageDependenciesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestOSPackageDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestOSPackageDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestOSPackageDependenciesEnumerator
    GUID = LibC::GUID.new(0xb84e2fc3_u32, 0xf8ec_u16, 0x4bc1_u16, StaticArray[0x8a_u8, 0xe2_u8, 0x15_u8, 0x63_u8, 0x46_u8, 0xf5_u8, 0xff_u8, 0xea_u8])
    getter lpVtbl : IAppxManifestOSPackageDependenciesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestOSPackageDependenciesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestOSPackageDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestOSPackageDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestOSPackageDependenciesEnumerator*, osPackageDependency : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, osPackageDependency)
    end
    def get_has_current(this : IAppxManifestOSPackageDependenciesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestOSPackageDependenciesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestOSPackageDependencyVtable
    getter query_interface : Proc(IAppxManifestOSPackageDependency*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestOSPackageDependency*, UInt32)
    getter release : Proc(IAppxManifestOSPackageDependency*, UInt32)
    getter get_name : Proc(IAppxManifestOSPackageDependency*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_version : Proc(IAppxManifestOSPackageDependency*, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_version)
    end
  end

  @[Extern]
  struct IAppxManifestOSPackageDependency
    GUID = LibC::GUID.new(0x154995ee_u32, 0x54a6_u16, 0x4f14_u16, StaticArray[0xac_u8, 0x97_u8, 0xd8_u8, 0xcf_u8, 0x5_u8, 0x19_u8, 0x64_u8, 0x4b_u8])
    getter lpVtbl : IAppxManifestOSPackageDependencyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestOSPackageDependency*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestOSPackageDependency*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestOSPackageDependency*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestOSPackageDependency*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_version(this : IAppxManifestOSPackageDependency*, version : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_version.call(this, version)
    end

  end

  @[Extern]
  struct IAppxManifestHostRuntimeDependenciesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestHostRuntimeDependenciesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestHostRuntimeDependenciesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestHostRuntimeDependenciesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestHostRuntimeDependenciesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestHostRuntimeDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestHostRuntimeDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestHostRuntimeDependenciesEnumerator
    GUID = LibC::GUID.new(0x6427a646_u32, 0x7f49_u16, 0x433e_u16, StaticArray[0xb1_u8, 0xa6_u8, 0xd_u8, 0xa3_u8, 0x9_u8, 0xf6_u8, 0x88_u8, 0x5a_u8])
    getter lpVtbl : IAppxManifestHostRuntimeDependenciesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestHostRuntimeDependenciesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestHostRuntimeDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestHostRuntimeDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestHostRuntimeDependenciesEnumerator*, hostRuntimeDependency : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, hostRuntimeDependency)
    end
    def get_has_current(this : IAppxManifestHostRuntimeDependenciesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestHostRuntimeDependenciesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestHostRuntimeDependencyVtable
    getter query_interface : Proc(IAppxManifestHostRuntimeDependency*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestHostRuntimeDependency*, UInt32)
    getter release : Proc(IAppxManifestHostRuntimeDependency*, UInt32)
    getter get_name : Proc(IAppxManifestHostRuntimeDependency*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_publisher : Proc(IAppxManifestHostRuntimeDependency*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_min_version : Proc(IAppxManifestHostRuntimeDependency*, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_publisher, @get_min_version)
    end
  end

  @[Extern]
  struct IAppxManifestHostRuntimeDependency
    GUID = LibC::GUID.new(0x3455d234_u32, 0x8414_u16, 0x410d_u16, StaticArray[0x95_u8, 0xc7_u8, 0x7b_u8, 0x35_u8, 0x25_u8, 0x5b_u8, 0x83_u8, 0x91_u8])
    getter lpVtbl : IAppxManifestHostRuntimeDependencyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestHostRuntimeDependency*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestHostRuntimeDependency*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestHostRuntimeDependency*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestHostRuntimeDependency*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_publisher(this : IAppxManifestHostRuntimeDependency*, publisher : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_publisher.call(this, publisher)
    end
    def get_min_version(this : IAppxManifestHostRuntimeDependency*, minVersion : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_min_version.call(this, minVersion)
    end

  end

  @[Extern]
  struct IAppxManifestHostRuntimeDependency2Vtable
    getter query_interface : Proc(IAppxManifestHostRuntimeDependency2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestHostRuntimeDependency2*, UInt32)
    getter release : Proc(IAppxManifestHostRuntimeDependency2*, UInt32)
    getter get_package_family_name : Proc(IAppxManifestHostRuntimeDependency2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_package_family_name)
    end
  end

  @[Extern]
  struct IAppxManifestHostRuntimeDependency2
    GUID = LibC::GUID.new(0xc26f23a8_u32, 0xee10_u16, 0x4ad6_u16, StaticArray[0xb8_u8, 0x98_u8, 0x2b_u8, 0x4d_u8, 0x7a_u8, 0xeb_u8, 0xfe_u8, 0x6a_u8])
    getter lpVtbl : IAppxManifestHostRuntimeDependency2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestHostRuntimeDependency2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestHostRuntimeDependency2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestHostRuntimeDependency2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_package_family_name(this : IAppxManifestHostRuntimeDependency2*, packageFamilyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_family_name.call(this, packageFamilyName)
    end

  end

  @[Extern]
  struct IAppxManifestOptionalPackageInfoVtable
    getter query_interface : Proc(IAppxManifestOptionalPackageInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestOptionalPackageInfo*, UInt32)
    getter release : Proc(IAppxManifestOptionalPackageInfo*, UInt32)
    getter get_is_optional_package : Proc(IAppxManifestOptionalPackageInfo*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_main_package_name : Proc(IAppxManifestOptionalPackageInfo*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_is_optional_package, @get_main_package_name)
    end
  end

  @[Extern]
  struct IAppxManifestOptionalPackageInfo
    GUID = LibC::GUID.new(0x2634847d_u32, 0x5b5d_u16, 0x4fe5_u16, StaticArray[0xa2_u8, 0x43_u8, 0x0_u8, 0x2f_u8, 0xf9_u8, 0x5e_u8, 0xdc_u8, 0x7e_u8])
    getter lpVtbl : IAppxManifestOptionalPackageInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestOptionalPackageInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestOptionalPackageInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestOptionalPackageInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_is_optional_package(this : IAppxManifestOptionalPackageInfo*, isOptionalPackage : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_is_optional_package.call(this, isOptionalPackage)
    end
    def get_main_package_name(this : IAppxManifestOptionalPackageInfo*, mainPackageName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_main_package_name.call(this, mainPackageName)
    end

  end

  @[Extern]
  struct IAppxManifestMainPackageDependenciesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestMainPackageDependenciesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestMainPackageDependenciesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestMainPackageDependenciesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestMainPackageDependenciesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestMainPackageDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestMainPackageDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestMainPackageDependenciesEnumerator
    GUID = LibC::GUID.new(0xa99c4f00_u32, 0x51d2_u16, 0x4f0f_u16, StaticArray[0xba_u8, 0x46_u8, 0x7e_u8, 0xd5_u8, 0x25_u8, 0x5e_u8, 0xbd_u8, 0xff_u8])
    getter lpVtbl : IAppxManifestMainPackageDependenciesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestMainPackageDependenciesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestMainPackageDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestMainPackageDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestMainPackageDependenciesEnumerator*, mainPackageDependency : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, mainPackageDependency)
    end
    def get_has_current(this : IAppxManifestMainPackageDependenciesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestMainPackageDependenciesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestMainPackageDependencyVtable
    getter query_interface : Proc(IAppxManifestMainPackageDependency*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestMainPackageDependency*, UInt32)
    getter release : Proc(IAppxManifestMainPackageDependency*, UInt32)
    getter get_name : Proc(IAppxManifestMainPackageDependency*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_publisher : Proc(IAppxManifestMainPackageDependency*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_package_family_name : Proc(IAppxManifestMainPackageDependency*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_publisher, @get_package_family_name)
    end
  end

  @[Extern]
  struct IAppxManifestMainPackageDependency
    GUID = LibC::GUID.new(0x5d0611c_u32, 0xbc29_u16, 0x46d5_u16, StaticArray[0x97_u8, 0xe2_u8, 0x84_u8, 0xb9_u8, 0xc7_u8, 0x9b_u8, 0xd8_u8, 0xae_u8])
    getter lpVtbl : IAppxManifestMainPackageDependencyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestMainPackageDependency*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestMainPackageDependency*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestMainPackageDependency*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestMainPackageDependency*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_publisher(this : IAppxManifestMainPackageDependency*, publisher : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_publisher.call(this, publisher)
    end
    def get_package_family_name(this : IAppxManifestMainPackageDependency*, packageFamilyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_family_name.call(this, packageFamilyName)
    end

  end

  @[Extern]
  struct IAppxManifestPackageIdVtable
    getter query_interface : Proc(IAppxManifestPackageId*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestPackageId*, UInt32)
    getter release : Proc(IAppxManifestPackageId*, UInt32)
    getter get_name : Proc(IAppxManifestPackageId*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_architecture : Proc(IAppxManifestPackageId*, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_ARCHITECTURE*, Win32cr::Foundation::HRESULT)
    getter get_publisher : Proc(IAppxManifestPackageId*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_version : Proc(IAppxManifestPackageId*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_resource_id : Proc(IAppxManifestPackageId*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter compare_publisher : Proc(IAppxManifestPackageId*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_package_full_name : Proc(IAppxManifestPackageId*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_package_family_name : Proc(IAppxManifestPackageId*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_architecture, @get_publisher, @get_version, @get_resource_id, @compare_publisher, @get_package_full_name, @get_package_family_name)
    end
  end

  @[Extern]
  struct IAppxManifestPackageId
    GUID = LibC::GUID.new(0x283ce2d7_u32, 0x7153_u16, 0x4a91_u16, StaticArray[0x96_u8, 0x49_u8, 0x7a_u8, 0xf_u8, 0x72_u8, 0x40_u8, 0x94_u8, 0x5f_u8])
    getter lpVtbl : IAppxManifestPackageIdVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestPackageId*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestPackageId*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestPackageId*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestPackageId*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_architecture(this : IAppxManifestPackageId*, architecture : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_ARCHITECTURE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_architecture.call(this, architecture)
    end
    def get_publisher(this : IAppxManifestPackageId*, publisher : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_publisher.call(this, publisher)
    end
    def get_version(this : IAppxManifestPackageId*, packageVersion : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_version.call(this, packageVersion)
    end
    def get_resource_id(this : IAppxManifestPackageId*, resourceId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_id.call(this, resourceId)
    end
    def compare_publisher(this : IAppxManifestPackageId*, other : Win32cr::Foundation::PWSTR, isSame : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.compare_publisher.call(this, other, isSame)
    end
    def get_package_full_name(this : IAppxManifestPackageId*, packageFullName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_full_name.call(this, packageFullName)
    end
    def get_package_family_name(this : IAppxManifestPackageId*, packageFamilyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_family_name.call(this, packageFamilyName)
    end

  end

  @[Extern]
  struct IAppxManifestPackageId2Vtable
    getter query_interface : Proc(IAppxManifestPackageId2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestPackageId2*, UInt32)
    getter release : Proc(IAppxManifestPackageId2*, UInt32)
    getter get_name : Proc(IAppxManifestPackageId2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_architecture : Proc(IAppxManifestPackageId2*, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_ARCHITECTURE*, Win32cr::Foundation::HRESULT)
    getter get_publisher : Proc(IAppxManifestPackageId2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_version : Proc(IAppxManifestPackageId2*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_resource_id : Proc(IAppxManifestPackageId2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter compare_publisher : Proc(IAppxManifestPackageId2*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_package_full_name : Proc(IAppxManifestPackageId2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_package_family_name : Proc(IAppxManifestPackageId2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_architecture2 : Proc(IAppxManifestPackageId2*, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_ARCHITECTURE2*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_architecture, @get_publisher, @get_version, @get_resource_id, @compare_publisher, @get_package_full_name, @get_package_family_name, @get_architecture2)
    end
  end

  @[Extern]
  struct IAppxManifestPackageId2
    GUID = LibC::GUID.new(0x2256999d_u32, 0xd617_u16, 0x42f1_u16, StaticArray[0x88_u8, 0xe_u8, 0xb_u8, 0xa4_u8, 0x54_u8, 0x23_u8, 0x19_u8, 0xd5_u8])
    getter lpVtbl : IAppxManifestPackageId2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestPackageId2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestPackageId2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestPackageId2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestPackageId2*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_architecture(this : IAppxManifestPackageId2*, architecture : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_ARCHITECTURE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_architecture.call(this, architecture)
    end
    def get_publisher(this : IAppxManifestPackageId2*, publisher : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_publisher.call(this, publisher)
    end
    def get_version(this : IAppxManifestPackageId2*, packageVersion : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_version.call(this, packageVersion)
    end
    def get_resource_id(this : IAppxManifestPackageId2*, resourceId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resource_id.call(this, resourceId)
    end
    def compare_publisher(this : IAppxManifestPackageId2*, other : Win32cr::Foundation::PWSTR, isSame : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.compare_publisher.call(this, other, isSame)
    end
    def get_package_full_name(this : IAppxManifestPackageId2*, packageFullName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_full_name.call(this, packageFullName)
    end
    def get_package_family_name(this : IAppxManifestPackageId2*, packageFamilyName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_family_name.call(this, packageFamilyName)
    end
    def get_architecture2(this : IAppxManifestPackageId2*, architecture : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_ARCHITECTURE2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_architecture2.call(this, architecture)
    end

  end

  @[Extern]
  struct IAppxManifestPropertiesVtable
    getter query_interface : Proc(IAppxManifestProperties*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestProperties*, UInt32)
    getter release : Proc(IAppxManifestProperties*, UInt32)
    getter get_bool_value : Proc(IAppxManifestProperties*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_string_value : Proc(IAppxManifestProperties*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_bool_value, @get_string_value)
    end
  end

  @[Extern]
  struct IAppxManifestProperties
    GUID = LibC::GUID.new(0x3faf64d_u32, 0xf26f_u16, 0x4b2c_u16, StaticArray[0xaa_u8, 0xf7_u8, 0x8f_u8, 0xe7_u8, 0x78_u8, 0x9b_u8, 0x8b_u8, 0xca_u8])
    getter lpVtbl : IAppxManifestPropertiesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestProperties*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestProperties*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestProperties*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_bool_value(this : IAppxManifestProperties*, name : Win32cr::Foundation::PWSTR, value : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_bool_value.call(this, name, value)
    end
    def get_string_value(this : IAppxManifestProperties*, name : Win32cr::Foundation::PWSTR, value : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_value.call(this, name, value)
    end

  end

  @[Extern]
  struct IAppxManifestTargetDeviceFamiliesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestTargetDeviceFamiliesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestTargetDeviceFamiliesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestTargetDeviceFamiliesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestTargetDeviceFamiliesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestTargetDeviceFamiliesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestTargetDeviceFamiliesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestTargetDeviceFamiliesEnumerator
    GUID = LibC::GUID.new(0x36537f36_u32, 0x27a4_u16, 0x4788_u16, StaticArray[0x88_u8, 0xc0_u8, 0x73_u8, 0x38_u8, 0x19_u8, 0x57_u8, 0x50_u8, 0x17_u8])
    getter lpVtbl : IAppxManifestTargetDeviceFamiliesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestTargetDeviceFamiliesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestTargetDeviceFamiliesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestTargetDeviceFamiliesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestTargetDeviceFamiliesEnumerator*, targetDeviceFamily : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, targetDeviceFamily)
    end
    def get_has_current(this : IAppxManifestTargetDeviceFamiliesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestTargetDeviceFamiliesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestTargetDeviceFamilyVtable
    getter query_interface : Proc(IAppxManifestTargetDeviceFamily*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestTargetDeviceFamily*, UInt32)
    getter release : Proc(IAppxManifestTargetDeviceFamily*, UInt32)
    getter get_name : Proc(IAppxManifestTargetDeviceFamily*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_min_version : Proc(IAppxManifestTargetDeviceFamily*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_max_version_tested : Proc(IAppxManifestTargetDeviceFamily*, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_min_version, @get_max_version_tested)
    end
  end

  @[Extern]
  struct IAppxManifestTargetDeviceFamily
    GUID = LibC::GUID.new(0x9091b09b_u32, 0xc8d5_u16, 0x4f31_u16, StaticArray[0x86_u8, 0x87_u8, 0xa3_u8, 0x38_u8, 0x25_u8, 0x9f_u8, 0xae_u8, 0xfb_u8])
    getter lpVtbl : IAppxManifestTargetDeviceFamilyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestTargetDeviceFamily*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestTargetDeviceFamily*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestTargetDeviceFamily*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestTargetDeviceFamily*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_min_version(this : IAppxManifestTargetDeviceFamily*, minVersion : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_min_version.call(this, minVersion)
    end
    def get_max_version_tested(this : IAppxManifestTargetDeviceFamily*, maxVersionTested : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_max_version_tested.call(this, maxVersionTested)
    end

  end

  @[Extern]
  struct IAppxManifestPackageDependenciesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestPackageDependenciesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestPackageDependenciesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestPackageDependenciesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestPackageDependenciesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestPackageDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestPackageDependenciesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestPackageDependenciesEnumerator
    GUID = LibC::GUID.new(0xb43bbcf9_u32, 0x65a6_u16, 0x42dd_u16, StaticArray[0xba_u8, 0xc0_u8, 0x8c_u8, 0x67_u8, 0x41_u8, 0xe7_u8, 0xf5_u8, 0xa4_u8])
    getter lpVtbl : IAppxManifestPackageDependenciesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestPackageDependenciesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestPackageDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestPackageDependenciesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestPackageDependenciesEnumerator*, dependency : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, dependency)
    end
    def get_has_current(this : IAppxManifestPackageDependenciesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestPackageDependenciesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestPackageDependencyVtable
    getter query_interface : Proc(IAppxManifestPackageDependency*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestPackageDependency*, UInt32)
    getter release : Proc(IAppxManifestPackageDependency*, UInt32)
    getter get_name : Proc(IAppxManifestPackageDependency*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_publisher : Proc(IAppxManifestPackageDependency*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_min_version : Proc(IAppxManifestPackageDependency*, UInt64*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_publisher, @get_min_version)
    end
  end

  @[Extern]
  struct IAppxManifestPackageDependency
    GUID = LibC::GUID.new(0xe4946b59_u32, 0x733e_u16, 0x43f0_u16, StaticArray[0xa7_u8, 0x24_u8, 0x3b_u8, 0xde_u8, 0x4c_u8, 0x12_u8, 0x85_u8, 0xa0_u8])
    getter lpVtbl : IAppxManifestPackageDependencyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestPackageDependency*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestPackageDependency*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestPackageDependency*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestPackageDependency*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_publisher(this : IAppxManifestPackageDependency*, publisher : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_publisher.call(this, publisher)
    end
    def get_min_version(this : IAppxManifestPackageDependency*, minVersion : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_min_version.call(this, minVersion)
    end

  end

  @[Extern]
  struct IAppxManifestPackageDependency2Vtable
    getter query_interface : Proc(IAppxManifestPackageDependency2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestPackageDependency2*, UInt32)
    getter release : Proc(IAppxManifestPackageDependency2*, UInt32)
    getter get_name : Proc(IAppxManifestPackageDependency2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_publisher : Proc(IAppxManifestPackageDependency2*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_min_version : Proc(IAppxManifestPackageDependency2*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_max_major_version_tested : Proc(IAppxManifestPackageDependency2*, UInt16*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_publisher, @get_min_version, @get_max_major_version_tested)
    end
  end

  @[Extern]
  struct IAppxManifestPackageDependency2
    GUID = LibC::GUID.new(0xdda0b713_u32, 0xf3ff_u16, 0x49d3_u16, StaticArray[0x89_u8, 0x8a_u8, 0x27_u8, 0x86_u8, 0x78_u8, 0xc_u8, 0x5d_u8, 0x98_u8])
    getter lpVtbl : IAppxManifestPackageDependency2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestPackageDependency2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestPackageDependency2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestPackageDependency2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxManifestPackageDependency2*, name : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, name)
    end
    def get_publisher(this : IAppxManifestPackageDependency2*, publisher : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_publisher.call(this, publisher)
    end
    def get_min_version(this : IAppxManifestPackageDependency2*, minVersion : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_min_version.call(this, minVersion)
    end
    def get_max_major_version_tested(this : IAppxManifestPackageDependency2*, maxMajorVersionTested : UInt16*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_max_major_version_tested.call(this, maxMajorVersionTested)
    end

  end

  @[Extern]
  struct IAppxManifestPackageDependency3Vtable
    getter query_interface : Proc(IAppxManifestPackageDependency3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestPackageDependency3*, UInt32)
    getter release : Proc(IAppxManifestPackageDependency3*, UInt32)
    getter get_is_optional : Proc(IAppxManifestPackageDependency3*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_is_optional)
    end
  end

  @[Extern]
  struct IAppxManifestPackageDependency3
    GUID = LibC::GUID.new(0x1ac56374_u32, 0x6198_u16, 0x4d6b_u16, StaticArray[0x92_u8, 0xe4_u8, 0x74_u8, 0x9d_u8, 0x5a_u8, 0xb8_u8, 0xa8_u8, 0x95_u8])
    getter lpVtbl : IAppxManifestPackageDependency3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestPackageDependency3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestPackageDependency3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestPackageDependency3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_is_optional(this : IAppxManifestPackageDependency3*, isOptional : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_is_optional.call(this, isOptional)
    end

  end

  @[Extern]
  struct IAppxManifestResourcesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestResourcesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestResourcesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestResourcesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestResourcesEnumerator*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestResourcesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestResourcesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestResourcesEnumerator
    GUID = LibC::GUID.new(0xde4dfbbd_u32, 0x881a_u16, 0x48bb_u16, StaticArray[0x85_u8, 0x8c_u8, 0xd6_u8, 0xf2_u8, 0xba_u8, 0xea_u8, 0xe6_u8, 0xed_u8])
    getter lpVtbl : IAppxManifestResourcesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestResourcesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestResourcesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestResourcesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestResourcesEnumerator*, resource : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, resource)
    end
    def get_has_current(this : IAppxManifestResourcesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestResourcesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestDeviceCapabilitiesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestDeviceCapabilitiesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestDeviceCapabilitiesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestDeviceCapabilitiesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestDeviceCapabilitiesEnumerator*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestDeviceCapabilitiesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestDeviceCapabilitiesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestDeviceCapabilitiesEnumerator
    GUID = LibC::GUID.new(0x30204541_u32, 0x427b_u16, 0x4a1c_u16, StaticArray[0xba_u8, 0xcf_u8, 0x65_u8, 0x5b_u8, 0xf4_u8, 0x63_u8, 0xa5_u8, 0x40_u8])
    getter lpVtbl : IAppxManifestDeviceCapabilitiesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestDeviceCapabilitiesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestDeviceCapabilitiesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestDeviceCapabilitiesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestDeviceCapabilitiesEnumerator*, deviceCapability : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, deviceCapability)
    end
    def get_has_current(this : IAppxManifestDeviceCapabilitiesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestDeviceCapabilitiesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestCapabilitiesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestCapabilitiesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestCapabilitiesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestCapabilitiesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestCapabilitiesEnumerator*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestCapabilitiesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestCapabilitiesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestCapabilitiesEnumerator
    GUID = LibC::GUID.new(0x11d22258_u32, 0xf470_u16, 0x42c1_u16, StaticArray[0xb2_u8, 0x91_u8, 0x83_u8, 0x61_u8, 0xc5_u8, 0x43_u8, 0x7e_u8, 0x41_u8])
    getter lpVtbl : IAppxManifestCapabilitiesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestCapabilitiesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestCapabilitiesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestCapabilitiesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestCapabilitiesEnumerator*, capability : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, capability)
    end
    def get_has_current(this : IAppxManifestCapabilitiesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestCapabilitiesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestApplicationsEnumeratorVtable
    getter query_interface : Proc(IAppxManifestApplicationsEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestApplicationsEnumerator*, UInt32)
    getter release : Proc(IAppxManifestApplicationsEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestApplicationsEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestApplicationsEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestApplicationsEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestApplicationsEnumerator
    GUID = LibC::GUID.new(0x9eb8a55a_u32, 0xf04b_u16, 0x4d0d_u16, StaticArray[0x80_u8, 0x8d_u8, 0x68_u8, 0x61_u8, 0x85_u8, 0xd4_u8, 0x84_u8, 0x7a_u8])
    getter lpVtbl : IAppxManifestApplicationsEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestApplicationsEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestApplicationsEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestApplicationsEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestApplicationsEnumerator*, application : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, application)
    end
    def get_has_current(this : IAppxManifestApplicationsEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestApplicationsEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestApplicationVtable
    getter query_interface : Proc(IAppxManifestApplication*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestApplication*, UInt32)
    getter release : Proc(IAppxManifestApplication*, UInt32)
    getter get_string_value : Proc(IAppxManifestApplication*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_app_user_model_id : Proc(IAppxManifestApplication*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_string_value, @get_app_user_model_id)
    end
  end

  @[Extern]
  struct IAppxManifestApplication
    GUID = LibC::GUID.new(0x5da89bf4_u32, 0x3773_u16, 0x46be_u16, StaticArray[0xb6_u8, 0x50_u8, 0x7e_u8, 0x74_u8, 0x48_u8, 0x63_u8, 0xb7_u8, 0xe8_u8])
    getter lpVtbl : IAppxManifestApplicationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestApplication*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestApplication*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestApplication*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_string_value(this : IAppxManifestApplication*, name : Win32cr::Foundation::PWSTR, value : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_value.call(this, name, value)
    end
    def get_app_user_model_id(this : IAppxManifestApplication*, appUserModelId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_app_user_model_id.call(this, appUserModelId)
    end

  end

  @[Extern]
  struct IAppxManifestQualifiedResourcesEnumeratorVtable
    getter query_interface : Proc(IAppxManifestQualifiedResourcesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestQualifiedResourcesEnumerator*, UInt32)
    getter release : Proc(IAppxManifestQualifiedResourcesEnumerator*, UInt32)
    getter get_current : Proc(IAppxManifestQualifiedResourcesEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxManifestQualifiedResourcesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxManifestQualifiedResourcesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxManifestQualifiedResourcesEnumerator
    GUID = LibC::GUID.new(0x8ef6adfe_u32, 0x3762_u16, 0x4a8f_u16, StaticArray[0x93_u8, 0x73_u8, 0x2f_u8, 0xc5_u8, 0xd4_u8, 0x44_u8, 0xc8_u8, 0xd2_u8])
    getter lpVtbl : IAppxManifestQualifiedResourcesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestQualifiedResourcesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestQualifiedResourcesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestQualifiedResourcesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxManifestQualifiedResourcesEnumerator*, resource : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, resource)
    end
    def get_has_current(this : IAppxManifestQualifiedResourcesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxManifestQualifiedResourcesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxManifestQualifiedResourceVtable
    getter query_interface : Proc(IAppxManifestQualifiedResource*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxManifestQualifiedResource*, UInt32)
    getter release : Proc(IAppxManifestQualifiedResource*, UInt32)
    getter get_language : Proc(IAppxManifestQualifiedResource*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_scale : Proc(IAppxManifestQualifiedResource*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_dx_feature_level : Proc(IAppxManifestQualifiedResource*, Win32cr::Storage::Packaging::Appx::DX_FEATURE_LEVEL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_language, @get_scale, @get_dx_feature_level)
    end
  end

  @[Extern]
  struct IAppxManifestQualifiedResource
    GUID = LibC::GUID.new(0x3b53a497_u32, 0x3c5c_u16, 0x48d1_u16, StaticArray[0x9e_u8, 0xa3_u8, 0xbb_u8, 0x7e_u8, 0xac_u8, 0x8c_u8, 0xd7_u8, 0xd4_u8])
    getter lpVtbl : IAppxManifestQualifiedResourceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxManifestQualifiedResource*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxManifestQualifiedResource*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxManifestQualifiedResource*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_language(this : IAppxManifestQualifiedResource*, language : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_language.call(this, language)
    end
    def get_scale(this : IAppxManifestQualifiedResource*, scale : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_scale.call(this, scale)
    end
    def get_dx_feature_level(this : IAppxManifestQualifiedResource*, dxFeatureLevel : Win32cr::Storage::Packaging::Appx::DX_FEATURE_LEVEL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_dx_feature_level.call(this, dxFeatureLevel)
    end

  end

  @[Extern]
  struct IAppxBundleFactoryVtable
    getter query_interface : Proc(IAppxBundleFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleFactory*, UInt32)
    getter release : Proc(IAppxBundleFactory*, UInt32)
    getter create_bundle_writer : Proc(IAppxBundleFactory*, Void*, UInt64, Void**, Win32cr::Foundation::HRESULT)
    getter create_bundle_reader : Proc(IAppxBundleFactory*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_bundle_manifest_reader : Proc(IAppxBundleFactory*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_bundle_writer, @create_bundle_reader, @create_bundle_manifest_reader)
    end
  end

  @[Extern]
  struct IAppxBundleFactory
    GUID = LibC::GUID.new(0xbba65864_u32, 0x965f_u16, 0x4a5f_u16, StaticArray[0x85_u8, 0x5f_u8, 0xf0_u8, 0x74_u8, 0xbd_u8, 0xbf_u8, 0x3a_u8, 0x7b_u8])
    getter lpVtbl : IAppxBundleFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_bundle_writer(this : IAppxBundleFactory*, outputStream : Void*, bundleVersion : UInt64, bundleWriter : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_bundle_writer.call(this, outputStream, bundleVersion, bundleWriter)
    end
    def create_bundle_reader(this : IAppxBundleFactory*, inputStream : Void*, bundleReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_bundle_reader.call(this, inputStream, bundleReader)
    end
    def create_bundle_manifest_reader(this : IAppxBundleFactory*, inputStream : Void*, manifestReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_bundle_manifest_reader.call(this, inputStream, manifestReader)
    end

  end

  @[Extern]
  struct IAppxBundleFactory2Vtable
    getter query_interface : Proc(IAppxBundleFactory2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleFactory2*, UInt32)
    getter release : Proc(IAppxBundleFactory2*, UInt32)
    getter create_bundle_reader2 : Proc(IAppxBundleFactory2*, Void*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_bundle_reader2)
    end
  end

  @[Extern]
  struct IAppxBundleFactory2
    GUID = LibC::GUID.new(0x7325b83d_u32, 0x185_u16, 0x42c4_u16, StaticArray[0x82_u8, 0xac_u8, 0xbe_u8, 0x34_u8, 0xab_u8, 0x1a_u8, 0x2a_u8, 0x8a_u8])
    getter lpVtbl : IAppxBundleFactory2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleFactory2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleFactory2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleFactory2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_bundle_reader2(this : IAppxBundleFactory2*, inputStream : Void*, expectedDigest : Win32cr::Foundation::PWSTR, bundleReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_bundle_reader2.call(this, inputStream, expectedDigest, bundleReader)
    end

  end

  @[Extern]
  struct IAppxBundleFactory3Vtable
    getter query_interface : Proc(IAppxBundleFactory3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleFactory3*, UInt32)
    getter release : Proc(IAppxBundleFactory3*, UInt32)
    getter create_bundle_reader_from_source_uri : Proc(IAppxBundleFactory3*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_bundle_reader_from_source_uri)
    end
  end

  @[Extern]
  struct IAppxBundleFactory3
    GUID = LibC::GUID.new(0xd11ea6b6_u32, 0x3909_u16, 0x4376_u16, StaticArray[0xb7_u8, 0xc4_u8, 0x10_u8, 0xd5_u8, 0xf_u8, 0x5c_u8, 0xf3_u8, 0xae_u8])
    getter lpVtbl : IAppxBundleFactory3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleFactory3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleFactory3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleFactory3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_bundle_reader_from_source_uri(this : IAppxBundleFactory3*, uri : Win32cr::Foundation::PWSTR, expectedDigest : Win32cr::Foundation::PWSTR, bundleReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_bundle_reader_from_source_uri.call(this, uri, expectedDigest, bundleReader)
    end

  end

  @[Extern]
  struct IAppxBundleWriterVtable
    getter query_interface : Proc(IAppxBundleWriter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleWriter*, UInt32)
    getter release : Proc(IAppxBundleWriter*, UInt32)
    getter add_payload_package : Proc(IAppxBundleWriter*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IAppxBundleWriter*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_payload_package, @close)
    end
  end

  @[Extern]
  struct IAppxBundleWriter
    GUID = LibC::GUID.new(0xec446fe8_u32, 0xbfec_u16, 0x4c64_u16, StaticArray[0xab_u8, 0x4f_u8, 0x49_u8, 0xf0_u8, 0x38_u8, 0xf0_u8, 0xc6_u8, 0xd2_u8])
    getter lpVtbl : IAppxBundleWriterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleWriter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleWriter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleWriter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_payload_package(this : IAppxBundleWriter*, fileName : Win32cr::Foundation::PWSTR, packageStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_payload_package.call(this, fileName, packageStream)
    end
    def close(this : IAppxBundleWriter*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end

  end

  @[Extern]
  struct IAppxBundleWriter2Vtable
    getter query_interface : Proc(IAppxBundleWriter2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleWriter2*, UInt32)
    getter release : Proc(IAppxBundleWriter2*, UInt32)
    getter add_external_package_reference : Proc(IAppxBundleWriter2*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_external_package_reference)
    end
  end

  @[Extern]
  struct IAppxBundleWriter2
    GUID = LibC::GUID.new(0x6d8fe971_u32, 0x1cc_u16, 0x49a0_u16, StaticArray[0xb6_u8, 0x85_u8, 0x23_u8, 0x38_u8, 0x51_u8, 0x27_u8, 0x99_u8, 0x62_u8])
    getter lpVtbl : IAppxBundleWriter2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleWriter2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleWriter2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleWriter2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_external_package_reference(this : IAppxBundleWriter2*, fileName : Win32cr::Foundation::PWSTR, inputStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_external_package_reference.call(this, fileName, inputStream)
    end

  end

  @[Extern]
  struct IAppxBundleWriter3Vtable
    getter query_interface : Proc(IAppxBundleWriter3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleWriter3*, UInt32)
    getter release : Proc(IAppxBundleWriter3*, UInt32)
    getter add_package_reference : Proc(IAppxBundleWriter3*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IAppxBundleWriter3*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_package_reference, @close)
    end
  end

  @[Extern]
  struct IAppxBundleWriter3
    GUID = LibC::GUID.new(0xad711152_u32, 0xf969_u16, 0x4193_u16, StaticArray[0x82_u8, 0xd5_u8, 0x9d_u8, 0xdf_u8, 0x27_u8, 0x86_u8, 0xd2_u8, 0x1a_u8])
    getter lpVtbl : IAppxBundleWriter3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleWriter3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleWriter3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleWriter3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_package_reference(this : IAppxBundleWriter3*, fileName : Win32cr::Foundation::PWSTR, inputStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_package_reference.call(this, fileName, inputStream)
    end
    def close(this : IAppxBundleWriter3*, hashMethodString : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this, hashMethodString)
    end

  end

  @[Extern]
  struct IAppxBundleWriter4Vtable
    getter query_interface : Proc(IAppxBundleWriter4*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleWriter4*, UInt32)
    getter release : Proc(IAppxBundleWriter4*, UInt32)
    getter add_payload_package : Proc(IAppxBundleWriter4*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter add_package_reference : Proc(IAppxBundleWriter4*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter add_external_package_reference : Proc(IAppxBundleWriter4*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_payload_package, @add_package_reference, @add_external_package_reference)
    end
  end

  @[Extern]
  struct IAppxBundleWriter4
    GUID = LibC::GUID.new(0x9cd9d523_u32, 0x5009_u16, 0x4c01_u16, StaticArray[0x98_u8, 0x82_u8, 0xdc_u8, 0x2_u8, 0x9f_u8, 0xbd_u8, 0x47_u8, 0xa3_u8])
    getter lpVtbl : IAppxBundleWriter4Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleWriter4*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleWriter4*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleWriter4*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_payload_package(this : IAppxBundleWriter4*, fileName : Win32cr::Foundation::PWSTR, packageStream : Void*, isDefaultApplicablePackage : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_payload_package.call(this, fileName, packageStream, isDefaultApplicablePackage)
    end
    def add_package_reference(this : IAppxBundleWriter4*, fileName : Win32cr::Foundation::PWSTR, inputStream : Void*, isDefaultApplicablePackage : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_package_reference.call(this, fileName, inputStream, isDefaultApplicablePackage)
    end
    def add_external_package_reference(this : IAppxBundleWriter4*, fileName : Win32cr::Foundation::PWSTR, inputStream : Void*, isDefaultApplicablePackage : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_external_package_reference.call(this, fileName, inputStream, isDefaultApplicablePackage)
    end

  end

  @[Extern]
  struct IAppxBundleReaderVtable
    getter query_interface : Proc(IAppxBundleReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleReader*, UInt32)
    getter release : Proc(IAppxBundleReader*, UInt32)
    getter get_footprint_file : Proc(IAppxBundleReader*, Win32cr::Storage::Packaging::Appx::APPX_BUNDLE_FOOTPRINT_FILE_TYPE, Void**, Win32cr::Foundation::HRESULT)
    getter get_block_map : Proc(IAppxBundleReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_manifest : Proc(IAppxBundleReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_payload_packages : Proc(IAppxBundleReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_payload_package : Proc(IAppxBundleReader*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_footprint_file, @get_block_map, @get_manifest, @get_payload_packages, @get_payload_package)
    end
  end

  @[Extern]
  struct IAppxBundleReader
    GUID = LibC::GUID.new(0xdd75b8c0_u32, 0xba76_u16, 0x43b0_u16, StaticArray[0xae_u8, 0xf_u8, 0x68_u8, 0x65_u8, 0x6a_u8, 0x1d_u8, 0xc5_u8, 0xc8_u8])
    getter lpVtbl : IAppxBundleReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_footprint_file(this : IAppxBundleReader*, fileType : Win32cr::Storage::Packaging::Appx::APPX_BUNDLE_FOOTPRINT_FILE_TYPE, footprintFile : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_footprint_file.call(this, fileType, footprintFile)
    end
    def get_block_map(this : IAppxBundleReader*, blockMapReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_block_map.call(this, blockMapReader)
    end
    def get_manifest(this : IAppxBundleReader*, manifestReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_manifest.call(this, manifestReader)
    end
    def get_payload_packages(this : IAppxBundleReader*, payloadPackages : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_payload_packages.call(this, payloadPackages)
    end
    def get_payload_package(this : IAppxBundleReader*, fileName : Win32cr::Foundation::PWSTR, payloadPackage : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_payload_package.call(this, fileName, payloadPackage)
    end

  end

  @[Extern]
  struct IAppxBundleReader2Vtable
    getter query_interface : Proc(IAppxBundleReader2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleReader2*, UInt32)
    getter release : Proc(IAppxBundleReader2*, UInt32)
    getter get_payload_package_reader : Proc(IAppxBundleReader2*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_payload_package_reader)
    end
  end

  @[Extern]
  struct IAppxBundleReader2
    GUID = LibC::GUID.new(0x98262195_u32, 0xd63a_u16, 0x4c10_u16, StaticArray[0xb4_u8, 0xcf_u8, 0xdd_u8, 0x72_u8, 0xe0_u8, 0x61_u8, 0xba_u8, 0x87_u8])
    getter lpVtbl : IAppxBundleReader2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleReader2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleReader2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleReader2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_payload_package_reader(this : IAppxBundleReader2*, fileName : Win32cr::Foundation::PWSTR, payloadPackageReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_payload_package_reader.call(this, fileName, payloadPackageReader)
    end

  end

  @[Extern]
  struct IAppxBundleManifestReaderVtable
    getter query_interface : Proc(IAppxBundleManifestReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestReader*, UInt32)
    getter release : Proc(IAppxBundleManifestReader*, UInt32)
    getter get_package_id : Proc(IAppxBundleManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_package_info_items : Proc(IAppxBundleManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_stream : Proc(IAppxBundleManifestReader*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_package_id, @get_package_info_items, @get_stream)
    end
  end

  @[Extern]
  struct IAppxBundleManifestReader
    GUID = LibC::GUID.new(0xcf0ebbc1_u32, 0xcc99_u16, 0x4106_u16, StaticArray[0x91_u8, 0xeb_u8, 0xe6_u8, 0x74_u8, 0x62_u8, 0xe0_u8, 0x4f_u8, 0xb0_u8])
    getter lpVtbl : IAppxBundleManifestReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_package_id(this : IAppxBundleManifestReader*, packageId : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_id.call(this, packageId)
    end
    def get_package_info_items(this : IAppxBundleManifestReader*, packageInfoItems : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_info_items.call(this, packageInfoItems)
    end
    def get_stream(this : IAppxBundleManifestReader*, manifestStream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_stream.call(this, manifestStream)
    end

  end

  @[Extern]
  struct IAppxBundleManifestReader2Vtable
    getter query_interface : Proc(IAppxBundleManifestReader2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestReader2*, UInt32)
    getter release : Proc(IAppxBundleManifestReader2*, UInt32)
    getter get_optional_bundles : Proc(IAppxBundleManifestReader2*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_optional_bundles)
    end
  end

  @[Extern]
  struct IAppxBundleManifestReader2
    GUID = LibC::GUID.new(0x5517df70_u32, 0x33f_u16, 0x4af2_u16, StaticArray[0x82_u8, 0x13_u8, 0x87_u8, 0xd7_u8, 0x66_u8, 0x80_u8, 0x5c_u8, 0x2_u8])
    getter lpVtbl : IAppxBundleManifestReader2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestReader2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestReader2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestReader2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_optional_bundles(this : IAppxBundleManifestReader2*, optionalBundles : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_optional_bundles.call(this, optionalBundles)
    end

  end

  @[Extern]
  struct IAppxBundleManifestPackageInfoEnumeratorVtable
    getter query_interface : Proc(IAppxBundleManifestPackageInfoEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestPackageInfoEnumerator*, UInt32)
    getter release : Proc(IAppxBundleManifestPackageInfoEnumerator*, UInt32)
    getter get_current : Proc(IAppxBundleManifestPackageInfoEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxBundleManifestPackageInfoEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxBundleManifestPackageInfoEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxBundleManifestPackageInfoEnumerator
    GUID = LibC::GUID.new(0xf9b856ee_u32, 0x49a6_u16, 0x4e19_u16, StaticArray[0xb2_u8, 0xb0_u8, 0x6a_u8, 0x24_u8, 0x6_u8, 0xd6_u8, 0x3a_u8, 0x32_u8])
    getter lpVtbl : IAppxBundleManifestPackageInfoEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestPackageInfoEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestPackageInfoEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestPackageInfoEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxBundleManifestPackageInfoEnumerator*, packageInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, packageInfo)
    end
    def get_has_current(this : IAppxBundleManifestPackageInfoEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxBundleManifestPackageInfoEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxBundleManifestPackageInfoVtable
    getter query_interface : Proc(IAppxBundleManifestPackageInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestPackageInfo*, UInt32)
    getter release : Proc(IAppxBundleManifestPackageInfo*, UInt32)
    getter get_package_type : Proc(IAppxBundleManifestPackageInfo*, Win32cr::Storage::Packaging::Appx::APPX_BUNDLE_PAYLOAD_PACKAGE_TYPE*, Win32cr::Foundation::HRESULT)
    getter get_package_id : Proc(IAppxBundleManifestPackageInfo*, Void**, Win32cr::Foundation::HRESULT)
    getter get_file_name : Proc(IAppxBundleManifestPackageInfo*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_offset : Proc(IAppxBundleManifestPackageInfo*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_size : Proc(IAppxBundleManifestPackageInfo*, UInt64*, Win32cr::Foundation::HRESULT)
    getter get_resources : Proc(IAppxBundleManifestPackageInfo*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_package_type, @get_package_id, @get_file_name, @get_offset, @get_size, @get_resources)
    end
  end

  @[Extern]
  struct IAppxBundleManifestPackageInfo
    GUID = LibC::GUID.new(0x54cd06c1_u32, 0x268f_u16, 0x40bb_u16, StaticArray[0x8e_u8, 0xd2_u8, 0x75_u8, 0x7a_u8, 0x9e_u8, 0xba_u8, 0xec_u8, 0x8d_u8])
    getter lpVtbl : IAppxBundleManifestPackageInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestPackageInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestPackageInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestPackageInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_package_type(this : IAppxBundleManifestPackageInfo*, packageType : Win32cr::Storage::Packaging::Appx::APPX_BUNDLE_PAYLOAD_PACKAGE_TYPE*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_type.call(this, packageType)
    end
    def get_package_id(this : IAppxBundleManifestPackageInfo*, packageId : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_id.call(this, packageId)
    end
    def get_file_name(this : IAppxBundleManifestPackageInfo*, fileName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_file_name.call(this, fileName)
    end
    def get_offset(this : IAppxBundleManifestPackageInfo*, offset : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_offset.call(this, offset)
    end
    def get_size(this : IAppxBundleManifestPackageInfo*, size : UInt64*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_size.call(this, size)
    end
    def get_resources(this : IAppxBundleManifestPackageInfo*, resources : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_resources.call(this, resources)
    end

  end

  @[Extern]
  struct IAppxBundleManifestPackageInfo2Vtable
    getter query_interface : Proc(IAppxBundleManifestPackageInfo2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestPackageInfo2*, UInt32)
    getter release : Proc(IAppxBundleManifestPackageInfo2*, UInt32)
    getter get_is_package_reference : Proc(IAppxBundleManifestPackageInfo2*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_is_non_qualified_resource_package : Proc(IAppxBundleManifestPackageInfo2*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter get_is_default_applicable_package : Proc(IAppxBundleManifestPackageInfo2*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_is_package_reference, @get_is_non_qualified_resource_package, @get_is_default_applicable_package)
    end
  end

  @[Extern]
  struct IAppxBundleManifestPackageInfo2
    GUID = LibC::GUID.new(0x44c2acbc_u32, 0xb2cf_u16, 0x4ccb_u16, StaticArray[0xbb_u8, 0xdb_u8, 0x9c_u8, 0x6d_u8, 0xa8_u8, 0xc3_u8, 0xbc_u8, 0x9e_u8])
    getter lpVtbl : IAppxBundleManifestPackageInfo2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestPackageInfo2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestPackageInfo2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestPackageInfo2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_is_package_reference(this : IAppxBundleManifestPackageInfo2*, isPackageReference : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_is_package_reference.call(this, isPackageReference)
    end
    def get_is_non_qualified_resource_package(this : IAppxBundleManifestPackageInfo2*, isNonQualifiedResourcePackage : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_is_non_qualified_resource_package.call(this, isNonQualifiedResourcePackage)
    end
    def get_is_default_applicable_package(this : IAppxBundleManifestPackageInfo2*, isDefaultApplicablePackage : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_is_default_applicable_package.call(this, isDefaultApplicablePackage)
    end

  end

  @[Extern]
  struct IAppxBundleManifestPackageInfo3Vtable
    getter query_interface : Proc(IAppxBundleManifestPackageInfo3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestPackageInfo3*, UInt32)
    getter release : Proc(IAppxBundleManifestPackageInfo3*, UInt32)
    getter get_target_device_families : Proc(IAppxBundleManifestPackageInfo3*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_target_device_families)
    end
  end

  @[Extern]
  struct IAppxBundleManifestPackageInfo3
    GUID = LibC::GUID.new(0x6ba74b98_u32, 0xbb74_u16, 0x4296_u16, StaticArray[0x80_u8, 0xd0_u8, 0x5f_u8, 0x42_u8, 0x56_u8, 0xa9_u8, 0x96_u8, 0x75_u8])
    getter lpVtbl : IAppxBundleManifestPackageInfo3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestPackageInfo3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestPackageInfo3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestPackageInfo3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_target_device_families(this : IAppxBundleManifestPackageInfo3*, targetDeviceFamilies : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_target_device_families.call(this, targetDeviceFamilies)
    end

  end

  @[Extern]
  struct IAppxBundleManifestPackageInfo4Vtable
    getter query_interface : Proc(IAppxBundleManifestPackageInfo4*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestPackageInfo4*, UInt32)
    getter release : Proc(IAppxBundleManifestPackageInfo4*, UInt32)
    getter get_is_stub : Proc(IAppxBundleManifestPackageInfo4*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_is_stub)
    end
  end

  @[Extern]
  struct IAppxBundleManifestPackageInfo4
    GUID = LibC::GUID.new(0x5da6f13d_u32, 0xa8a7_u16, 0x4532_u16, StaticArray[0x85_u8, 0x7c_u8, 0x13_u8, 0x93_u8, 0xd6_u8, 0x59_u8, 0x37_u8, 0x1d_u8])
    getter lpVtbl : IAppxBundleManifestPackageInfo4Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestPackageInfo4*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestPackageInfo4*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestPackageInfo4*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_is_stub(this : IAppxBundleManifestPackageInfo4*, isStub : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_is_stub.call(this, isStub)
    end

  end

  @[Extern]
  struct IAppxBundleManifestOptionalBundleInfoEnumeratorVtable
    getter query_interface : Proc(IAppxBundleManifestOptionalBundleInfoEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestOptionalBundleInfoEnumerator*, UInt32)
    getter release : Proc(IAppxBundleManifestOptionalBundleInfoEnumerator*, UInt32)
    getter get_current : Proc(IAppxBundleManifestOptionalBundleInfoEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxBundleManifestOptionalBundleInfoEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxBundleManifestOptionalBundleInfoEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxBundleManifestOptionalBundleInfoEnumerator
    GUID = LibC::GUID.new(0x9a178793_u32, 0xf97e_u16, 0x46ac_u16, StaticArray[0xaa_u8, 0xca_u8, 0xdd_u8, 0x5b_u8, 0xa4_u8, 0xc1_u8, 0x77_u8, 0xc8_u8])
    getter lpVtbl : IAppxBundleManifestOptionalBundleInfoEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestOptionalBundleInfoEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestOptionalBundleInfoEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestOptionalBundleInfoEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxBundleManifestOptionalBundleInfoEnumerator*, optionalBundle : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, optionalBundle)
    end
    def get_has_current(this : IAppxBundleManifestOptionalBundleInfoEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxBundleManifestOptionalBundleInfoEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxBundleManifestOptionalBundleInfoVtable
    getter query_interface : Proc(IAppxBundleManifestOptionalBundleInfo*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxBundleManifestOptionalBundleInfo*, UInt32)
    getter release : Proc(IAppxBundleManifestOptionalBundleInfo*, UInt32)
    getter get_package_id : Proc(IAppxBundleManifestOptionalBundleInfo*, Void**, Win32cr::Foundation::HRESULT)
    getter get_file_name : Proc(IAppxBundleManifestOptionalBundleInfo*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_package_info_items : Proc(IAppxBundleManifestOptionalBundleInfo*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_package_id, @get_file_name, @get_package_info_items)
    end
  end

  @[Extern]
  struct IAppxBundleManifestOptionalBundleInfo
    GUID = LibC::GUID.new(0x515bf2e8_u32, 0xbcb0_u16, 0x4d69_u16, StaticArray[0x8c_u8, 0x48_u8, 0xe3_u8, 0x83_u8, 0x14_u8, 0x7b_u8, 0x6e_u8, 0x12_u8])
    getter lpVtbl : IAppxBundleManifestOptionalBundleInfoVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxBundleManifestOptionalBundleInfo*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxBundleManifestOptionalBundleInfo*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxBundleManifestOptionalBundleInfo*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_package_id(this : IAppxBundleManifestOptionalBundleInfo*, packageId : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_id.call(this, packageId)
    end
    def get_file_name(this : IAppxBundleManifestOptionalBundleInfo*, fileName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_file_name.call(this, fileName)
    end
    def get_package_info_items(this : IAppxBundleManifestOptionalBundleInfo*, packageInfoItems : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_package_info_items.call(this, packageInfoItems)
    end

  end

  @[Extern]
  struct IAppxContentGroupFilesEnumeratorVtable
    getter query_interface : Proc(IAppxContentGroupFilesEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxContentGroupFilesEnumerator*, UInt32)
    getter release : Proc(IAppxContentGroupFilesEnumerator*, UInt32)
    getter get_current : Proc(IAppxContentGroupFilesEnumerator*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxContentGroupFilesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxContentGroupFilesEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxContentGroupFilesEnumerator
    GUID = LibC::GUID.new(0x1a09a2fd_u32, 0x7440_u16, 0x44eb_u16, StaticArray[0x8c_u8, 0x84_u8, 0x84_u8, 0x82_u8, 0x5_u8, 0xa6_u8, 0xa1_u8, 0xcc_u8])
    getter lpVtbl : IAppxContentGroupFilesEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxContentGroupFilesEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxContentGroupFilesEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxContentGroupFilesEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxContentGroupFilesEnumerator*, file : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, file)
    end
    def get_has_current(this : IAppxContentGroupFilesEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxContentGroupFilesEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxContentGroupVtable
    getter query_interface : Proc(IAppxContentGroup*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxContentGroup*, UInt32)
    getter release : Proc(IAppxContentGroup*, UInt32)
    getter get_name : Proc(IAppxContentGroup*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter get_files : Proc(IAppxContentGroup*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_name, @get_files)
    end
  end

  @[Extern]
  struct IAppxContentGroup
    GUID = LibC::GUID.new(0x328f6468_u32, 0xc04f_u16, 0x4e3c_u16, StaticArray[0xb6_u8, 0xfa_u8, 0x6b_u8, 0x8d_u8, 0x27_u8, 0xf3_u8, 0x0_u8, 0x3a_u8])
    getter lpVtbl : IAppxContentGroupVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxContentGroup*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxContentGroup*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxContentGroup*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_name(this : IAppxContentGroup*, groupName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_name.call(this, groupName)
    end
    def get_files(this : IAppxContentGroup*, enumerator : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_files.call(this, enumerator)
    end

  end

  @[Extern]
  struct IAppxContentGroupsEnumeratorVtable
    getter query_interface : Proc(IAppxContentGroupsEnumerator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxContentGroupsEnumerator*, UInt32)
    getter release : Proc(IAppxContentGroupsEnumerator*, UInt32)
    getter get_current : Proc(IAppxContentGroupsEnumerator*, Void**, Win32cr::Foundation::HRESULT)
    getter get_has_current : Proc(IAppxContentGroupsEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter move_next : Proc(IAppxContentGroupsEnumerator*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_current, @get_has_current, @move_next)
    end
  end

  @[Extern]
  struct IAppxContentGroupsEnumerator
    GUID = LibC::GUID.new(0x3264e477_u32, 0x16d1_u16, 0x4d63_u16, StaticArray[0x82_u8, 0x3e_u8, 0x7d_u8, 0x29_u8, 0x84_u8, 0x69_u8, 0x66_u8, 0x34_u8])
    getter lpVtbl : IAppxContentGroupsEnumeratorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxContentGroupsEnumerator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxContentGroupsEnumerator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxContentGroupsEnumerator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_current(this : IAppxContentGroupsEnumerator*, stream : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_current.call(this, stream)
    end
    def get_has_current(this : IAppxContentGroupsEnumerator*, hasCurrent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_has_current.call(this, hasCurrent)
    end
    def move_next(this : IAppxContentGroupsEnumerator*, hasNext : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.move_next.call(this, hasNext)
    end

  end

  @[Extern]
  struct IAppxContentGroupMapReaderVtable
    getter query_interface : Proc(IAppxContentGroupMapReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxContentGroupMapReader*, UInt32)
    getter release : Proc(IAppxContentGroupMapReader*, UInt32)
    getter get_required_group : Proc(IAppxContentGroupMapReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_automatic_groups : Proc(IAppxContentGroupMapReader*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_required_group, @get_automatic_groups)
    end
  end

  @[Extern]
  struct IAppxContentGroupMapReader
    GUID = LibC::GUID.new(0x418726d8_u32, 0xdd99_u16, 0x4f5d_u16, StaticArray[0x98_u8, 0x86_u8, 0x15_u8, 0x7a_u8, 0xdd_u8, 0x20_u8, 0xde_u8, 0x1_u8])
    getter lpVtbl : IAppxContentGroupMapReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxContentGroupMapReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxContentGroupMapReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxContentGroupMapReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_required_group(this : IAppxContentGroupMapReader*, requiredGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_required_group.call(this, requiredGroup)
    end
    def get_automatic_groups(this : IAppxContentGroupMapReader*, automaticGroupsEnumerator : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_automatic_groups.call(this, automaticGroupsEnumerator)
    end

  end

  @[Extern]
  struct IAppxSourceContentGroupMapReaderVtable
    getter query_interface : Proc(IAppxSourceContentGroupMapReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxSourceContentGroupMapReader*, UInt32)
    getter release : Proc(IAppxSourceContentGroupMapReader*, UInt32)
    getter get_required_group : Proc(IAppxSourceContentGroupMapReader*, Void**, Win32cr::Foundation::HRESULT)
    getter get_automatic_groups : Proc(IAppxSourceContentGroupMapReader*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_required_group, @get_automatic_groups)
    end
  end

  @[Extern]
  struct IAppxSourceContentGroupMapReader
    GUID = LibC::GUID.new(0xf329791d_u32, 0x540b_u16, 0x4a9f_u16, StaticArray[0xbc_u8, 0x75_u8, 0x32_u8, 0x82_u8, 0xb7_u8, 0xd7_u8, 0x31_u8, 0x93_u8])
    getter lpVtbl : IAppxSourceContentGroupMapReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxSourceContentGroupMapReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxSourceContentGroupMapReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxSourceContentGroupMapReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_required_group(this : IAppxSourceContentGroupMapReader*, requiredGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_required_group.call(this, requiredGroup)
    end
    def get_automatic_groups(this : IAppxSourceContentGroupMapReader*, automaticGroupsEnumerator : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_automatic_groups.call(this, automaticGroupsEnumerator)
    end

  end

  @[Extern]
  struct IAppxContentGroupMapWriterVtable
    getter query_interface : Proc(IAppxContentGroupMapWriter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxContentGroupMapWriter*, UInt32)
    getter release : Proc(IAppxContentGroupMapWriter*, UInt32)
    getter add_automatic_group : Proc(IAppxContentGroupMapWriter*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter add_automatic_file : Proc(IAppxContentGroupMapWriter*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter close : Proc(IAppxContentGroupMapWriter*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_automatic_group, @add_automatic_file, @close)
    end
  end

  @[Extern]
  struct IAppxContentGroupMapWriter
    GUID = LibC::GUID.new(0xd07ab776_u32, 0xa9de_u16, 0x4798_u16, StaticArray[0x8c_u8, 0x14_u8, 0x3d_u8, 0xb3_u8, 0x1e_u8, 0x68_u8, 0x7c_u8, 0x78_u8])
    getter lpVtbl : IAppxContentGroupMapWriterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxContentGroupMapWriter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxContentGroupMapWriter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxContentGroupMapWriter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_automatic_group(this : IAppxContentGroupMapWriter*, groupName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_automatic_group.call(this, groupName)
    end
    def add_automatic_file(this : IAppxContentGroupMapWriter*, fileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_automatic_file.call(this, fileName)
    end
    def close(this : IAppxContentGroupMapWriter*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end

  end

  @[Extern]
  struct IAppxPackagingDiagnosticEventSinkVtable
    getter query_interface : Proc(IAppxPackagingDiagnosticEventSink*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxPackagingDiagnosticEventSink*, UInt32)
    getter release : Proc(IAppxPackagingDiagnosticEventSink*, UInt32)
    getter report_context_change : Proc(IAppxPackagingDiagnosticEventSink*, Win32cr::Storage::Packaging::Appx::APPX_PACKAGING_CONTEXT_CHANGE_TYPE, Int32, Win32cr::Foundation::PSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter report_error : Proc(IAppxPackagingDiagnosticEventSink*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @report_context_change, @report_error)
    end
  end

  @[Extern]
  struct IAppxPackagingDiagnosticEventSink
    GUID = LibC::GUID.new(0x17239d47_u32, 0x6adb_u16, 0x45d2_u16, StaticArray[0x80_u8, 0xf6_u8, 0xf9_u8, 0xcb_u8, 0xc3_u8, 0xbf_u8, 0x5_u8, 0x9d_u8])
    getter lpVtbl : IAppxPackagingDiagnosticEventSinkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxPackagingDiagnosticEventSink*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxPackagingDiagnosticEventSink*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxPackagingDiagnosticEventSink*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def report_context_change(this : IAppxPackagingDiagnosticEventSink*, changeType : Win32cr::Storage::Packaging::Appx::APPX_PACKAGING_CONTEXT_CHANGE_TYPE, contextId : Int32, contextName : Win32cr::Foundation::PSTR, contextMessage : Win32cr::Foundation::PWSTR, detailsMessage : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.report_context_change.call(this, changeType, contextId, contextName, contextMessage, detailsMessage)
    end
    def report_error(this : IAppxPackagingDiagnosticEventSink*, errorMessage : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.report_error.call(this, errorMessage)
    end

  end

  @[Extern]
  struct IAppxPackagingDiagnosticEventSinkManagerVtable
    getter query_interface : Proc(IAppxPackagingDiagnosticEventSinkManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxPackagingDiagnosticEventSinkManager*, UInt32)
    getter release : Proc(IAppxPackagingDiagnosticEventSinkManager*, UInt32)
    getter set_sink_for_process : Proc(IAppxPackagingDiagnosticEventSinkManager*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_sink_for_process)
    end
  end

  @[Extern]
  struct IAppxPackagingDiagnosticEventSinkManager
    GUID = LibC::GUID.new(0x369648fa_u32, 0xa7eb_u16, 0x4909_u16, StaticArray[0xa1_u8, 0x5d_u8, 0x69_u8, 0x54_u8, 0xa0_u8, 0x78_u8, 0xf1_u8, 0x8a_u8])
    getter lpVtbl : IAppxPackagingDiagnosticEventSinkManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxPackagingDiagnosticEventSinkManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxPackagingDiagnosticEventSinkManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxPackagingDiagnosticEventSinkManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_sink_for_process(this : IAppxPackagingDiagnosticEventSinkManager*, sink : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_sink_for_process.call(this, sink)
    end

  end

  @[Extern]
  struct IAppxAppInstallerReaderVtable
    getter query_interface : Proc(IAppxAppInstallerReader*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxAppInstallerReader*, UInt32)
    getter release : Proc(IAppxAppInstallerReader*, UInt32)
    getter get_xml_dom : Proc(IAppxAppInstallerReader*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_xml_dom)
    end
  end

  @[Extern]
  struct IAppxAppInstallerReader
    GUID = LibC::GUID.new(0xf35bc38c_u32, 0x1d2f_u16, 0x43db_u16, StaticArray[0xa1_u8, 0xf4_u8, 0x58_u8, 0x64_u8, 0x30_u8, 0xd1_u8, 0xfe_u8, 0xd2_u8])
    getter lpVtbl : IAppxAppInstallerReaderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxAppInstallerReader*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxAppInstallerReader*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxAppInstallerReader*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_xml_dom(this : IAppxAppInstallerReader*, dom : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_xml_dom.call(this, dom)
    end

  end

  @[Extern]
  struct IAppxDigestProviderVtable
    getter query_interface : Proc(IAppxDigestProvider*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxDigestProvider*, UInt32)
    getter release : Proc(IAppxDigestProvider*, UInt32)
    getter get_digest : Proc(IAppxDigestProvider*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_digest)
    end
  end

  @[Extern]
  struct IAppxDigestProvider
    GUID = LibC::GUID.new(0x9fe2702b_u32, 0x7640_u16, 0x4659_u16, StaticArray[0x8e_u8, 0x6c_u8, 0x34_u8, 0x9e_u8, 0x43_u8, 0xc4_u8, 0xcd_u8, 0xbd_u8])
    getter lpVtbl : IAppxDigestProviderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxDigestProvider*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxDigestProvider*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxDigestProvider*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_digest(this : IAppxDigestProvider*, digest : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_digest.call(this, digest)
    end

  end

  @[Extern]
  struct IAppxEncryptionFactoryVtable
    getter query_interface : Proc(IAppxEncryptionFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptionFactory*, UInt32)
    getter release : Proc(IAppxEncryptionFactory*, UInt32)
    getter encrypt_package : Proc(IAppxEncryptionFactory*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Win32cr::Foundation::HRESULT)
    getter decrypt_package : Proc(IAppxEncryptionFactory*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Foundation::HRESULT)
    getter create_encrypted_package_writer : Proc(IAppxEncryptionFactory*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Void**, Win32cr::Foundation::HRESULT)
    getter create_encrypted_package_reader : Proc(IAppxEncryptionFactory*, Void*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Void**, Win32cr::Foundation::HRESULT)
    getter encrypt_bundle : Proc(IAppxEncryptionFactory*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Win32cr::Foundation::HRESULT)
    getter decrypt_bundle : Proc(IAppxEncryptionFactory*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Foundation::HRESULT)
    getter create_encrypted_bundle_writer : Proc(IAppxEncryptionFactory*, Void*, UInt64, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Void**, Win32cr::Foundation::HRESULT)
    getter create_encrypted_bundle_reader : Proc(IAppxEncryptionFactory*, Void*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @encrypt_package, @decrypt_package, @create_encrypted_package_writer, @create_encrypted_package_reader, @encrypt_bundle, @decrypt_bundle, @create_encrypted_bundle_writer, @create_encrypted_bundle_reader)
    end
  end

  @[Extern]
  struct IAppxEncryptionFactory
    GUID = LibC::GUID.new(0x80e8e04d_u32, 0x8c88_u16, 0x44ae_u16, StaticArray[0xa0_u8, 0x11_u8, 0x7c_u8, 0xad_u8, 0xf6_u8, 0xfb_u8, 0x2e_u8, 0x72_u8])
    getter lpVtbl : IAppxEncryptionFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptionFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptionFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptionFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def encrypt_package(this : IAppxEncryptionFactory*, inputStream : Void*, outputStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.encrypt_package.call(this, inputStream, outputStream, settings, keyInfo, exemptedFiles)
    end
    def decrypt_package(this : IAppxEncryptionFactory*, inputStream : Void*, outputStream : Void*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.decrypt_package.call(this, inputStream, outputStream, keyInfo)
    end
    def create_encrypted_package_writer(this : IAppxEncryptionFactory*, outputStream : Void*, manifestStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, packageWriter : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_package_writer.call(this, outputStream, manifestStream, settings, keyInfo, exemptedFiles, packageWriter)
    end
    def create_encrypted_package_reader(this : IAppxEncryptionFactory*, inputStream : Void*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, packageReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_package_reader.call(this, inputStream, keyInfo, packageReader)
    end
    def encrypt_bundle(this : IAppxEncryptionFactory*, inputStream : Void*, outputStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.encrypt_bundle.call(this, inputStream, outputStream, settings, keyInfo, exemptedFiles)
    end
    def decrypt_bundle(this : IAppxEncryptionFactory*, inputStream : Void*, outputStream : Void*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.decrypt_bundle.call(this, inputStream, outputStream, keyInfo)
    end
    def create_encrypted_bundle_writer(this : IAppxEncryptionFactory*, outputStream : Void*, bundleVersion : UInt64, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, bundleWriter : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_bundle_writer.call(this, outputStream, bundleVersion, settings, keyInfo, exemptedFiles, bundleWriter)
    end
    def create_encrypted_bundle_reader(this : IAppxEncryptionFactory*, inputStream : Void*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, bundleReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_bundle_reader.call(this, inputStream, keyInfo, bundleReader)
    end

  end

  @[Extern]
  struct IAppxEncryptionFactory2Vtable
    getter query_interface : Proc(IAppxEncryptionFactory2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptionFactory2*, UInt32)
    getter release : Proc(IAppxEncryptionFactory2*, UInt32)
    getter create_encrypted_package_writer : Proc(IAppxEncryptionFactory2*, Void*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_encrypted_package_writer)
    end
  end

  @[Extern]
  struct IAppxEncryptionFactory2
    GUID = LibC::GUID.new(0xc1b11eee_u32, 0xc4ba_u16, 0x4ab2_u16, StaticArray[0xa5_u8, 0x5d_u8, 0xd0_u8, 0x15_u8, 0xfe_u8, 0x8f_u8, 0xf6_u8, 0x4f_u8])
    getter lpVtbl : IAppxEncryptionFactory2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptionFactory2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptionFactory2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptionFactory2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_encrypted_package_writer(this : IAppxEncryptionFactory2*, outputStream : Void*, manifestStream : Void*, contentGroupMapStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, packageWriter : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_package_writer.call(this, outputStream, manifestStream, contentGroupMapStream, settings, keyInfo, exemptedFiles, packageWriter)
    end

  end

  @[Extern]
  struct IAppxEncryptionFactory3Vtable
    getter query_interface : Proc(IAppxEncryptionFactory3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptionFactory3*, UInt32)
    getter release : Proc(IAppxEncryptionFactory3*, UInt32)
    getter encrypt_package : Proc(IAppxEncryptionFactory3*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Win32cr::Foundation::HRESULT)
    getter create_encrypted_package_writer : Proc(IAppxEncryptionFactory3*, Void*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Void**, Win32cr::Foundation::HRESULT)
    getter encrypt_bundle : Proc(IAppxEncryptionFactory3*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Win32cr::Foundation::HRESULT)
    getter create_encrypted_bundle_writer : Proc(IAppxEncryptionFactory3*, Void*, UInt64, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @encrypt_package, @create_encrypted_package_writer, @encrypt_bundle, @create_encrypted_bundle_writer)
    end
  end

  @[Extern]
  struct IAppxEncryptionFactory3
    GUID = LibC::GUID.new(0x9edca37_u32, 0xcd64_u16, 0x47d6_u16, StaticArray[0xb7_u8, 0xe8_u8, 0x1c_u8, 0xb1_u8, 0x1d_u8, 0x4f_u8, 0x7e_u8, 0x5_u8])
    getter lpVtbl : IAppxEncryptionFactory3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptionFactory3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptionFactory3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptionFactory3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def encrypt_package(this : IAppxEncryptionFactory3*, inputStream : Void*, outputStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.encrypt_package.call(this, inputStream, outputStream, settings, keyInfo, exemptedFiles)
    end
    def create_encrypted_package_writer(this : IAppxEncryptionFactory3*, outputStream : Void*, manifestStream : Void*, contentGroupMapStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, packageWriter : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_package_writer.call(this, outputStream, manifestStream, contentGroupMapStream, settings, keyInfo, exemptedFiles, packageWriter)
    end
    def encrypt_bundle(this : IAppxEncryptionFactory3*, inputStream : Void*, outputStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.encrypt_bundle.call(this, inputStream, outputStream, settings, keyInfo, exemptedFiles)
    end
    def create_encrypted_bundle_writer(this : IAppxEncryptionFactory3*, outputStream : Void*, bundleVersion : UInt64, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, bundleWriter : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_bundle_writer.call(this, outputStream, bundleVersion, settings, keyInfo, exemptedFiles, bundleWriter)
    end

  end

  @[Extern]
  struct IAppxEncryptionFactory4Vtable
    getter query_interface : Proc(IAppxEncryptionFactory4*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptionFactory4*, UInt32)
    getter release : Proc(IAppxEncryptionFactory4*, UInt32)
    getter encrypt_package : Proc(IAppxEncryptionFactory4*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, UInt64, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @encrypt_package)
    end
  end

  @[Extern]
  struct IAppxEncryptionFactory4
    GUID = LibC::GUID.new(0xa879611f_u32, 0x12fd_u16, 0x41fe_u16, StaticArray[0x85_u8, 0xd5_u8, 0x6_u8, 0xae_u8, 0x77_u8, 0x9b_u8, 0xba_u8, 0xf5_u8])
    getter lpVtbl : IAppxEncryptionFactory4Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptionFactory4*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptionFactory4*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptionFactory4*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def encrypt_package(this : IAppxEncryptionFactory4*, inputStream : Void*, outputStream : Void*, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, exemptedFiles : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_EXEMPTIONS*, memoryLimit : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.encrypt_package.call(this, inputStream, outputStream, settings, keyInfo, exemptedFiles, memoryLimit)
    end

  end

  @[Extern]
  struct IAppxEncryptionFactory5Vtable
    getter query_interface : Proc(IAppxEncryptionFactory5*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptionFactory5*, UInt32)
    getter release : Proc(IAppxEncryptionFactory5*, UInt32)
    getter create_encrypted_package_reader2 : Proc(IAppxEncryptionFactory5*, Void*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_encrypted_bundle_reader2 : Proc(IAppxEncryptionFactory5*, Void*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_encrypted_package_reader2, @create_encrypted_bundle_reader2)
    end
  end

  @[Extern]
  struct IAppxEncryptionFactory5
    GUID = LibC::GUID.new(0x68d6e77a_u32, 0xf446_u16, 0x480f_u16, StaticArray[0xb0_u8, 0xf0_u8, 0xd9_u8, 0x1a_u8, 0x24_u8, 0xc6_u8, 0x7_u8, 0x46_u8])
    getter lpVtbl : IAppxEncryptionFactory5Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptionFactory5*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptionFactory5*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptionFactory5*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_encrypted_package_reader2(this : IAppxEncryptionFactory5*, inputStream : Void*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, expectedDigest : Win32cr::Foundation::PWSTR, packageReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_package_reader2.call(this, inputStream, keyInfo, expectedDigest, packageReader)
    end
    def create_encrypted_bundle_reader2(this : IAppxEncryptionFactory5*, inputStream : Void*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, expectedDigest : Win32cr::Foundation::PWSTR, bundleReader : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_encrypted_bundle_reader2.call(this, inputStream, keyInfo, expectedDigest, bundleReader)
    end

  end

  @[Extern]
  struct IAppxEncryptedPackageWriterVtable
    getter query_interface : Proc(IAppxEncryptedPackageWriter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptedPackageWriter*, UInt32)
    getter release : Proc(IAppxEncryptedPackageWriter*, UInt32)
    getter add_payload_file_encrypted : Proc(IAppxEncryptedPackageWriter*, Win32cr::Foundation::PWSTR, Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION, Void*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IAppxEncryptedPackageWriter*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_payload_file_encrypted, @close)
    end
  end

  @[Extern]
  struct IAppxEncryptedPackageWriter
    GUID = LibC::GUID.new(0xf43d0b0b_u32, 0x1379_u16, 0x40e2_u16, StaticArray[0x9b_u8, 0x29_u8, 0x68_u8, 0x2e_u8, 0xa2_u8, 0xbf_u8, 0x42_u8, 0xaf_u8])
    getter lpVtbl : IAppxEncryptedPackageWriterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptedPackageWriter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptedPackageWriter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptedPackageWriter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_payload_file_encrypted(this : IAppxEncryptedPackageWriter*, fileName : Win32cr::Foundation::PWSTR, compressionOption : Win32cr::Storage::Packaging::Appx::APPX_COMPRESSION_OPTION, inputStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_payload_file_encrypted.call(this, fileName, compressionOption, inputStream)
    end
    def close(this : IAppxEncryptedPackageWriter*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end

  end

  @[Extern]
  struct IAppxEncryptedPackageWriter2Vtable
    getter query_interface : Proc(IAppxEncryptedPackageWriter2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptedPackageWriter2*, UInt32)
    getter release : Proc(IAppxEncryptedPackageWriter2*, UInt32)
    getter add_payload_files_encrypted : Proc(IAppxEncryptedPackageWriter2*, UInt32, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_WRITER_PAYLOAD_STREAM*, UInt64, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_payload_files_encrypted)
    end
  end

  @[Extern]
  struct IAppxEncryptedPackageWriter2
    GUID = LibC::GUID.new(0x3e475447_u32, 0x3a25_u16, 0x40b5_u16, StaticArray[0x8a_u8, 0xd2_u8, 0xf9_u8, 0x53_u8, 0xae_u8, 0x50_u8, 0xc9_u8, 0x2d_u8])
    getter lpVtbl : IAppxEncryptedPackageWriter2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptedPackageWriter2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptedPackageWriter2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptedPackageWriter2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_payload_files_encrypted(this : IAppxEncryptedPackageWriter2*, fileCount : UInt32, payloadFiles : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_WRITER_PAYLOAD_STREAM*, memoryLimit : UInt64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_payload_files_encrypted.call(this, fileCount, payloadFiles, memoryLimit)
    end

  end

  @[Extern]
  struct IAppxEncryptedBundleWriterVtable
    getter query_interface : Proc(IAppxEncryptedBundleWriter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptedBundleWriter*, UInt32)
    getter release : Proc(IAppxEncryptedBundleWriter*, UInt32)
    getter add_payload_package_encrypted : Proc(IAppxEncryptedBundleWriter*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    getter close : Proc(IAppxEncryptedBundleWriter*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_payload_package_encrypted, @close)
    end
  end

  @[Extern]
  struct IAppxEncryptedBundleWriter
    GUID = LibC::GUID.new(0x80b0902f_u32, 0x7bf0_u16, 0x4117_u16, StaticArray[0xb8_u8, 0xc6_u8, 0x42_u8, 0x79_u8, 0xef_u8, 0x81_u8, 0xee_u8, 0x77_u8])
    getter lpVtbl : IAppxEncryptedBundleWriterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptedBundleWriter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptedBundleWriter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptedBundleWriter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_payload_package_encrypted(this : IAppxEncryptedBundleWriter*, fileName : Win32cr::Foundation::PWSTR, packageStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_payload_package_encrypted.call(this, fileName, packageStream)
    end
    def close(this : IAppxEncryptedBundleWriter*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end

  end

  @[Extern]
  struct IAppxEncryptedBundleWriter2Vtable
    getter query_interface : Proc(IAppxEncryptedBundleWriter2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptedBundleWriter2*, UInt32)
    getter release : Proc(IAppxEncryptedBundleWriter2*, UInt32)
    getter add_external_package_reference : Proc(IAppxEncryptedBundleWriter2*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_external_package_reference)
    end
  end

  @[Extern]
  struct IAppxEncryptedBundleWriter2
    GUID = LibC::GUID.new(0xe644be82_u32, 0xf0fa_u16, 0x42b8_u16, StaticArray[0xa9_u8, 0x56_u8, 0x8d_u8, 0x1c_u8, 0xb4_u8, 0x8e_u8, 0xe3_u8, 0x79_u8])
    getter lpVtbl : IAppxEncryptedBundleWriter2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptedBundleWriter2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptedBundleWriter2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptedBundleWriter2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_external_package_reference(this : IAppxEncryptedBundleWriter2*, fileName : Win32cr::Foundation::PWSTR, inputStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_external_package_reference.call(this, fileName, inputStream)
    end

  end

  @[Extern]
  struct IAppxEncryptedBundleWriter3Vtable
    getter query_interface : Proc(IAppxEncryptedBundleWriter3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxEncryptedBundleWriter3*, UInt32)
    getter release : Proc(IAppxEncryptedBundleWriter3*, UInt32)
    getter add_payload_package_encrypted : Proc(IAppxEncryptedBundleWriter3*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter add_external_package_reference : Proc(IAppxEncryptedBundleWriter3*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_payload_package_encrypted, @add_external_package_reference)
    end
  end

  @[Extern]
  struct IAppxEncryptedBundleWriter3
    GUID = LibC::GUID.new(0xd34deb3_u32, 0x5cae_u16, 0x4dd3_u16, StaticArray[0x97_u8, 0x7c_u8, 0x50_u8, 0x49_u8, 0x32_u8, 0xa5_u8, 0x1d_u8, 0x31_u8])
    getter lpVtbl : IAppxEncryptedBundleWriter3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxEncryptedBundleWriter3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxEncryptedBundleWriter3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxEncryptedBundleWriter3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_payload_package_encrypted(this : IAppxEncryptedBundleWriter3*, fileName : Win32cr::Foundation::PWSTR, packageStream : Void*, isDefaultApplicablePackage : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_payload_package_encrypted.call(this, fileName, packageStream, isDefaultApplicablePackage)
    end
    def add_external_package_reference(this : IAppxEncryptedBundleWriter3*, fileName : Win32cr::Foundation::PWSTR, inputStream : Void*, isDefaultApplicablePackage : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_external_package_reference.call(this, fileName, inputStream, isDefaultApplicablePackage)
    end

  end

  @[Extern]
  struct IAppxPackageEditorVtable
    getter query_interface : Proc(IAppxPackageEditor*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IAppxPackageEditor*, UInt32)
    getter release : Proc(IAppxPackageEditor*, UInt32)
    getter set_working_directory : Proc(IAppxPackageEditor*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter create_delta_package : Proc(IAppxPackageEditor*, Void*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter create_delta_package_using_baseline_block_map : Proc(IAppxPackageEditor*, Void*, Void*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    getter update_package : Proc(IAppxPackageEditor*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_OPTION, Win32cr::Foundation::HRESULT)
    getter update_encrypted_package : Proc(IAppxPackageEditor*, Void*, Void*, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_OPTION, Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*, Win32cr::Foundation::HRESULT)
    getter update_package_manifest : Proc(IAppxPackageEditor*, Void*, Void*, Win32cr::Foundation::BOOL, Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_MANIFEST_OPTIONS, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_working_directory, @create_delta_package, @create_delta_package_using_baseline_block_map, @update_package, @update_encrypted_package, @update_package_manifest)
    end
  end

  @[Extern]
  struct IAppxPackageEditor
    GUID = LibC::GUID.new(0xe2adb6dc_u32, 0x5e71_u16, 0x4416_u16, StaticArray[0x86_u8, 0xb6_u8, 0x86_u8, 0xe5_u8, 0xf5_u8, 0x29_u8, 0x1a_u8, 0x6b_u8])
    getter lpVtbl : IAppxPackageEditorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IAppxPackageEditor*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IAppxPackageEditor*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IAppxPackageEditor*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_working_directory(this : IAppxPackageEditor*, workingDirectory : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_working_directory.call(this, workingDirectory)
    end
    def create_delta_package(this : IAppxPackageEditor*, updatedPackageStream : Void*, baselinePackageStream : Void*, deltaPackageStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_delta_package.call(this, updatedPackageStream, baselinePackageStream, deltaPackageStream)
    end
    def create_delta_package_using_baseline_block_map(this : IAppxPackageEditor*, updatedPackageStream : Void*, baselineBlockMapStream : Void*, baselinePackageFullName : Win32cr::Foundation::PWSTR, deltaPackageStream : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_delta_package_using_baseline_block_map.call(this, updatedPackageStream, baselineBlockMapStream, baselinePackageFullName, deltaPackageStream)
    end
    def update_package(this : IAppxPackageEditor*, baselinePackageStream : Void*, deltaPackageStream : Void*, updateOption : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_OPTION) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_package.call(this, baselinePackageStream, deltaPackageStream, updateOption)
    end
    def update_encrypted_package(this : IAppxPackageEditor*, baselineEncryptedPackageStream : Void*, deltaPackageStream : Void*, updateOption : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_OPTION, settings : Win32cr::Storage::Packaging::Appx::APPX_ENCRYPTED_PACKAGE_SETTINGS2*, keyInfo : Win32cr::Storage::Packaging::Appx::APPX_KEY_INFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_encrypted_package.call(this, baselineEncryptedPackageStream, deltaPackageStream, updateOption, settings, keyInfo)
    end
    def update_package_manifest(this : IAppxPackageEditor*, packageStream : Void*, updatedManifestStream : Void*, isPackageEncrypted : Win32cr::Foundation::BOOL, options : Win32cr::Storage::Packaging::Appx::APPX_PACKAGE_EDITOR_UPDATE_PACKAGE_MANIFEST_OPTIONS) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_package_manifest.call(this, packageStream, updatedManifestStream, isPackageEncrypted, options)
    end

  end

  def getCurrentPackageId(bufferLength : UInt32*, buffer : UInt8*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackageId(bufferLength, buffer), "kernel32.dll"
    {% end %}
  end

  def getCurrentPackageFullName(packageFullNameLength : UInt32*, packageFullName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackageFullName(packageFullNameLength, packageFullName), "kernel32.dll"
    {% end %}
  end

  def getCurrentPackageFamilyName(packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackageFamilyName(packageFamilyNameLength, packageFamilyName), "kernel32.dll"
    {% end %}
  end

  def getCurrentPackagePath(pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackagePath(pathLength, path), "kernel32.dll"
    {% end %}
  end

  def getPackageId(hProcess : Win32cr::Foundation::HANDLE, bufferLength : UInt32*, buffer : UInt8*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageId(hProcess, bufferLength, buffer), "kernel32.dll"
    {% end %}
  end

  def getPackageFullName(hProcess : Win32cr::Foundation::HANDLE, packageFullNameLength : UInt32*, packageFullName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageFullName(hProcess, packageFullNameLength, packageFullName), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def getPackageFullNameFromToken(token : Win32cr::Foundation::HANDLE, packageFullNameLength : UInt32*, packageFullName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageFullNameFromToken(token, packageFullNameLength, packageFullName), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  def getPackageFamilyName(hProcess : Win32cr::Foundation::HANDLE, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageFamilyName(hProcess, packageFamilyNameLength, packageFamilyName), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def getPackageFamilyNameFromToken(token : Win32cr::Foundation::HANDLE, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageFamilyNameFromToken(token, packageFamilyNameLength, packageFamilyName), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  def getPackagePath(packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID*, reserved : UInt32, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackagePath(packageId, reserved, pathLength, path), "kernel32.dll"
    {% end %}
  end

  def getPackagePathByFullName(packageFullName : Win32cr::Foundation::PWSTR, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackagePathByFullName(packageFullName, pathLength, path), "kernel32.dll"
    {% end %}
  end

  def getStagedPackagePathByFullName(packageFullName : Win32cr::Foundation::PWSTR, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetStagedPackagePathByFullName(packageFullName, pathLength, path), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-3.dll` at runtime: there is no import library for it.
  def getPackagePathByFullName2(packageFullName : Win32cr::Foundation::PWSTR, packagePathType : Win32cr::Storage::Packaging::Appx::PackagePathType, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackagePathByFullName2(packageFullName, packagePathType, pathLength, path), "api-ms-win-appmodel-runtime-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-3.dll` at runtime: there is no import library for it.
  def getStagedPackagePathByFullName2(packageFullName : Win32cr::Foundation::PWSTR, packagePathType : Win32cr::Storage::Packaging::Appx::PackagePathType, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetStagedPackagePathByFullName2(packageFullName, packagePathType, pathLength, path), "api-ms-win-appmodel-runtime-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-3.dll` at runtime: there is no import library for it.
  def getCurrentPackageInfo2(flags : UInt32, packagePathType : Win32cr::Storage::Packaging::Appx::PackagePathType, bufferLength : UInt32*, buffer : UInt8*, count : UInt32*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackageInfo2(flags, packagePathType, bufferLength, buffer, count), "api-ms-win-appmodel-runtime-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-3.dll` at runtime: there is no import library for it.
  def getCurrentPackagePath2(packagePathType : Win32cr::Storage::Packaging::Appx::PackagePathType, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackagePath2(packagePathType, pathLength, path), "api-ms-win-appmodel-runtime-l1-1-3.dll", link: false
    {% end %}
  end

  def getCurrentApplicationUserModelId(applicationUserModelIdLength : UInt32*, applicationUserModelId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentApplicationUserModelId(applicationUserModelIdLength, applicationUserModelId), "kernel32.dll"
    {% end %}
  end

  def getApplicationUserModelId(hProcess : Win32cr::Foundation::HANDLE, applicationUserModelIdLength : UInt32*, applicationUserModelId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetApplicationUserModelId(hProcess, applicationUserModelIdLength, applicationUserModelId), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def getApplicationUserModelIdFromToken(token : Win32cr::Foundation::HANDLE, applicationUserModelIdLength : UInt32*, applicationUserModelId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetApplicationUserModelIdFromToken(token, applicationUserModelIdLength, applicationUserModelId), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def verifyPackageFullName(packageFullName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VerifyPackageFullName(packageFullName), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def verifyPackageFamilyName(packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VerifyPackageFamilyName(packageFamilyName), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def verifyPackageId(packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VerifyPackageId(packageId), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def verifyApplicationUserModelId(applicationUserModelId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VerifyApplicationUserModelId(applicationUserModelId), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def verifyPackageRelativeApplicationId(packageRelativeApplicationId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VerifyPackageRelativeApplicationId(packageRelativeApplicationId), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  def packageIdFromFullName(packageFullName : Win32cr::Foundation::PWSTR, flags : UInt32, bufferLength : UInt32*, buffer : UInt8*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PackageIdFromFullName(packageFullName, flags, bufferLength, buffer), "kernel32.dll"
    {% end %}
  end

  def packageFullNameFromId(packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID*, packageFullNameLength : UInt32*, packageFullName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PackageFullNameFromId(packageId, packageFullNameLength, packageFullName), "kernel32.dll"
    {% end %}
  end

  def packageFamilyNameFromId(packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID*, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PackageFamilyNameFromId(packageId, packageFamilyNameLength, packageFamilyName), "kernel32.dll"
    {% end %}
  end

  def packageFamilyNameFromFullName(packageFullName : Win32cr::Foundation::PWSTR, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PackageFamilyNameFromFullName(packageFullName, packageFamilyNameLength, packageFamilyName), "kernel32.dll"
    {% end %}
  end

  def packageNameAndPublisherIdFromFamilyName(packageFamilyName : Win32cr::Foundation::PWSTR, packageNameLength : UInt32*, packageName : Win32cr::Foundation::PWSTR, packagePublisherIdLength : UInt32*, packagePublisherId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PackageNameAndPublisherIdFromFamilyName(packageFamilyName, packageNameLength, packageName, packagePublisherIdLength, packagePublisherId), "kernel32.dll"
    {% end %}
  end

  def formatApplicationUserModelId(packageFamilyName : Win32cr::Foundation::PWSTR, packageRelativeApplicationId : Win32cr::Foundation::PWSTR, applicationUserModelIdLength : UInt32*, applicationUserModelId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FormatApplicationUserModelId(packageFamilyName, packageRelativeApplicationId, applicationUserModelIdLength, applicationUserModelId), "kernel32.dll"
    {% end %}
  end

  def parseApplicationUserModelId(applicationUserModelId : Win32cr::Foundation::PWSTR, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR, packageRelativeApplicationIdLength : UInt32*, packageRelativeApplicationId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ParseApplicationUserModelId(applicationUserModelId, packageFamilyNameLength, packageFamilyName, packageRelativeApplicationIdLength, packageRelativeApplicationId), "kernel32.dll"
    {% end %}
  end

  def getPackagesByPackageFamily(packageFamilyName : Win32cr::Foundation::PWSTR, count : UInt32*, packageFullNames : Win32cr::Foundation::PWSTR*, bufferLength : UInt32*, buffer : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackagesByPackageFamily(packageFamilyName, count, packageFullNames, bufferLength, buffer), "kernel32.dll"
    {% end %}
  end

  def findPackagesByPackageFamily(packageFamilyName : Win32cr::Foundation::PWSTR, packageFilters : UInt32, count : UInt32*, packageFullNames : Win32cr::Foundation::PWSTR*, bufferLength : UInt32*, buffer : Win32cr::Foundation::PWSTR, packageProperties : UInt32*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FindPackagesByPackageFamily(packageFamilyName, packageFilters, count, packageFullNames, bufferLength, buffer, packageProperties), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def getStagedPackageOrigin(packageFullName : Win32cr::Foundation::PWSTR, origin : Win32cr::Storage::Packaging::Appx::PackageOrigin*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetStagedPackageOrigin(packageFullName, origin), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-7.dll` at runtime: there is no import library for it.
  def getStagedPackageOrigin2(packageFullName : Win32cr::Foundation::PWSTR, origin : Win32cr::Storage::Packaging::Appx::PackageOrigin2*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetStagedPackageOrigin2(packageFullName, origin), "api-ms-win-appmodel-runtime-l1-1-7.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-7.dll` at runtime: there is no import library for it.
  def isPackageFeatureSupported(feature : Win32cr::Storage::Packaging::Appx::AppModelPackageFeature) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsPackageFeatureSupported(feature), "api-ms-win-appmodel-runtime-l1-1-7.dll", link: false
    {% end %}
  end

  def getCurrentPackageInfo(flags : UInt32, bufferLength : UInt32*, buffer : UInt8*, count : UInt32*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackageInfo(flags, bufferLength, buffer, count), "kernel32.dll"
    {% end %}
  end

  def openPackageInfoByFullName(packageFullName : Win32cr::Foundation::PWSTR, reserved : UInt32, packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_**) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenPackageInfoByFullName(packageFullName, reserved, packageInfoReference), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-1.dll` at runtime: there is no import library for it.
  def openPackageInfoByFullNameForUser(userSid : Win32cr::Security::PSID, packageFullName : Win32cr::Foundation::PWSTR, reserved : UInt32, packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_**) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenPackageInfoByFullNameForUser(userSid, packageFullName, reserved, packageInfoReference), "api-ms-win-appmodel-runtime-l1-1-1.dll", link: false
    {% end %}
  end

  def closePackageInfo(packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ClosePackageInfo(packageInfoReference), "kernel32.dll"
    {% end %}
  end

  def getPackageInfo(packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_*, flags : UInt32, bufferLength : UInt32*, buffer : UInt8*, count : UInt32*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageInfo(packageInfoReference, flags, bufferLength, buffer, count), "kernel32.dll"
    {% end %}
  end

  def getPackageApplicationIds(packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_*, bufferLength : UInt32*, buffer : UInt8*, count : UInt32*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageApplicationIds(packageInfoReference, bufferLength, buffer, count), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-3.dll` at runtime: there is no import library for it.
  def getPackageInfo2(packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_*, flags : UInt32, packagePathType : Win32cr::Storage::Packaging::Appx::PackagePathType, bufferLength : UInt32*, buffer : UInt8*, count : UInt32*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageInfo2(packageInfoReference, flags, packagePathType, bufferLength, buffer, count), "api-ms-win-appmodel-runtime-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-4.dll` at runtime: there is no import library for it.
  def checkIsMSIXPackage(packageFullName : Win32cr::Foundation::PWSTR, isMSIXPackage : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CheckIsMSIXPackage(packageFullName, isMSIXPackage), "api-ms-win-appmodel-runtime-l1-1-4.dll", link: false
    {% end %}
  end

  # Loaded from `kernelbase.dll` at runtime: there is no import library for it.
  def tryCreatePackageDependency(user : Win32cr::Security::PSID, packageFamilyName : Win32cr::Foundation::PWSTR, minVersion : Win32cr::Storage::Packaging::Appx::PACKAGE_VERSION, packageDependencyProcessorArchitectures : Win32cr::Storage::Packaging::Appx::PackageDependencyProcessorArchitectures, lifetimeKind : Win32cr::Storage::Packaging::Appx::PackageDependencyLifetimeKind, lifetimeArtifact : Win32cr::Foundation::PWSTR, options : Win32cr::Storage::Packaging::Appx::CreatePackageDependencyOptions, packageDependencyId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.TryCreatePackageDependency(user, packageFamilyName, minVersion, packageDependencyProcessorArchitectures, lifetimeKind, lifetimeArtifact, options, packageDependencyId), "kernelbase.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-7.dll` at runtime: there is no import library for it.
  def tryCreatePackageDependency2(user : Win32cr::Security::PSID, packageFamilyName : Win32cr::Foundation::PWSTR, minVersion : Win32cr::Storage::Packaging::Appx::PACKAGE_VERSION, packageDependencyProcessorArchitectures : Win32cr::Storage::Packaging::Appx::PackageDependencyProcessorArchitectures, lifetimeKind : Win32cr::Storage::Packaging::Appx::PackageDependencyLifetimeKind, lifetimeArtifact : Win32cr::Foundation::PWSTR, options : Win32cr::Storage::Packaging::Appx::CreatePackageDependencyOptions, lifetimeExpiration : Win32cr::Foundation::FILETIME*, packageDependencyId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.TryCreatePackageDependency2(user, packageFamilyName, minVersion, packageDependencyProcessorArchitectures, lifetimeKind, lifetimeArtifact, options, lifetimeExpiration, packageDependencyId), "api-ms-win-appmodel-runtime-l1-1-7.dll", link: false
    {% end %}
  end

  # Loaded from `kernelbase.dll` at runtime: there is no import library for it.
  def deletePackageDependency(packageDependencyId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DeletePackageDependency(packageDependencyId), "kernelbase.dll", link: false
    {% end %}
  end

  # Loaded from `kernelbase.dll` at runtime: there is no import library for it.
  def addPackageDependency(packageDependencyId : Win32cr::Foundation::PWSTR, rank : Int32, options : Win32cr::Storage::Packaging::Appx::AddPackageDependencyOptions, packageDependencyContext : Win32cr::Storage::Packaging::Appx::PACKAGEDEPENDENCY_CONTEXT*, packageFullName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AddPackageDependency(packageDependencyId, rank, options, packageDependencyContext, packageFullName), "kernelbase.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-7.dll` at runtime: there is no import library for it.
  def addPackageDependency2(packageDependencyId : Win32cr::Foundation::PWSTR, rank : Int32, options : Win32cr::Storage::Packaging::Appx::AddPackageDependencyOptions2, packageDependencyContext : Win32cr::Storage::Packaging::Appx::PACKAGEDEPENDENCY_CONTEXT*, packageFullName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AddPackageDependency2(packageDependencyId, rank, options, packageDependencyContext, packageFullName), "api-ms-win-appmodel-runtime-l1-1-7.dll", link: false
    {% end %}
  end

  # Loaded from `kernelbase.dll` at runtime: there is no import library for it.
  def removePackageDependency(packageDependencyContext : Win32cr::Storage::Packaging::Appx::PACKAGEDEPENDENCY_CONTEXT) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RemovePackageDependency(packageDependencyContext), "kernelbase.dll", link: false
    {% end %}
  end

  # Loaded from `kernelbase.dll` at runtime: there is no import library for it.
  def getResolvedPackageFullNameForPackageDependency(packageDependencyId : Win32cr::Foundation::PWSTR, packageFullName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetResolvedPackageFullNameForPackageDependency(packageDependencyId, packageFullName), "kernelbase.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-7.dll` at runtime: there is no import library for it.
  def getResolvedPackageFullNameForPackageDependency2(packageDependencyId : Win32cr::Foundation::PWSTR, packageFullName : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetResolvedPackageFullNameForPackageDependency2(packageDependencyId, packageFullName), "api-ms-win-appmodel-runtime-l1-1-7.dll", link: false
    {% end %}
  end

  # Loaded from `kernelbase.dll` at runtime: there is no import library for it.
  def getIdForPackageDependencyContext(packageDependencyContext : Win32cr::Storage::Packaging::Appx::PACKAGEDEPENDENCY_CONTEXT, packageDependencyId : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetIdForPackageDependencyContext(packageDependencyContext, packageDependencyId), "kernelbase.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-6.dll` at runtime: there is no import library for it.
  def getPackageGraphRevisionId : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageGraphRevisionId, "api-ms-win-appmodel-runtime-l1-1-6.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-7.dll` at runtime: there is no import library for it.
  def findPackageDependency(findPackageDependencyCriteria : Win32cr::Storage::Packaging::Appx::FindPackageDependencyCriteria*, packageDependencyIdsCount : UInt32*, packageDependencyIds : Win32cr::Foundation::PWSTR**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FindPackageDependency(findPackageDependencyCriteria, packageDependencyIdsCount, packageDependencyIds), "api-ms-win-appmodel-runtime-l1-1-7.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-7.dll` at runtime: there is no import library for it.
  def getPackageDependencyInformation(packageDependencyId : Win32cr::Foundation::PWSTR, user : Win32cr::Security::PSID*, packageFamilyName : Win32cr::Foundation::PWSTR*, minVersion : Win32cr::Storage::Packaging::Appx::PACKAGE_VERSION*, packageDependencyProcessorArchitectures : Win32cr::Storage::Packaging::Appx::PackageDependencyProcessorArchitectures*, lifetimeKind : Win32cr::Storage::Packaging::Appx::PackageDependencyLifetimeKind*, lifetimeArtifact : Win32cr::Foundation::PWSTR*, options : Win32cr::Storage::Packaging::Appx::CreatePackageDependencyOptions*, lifetimeExpiration : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPackageDependencyInformation(packageDependencyId, user, packageFamilyName, minVersion, packageDependencyProcessorArchitectures, lifetimeKind, lifetimeArtifact, options, lifetimeExpiration), "api-ms-win-appmodel-runtime-l1-1-7.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-appmodel-runtime-l1-1-7.dll` at runtime: there is no import library for it.
  def getProcessesUsingPackageDependency(packageDependencyId : Win32cr::Foundation::PWSTR, user : Win32cr::Security::PSID, scopeIsSystem : Win32cr::Foundation::BOOL, processIdsCount : UInt32*, processIds : UInt32**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessesUsingPackageDependency(packageDependencyId, user, scopeIsSystem, processIdsCount, processIds), "api-ms-win-appmodel-runtime-l1-1-7.dll", link: false
    {% end %}
  end

  def appPolicyGetLifecycleManagement(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyLifecycleManagement*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AppPolicyGetLifecycleManagement(processToken, policy), "kernel32.dll"
    {% end %}
  end

  def appPolicyGetWindowingModel(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyWindowingModel*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AppPolicyGetWindowingModel(processToken, policy), "kernel32.dll"
    {% end %}
  end

  def appPolicyGetMediaFoundationCodecLoading(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyMediaFoundationCodecLoading*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AppPolicyGetMediaFoundationCodecLoading(processToken, policy), "kernel32.dll"
    {% end %}
  end

  def appPolicyGetClrCompat(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyClrCompat*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AppPolicyGetClrCompat(processToken, policy), "kernel32.dll"
    {% end %}
  end

  def appPolicyGetThreadInitializationType(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyThreadInitializationType*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AppPolicyGetThreadInitializationType(processToken, policy), "kernel32.dll"
    {% end %}
  end

  def appPolicyGetShowDeveloperDiagnostic(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyShowDeveloperDiagnostic*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AppPolicyGetShowDeveloperDiagnostic(processToken, policy), "kernel32.dll"
    {% end %}
  end

  def appPolicyGetProcessTerminationMethod(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyProcessTerminationMethod*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AppPolicyGetProcessTerminationMethod(processToken, policy), "kernel32.dll"
    {% end %}
  end

  def appPolicyGetCreateFileAccess(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyCreateFileAccess*) : Win32cr::Foundation::WIN32_ERROR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AppPolicyGetCreateFileAccess(processToken, policy), "kernel32.dll"
    {% end %}
  end

  def createPackageVirtualizationContext(packageFamilyName : Win32cr::Foundation::PWSTR, context : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreatePackageVirtualizationContext(packageFamilyName, context), "kernel32.dll"
    {% end %}
  end

  def activatePackageVirtualizationContext(context : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE, cookie : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ActivatePackageVirtualizationContext(context, cookie), "kernel32.dll"
    {% end %}
  end

  def releasePackageVirtualizationContext(context : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ReleasePackageVirtualizationContext(context), "kernel32.dll"
    {% end %}
  end

  def deactivatePackageVirtualizationContext(cookie : LibC::UIntPtrT) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DeactivatePackageVirtualizationContext(cookie), "kernel32.dll"
    {% end %}
  end

  def duplicatePackageVirtualizationContext(sourceContext : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE, destContext : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DuplicatePackageVirtualizationContext(sourceContext, destContext), "kernel32.dll"
    {% end %}
  end

  def getCurrentPackageVirtualizationContext : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackageVirtualizationContext, "kernel32.dll"
    {% end %}
  end

  def getProcessesInVirtualizationContext(packageFamilyName : Win32cr::Foundation::PWSTR, count : UInt32*, processes : Win32cr::Foundation::HANDLE**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessesInVirtualizationContext(packageFamilyName, count, processes), "kernel32.dll"
    {% end %}
  end

  # Loaded from `kernelbase.dll` at runtime: there is no import library for it.
  def getCurrentPackageInfo3(flags : UInt32, packageInfoType : Win32cr::Storage::Packaging::Appx::PackageInfo3Type, bufferLength : UInt32*, buffer : Void*, count : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentPackageInfo3(flags, packageInfoType, bufferLength, buffer, count), "kernelbase.dll", link: false
    {% end %}
  end

  @[Link("kernel32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun GetCurrentPackageId(bufferLength : UInt32*, buffer : UInt8*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetCurrentPackageFullName(packageFullNameLength : UInt32*, packageFullName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetCurrentPackageFamilyName(packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetCurrentPackagePath(pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetPackageId(hProcess : Win32cr::Foundation::HANDLE, bufferLength : UInt32*, buffer : UInt8*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetPackageFullName(hProcess : Win32cr::Foundation::HANDLE, packageFullNameLength : UInt32*, packageFullName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # GetPackageFullNameFromToken is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # :nodoc:
    fun GetPackageFamilyName(hProcess : Win32cr::Foundation::HANDLE, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # GetPackageFamilyNameFromToken is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # :nodoc:
    fun GetPackagePath(packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID*, reserved : UInt32, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetPackagePathByFullName(packageFullName : Win32cr::Foundation::PWSTR, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetStagedPackagePathByFullName(packageFullName : Win32cr::Foundation::PWSTR, pathLength : UInt32*, path : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # GetPackagePathByFullName2 is loaded from api-ms-win-appmodel-runtime-l1-1-3.dll at runtime; there is no import library for it.

    # GetStagedPackagePathByFullName2 is loaded from api-ms-win-appmodel-runtime-l1-1-3.dll at runtime; there is no import library for it.

    # GetCurrentPackageInfo2 is loaded from api-ms-win-appmodel-runtime-l1-1-3.dll at runtime; there is no import library for it.

    # GetCurrentPackagePath2 is loaded from api-ms-win-appmodel-runtime-l1-1-3.dll at runtime; there is no import library for it.

    # :nodoc:
    fun GetCurrentApplicationUserModelId(applicationUserModelIdLength : UInt32*, applicationUserModelId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetApplicationUserModelId(hProcess : Win32cr::Foundation::HANDLE, applicationUserModelIdLength : UInt32*, applicationUserModelId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # GetApplicationUserModelIdFromToken is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # VerifyPackageFullName is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # VerifyPackageFamilyName is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # VerifyPackageId is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # VerifyApplicationUserModelId is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # VerifyPackageRelativeApplicationId is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # :nodoc:
    fun PackageIdFromFullName(packageFullName : Win32cr::Foundation::PWSTR, flags : UInt32, bufferLength : UInt32*, buffer : UInt8*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun PackageFullNameFromId(packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID*, packageFullNameLength : UInt32*, packageFullName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun PackageFamilyNameFromId(packageId : Win32cr::Storage::Packaging::Appx::PACKAGE_ID*, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun PackageFamilyNameFromFullName(packageFullName : Win32cr::Foundation::PWSTR, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun PackageNameAndPublisherIdFromFamilyName(packageFamilyName : Win32cr::Foundation::PWSTR, packageNameLength : UInt32*, packageName : Win32cr::Foundation::PWSTR, packagePublisherIdLength : UInt32*, packagePublisherId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun FormatApplicationUserModelId(packageFamilyName : Win32cr::Foundation::PWSTR, packageRelativeApplicationId : Win32cr::Foundation::PWSTR, applicationUserModelIdLength : UInt32*, applicationUserModelId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun ParseApplicationUserModelId(applicationUserModelId : Win32cr::Foundation::PWSTR, packageFamilyNameLength : UInt32*, packageFamilyName : Win32cr::Foundation::PWSTR, packageRelativeApplicationIdLength : UInt32*, packageRelativeApplicationId : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetPackagesByPackageFamily(packageFamilyName : Win32cr::Foundation::PWSTR, count : UInt32*, packageFullNames : Win32cr::Foundation::PWSTR*, bufferLength : UInt32*, buffer : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun FindPackagesByPackageFamily(packageFamilyName : Win32cr::Foundation::PWSTR, packageFilters : UInt32, count : UInt32*, packageFullNames : Win32cr::Foundation::PWSTR*, bufferLength : UInt32*, buffer : Win32cr::Foundation::PWSTR, packageProperties : UInt32*) : Win32cr::Foundation::WIN32_ERROR

    # GetStagedPackageOrigin is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # GetStagedPackageOrigin2 is loaded from api-ms-win-appmodel-runtime-l1-1-7.dll at runtime; there is no import library for it.

    # IsPackageFeatureSupported is loaded from api-ms-win-appmodel-runtime-l1-1-7.dll at runtime; there is no import library for it.

    # :nodoc:
    fun GetCurrentPackageInfo(flags : UInt32, bufferLength : UInt32*, buffer : UInt8*, count : UInt32*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun OpenPackageInfoByFullName(packageFullName : Win32cr::Foundation::PWSTR, reserved : UInt32, packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_**) : Win32cr::Foundation::WIN32_ERROR

    # OpenPackageInfoByFullNameForUser is loaded from api-ms-win-appmodel-runtime-l1-1-1.dll at runtime; there is no import library for it.

    # :nodoc:
    fun ClosePackageInfo(packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetPackageInfo(packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_*, flags : UInt32, bufferLength : UInt32*, buffer : UInt8*, count : UInt32*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun GetPackageApplicationIds(packageInfoReference : Win32cr::Storage::Packaging::Appx::PACKAGE_INFO_REFERENCE_*, bufferLength : UInt32*, buffer : UInt8*, count : UInt32*) : Win32cr::Foundation::WIN32_ERROR

    # GetPackageInfo2 is loaded from api-ms-win-appmodel-runtime-l1-1-3.dll at runtime; there is no import library for it.

    # CheckIsMSIXPackage is loaded from api-ms-win-appmodel-runtime-l1-1-4.dll at runtime; there is no import library for it.

    # TryCreatePackageDependency is loaded from kernelbase.dll at runtime; there is no import library for it.

    # TryCreatePackageDependency2 is loaded from api-ms-win-appmodel-runtime-l1-1-7.dll at runtime; there is no import library for it.

    # DeletePackageDependency is loaded from kernelbase.dll at runtime; there is no import library for it.

    # AddPackageDependency is loaded from kernelbase.dll at runtime; there is no import library for it.

    # AddPackageDependency2 is loaded from api-ms-win-appmodel-runtime-l1-1-7.dll at runtime; there is no import library for it.

    # RemovePackageDependency is loaded from kernelbase.dll at runtime; there is no import library for it.

    # GetResolvedPackageFullNameForPackageDependency is loaded from kernelbase.dll at runtime; there is no import library for it.

    # GetResolvedPackageFullNameForPackageDependency2 is loaded from api-ms-win-appmodel-runtime-l1-1-7.dll at runtime; there is no import library for it.

    # GetIdForPackageDependencyContext is loaded from kernelbase.dll at runtime; there is no import library for it.

    # GetPackageGraphRevisionId is loaded from api-ms-win-appmodel-runtime-l1-1-6.dll at runtime; there is no import library for it.

    # FindPackageDependency is loaded from api-ms-win-appmodel-runtime-l1-1-7.dll at runtime; there is no import library for it.

    # GetPackageDependencyInformation is loaded from api-ms-win-appmodel-runtime-l1-1-7.dll at runtime; there is no import library for it.

    # GetProcessesUsingPackageDependency is loaded from api-ms-win-appmodel-runtime-l1-1-7.dll at runtime; there is no import library for it.

    # :nodoc:
    fun AppPolicyGetLifecycleManagement(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyLifecycleManagement*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun AppPolicyGetWindowingModel(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyWindowingModel*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun AppPolicyGetMediaFoundationCodecLoading(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyMediaFoundationCodecLoading*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun AppPolicyGetClrCompat(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyClrCompat*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun AppPolicyGetThreadInitializationType(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyThreadInitializationType*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun AppPolicyGetShowDeveloperDiagnostic(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyShowDeveloperDiagnostic*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun AppPolicyGetProcessTerminationMethod(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyProcessTerminationMethod*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun AppPolicyGetCreateFileAccess(processToken : Win32cr::Foundation::HANDLE, policy : Win32cr::Storage::Packaging::Appx::AppPolicyCreateFileAccess*) : Win32cr::Foundation::WIN32_ERROR

    # :nodoc:
    fun CreatePackageVirtualizationContext(packageFamilyName : Win32cr::Foundation::PWSTR, context : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun ActivatePackageVirtualizationContext(context : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE, cookie : LibC::UIntPtrT*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun ReleasePackageVirtualizationContext(context : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE) : Void

    # :nodoc:
    fun DeactivatePackageVirtualizationContext(cookie : LibC::UIntPtrT) : Void

    # :nodoc:
    fun DuplicatePackageVirtualizationContext(sourceContext : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE, destContext : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun GetCurrentPackageVirtualizationContext : Win32cr::Storage::Packaging::Appx::PACKAGE_VIRTUALIZATION_CONTEXT_HANDLE

    # :nodoc:
    fun GetProcessesInVirtualizationContext(packageFamilyName : Win32cr::Foundation::PWSTR, count : UInt32*, processes : Win32cr::Foundation::HANDLE**) : Win32cr::Foundation::HRESULT

    # GetCurrentPackageInfo3 is loaded from kernelbase.dll at runtime; there is no import library for it.

  end
  {% end %}
end