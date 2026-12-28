require "./../foundation.cr"
require "./../system/com.cr"
require "./../ui/shell/properties_system.cr"
require "./../system/com/structured_storage.cr"

module Win32cr::Devices::FunctionDiscovery
  extend self
  FD_EVENTID_PRIVATE = 100_u32
  FD_EVENTID = 1000_u32
  FD_EVENTID_SEARCHCOMPLETE = 1000_u32
  FD_EVENTID_ASYNCTHREADEXIT = 1001_u32
  FD_EVENTID_SEARCHSTART = 1002_u32
  FD_EVENTID_IPADDRESSCHANGE = 1003_u32
  FD_EVENTID_QUERYREFRESH = 1004_u32
  SID_PnpProvider = LibC::GUID.new(0x8101368e_u32, 0xcabb_u16, 0x4426_u16, StaticArray[0xac_u8, 0xff_u8, 0x96_u8, 0xc4_u8, 0x10_u8, 0x81_u8, 0x20_u8, 0x0_u8])
  SID_UPnPActivator = LibC::GUID.new(0xd0d66eb_u32, 0xcf74_u16, 0x4164_u16, StaticArray[0xb5_u8, 0x2f_u8, 0x8_u8, 0x34_u8, 0x46_u8, 0x72_u8, 0xdd_u8, 0x46_u8])
  SID_EnumInterface = LibC::GUID.new(0x40eab0b9_u32, 0x4d7f_u16, 0x4b53_u16, StaticArray[0xa3_u8, 0x34_u8, 0x15_u8, 0x81_u8, 0xdd_u8, 0x90_u8, 0x41_u8, 0xf4_u8])
  SID_PNPXPropertyStore = LibC::GUID.new(0xa86530b1_u32, 0x542f_u16, 0x439f_u16, StaticArray[0xb7_u8, 0x1c_u8, 0xb0_u8, 0x75_u8, 0x6b_u8, 0x13_u8, 0x67_u8, 0x7a_u8])
  SID_PNPXAssociation = LibC::GUID.new(0xcee8ccc9_u32, 0x4f6b_u16, 0x4469_u16, StaticArray[0xa2_u8, 0x35_u8, 0x5a_u8, 0x22_u8, 0x86_u8, 0x9e_u8, 0xef_u8, 0x3_u8])
  SID_PNPXServiceCollection = LibC::GUID.new(0x439e80ee_u32, 0xa217_u16, 0x4712_u16, StaticArray[0x9f_u8, 0xa6_u8, 0xde_u8, 0xab_u8, 0xd9_u8, 0xc2_u8, 0xa7_u8, 0x27_u8])
  SID_FDPairingHandler = LibC::GUID.new(0x383b69fa_u32, 0x5486_u16, 0x49da_u16, StaticArray[0x91_u8, 0xf5_u8, 0xd6_u8, 0x3c_u8, 0x24_u8, 0xc8_u8, 0xe9_u8, 0xd0_u8])
  SID_EnumDeviceFunction = LibC::GUID.new(0x13e0e9e2_u32, 0xc3fa_u16, 0x4e3c_u16, StaticArray[0x90_u8, 0x6e_u8, 0x64_u8, 0x50_u8, 0x2f_u8, 0xa4_u8, 0xdc_u8, 0x95_u8])
  SID_UnpairProvider = LibC::GUID.new(0x89a502fc_u32, 0x857b_u16, 0x4698_u16, StaticArray[0xa0_u8, 0xb7_u8, 0x2_u8, 0x71_u8, 0x92_u8, 0x0_u8, 0x2f_u8, 0x9e_u8])
  SID_DeviceDisplayStatusManager = LibC::GUID.new(0xf59aa553_u32, 0x8309_u16, 0x46ca_u16, StaticArray[0x97_u8, 0x36_u8, 0x1a_u8, 0xc3_u8, 0xc6_u8, 0x2d_u8, 0x60_u8, 0x31_u8])
  SID_FunctionDiscoveryProviderRefresh = LibC::GUID.new(0x2b4cbdc9_u32, 0x31c4_u16, 0x40d4_u16, StaticArray[0xa6_u8, 0x2d_u8, 0x77_u8, 0x2a_u8, 0xa1_u8, 0x74_u8, 0xed_u8, 0x52_u8])
  SID_UninstallDeviceFunction = LibC::GUID.new(0xc920566e_u32, 0x5671_u16, 0x4496_u16, StaticArray[0x80_u8, 0x25_u8, 0xbf_u8, 0xb_u8, 0x89_u8, 0xbd_u8, 0x44_u8, 0xcd_u8])
  PKEY_FunctionInstance = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8c0c253_u32, 0xa154_u16, 0x4746_u16, StaticArray[0x90_u8, 0x5_u8, 0x82_u8, 0xde_u8, 0x53_u8, 0x17_u8, 0x14_u8, 0x8b_u8]), 1_u32)
  FMTID_FD = LibC::GUID.new(0x904b03a2_u32, 0x471d_u16, 0x423c_u16, StaticArray[0xa5_u8, 0x84_u8, 0xf3_u8, 0x48_u8, 0x32_u8, 0x38_u8, 0xa1_u8, 0x46_u8])
  FD_Visibility_Default = 0_u32
  FD_Visibility_Hidden = 1_u32
  FMTID_Device = LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8])
  FMTID_DeviceInterface = LibC::GUID.new(0x53808008_u32, 0x7bb_u16, 0x4661_u16, StaticArray[0xbc_u8, 0x3c_u8, 0xb5_u8, 0x95_u8, 0x3e_u8, 0x70_u8, 0x85_u8, 0x60_u8])
  PKEY_DeviceDisplay_Address = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 51_u32)
  PKEY_DeviceDisplay_DiscoveryMethod = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 52_u32)
  PKEY_DeviceDisplay_IsEncrypted = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 53_u32)
  PKEY_DeviceDisplay_IsAuthenticated = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 54_u32)
  PKEY_DeviceDisplay_IsConnected = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 55_u32)
  PKEY_DeviceDisplay_IsPaired = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 56_u32)
  PKEY_DeviceDisplay_Icon = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 57_u32)
  PKEY_DeviceDisplay_Version = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 65_u32)
  PKEY_DeviceDisplay_Last_Seen = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 66_u32)
  PKEY_DeviceDisplay_Last_Connected = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 67_u32)
  PKEY_DeviceDisplay_IsShowInDisconnectedState = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 68_u32)
  PKEY_DeviceDisplay_IsLocalMachine = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 70_u32)
  PKEY_DeviceDisplay_MetadataPath = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 71_u32)
  PKEY_DeviceDisplay_IsMetadataSearchInProgress = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 72_u32)
  PKEY_DeviceDisplay_MetadataChecksum = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 73_u32)
  PKEY_DeviceDisplay_IsNotInterestingForDisplay = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 74_u32)
  PKEY_DeviceDisplay_LaunchDeviceStageOnDeviceConnect = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 76_u32)
  PKEY_DeviceDisplay_LaunchDeviceStageFromExplorer = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 77_u32)
  PKEY_DeviceDisplay_BaselineExperienceId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 78_u32)
  PKEY_DeviceDisplay_IsDeviceUniquelyIdentifiable = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 79_u32)
  PKEY_DeviceDisplay_AssociationArray = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 80_u32)
  PKEY_DeviceDisplay_DeviceDescription1 = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 81_u32)
  PKEY_DeviceDisplay_DeviceDescription2 = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 82_u32)
  PKEY_DeviceDisplay_IsNotWorkingProperly = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 83_u32)
  PKEY_DeviceDisplay_IsSharedDevice = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 84_u32)
  PKEY_DeviceDisplay_IsNetworkDevice = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 85_u32)
  PKEY_DeviceDisplay_IsDefaultDevice = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 86_u32)
  PKEY_DeviceDisplay_MetadataCabinet = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 87_u32)
  PKEY_DeviceDisplay_RequiresPairingElevation = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 88_u32)
  PKEY_DeviceDisplay_ExperienceId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 89_u32)
  PKEY_DeviceDisplay_Category = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 90_u32)
  PKEY_DeviceDisplay_Category_Desc_Singular = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 91_u32)
  PKEY_DeviceDisplay_Category_Desc_Plural = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 92_u32)
  PKEY_DeviceDisplay_Category_Icon = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 93_u32)
  PKEY_DeviceDisplay_CategoryGroup_Desc = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 94_u32)
  PKEY_DeviceDisplay_CategoryGroup_Icon = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 95_u32)
  PKEY_DeviceDisplay_PrimaryCategory = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 97_u32)
  PKEY_DeviceDisplay_UnpairUninstall = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 98_u32)
  PKEY_DeviceDisplay_RequiresUninstallElevation = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 99_u32)
  PKEY_DeviceDisplay_DeviceFunctionSubRank = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 100_u32)
  PKEY_DeviceDisplay_AlwaysShowDeviceAsConnected = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 101_u32)
  PKEY_DeviceDisplay_FriendlyName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12288_u32)
  PKEY_DeviceDisplay_Manufacturer = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 8192_u32)
  PKEY_DeviceDisplay_ModelName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 8194_u32)
  PKEY_DeviceDisplay_ModelNumber = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 8195_u32)
  PKEY_DeviceDisplay_InstallInProgress = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x83da6326_u32, 0x97a6_u16, 0x4088_u16, StaticArray[0x94_u8, 0x53_u8, 0xa1_u8, 0x92_u8, 0x3f_u8, 0x57_u8, 0x3b_u8, 0x29_u8]), 9_u32)
  FMTID_Pairing = LibC::GUID.new(0x8807cae6_u32, 0x7db6_u16, 0x4f10_u16, StaticArray[0x8e_u8, 0xe4_u8, 0x43_u8, 0x5e_u8, 0xaa_u8, 0x13_u8, 0x92_u8, 0xbc_u8])
  PKEY_Pairing_ListItemText = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8807cae6_u32, 0x7db6_u16, 0x4f10_u16, StaticArray[0x8e_u8, 0xe4_u8, 0x43_u8, 0x5e_u8, 0xaa_u8, 0x13_u8, 0x92_u8, 0xbc_u8]), 1_u32)
  PKEY_Pairing_ListItemDescription = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8807cae6_u32, 0x7db6_u16, 0x4f10_u16, StaticArray[0x8e_u8, 0xe4_u8, 0x43_u8, 0x5e_u8, 0xaa_u8, 0x13_u8, 0x92_u8, 0xbc_u8]), 2_u32)
  PKEY_Pairing_ListItemIcon = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8807cae6_u32, 0x7db6_u16, 0x4f10_u16, StaticArray[0x8e_u8, 0xe4_u8, 0x43_u8, 0x5e_u8, 0xaa_u8, 0x13_u8, 0x92_u8, 0xbc_u8]), 3_u32)
  PKEY_Pairing_ListItemDefault = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8807cae6_u32, 0x7db6_u16, 0x4f10_u16, StaticArray[0x8e_u8, 0xe4_u8, 0x43_u8, 0x5e_u8, 0xaa_u8, 0x13_u8, 0x92_u8, 0xbc_u8]), 4_u32)
  PKEY_Pairing_IsWifiOnlyDevice = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8807cae6_u32, 0x7db6_u16, 0x4f10_u16, StaticArray[0x8e_u8, 0xe4_u8, 0x43_u8, 0x5e_u8, 0xaa_u8, 0x13_u8, 0x92_u8, 0xbc_u8]), 16_u32)
  DEVICEDISPLAY_DISCOVERYMETHOD_BLUETOOTH = "Bluetooth"
  DEVICEDISPLAY_DISCOVERYMETHOD_BLUETOOTH_LE = "Bluetooth Low Energy"
  DEVICEDISPLAY_DISCOVERYMETHOD_NETBIOS = "NetBIOS"
  DEVICEDISPLAY_DISCOVERYMETHOD_AD_PRINTER = "Published Printer"
  DEVICEDISPLAY_DISCOVERYMETHOD_PNP = "PnP"
  DEVICEDISPLAY_DISCOVERYMETHOD_UPNP = "UPnP"
  DEVICEDISPLAY_DISCOVERYMETHOD_WSD = "WSD"
  DEVICEDISPLAY_DISCOVERYMETHOD_WUSB = "WUSB"
  DEVICEDISPLAY_DISCOVERYMETHOD_WFD = "WiFiDirect"
  DEVICEDISPLAY_DISCOVERYMETHOD_ASP_INFRA = "AspInfra"
  PKEY_Device_BIOSVersion = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xeaee7f1d_u32, 0x6a33_u16, 0x44d1_u16, StaticArray[0x94_u8, 0x41_u8, 0x5f_u8, 0x46_u8, 0xde_u8, 0xf2_u8, 0x31_u8, 0x98_u8]), 9_u32)
  FMTID_WSD = LibC::GUID.new(0x92506491_u32, 0xff95_u16, 0x4724_u16, StaticArray[0xa0_u8, 0x5a_u8, 0x5b_u8, 0x81_u8, 0x88_u8, 0x5a_u8, 0x7c_u8, 0x92_u8])
  FMTID_PNPX = LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8])
  PKEY_PNPX_GlobalIdentity = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 4096_u32)
  PKEY_PNPX_Types = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 4097_u32)
  PKEY_PNPX_Scopes = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 4098_u32)
  PKEY_PNPX_XAddrs = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 4099_u32)
  PKEY_PNPX_MetadataVersion = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 4100_u32)
  PKEY_PNPX_ID = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 4101_u32)
  PKEY_PNPX_RemoteAddress = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 4102_u32)
  PKEY_PNPX_RootProxy = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 4103_u32)
  PKEY_PNPX_ManufacturerUrl = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 8193_u32)
  PKEY_PNPX_ModelUrl = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 8196_u32)
  PKEY_PNPX_Upc = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 8197_u32)
  PKEY_PNPX_PresentationUrl = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 8198_u32)
  PKEY_PNPX_FirmwareVersion = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12289_u32)
  PKEY_PNPX_SerialNumber = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12290_u32)
  PKEY_PNPX_DeviceCategory = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12292_u32)
  PKEY_PNPX_SecureChannel = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 28673_u32)
  PKEY_PNPX_CompactSignature = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 28674_u32)
  PKEY_PNPX_DeviceCertHash = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 28675_u32)
  PNPX_DEVICECATEGORY_COMPUTER = "Computers"
  PNPX_DEVICECATEGORY_INPUTDEVICE = "Input"
  PNPX_DEVICECATEGORY_PRINTER = "Printers"
  PNPX_DEVICECATEGORY_SCANNER = "Scanners"
  PNPX_DEVICECATEGORY_FAX = "FAX"
  PNPX_DEVICECATEGORY_MFP = "MFP"
  PNPX_DEVICECATEGORY_CAMERA = "Cameras"
  PNPX_DEVICECATEGORY_STORAGE = "Storage"
  PNPX_DEVICECATEGORY_NETWORK_INFRASTRUCTURE = "NetworkInfrastructure"
  PNPX_DEVICECATEGORY_DISPLAYS = "Displays"
  PNPX_DEVICECATEGORY_MULTIMEDIA_DEVICE = "MediaDevices"
  PNPX_DEVICECATEGORY_GAMING_DEVICE = "Gaming"
  PNPX_DEVICECATEGORY_TELEPHONE = "Phones"
  PNPX_DEVICECATEGORY_HOME_AUTOMATION_SYSTEM = "HomeAutomation"
  PNPX_DEVICECATEGORY_HOME_SECURITY_SYSTEM = "HomeSecurity"
  PNPX_DEVICECATEGORY_OTHER = "Other"
  PKEY_PNPX_DeviceCategory_Desc = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12293_u32)
  PKEY_PNPX_Category_Desc_NonPlural = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12304_u32)
  PKEY_PNPX_PhysicalAddress = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12294_u32)
  PKEY_PNPX_NetworkInterfaceLuid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12295_u32)
  PKEY_PNPX_NetworkInterfaceGuid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12296_u32)
  PKEY_PNPX_IpAddress = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 12297_u32)
  PKEY_PNPX_ServiceAddress = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 16384_u32)
  PKEY_PNPX_ServiceId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 16385_u32)
  PKEY_PNPX_ServiceTypes = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 16386_u32)
  PKEY_PNPX_ServiceControlUrl = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 16388_u32)
  PKEY_PNPX_ServiceDescUrl = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 16389_u32)
  PKEY_PNPX_ServiceEventSubUrl = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 16390_u32)
  PKEY_PNPX_DomainName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 20480_u32)
  PKEY_PNPX_ShareName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 20482_u32)
  PKEY_SSDP_AltLocationInfo = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 24576_u32)
  PKEY_SSDP_DevLifeTime = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 24577_u32)
  PKEY_SSDP_NetworkInterface = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 24578_u32)
  FMTID_PNPXDynamicProperty = LibC::GUID.new(0x4fc5077e_u32, 0xb686_u16, 0x44be_u16, StaticArray[0x93_u8, 0xe3_u8, 0x86_u8, 0xca_u8, 0xfe_u8, 0x36_u8, 0x8c_u8, 0xcd_u8])
  PKEY_PNPX_Installable = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4fc5077e_u32, 0xb686_u16, 0x44be_u16, StaticArray[0x93_u8, 0xe3_u8, 0x86_u8, 0xca_u8, 0xfe_u8, 0x36_u8, 0x8c_u8, 0xcd_u8]), 1_u32)
  PKEY_PNPX_Associated = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4fc5077e_u32, 0xb686_u16, 0x44be_u16, StaticArray[0x93_u8, 0xe3_u8, 0x86_u8, 0xca_u8, 0xfe_u8, 0x36_u8, 0x8c_u8, 0xcd_u8]), 2_u32)
  PKEY_PNPX_CompatibleTypes = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4fc5077e_u32, 0xb686_u16, 0x44be_u16, StaticArray[0x93_u8, 0xe3_u8, 0x86_u8, 0xca_u8, 0xfe_u8, 0x36_u8, 0x8c_u8, 0xcd_u8]), 3_u32)
  PKEY_PNPX_InstallState = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4fc5077e_u32, 0xb686_u16, 0x44be_u16, StaticArray[0x93_u8, 0xe3_u8, 0x86_u8, 0xca_u8, 0xfe_u8, 0x36_u8, 0x8c_u8, 0xcd_u8]), 4_u32)
  PNPX_INSTALLSTATE_NOTINSTALLED = 0_u32
  PNPX_INSTALLSTATE_INSTALLED = 1_u32
  PNPX_INSTALLSTATE_INSTALLING = 2_u32
  PNPX_INSTALLSTATE_FAILED = 3_u32
  PKEY_PNPX_Removable = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 28672_u32)
  PKEY_PNPX_IPBusEnumerated = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x656a3bb3_u32, 0xecc0_u16, 0x43fd_u16, StaticArray[0x84_u8, 0x77_u8, 0x4a_u8, 0xe0_u8, 0x40_u8, 0x4a_u8, 0x96_u8, 0xcd_u8]), 28688_u32)
  PKEY_WNET_Scope = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xdebda43a_u32, 0x37b3_u16, 0x4383_u16, StaticArray[0x91_u8, 0xe7_u8, 0x44_u8, 0x98_u8, 0xda_u8, 0x29_u8, 0x95_u8, 0xab_u8]), 1_u32)
  PKEY_WNET_Type = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xdebda43a_u32, 0x37b3_u16, 0x4383_u16, StaticArray[0x91_u8, 0xe7_u8, 0x44_u8, 0x98_u8, 0xda_u8, 0x29_u8, 0x95_u8, 0xab_u8]), 2_u32)
  PKEY_WNET_DisplayType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xdebda43a_u32, 0x37b3_u16, 0x4383_u16, StaticArray[0x91_u8, 0xe7_u8, 0x44_u8, 0x98_u8, 0xda_u8, 0x29_u8, 0x95_u8, 0xab_u8]), 3_u32)
  PKEY_WNET_Usage = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xdebda43a_u32, 0x37b3_u16, 0x4383_u16, StaticArray[0x91_u8, 0xe7_u8, 0x44_u8, 0x98_u8, 0xda_u8, 0x29_u8, 0x95_u8, 0xab_u8]), 4_u32)
  PKEY_WNET_LocalName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xdebda43a_u32, 0x37b3_u16, 0x4383_u16, StaticArray[0x91_u8, 0xe7_u8, 0x44_u8, 0x98_u8, 0xda_u8, 0x29_u8, 0x95_u8, 0xab_u8]), 5_u32)
  PKEY_WNET_RemoteName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xdebda43a_u32, 0x37b3_u16, 0x4383_u16, StaticArray[0x91_u8, 0xe7_u8, 0x44_u8, 0x98_u8, 0xda_u8, 0x29_u8, 0x95_u8, 0xab_u8]), 6_u32)
  PKEY_WNET_Comment = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xdebda43a_u32, 0x37b3_u16, 0x4383_u16, StaticArray[0x91_u8, 0xe7_u8, 0x44_u8, 0x98_u8, 0xda_u8, 0x29_u8, 0x95_u8, 0xab_u8]), 7_u32)
  PKEY_WNET_Provider = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xdebda43a_u32, 0x37b3_u16, 0x4383_u16, StaticArray[0x91_u8, 0xe7_u8, 0x44_u8, 0x98_u8, 0xda_u8, 0x29_u8, 0x95_u8, 0xab_u8]), 8_u32)
  PKEY_WCN_Version = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b80_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 1_u32)
  PKEY_WCN_RequestType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b81_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 2_u32)
  PKEY_WCN_AuthType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b82_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 3_u32)
  PKEY_WCN_EncryptType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b83_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 4_u32)
  PKEY_WCN_ConnType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b84_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 5_u32)
  PKEY_WCN_ConfigMethods = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b85_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 6_u32)
  PKEY_WCN_RfBand = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b87_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 8_u32)
  PKEY_WCN_AssocState = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b88_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 9_u32)
  PKEY_WCN_ConfigError = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b89_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 10_u32)
  PKEY_WCN_ConfigState = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b89_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 11_u32)
  PKEY_WCN_DevicePasswordId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b89_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 12_u32)
  PKEY_WCN_OSVersion = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b89_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 13_u32)
  PKEY_WCN_VendorExtension = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b8a_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 14_u32)
  PKEY_WCN_RegistrarType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x88190b8b_u32, 0x4684_u16, 0x11da_u16, StaticArray[0xa2_u8, 0x6a_u8, 0x0_u8, 0x2_u8, 0xb3_u8, 0x98_u8, 0x8e_u8, 0x81_u8]), 15_u32)
  PKEY_Hardware_Devinst = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 4097_u32)
  PKEY_Hardware_DisplayAttribute = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 5_u32)
  PKEY_Hardware_DriverDate = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 11_u32)
  PKEY_Hardware_DriverProvider = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 10_u32)
  PKEY_Hardware_DriverVersion = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 9_u32)
  PKEY_Hardware_Function = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 4099_u32)
  PKEY_Hardware_Icon = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 3_u32)
  PKEY_Hardware_Image = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 4098_u32)
  PKEY_Hardware_Manufacturer = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 6_u32)
  PKEY_Hardware_Model = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 7_u32)
  PKEY_Hardware_Name = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 2_u32)
  PKEY_Hardware_SerialNumber = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 8_u32)
  PKEY_Hardware_ShellAttributes = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 4100_u32)
  PKEY_Hardware_Status = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x5eaf3ef2_u32, 0xe0ca_u16, 0x4598_u16, StaticArray[0xbf_u8, 0x6_u8, 0x71_u8, 0xed_u8, 0x1d_u8, 0x9d_u8, 0xd9_u8, 0x53_u8]), 4096_u32)
  PKEY_NAME = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xb725f130_u32, 0x47ef_u16, 0x101a_u16, StaticArray[0xa5_u8, 0xf1_u8, 0x2_u8, 0x60_u8, 0x8c_u8, 0x9e_u8, 0xeb_u8, 0xac_u8]), 10_u32)
  PKEY_Device_DeviceDesc = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 2_u32)
  PKEY_Device_HardwareIds = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 3_u32)
  PKEY_Device_CompatibleIds = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 4_u32)
  PKEY_Device_Service = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 6_u32)
  PKEY_Device_Class = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 9_u32)
  PKEY_Device_ClassGuid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 10_u32)
  PKEY_Device_Driver = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 11_u32)
  PKEY_Device_ConfigFlags = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 12_u32)
  PKEY_Device_Manufacturer = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 13_u32)
  PKEY_Device_FriendlyName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 14_u32)
  PKEY_Device_LocationInfo = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 15_u32)
  PKEY_Device_PDOName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 16_u32)
  PKEY_Device_Capabilities = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 17_u32)
  PKEY_Device_UINumber = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 18_u32)
  PKEY_Device_UpperFilters = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 19_u32)
  PKEY_Device_LowerFilters = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 20_u32)
  PKEY_Device_BusTypeGuid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 21_u32)
  PKEY_Device_LegacyBusType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 22_u32)
  PKEY_Device_BusNumber = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 23_u32)
  PKEY_Device_EnumeratorName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 24_u32)
  PKEY_Device_Security = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 25_u32)
  PKEY_Device_SecuritySDS = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 26_u32)
  PKEY_Device_DevType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 27_u32)
  PKEY_Device_Exclusive = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 28_u32)
  PKEY_Device_Characteristics = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 29_u32)
  PKEY_Device_Address = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 30_u32)
  PKEY_Device_UINumberDescFormat = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 31_u32)
  PKEY_Device_PowerData = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 32_u32)
  PKEY_Device_RemovalPolicy = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 33_u32)
  PKEY_Device_RemovalPolicyDefault = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 34_u32)
  PKEY_Device_RemovalPolicyOverride = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 35_u32)
  PKEY_Device_InstallState = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 36_u32)
  PKEY_Device_LocationPaths = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 37_u32)
  PKEY_Device_BaseContainerId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa45c254e_u32, 0xdf1c_u16, 0x4efd_u16, StaticArray[0x80_u8, 0x20_u8, 0x67_u8, 0xd1_u8, 0x46_u8, 0xa8_u8, 0x50_u8, 0xe0_u8]), 38_u32)
  PKEY_Device_DevNodeStatus = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 2_u32)
  PKEY_Device_ProblemCode = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 3_u32)
  PKEY_Device_EjectionRelations = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 4_u32)
  PKEY_Device_RemovalRelations = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 5_u32)
  PKEY_Device_PowerRelations = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 6_u32)
  PKEY_Device_BusRelations = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 7_u32)
  PKEY_Device_Parent = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 8_u32)
  PKEY_Device_Children = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 9_u32)
  PKEY_Device_Siblings = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 10_u32)
  PKEY_Device_TransportRelations = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4340a6c5_u32, 0x93fa_u16, 0x4706_u16, StaticArray[0x97_u8, 0x2c_u8, 0x7b_u8, 0x64_u8, 0x80_u8, 0x8_u8, 0xa5_u8, 0xa7_u8]), 11_u32)
  PKEY_Device_Reported = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x80497100_u32, 0x8c73_u16, 0x48b9_u16, StaticArray[0xaa_u8, 0xd9_u8, 0xce_u8, 0x38_u8, 0x7e_u8, 0x19_u8, 0xc5_u8, 0x6e_u8]), 2_u32)
  PKEY_Device_Legacy = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x80497100_u32, 0x8c73_u16, 0x48b9_u16, StaticArray[0xaa_u8, 0xd9_u8, 0xce_u8, 0x38_u8, 0x7e_u8, 0x19_u8, 0xc5_u8, 0x6e_u8]), 3_u32)
  PKEY_Device_InstanceId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x78c34fc8_u32, 0x104a_u16, 0x4aca_u16, StaticArray[0x9e_u8, 0xa4_u8, 0x52_u8, 0x4d_u8, 0x52_u8, 0x99_u8, 0x6e_u8, 0x57_u8]), 256_u32)
  PKEY_Device_ContainerId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8c7ed206_u32, 0x3f8a_u16, 0x4827_u16, StaticArray[0xb3_u8, 0xab_u8, 0xae_u8, 0x9e_u8, 0x1f_u8, 0xae_u8, 0xfc_u8, 0x6c_u8]), 2_u32)
  PKEY_Device_ModelId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x80d81ea6_u32, 0x7473_u16, 0x4b0c_u16, StaticArray[0x82_u8, 0x16_u8, 0xef_u8, 0xc1_u8, 0x1a_u8, 0x2c_u8, 0x4c_u8, 0x8b_u8]), 2_u32)
  PKEY_Device_FriendlyNameAttributes = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x80d81ea6_u32, 0x7473_u16, 0x4b0c_u16, StaticArray[0x82_u8, 0x16_u8, 0xef_u8, 0xc1_u8, 0x1a_u8, 0x2c_u8, 0x4c_u8, 0x8b_u8]), 3_u32)
  PKEY_Device_ManufacturerAttributes = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x80d81ea6_u32, 0x7473_u16, 0x4b0c_u16, StaticArray[0x82_u8, 0x16_u8, 0xef_u8, 0xc1_u8, 0x1a_u8, 0x2c_u8, 0x4c_u8, 0x8b_u8]), 4_u32)
  PKEY_Device_PresenceNotForDevice = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x80d81ea6_u32, 0x7473_u16, 0x4b0c_u16, StaticArray[0x82_u8, 0x16_u8, 0xef_u8, 0xc1_u8, 0x1a_u8, 0x2c_u8, 0x4c_u8, 0x8b_u8]), 5_u32)
  PKEY_Device_SignalStrength = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x80d81ea6_u32, 0x7473_u16, 0x4b0c_u16, StaticArray[0x82_u8, 0x16_u8, 0xef_u8, 0xc1_u8, 0x1a_u8, 0x2c_u8, 0x4c_u8, 0x8b_u8]), 6_u32)
  PKEY_Device_IsAssociateableByUserAction = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x80d81ea6_u32, 0x7473_u16, 0x4b0c_u16, StaticArray[0x82_u8, 0x16_u8, 0xef_u8, 0xc1_u8, 0x1a_u8, 0x2c_u8, 0x4c_u8, 0x8b_u8]), 7_u32)
  PKEY_Numa_Proximity_Domain = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x540b947e_u32, 0x8b40_u16, 0x45bc_u16, StaticArray[0xa8_u8, 0xa2_u8, 0x6a_u8, 0xb_u8, 0x89_u8, 0x4c_u8, 0xbd_u8, 0xa2_u8]), 1_u32)
  PKEY_Device_DHP_Rebalance_Policy = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x540b947e_u32, 0x8b40_u16, 0x45bc_u16, StaticArray[0xa8_u8, 0xa2_u8, 0x6a_u8, 0xb_u8, 0x89_u8, 0x4c_u8, 0xbd_u8, 0xa2_u8]), 2_u32)
  PKEY_Device_Numa_Node = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x540b947e_u32, 0x8b40_u16, 0x45bc_u16, StaticArray[0xa8_u8, 0xa2_u8, 0x6a_u8, 0xb_u8, 0x89_u8, 0x4c_u8, 0xbd_u8, 0xa2_u8]), 3_u32)
  PKEY_Device_BusReportedDeviceDesc = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x540b947e_u32, 0x8b40_u16, 0x45bc_u16, StaticArray[0xa8_u8, 0xa2_u8, 0x6a_u8, 0xb_u8, 0x89_u8, 0x4c_u8, 0xbd_u8, 0xa2_u8]), 4_u32)
  PKEY_Device_InstallInProgress = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x83da6326_u32, 0x97a6_u16, 0x4088_u16, StaticArray[0x94_u8, 0x53_u8, 0xa1_u8, 0x92_u8, 0x3f_u8, 0x57_u8, 0x3b_u8, 0x29_u8]), 9_u32)
  PKEY_Device_DriverDate = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 2_u32)
  PKEY_Device_DriverVersion = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 3_u32)
  PKEY_Device_DriverDesc = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 4_u32)
  PKEY_Device_DriverInfPath = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 5_u32)
  PKEY_Device_DriverInfSection = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 6_u32)
  PKEY_Device_DriverInfSectionExt = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 7_u32)
  PKEY_Device_MatchingDeviceId = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 8_u32)
  PKEY_Device_DriverProvider = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 9_u32)
  PKEY_Device_DriverPropPageProvider = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 10_u32)
  PKEY_Device_DriverCoInstallers = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 11_u32)
  PKEY_Device_ResourcePickerTags = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 12_u32)
  PKEY_Device_ResourcePickerExceptions = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 13_u32)
  PKEY_Device_DriverRank = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 14_u32)
  PKEY_Device_DriverLogoLevel = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 15_u32)
  PKEY_Device_NoConnectSound = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 17_u32)
  PKEY_Device_GenericDriverInstalled = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 18_u32)
  PKEY_Device_AdditionalSoftwareRequested = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xa8b865dd_u32, 0x2e3d_u16, 0x4094_u16, StaticArray[0xad_u8, 0x97_u8, 0xe5_u8, 0x93_u8, 0xa7_u8, 0xc_u8, 0x75_u8, 0xd6_u8]), 19_u32)
  PKEY_Device_SafeRemovalRequired = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xafd97640_u32, 0x86a3_u16, 0x4210_u16, StaticArray[0xb6_u8, 0x7c_u8, 0x28_u8, 0x9c_u8, 0x41_u8, 0xaa_u8, 0xbe_u8, 0x55_u8]), 2_u32)
  PKEY_Device_SafeRemovalRequiredOverride = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xafd97640_u32, 0x86a3_u16, 0x4210_u16, StaticArray[0xb6_u8, 0x7c_u8, 0x28_u8, 0x9c_u8, 0x41_u8, 0xaa_u8, 0xbe_u8, 0x55_u8]), 3_u32)
  PKEY_DrvPkg_Model = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xcf73bb51_u32, 0x3abf_u16, 0x44a2_u16, StaticArray[0x85_u8, 0xe0_u8, 0x9a_u8, 0x3d_u8, 0xc7_u8, 0xa1_u8, 0x21_u8, 0x32_u8]), 2_u32)
  PKEY_DrvPkg_VendorWebSite = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xcf73bb51_u32, 0x3abf_u16, 0x44a2_u16, StaticArray[0x85_u8, 0xe0_u8, 0x9a_u8, 0x3d_u8, 0xc7_u8, 0xa1_u8, 0x21_u8, 0x32_u8]), 3_u32)
  PKEY_DrvPkg_DetailedDescription = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xcf73bb51_u32, 0x3abf_u16, 0x44a2_u16, StaticArray[0x85_u8, 0xe0_u8, 0x9a_u8, 0x3d_u8, 0xc7_u8, 0xa1_u8, 0x21_u8, 0x32_u8]), 4_u32)
  PKEY_DrvPkg_DocumentationLink = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xcf73bb51_u32, 0x3abf_u16, 0x44a2_u16, StaticArray[0x85_u8, 0xe0_u8, 0x9a_u8, 0x3d_u8, 0xc7_u8, 0xa1_u8, 0x21_u8, 0x32_u8]), 5_u32)
  PKEY_DrvPkg_Icon = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xcf73bb51_u32, 0x3abf_u16, 0x44a2_u16, StaticArray[0x85_u8, 0xe0_u8, 0x9a_u8, 0x3d_u8, 0xc7_u8, 0xa1_u8, 0x21_u8, 0x32_u8]), 6_u32)
  PKEY_DrvPkg_BrandingIcon = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0xcf73bb51_u32, 0x3abf_u16, 0x44a2_u16, StaticArray[0x85_u8, 0xe0_u8, 0x9a_u8, 0x3d_u8, 0xc7_u8, 0xa1_u8, 0x21_u8, 0x32_u8]), 7_u32)
  PKEY_DeviceClass_UpperFilters = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4321918b_u32, 0xf69e_u16, 0x470d_u16, StaticArray[0xa5_u8, 0xde_u8, 0x4d_u8, 0x88_u8, 0xc7_u8, 0x5a_u8, 0xd2_u8, 0x4b_u8]), 19_u32)
  PKEY_DeviceClass_LowerFilters = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4321918b_u32, 0xf69e_u16, 0x470d_u16, StaticArray[0xa5_u8, 0xde_u8, 0x4d_u8, 0x88_u8, 0xc7_u8, 0x5a_u8, 0xd2_u8, 0x4b_u8]), 20_u32)
  PKEY_DeviceClass_Security = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4321918b_u32, 0xf69e_u16, 0x470d_u16, StaticArray[0xa5_u8, 0xde_u8, 0x4d_u8, 0x88_u8, 0xc7_u8, 0x5a_u8, 0xd2_u8, 0x4b_u8]), 25_u32)
  PKEY_DeviceClass_SecuritySDS = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4321918b_u32, 0xf69e_u16, 0x470d_u16, StaticArray[0xa5_u8, 0xde_u8, 0x4d_u8, 0x88_u8, 0xc7_u8, 0x5a_u8, 0xd2_u8, 0x4b_u8]), 26_u32)
  PKEY_DeviceClass_DevType = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4321918b_u32, 0xf69e_u16, 0x470d_u16, StaticArray[0xa5_u8, 0xde_u8, 0x4d_u8, 0x88_u8, 0xc7_u8, 0x5a_u8, 0xd2_u8, 0x4b_u8]), 27_u32)
  PKEY_DeviceClass_Exclusive = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4321918b_u32, 0xf69e_u16, 0x470d_u16, StaticArray[0xa5_u8, 0xde_u8, 0x4d_u8, 0x88_u8, 0xc7_u8, 0x5a_u8, 0xd2_u8, 0x4b_u8]), 28_u32)
  PKEY_DeviceClass_Characteristics = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x4321918b_u32, 0xf69e_u16, 0x470d_u16, StaticArray[0xa5_u8, 0xde_u8, 0x4d_u8, 0x88_u8, 0xc7_u8, 0x5a_u8, 0xd2_u8, 0x4b_u8]), 29_u32)
  PKEY_DeviceClass_Name = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 2_u32)
  PKEY_DeviceClass_ClassName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 3_u32)
  PKEY_DeviceClass_Icon = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 4_u32)
  PKEY_DeviceClass_ClassInstaller = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 5_u32)
  PKEY_DeviceClass_PropPageProvider = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 6_u32)
  PKEY_DeviceClass_NoInstallClass = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 7_u32)
  PKEY_DeviceClass_NoDisplayClass = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 8_u32)
  PKEY_DeviceClass_SilentInstall = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 9_u32)
  PKEY_DeviceClass_NoUseClass = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 10_u32)
  PKEY_DeviceClass_DefaultService = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 11_u32)
  PKEY_DeviceClass_IconPath = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x259abffc_u32, 0x50a7_u16, 0x47ce_u16, StaticArray[0xaf_u8, 0x8_u8, 0x68_u8, 0xc9_u8, 0xa7_u8, 0xd7_u8, 0x33_u8, 0x66_u8]), 12_u32)
  PKEY_DeviceClass_ClassCoInstallers = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x713d1703_u32, 0xa2e2_u16, 0x49f5_u16, StaticArray[0x92_u8, 0x14_u8, 0x56_u8, 0x47_u8, 0x2e_u8, 0xf3_u8, 0xda_u8, 0x5c_u8]), 2_u32)
  PKEY_DeviceInterface_FriendlyName = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x26e516e_u32, 0xb814_u16, 0x414b_u16, StaticArray[0x83_u8, 0xcd_u8, 0x85_u8, 0x6d_u8, 0x6f_u8, 0xef_u8, 0x48_u8, 0x22_u8]), 2_u32)
  PKEY_DeviceInterface_Enabled = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x26e516e_u32, 0xb814_u16, 0x414b_u16, StaticArray[0x83_u8, 0xcd_u8, 0x85_u8, 0x6d_u8, 0x6f_u8, 0xef_u8, 0x48_u8, 0x22_u8]), 3_u32)
  PKEY_DeviceInterface_ClassGuid = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x26e516e_u32, 0xb814_u16, 0x414b_u16, StaticArray[0x83_u8, 0xcd_u8, 0x85_u8, 0x6d_u8, 0x6f_u8, 0xef_u8, 0x48_u8, 0x22_u8]), 4_u32)
  PKEY_DeviceInterfaceClass_DefaultInterface = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x14c83a99_u32, 0xb3f_u16, 0x44b7_u16, StaticArray[0xbe_u8, 0x4c_u8, 0xa1_u8, 0x78_u8, 0xd3_u8, 0x99_u8, 0x5_u8, 0x64_u8]), 2_u32)
  FD_LONGHORN = 1_u32
  FD_SUBKEY = "SOFTWARE\\Microsoft\\Function Discovery\\"
  FCTN_CATEGORY_PNP = "Provider\\Microsoft.Base.PnP"
  FCTN_CATEGORY_REGISTRY = "Provider\\Microsoft.Base.Registry"
  FCTN_CATEGORY_SSDP = "Provider\\Microsoft.Networking.SSDP"
  FCTN_CATEGORY_WSDISCOVERY = "Provider\\Microsoft.Networking.WSD"
  FCTN_CATEGORY_NETBIOS = "Provider\\Microsoft.Networking.Netbios"
  FCTN_CATEGORY_WCN = "Provider\\Microsoft.Networking.WCN"
  FCTN_CATEGORY_PUBLICATION = "Provider\\Microsoft.Base.Publication"
  FCTN_CATEGORY_PNPXASSOCIATION = "Provider\\Microsoft.PnPX.Association"
  FCTN_CATEGORY_BT = "Provider\\Microsoft.Devices.Bluetooth"
  FCTN_CATEGORY_WUSB = "Provider\\Microsoft.Devices.WirelessUSB"
  FCTN_CATEGORY_DEVICEDISPLAYOBJECTS = "Provider\\Microsoft.Base.DeviceDisplayObjects"
  FCTN_CATEGORY_DEVQUERYOBJECTS = "Provider\\Microsoft.Base.DevQueryObjects"
  FCTN_CATEGORY_NETWORKDEVICES = "Layered\\Microsoft.Networking.Devices"
  FCTN_CATEGORY_DEVICES = "Layered\\Microsoft.Base.Devices"
  FCTN_CATEGORY_DEVICEFUNCTIONENUMERATORS = "Layered\\Microsoft.Devices.FunctionEnumerators"
  FCTN_CATEGORY_DEVICEPAIRING = "Layered\\Microsoft.Base.DevicePairing"
  FCTN_SUBCAT_DEVICES_WSDPRINTERS = "WSDPrinters"
  FCTN_SUBCAT_NETWORKDEVICES_SSDP = "SSDP"
  FCTN_SUBCAT_NETWORKDEVICES_WSD = "WSD"
  FCTN_SUBCAT_REG_PUBLICATION = "Publication"
  FCTN_SUBCAT_REG_DIRECTED = "Directed"
  MAX_FDCONSTRAINTNAME_LENGTH = 100_u32
  MAX_FDCONSTRAINTVALUE_LENGTH = 1000_u32
  FD_QUERYCONSTRAINT_PROVIDERINSTANCEID = "ProviderInstanceID"
  FD_QUERYCONSTRAINT_SUBCATEGORY = "Subcategory"
  FD_QUERYCONSTRAINT_RECURSESUBCATEGORY = "RecurseSubcategory"
  FD_QUERYCONSTRAINT_VISIBILITY = "Visibility"
  FD_QUERYCONSTRAINT_COMCLSCONTEXT = "COMClsContext"
  FD_QUERYCONSTRAINT_ROUTINGSCOPE = "RoutingScope"
  FD_CONSTRAINTVALUE_TRUE = "TRUE"
  FD_CONSTRAINTVALUE_FALSE = "FALSE"
  FD_CONSTRAINTVALUE_RECURSESUBCATEGORY_TRUE = "TRUE"
  FD_CONSTRAINTVALUE_VISIBILITY_DEFAULT = "0"
  FD_CONSTRAINTVALUE_VISIBILITY_ALL = "1"
  FD_CONSTRAINTVALUE_COMCLSCONTEXT_INPROC_SERVER = "1"
  FD_CONSTRAINTVALUE_COMCLSCONTEXT_LOCAL_SERVER = "4"
  FD_CONSTRAINTVALUE_PAIRED = "Paired"
  FD_CONSTRAINTVALUE_UNPAIRED = "UnPaired"
  FD_CONSTRAINTVALUE_ALL = "All"
  FD_CONSTRAINTVALUE_ROUTINGSCOPE_ALL = "All"
  FD_CONSTRAINTVALUE_ROUTINGSCOPE_DIRECT = "Direct"
  FD_QUERYCONSTRAINT_PAIRING_STATE = "PairingState"
  FD_QUERYCONSTRAINT_INQUIRY_TIMEOUT = "InquiryModeTimeout"
  PROVIDERPNP_QUERYCONSTRAINT_INTERFACECLASS = "InterfaceClass"
  PROVIDERPNP_QUERYCONSTRAINT_NOTPRESENT = "NotPresent"
  PROVIDERPNP_QUERYCONSTRAINT_NOTIFICATIONSONLY = "NotifyOnly"
  PNP_CONSTRAINTVALUE_NOTPRESENT = "TRUE"
  PNP_CONSTRAINTVALUE_NOTIFICATIONSONLY = "TRUE"
  PROVIDERSSDP_QUERYCONSTRAINT_TYPE = "Type"
  PROVIDERSSDP_QUERYCONSTRAINT_CUSTOMXMLPROPERTY = "CustomXmlProperty"
  SSDP_CONSTRAINTVALUE_TYPE_ALL = "ssdp:all"
  SSDP_CONSTRAINTVALUE_TYPE_ROOT = "upnp:rootdevice"
  SSDP_CONSTRAINTVALUE_TYPE_DEVICE_PREFIX = "urn:schemas-upnp-org:device:"
  SSDP_CONSTRAINTVALUE_TYPE_SVC_PREFIX = "urn:schemas-upnp-org:service:"
  PROVIDERWSD_QUERYCONSTRAINT_DIRECTEDADDRESS = "RemoteAddress"
  PROVIDERWSD_QUERYCONSTRAINT_TYPE = "Type"
  PROVIDERWSD_QUERYCONSTRAINT_SCOPE = "Scope"
  PROVIDERWSD_QUERYCONSTRAINT_SECURITY_REQUIREMENTS = "SecurityRequirements"
  PROVIDERWSD_QUERYCONSTRAINT_SSL_CERT_FOR_CLIENT_AUTH = "SSLClientAuthCert"
  PROVIDERWSD_QUERYCONSTRAINT_SSL_CERTHASH_FOR_SERVER_AUTH = "SSLServerAuthCertHash"
  WSD_CONSTRAINTVALUE_REQUIRE_SECURECHANNEL = "1"
  WSD_CONSTRAINTVALUE_REQUIRE_SECURECHANNEL_AND_COMPACTSIGNATURE = "2"
  WSD_CONSTRAINTVALUE_NO_TRUST_VERIFICATION = "3"
  PROVIDERWNET_QUERYCONSTRAINT_TYPE = "Type"
  PROVIDERWNET_QUERYCONSTRAINT_PROPERTIES = "Properties"
  PROVIDERWNET_QUERYCONSTRAINT_RESOURCETYPE = "ResourceType"
  WNET_CONSTRAINTVALUE_TYPE_ALL = "All"
  WNET_CONSTRAINTVALUE_TYPE_SERVER = "Server"
  WNET_CONSTRAINTVALUE_TYPE_DOMAIN = "Domain"
  WNET_CONSTRAINTVALUE_PROPERTIES_ALL = "All"
  WNET_CONSTRAINTVALUE_PROPERTIES_LIMITED = "Limited"
  WNET_CONSTRAINTVALUE_RESOURCETYPE_DISK = "Disk"
  WNET_CONSTRAINTVALUE_RESOURCETYPE_PRINTER = "Printer"
  WNET_CONSTRAINTVALUE_RESOURCETYPE_DISKORPRINTER = "DiskOrPrinter"
  ONLINE_PROVIDER_DEVICES_QUERYCONSTRAINT_OWNERNAME = "OwnerName"
  PROVIDERDDO_QUERYCONSTRAINT_DEVICEFUNCTIONDISPLAYOBJECTS = "DeviceFunctionDisplayObjects"
  PROVIDERDDO_QUERYCONSTRAINT_ONLYCONNECTEDDEVICES = "OnlyConnectedDevices"
  PROVIDERDDO_QUERYCONSTRAINT_DEVICEINTERFACES = "DeviceInterfaces"
  E_FDPAIRING_NOCONNECTION = -1882193919_i32
  E_FDPAIRING_HWFAILURE = -1882193918_i32
  E_FDPAIRING_AUTHFAILURE = -1882193917_i32
  E_FDPAIRING_CONNECTTIMEOUT = -1882193916_i32
  E_FDPAIRING_TOOMANYCONNECTIONS = -1882193915_i32
  E_FDPAIRING_AUTHNOTALLOWED = -1882193914_i32
  E_FDPAIRING_IPBUSDISABLED = -1882193913_i32
  E_FDPAIRING_NOPROFILES = -1882193912_i32
  LIBID_PNPXAssociation = LibC::GUID.new(0xcee8ccc9_u32, 0x4f6b_u16, 0x4469_u16, StaticArray[0xa2_u8, 0x35_u8, 0x5a_u8, 0x22_u8, 0x86_u8, 0x9e_u8, 0xef_u8, 0x3_u8])

  CLSID_PNPXAssociation = LibC::GUID.new(0xcee8ccc9_u32, 0x4f6b_u16, 0x4469_u16, StaticArray[0xa2_u8, 0x35_u8, 0x5a_u8, 0x22_u8, 0x86_u8, 0x9e_u8, 0xef_u8, 0x3_u8])

  CLSID_PNPXPairingHandler = LibC::GUID.new(0xb8a27942_u32, 0xade7_u16, 0x4085_u16, StaticArray[0xaa_u8, 0x6e_u8, 0x4f_u8, 0xad_u8, 0xc7_u8, 0xad_u8, 0xa1_u8, 0xef_u8])

  CLSID_FunctionDiscovery = LibC::GUID.new(0xc72be2ec_u32, 0x8e90_u16, 0x452c_u16, StaticArray[0xb2_u8, 0x9a_u8, 0xab_u8, 0x8f_u8, 0xf1_u8, 0xc0_u8, 0x71_u8, 0xfc_u8])

  CLSID_PropertyStore = LibC::GUID.new(0xe4796550_u32, 0xdf61_u16, 0x448b_u16, StaticArray[0x91_u8, 0x93_u8, 0x13_u8, 0xfc_u8, 0x13_u8, 0x41_u8, 0xb1_u8, 0x63_u8])

  CLSID_FunctionInstanceCollection = LibC::GUID.new(0xba818ce5_u32, 0xb55f_u16, 0x443f_u16, StaticArray[0xad_u8, 0x39_u8, 0x2f_u8, 0xe8_u8, 0x9b_u8, 0xe6_u8, 0x19_u8, 0x1f_u8])

  CLSID_PropertyStoreCollection = LibC::GUID.new(0xedd36029_u32, 0xd753_u16, 0x4862_u16, StaticArray[0xaa_u8, 0x5b_u8, 0x5b_u8, 0xcc_u8, 0xad_u8, 0x2a_u8, 0x4d_u8, 0x29_u8])

  enum PropertyConstraint
    QC_EQUALS = 0_i32
    QC_NOTEQUAL = 1_i32
    QC_LESSTHAN = 2_i32
    QC_LESSTHANOREQUAL = 3_i32
    QC_GREATERTHAN = 4_i32
    QC_GREATERTHANOREQUAL = 5_i32
    QC_STARTSWITH = 6_i32
    QC_EXISTS = 7_i32
    QC_DOESNOTEXIST = 8_i32
    QC_CONTAINS = 9_i32
  end
  enum SystemVisibilityFlags
    SVF_SYSTEM = 0_i32
    SVF_USER = 1_i32
  end
  enum QueryUpdateAction
    QUA_ADD = 0_i32
    QUA_REMOVE = 1_i32
    QUA_CHANGE = 2_i32
  end
  enum QueryCategoryType
    QCT_PROVIDER = 0_i32
    QCT_LAYERED = 1_i32
  end

  @[Extern]
  struct IFunctionDiscoveryNotificationVtable
    getter query_interface : Proc(IFunctionDiscoveryNotification*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionDiscoveryNotification*, UInt32)
    getter release : Proc(IFunctionDiscoveryNotification*, UInt32)
    getter on_update : Proc(IFunctionDiscoveryNotification*, Win32cr::Devices::FunctionDiscovery::QueryUpdateAction, UInt64, Void*, Win32cr::Foundation::HRESULT)
    getter on_error : Proc(IFunctionDiscoveryNotification*, Win32cr::Foundation::HRESULT, UInt64, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter on_event : Proc(IFunctionDiscoveryNotification*, UInt32, UInt64, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @on_update, @on_error, @on_event)
    end
  end

  @[Extern]
  struct IFunctionDiscoveryNotification
    GUID = LibC::GUID.new(0x5f6c1ba8_u32, 0x5330_u16, 0x422e_u16, StaticArray[0xa3_u8, 0x68_u8, 0x57_u8, 0x2b_u8, 0x24_u8, 0x4d_u8, 0x3f_u8, 0x87_u8])
    getter lpVtbl : IFunctionDiscoveryNotificationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionDiscoveryNotification*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionDiscoveryNotification*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionDiscoveryNotification*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def on_update(this : IFunctionDiscoveryNotification*, enumQueryUpdateAction : Win32cr::Devices::FunctionDiscovery::QueryUpdateAction, fdqcQueryContext : UInt64, pIFunctionInstance : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_update.call(this, enumQueryUpdateAction, fdqcQueryContext, pIFunctionInstance)
    end
    def on_error(this : IFunctionDiscoveryNotification*, hr : Win32cr::Foundation::HRESULT, fdqcQueryContext : UInt64, pszProvider : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_error.call(this, hr, fdqcQueryContext, pszProvider)
    end
    def on_event(this : IFunctionDiscoveryNotification*, dwEventID : UInt32, fdqcQueryContext : UInt64, pszProvider : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_event.call(this, dwEventID, fdqcQueryContext, pszProvider)
    end

  end

  @[Extern]
  struct IFunctionDiscoveryVtable
    getter query_interface : Proc(IFunctionDiscovery*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionDiscovery*, UInt32)
    getter release : Proc(IFunctionDiscovery*, UInt32)
    getter get_instance_collection : Proc(IFunctionDiscovery*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Void**, Win32cr::Foundation::HRESULT)
    getter get_instance : Proc(IFunctionDiscovery*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_instance_collection_query : Proc(IFunctionDiscovery*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL, Void*, UInt64*, Void**, Win32cr::Foundation::HRESULT)
    getter create_instance_query : Proc(IFunctionDiscovery*, Win32cr::Foundation::PWSTR, Void*, UInt64*, Void**, Win32cr::Foundation::HRESULT)
    getter add_instance : Proc(IFunctionDiscovery*, Win32cr::Devices::FunctionDiscovery::SystemVisibilityFlags, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter remove_instance : Proc(IFunctionDiscovery*, Win32cr::Devices::FunctionDiscovery::SystemVisibilityFlags, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_instance_collection, @get_instance, @create_instance_collection_query, @create_instance_query, @add_instance, @remove_instance)
    end
  end

  @[Extern]
  struct IFunctionDiscovery
    GUID = LibC::GUID.new(0x4df99b70_u32, 0xe148_u16, 0x4432_u16, StaticArray[0xb0_u8, 0x4_u8, 0x4c_u8, 0x9e_u8, 0xeb_u8, 0x53_u8, 0x5a_u8, 0x5e_u8])
    getter lpVtbl : IFunctionDiscoveryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionDiscovery*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionDiscovery*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionDiscovery*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_instance_collection(this : IFunctionDiscovery*, pszCategory : Win32cr::Foundation::PWSTR, pszSubCategory : Win32cr::Foundation::PWSTR, fIncludeAllSubCategories : Win32cr::Foundation::BOOL, ppIFunctionInstanceCollection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_instance_collection.call(this, pszCategory, pszSubCategory, fIncludeAllSubCategories, ppIFunctionInstanceCollection)
    end
    def get_instance(this : IFunctionDiscovery*, pszFunctionInstanceIdentity : Win32cr::Foundation::PWSTR, ppIFunctionInstance : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_instance.call(this, pszFunctionInstanceIdentity, ppIFunctionInstance)
    end
    def create_instance_collection_query(this : IFunctionDiscovery*, pszCategory : Win32cr::Foundation::PWSTR, pszSubCategory : Win32cr::Foundation::PWSTR, fIncludeAllSubCategories : Win32cr::Foundation::BOOL, pIFunctionDiscoveryNotification : Void*, pfdqcQueryContext : UInt64*, ppIFunctionInstanceCollectionQuery : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance_collection_query.call(this, pszCategory, pszSubCategory, fIncludeAllSubCategories, pIFunctionDiscoveryNotification, pfdqcQueryContext, ppIFunctionInstanceCollectionQuery)
    end
    def create_instance_query(this : IFunctionDiscovery*, pszFunctionInstanceIdentity : Win32cr::Foundation::PWSTR, pIFunctionDiscoveryNotification : Void*, pfdqcQueryContext : UInt64*, ppIFunctionInstanceQuery : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance_query.call(this, pszFunctionInstanceIdentity, pIFunctionDiscoveryNotification, pfdqcQueryContext, ppIFunctionInstanceQuery)
    end
    def add_instance(this : IFunctionDiscovery*, enumSystemVisibility : Win32cr::Devices::FunctionDiscovery::SystemVisibilityFlags, pszCategory : Win32cr::Foundation::PWSTR, pszSubCategory : Win32cr::Foundation::PWSTR, pszCategoryIdentity : Win32cr::Foundation::PWSTR, ppIFunctionInstance : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_instance.call(this, enumSystemVisibility, pszCategory, pszSubCategory, pszCategoryIdentity, ppIFunctionInstance)
    end
    def remove_instance(this : IFunctionDiscovery*, enumSystemVisibility : Win32cr::Devices::FunctionDiscovery::SystemVisibilityFlags, pszCategory : Win32cr::Foundation::PWSTR, pszSubCategory : Win32cr::Foundation::PWSTR, pszCategoryIdentity : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_instance.call(this, enumSystemVisibility, pszCategory, pszSubCategory, pszCategoryIdentity)
    end

  end

  @[Extern]
  struct IFunctionInstanceVtable
    getter query_interface : Proc(IFunctionInstance*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionInstance*, UInt32)
    getter release : Proc(IFunctionInstance*, UInt32)
    getter query_service : Proc(IFunctionInstance*, LibC::GUID*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter get_id : Proc(IFunctionInstance*, UInt16**, Win32cr::Foundation::HRESULT)
    getter get_provider_instance_id : Proc(IFunctionInstance*, UInt16**, Win32cr::Foundation::HRESULT)
    getter open_property_store : Proc(IFunctionInstance*, Win32cr::System::Com::STGM, Void**, Win32cr::Foundation::HRESULT)
    getter get_category : Proc(IFunctionInstance*, UInt16**, UInt16**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @query_service, @get_id, @get_provider_instance_id, @open_property_store, @get_category)
    end
  end

  @[Extern]
  struct IFunctionInstance
    GUID = LibC::GUID.new(0x33591c10_u32, 0xbed_u16, 0x4f02_u16, StaticArray[0xb0_u8, 0xab_u8, 0x15_u8, 0x30_u8, 0xd5_u8, 0x53_u8, 0x3e_u8, 0xe9_u8])
    getter lpVtbl : IFunctionInstanceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionInstance*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionInstance*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionInstance*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def query_service(this : IFunctionInstance*, guidService : LibC::GUID*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_service.call(this, guidService, riid, ppvObject)
    end
    def get_id(this : IFunctionInstance*, ppszCoMemIdentity : UInt16**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_id.call(this, ppszCoMemIdentity)
    end
    def get_provider_instance_id(this : IFunctionInstance*, ppszCoMemProviderInstanceIdentity : UInt16**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_provider_instance_id.call(this, ppszCoMemProviderInstanceIdentity)
    end
    def open_property_store(this : IFunctionInstance*, dwStgAccess : Win32cr::System::Com::STGM, ppIPropertyStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.open_property_store.call(this, dwStgAccess, ppIPropertyStore)
    end
    def get_category(this : IFunctionInstance*, ppszCoMemCategory : UInt16**, ppszCoMemSubCategory : UInt16**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_category.call(this, ppszCoMemCategory, ppszCoMemSubCategory)
    end

  end

  @[Extern]
  struct IFunctionInstanceCollectionVtable
    getter query_interface : Proc(IFunctionInstanceCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionInstanceCollection*, UInt32)
    getter release : Proc(IFunctionInstanceCollection*, UInt32)
    getter get_count : Proc(IFunctionInstanceCollection*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get : Proc(IFunctionInstanceCollection*, Win32cr::Foundation::PWSTR, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter item : Proc(IFunctionInstanceCollection*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter add : Proc(IFunctionInstanceCollection*, Void*, Win32cr::Foundation::HRESULT)
    getter remove : Proc(IFunctionInstanceCollection*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter delete : Proc(IFunctionInstanceCollection*, UInt32, Win32cr::Foundation::HRESULT)
    getter delete_all : Proc(IFunctionInstanceCollection*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_count, @get, @item, @add, @remove, @delete, @delete_all)
    end
  end

  @[Extern]
  struct IFunctionInstanceCollection
    GUID = LibC::GUID.new(0xf0a3d895_u32, 0x855c_u16, 0x42a2_u16, StaticArray[0x94_u8, 0x8d_u8, 0x2f_u8, 0x97_u8, 0xd4_u8, 0x50_u8, 0xec_u8, 0xb1_u8])
    getter lpVtbl : IFunctionInstanceCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionInstanceCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionInstanceCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionInstanceCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_count(this : IFunctionInstanceCollection*, pdwCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pdwCount)
    end
    def get(this : IFunctionInstanceCollection*, pszInstanceIdentity : Win32cr::Foundation::PWSTR, pdwIndex : UInt32*, ppIFunctionInstance : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get.call(this, pszInstanceIdentity, pdwIndex, ppIFunctionInstance)
    end
    def item(this : IFunctionInstanceCollection*, dwIndex : UInt32, ppIFunctionInstance : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, dwIndex, ppIFunctionInstance)
    end
    def add(this : IFunctionInstanceCollection*, pIFunctionInstance : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add.call(this, pIFunctionInstance)
    end
    def remove(this : IFunctionInstanceCollection*, dwIndex : UInt32, ppIFunctionInstance : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove.call(this, dwIndex, ppIFunctionInstance)
    end
    def delete(this : IFunctionInstanceCollection*, dwIndex : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete.call(this, dwIndex)
    end
    def delete_all(this : IFunctionInstanceCollection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_all.call(this)
    end

  end

  @[Extern]
  struct IPropertyStoreCollectionVtable
    getter query_interface : Proc(IPropertyStoreCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPropertyStoreCollection*, UInt32)
    getter release : Proc(IPropertyStoreCollection*, UInt32)
    getter get_count : Proc(IPropertyStoreCollection*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get : Proc(IPropertyStoreCollection*, Win32cr::Foundation::PWSTR, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter item : Proc(IPropertyStoreCollection*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter add : Proc(IPropertyStoreCollection*, Void*, Win32cr::Foundation::HRESULT)
    getter remove : Proc(IPropertyStoreCollection*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter delete : Proc(IPropertyStoreCollection*, UInt32, Win32cr::Foundation::HRESULT)
    getter delete_all : Proc(IPropertyStoreCollection*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_count, @get, @item, @add, @remove, @delete, @delete_all)
    end
  end

  @[Extern]
  struct IPropertyStoreCollection
    GUID = LibC::GUID.new(0xd14d9c30_u32, 0x12d2_u16, 0x42d8_u16, StaticArray[0xbc_u8, 0xe4_u8, 0xc6_u8, 0xc_u8, 0x2b_u8, 0xb2_u8, 0x26_u8, 0xfa_u8])
    getter lpVtbl : IPropertyStoreCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPropertyStoreCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPropertyStoreCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPropertyStoreCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_count(this : IPropertyStoreCollection*, pdwCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pdwCount)
    end
    def get(this : IPropertyStoreCollection*, pszInstanceIdentity : Win32cr::Foundation::PWSTR, pdwIndex : UInt32*, ppIPropertyStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get.call(this, pszInstanceIdentity, pdwIndex, ppIPropertyStore)
    end
    def item(this : IPropertyStoreCollection*, dwIndex : UInt32, ppIPropertyStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, dwIndex, ppIPropertyStore)
    end
    def add(this : IPropertyStoreCollection*, pIPropertyStore : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add.call(this, pIPropertyStore)
    end
    def remove(this : IPropertyStoreCollection*, dwIndex : UInt32, pIPropertyStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove.call(this, dwIndex, pIPropertyStore)
    end
    def delete(this : IPropertyStoreCollection*, dwIndex : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete.call(this, dwIndex)
    end
    def delete_all(this : IPropertyStoreCollection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete_all.call(this)
    end

  end

  @[Extern]
  struct IFunctionInstanceQueryVtable
    getter query_interface : Proc(IFunctionInstanceQuery*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionInstanceQuery*, UInt32)
    getter release : Proc(IFunctionInstanceQuery*, UInt32)
    getter execute : Proc(IFunctionInstanceQuery*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @execute)
    end
  end

  @[Extern]
  struct IFunctionInstanceQuery
    GUID = LibC::GUID.new(0x6242bc6b_u32, 0x90ec_u16, 0x4b37_u16, StaticArray[0xbb_u8, 0x46_u8, 0xe2_u8, 0x29_u8, 0xfd_u8, 0x84_u8, 0xed_u8, 0x95_u8])
    getter lpVtbl : IFunctionInstanceQueryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionInstanceQuery*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionInstanceQuery*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionInstanceQuery*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def execute(this : IFunctionInstanceQuery*, ppIFunctionInstance : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.execute.call(this, ppIFunctionInstance)
    end

  end

  @[Extern]
  struct IFunctionInstanceCollectionQueryVtable
    getter query_interface : Proc(IFunctionInstanceCollectionQuery*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionInstanceCollectionQuery*, UInt32)
    getter release : Proc(IFunctionInstanceCollectionQuery*, UInt32)
    getter add_query_constraint : Proc(IFunctionInstanceCollectionQuery*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter add_property_constraint : Proc(IFunctionInstanceCollectionQuery*, Win32cr::Foundation::PROPERTYKEY*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, Win32cr::Devices::FunctionDiscovery::PropertyConstraint, Win32cr::Foundation::HRESULT)
    getter execute : Proc(IFunctionInstanceCollectionQuery*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_query_constraint, @add_property_constraint, @execute)
    end
  end

  @[Extern]
  struct IFunctionInstanceCollectionQuery
    GUID = LibC::GUID.new(0x57cc6fd2_u32, 0xc09a_u16, 0x4289_u16, StaticArray[0xbb_u8, 0x72_u8, 0x25_u8, 0xf0_u8, 0x41_u8, 0x42_u8, 0x5_u8, 0x8e_u8])
    getter lpVtbl : IFunctionInstanceCollectionQueryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionInstanceCollectionQuery*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionInstanceCollectionQuery*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionInstanceCollectionQuery*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_query_constraint(this : IFunctionInstanceCollectionQuery*, pszConstraintName : Win32cr::Foundation::PWSTR, pszConstraintValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_query_constraint.call(this, pszConstraintName, pszConstraintValue)
    end
    def add_property_constraint(this : IFunctionInstanceCollectionQuery*, key : Win32cr::Foundation::PROPERTYKEY*, pv : Win32cr::System::Com::StructuredStorage::PROPVARIANT*, enumPropertyConstraint : Win32cr::Devices::FunctionDiscovery::PropertyConstraint) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_property_constraint.call(this, key, pv, enumPropertyConstraint)
    end
    def execute(this : IFunctionInstanceCollectionQuery*, ppIFunctionInstanceCollection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.execute.call(this, ppIFunctionInstanceCollection)
    end

  end

  @[Extern]
  struct IFunctionDiscoveryProviderVtable
    getter query_interface : Proc(IFunctionDiscoveryProvider*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionDiscoveryProvider*, UInt32)
    getter release : Proc(IFunctionDiscoveryProvider*, UInt32)
    getter initialize__ : Proc(IFunctionDiscoveryProvider*, Void*, Void*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter query : Proc(IFunctionDiscoveryProvider*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter end_query : Proc(IFunctionDiscoveryProvider*, Win32cr::Foundation::HRESULT)
    getter instance_property_store_validate_access : Proc(IFunctionDiscoveryProvider*, Void*, LibC::IntPtrT, UInt32, Win32cr::Foundation::HRESULT)
    getter instance_property_store_open : Proc(IFunctionDiscoveryProvider*, Void*, LibC::IntPtrT, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter instance_property_store_flush : Proc(IFunctionDiscoveryProvider*, Void*, LibC::IntPtrT, Win32cr::Foundation::HRESULT)
    getter instance_query_service : Proc(IFunctionDiscoveryProvider*, Void*, LibC::IntPtrT, LibC::GUID*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter instance_released : Proc(IFunctionDiscoveryProvider*, Void*, LibC::IntPtrT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @query, @end_query, @instance_property_store_validate_access, @instance_property_store_open, @instance_property_store_flush, @instance_query_service, @instance_released)
    end
  end

  @[Extern]
  struct IFunctionDiscoveryProvider
    GUID = LibC::GUID.new(0xdcde394f_u32, 0x1478_u16, 0x4813_u16, StaticArray[0xa4_u8, 0x2_u8, 0xf6_u8, 0xfb_u8, 0x10_u8, 0x65_u8, 0x72_u8, 0x22_u8])
    getter lpVtbl : IFunctionDiscoveryProviderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionDiscoveryProvider*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionDiscoveryProvider*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionDiscoveryProvider*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IFunctionDiscoveryProvider*, pIFunctionDiscoveryProviderFactory : Void*, pIFunctionDiscoveryNotification : Void*, lcidUserDefault : UInt32, pdwStgAccessCapabilities : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pIFunctionDiscoveryProviderFactory, pIFunctionDiscoveryNotification, lcidUserDefault, pdwStgAccessCapabilities)
    end
    def query(this : IFunctionDiscoveryProvider*, pIFunctionDiscoveryProviderQuery : Void*, ppIFunctionInstanceCollection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query.call(this, pIFunctionDiscoveryProviderQuery, ppIFunctionInstanceCollection)
    end
    def end_query(this : IFunctionDiscoveryProvider*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end_query.call(this)
    end
    def instance_property_store_validate_access(this : IFunctionDiscoveryProvider*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT, dwStgAccess : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.instance_property_store_validate_access.call(this, pIFunctionInstance, iProviderInstanceContext, dwStgAccess)
    end
    def instance_property_store_open(this : IFunctionDiscoveryProvider*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT, dwStgAccess : UInt32, ppIPropertyStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.instance_property_store_open.call(this, pIFunctionInstance, iProviderInstanceContext, dwStgAccess, ppIPropertyStore)
    end
    def instance_property_store_flush(this : IFunctionDiscoveryProvider*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.instance_property_store_flush.call(this, pIFunctionInstance, iProviderInstanceContext)
    end
    def instance_query_service(this : IFunctionDiscoveryProvider*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT, guidService : LibC::GUID*, riid : LibC::GUID*, ppIUnknown : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.instance_query_service.call(this, pIFunctionInstance, iProviderInstanceContext, guidService, riid, ppIUnknown)
    end
    def instance_released(this : IFunctionDiscoveryProvider*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.instance_released.call(this, pIFunctionInstance, iProviderInstanceContext)
    end

  end

  @[Extern]
  struct IProviderPropertiesVtable
    getter query_interface : Proc(IProviderProperties*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProviderProperties*, UInt32)
    getter release : Proc(IProviderProperties*, UInt32)
    getter get_count : Proc(IProviderProperties*, Void*, LibC::IntPtrT, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_at : Proc(IProviderProperties*, Void*, LibC::IntPtrT, UInt32, Win32cr::Foundation::PROPERTYKEY*, Win32cr::Foundation::HRESULT)
    getter get_value : Proc(IProviderProperties*, Void*, LibC::IntPtrT, Win32cr::Foundation::PROPERTYKEY*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, Win32cr::Foundation::HRESULT)
    getter set_value : Proc(IProviderProperties*, Void*, LibC::IntPtrT, Win32cr::Foundation::PROPERTYKEY*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_count, @get_at, @get_value, @set_value)
    end
  end

  @[Extern]
  struct IProviderProperties
    GUID = LibC::GUID.new(0xcf986ea6_u32, 0x3b5f_u16, 0x4c5f_u16, StaticArray[0xb8_u8, 0x8a_u8, 0x2f_u8, 0x8b_u8, 0x20_u8, 0xce_u8, 0xef_u8, 0x17_u8])
    getter lpVtbl : IProviderPropertiesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProviderProperties*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProviderProperties*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProviderProperties*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_count(this : IProviderProperties*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT, pdwCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pIFunctionInstance, iProviderInstanceContext, pdwCount)
    end
    def get_at(this : IProviderProperties*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT, dwIndex : UInt32, pKey : Win32cr::Foundation::PROPERTYKEY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_at.call(this, pIFunctionInstance, iProviderInstanceContext, dwIndex, pKey)
    end
    def get_value(this : IProviderProperties*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT, key : Win32cr::Foundation::PROPERTYKEY*, ppropVar : Win32cr::System::Com::StructuredStorage::PROPVARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_value.call(this, pIFunctionInstance, iProviderInstanceContext, key, ppropVar)
    end
    def set_value(this : IProviderProperties*, pIFunctionInstance : Void*, iProviderInstanceContext : LibC::IntPtrT, key : Win32cr::Foundation::PROPERTYKEY*, ppropVar : Win32cr::System::Com::StructuredStorage::PROPVARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_value.call(this, pIFunctionInstance, iProviderInstanceContext, key, ppropVar)
    end

  end

  @[Extern]
  struct IProviderPublishingVtable
    getter query_interface : Proc(IProviderPublishing*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProviderPublishing*, UInt32)
    getter release : Proc(IProviderPublishing*, UInt32)
    getter create_instance : Proc(IProviderPublishing*, Win32cr::Devices::FunctionDiscovery::SystemVisibilityFlags, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter remove_instance : Proc(IProviderPublishing*, Win32cr::Devices::FunctionDiscovery::SystemVisibilityFlags, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_instance, @remove_instance)
    end
  end

  @[Extern]
  struct IProviderPublishing
    GUID = LibC::GUID.new(0xcd1b9a04_u32, 0x206c_u16, 0x4a05_u16, StaticArray[0xa0_u8, 0xc8_u8, 0x16_u8, 0x35_u8, 0xa2_u8, 0x1a_u8, 0x2b_u8, 0x7c_u8])
    getter lpVtbl : IProviderPublishingVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProviderPublishing*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProviderPublishing*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProviderPublishing*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_instance(this : IProviderPublishing*, enumVisibilityFlags : Win32cr::Devices::FunctionDiscovery::SystemVisibilityFlags, pszSubCategory : Win32cr::Foundation::PWSTR, pszProviderInstanceIdentity : Win32cr::Foundation::PWSTR, ppIFunctionInstance : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, enumVisibilityFlags, pszSubCategory, pszProviderInstanceIdentity, ppIFunctionInstance)
    end
    def remove_instance(this : IProviderPublishing*, enumVisibilityFlags : Win32cr::Devices::FunctionDiscovery::SystemVisibilityFlags, pszSubCategory : Win32cr::Foundation::PWSTR, pszProviderInstanceIdentity : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_instance.call(this, enumVisibilityFlags, pszSubCategory, pszProviderInstanceIdentity)
    end

  end

  @[Extern]
  struct IFunctionDiscoveryProviderFactoryVtable
    getter query_interface : Proc(IFunctionDiscoveryProviderFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionDiscoveryProviderFactory*, UInt32)
    getter release : Proc(IFunctionDiscoveryProviderFactory*, UInt32)
    getter create_property_store : Proc(IFunctionDiscoveryProviderFactory*, Void**, Win32cr::Foundation::HRESULT)
    getter create_instance : Proc(IFunctionDiscoveryProviderFactory*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, LibC::IntPtrT, Void*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_function_instance_collection : Proc(IFunctionDiscoveryProviderFactory*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_property_store, @create_instance, @create_function_instance_collection)
    end
  end

  @[Extern]
  struct IFunctionDiscoveryProviderFactory
    GUID = LibC::GUID.new(0x86443ff0_u32, 0x1ad5_u16, 0x4e68_u16, StaticArray[0xa4_u8, 0x5a_u8, 0x40_u8, 0xc2_u8, 0xc3_u8, 0x29_u8, 0xde_u8, 0x3b_u8])
    getter lpVtbl : IFunctionDiscoveryProviderFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionDiscoveryProviderFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionDiscoveryProviderFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionDiscoveryProviderFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_property_store(this : IFunctionDiscoveryProviderFactory*, ppIPropertyStore : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_property_store.call(this, ppIPropertyStore)
    end
    def create_instance(this : IFunctionDiscoveryProviderFactory*, pszSubCategory : Win32cr::Foundation::PWSTR, pszProviderInstanceIdentity : Win32cr::Foundation::PWSTR, iProviderInstanceContext : LibC::IntPtrT, pIPropertyStore : Void*, pIFunctionDiscoveryProvider : Void*, ppIFunctionInstance : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_instance.call(this, pszSubCategory, pszProviderInstanceIdentity, iProviderInstanceContext, pIPropertyStore, pIFunctionDiscoveryProvider, ppIFunctionInstance)
    end
    def create_function_instance_collection(this : IFunctionDiscoveryProviderFactory*, ppIFunctionInstanceCollection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_function_instance_collection.call(this, ppIFunctionInstanceCollection)
    end

  end

  @[Extern]
  struct IFunctionDiscoveryProviderQueryVtable
    getter query_interface : Proc(IFunctionDiscoveryProviderQuery*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionDiscoveryProviderQuery*, UInt32)
    getter release : Proc(IFunctionDiscoveryProviderQuery*, UInt32)
    getter is_instance_query : Proc(IFunctionDiscoveryProviderQuery*, Win32cr::Foundation::BOOL*, UInt16**, Win32cr::Foundation::HRESULT)
    getter is_subcategory_query : Proc(IFunctionDiscoveryProviderQuery*, Win32cr::Foundation::BOOL*, UInt16**, Win32cr::Foundation::HRESULT)
    getter get_query_constraints : Proc(IFunctionDiscoveryProviderQuery*, Void**, Win32cr::Foundation::HRESULT)
    getter get_property_constraints : Proc(IFunctionDiscoveryProviderQuery*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @is_instance_query, @is_subcategory_query, @get_query_constraints, @get_property_constraints)
    end
  end

  @[Extern]
  struct IFunctionDiscoveryProviderQuery
    GUID = LibC::GUID.new(0x6876ea98_u32, 0xbaec_u16, 0x46db_u16, StaticArray[0xbc_u8, 0x20_u8, 0x75_u8, 0xa7_u8, 0x6e_u8, 0x26_u8, 0x7a_u8, 0x3a_u8])
    getter lpVtbl : IFunctionDiscoveryProviderQueryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionDiscoveryProviderQuery*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionDiscoveryProviderQuery*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionDiscoveryProviderQuery*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def is_instance_query(this : IFunctionDiscoveryProviderQuery*, pisInstanceQuery : Win32cr::Foundation::BOOL*, ppszConstraintValue : UInt16**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_instance_query.call(this, pisInstanceQuery, ppszConstraintValue)
    end
    def is_subcategory_query(this : IFunctionDiscoveryProviderQuery*, pisSubcategoryQuery : Win32cr::Foundation::BOOL*, ppszConstraintValue : UInt16**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_subcategory_query.call(this, pisSubcategoryQuery, ppszConstraintValue)
    end
    def get_query_constraints(this : IFunctionDiscoveryProviderQuery*, ppIProviderQueryConstraints : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_query_constraints.call(this, ppIProviderQueryConstraints)
    end
    def get_property_constraints(this : IFunctionDiscoveryProviderQuery*, ppIProviderPropertyConstraints : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_property_constraints.call(this, ppIProviderPropertyConstraints)
    end

  end

  @[Extern]
  struct IProviderQueryConstraintCollectionVtable
    getter query_interface : Proc(IProviderQueryConstraintCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProviderQueryConstraintCollection*, UInt32)
    getter release : Proc(IProviderQueryConstraintCollection*, UInt32)
    getter get_count : Proc(IProviderQueryConstraintCollection*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get : Proc(IProviderQueryConstraintCollection*, Win32cr::Foundation::PWSTR, UInt16**, Win32cr::Foundation::HRESULT)
    getter item : Proc(IProviderQueryConstraintCollection*, UInt32, UInt16**, UInt16**, Win32cr::Foundation::HRESULT)
    getter next__ : Proc(IProviderQueryConstraintCollection*, UInt16**, UInt16**, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IProviderQueryConstraintCollection*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IProviderQueryConstraintCollection*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_count, @get, @item, @next__, @skip, @reset)
    end
  end

  @[Extern]
  struct IProviderQueryConstraintCollection
    GUID = LibC::GUID.new(0x9c243e11_u32, 0x3261_u16, 0x4bcd_u16, StaticArray[0xb9_u8, 0x22_u8, 0x84_u8, 0xa8_u8, 0x73_u8, 0xd4_u8, 0x60_u8, 0xae_u8])
    getter lpVtbl : IProviderQueryConstraintCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProviderQueryConstraintCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProviderQueryConstraintCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProviderQueryConstraintCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_count(this : IProviderQueryConstraintCollection*, pdwCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pdwCount)
    end
    def get(this : IProviderQueryConstraintCollection*, pszConstraintName : Win32cr::Foundation::PWSTR, ppszConstraintValue : UInt16**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get.call(this, pszConstraintName, ppszConstraintValue)
    end
    def item(this : IProviderQueryConstraintCollection*, dwIndex : UInt32, ppszConstraintName : UInt16**, ppszConstraintValue : UInt16**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, dwIndex, ppszConstraintName, ppszConstraintValue)
    end
    def next__(this : IProviderQueryConstraintCollection*, ppszConstraintName : UInt16**, ppszConstraintValue : UInt16**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, ppszConstraintName, ppszConstraintValue)
    end
    def skip(this : IProviderQueryConstraintCollection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this)
    end
    def reset(this : IProviderQueryConstraintCollection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end

  end

  @[Extern]
  struct IProviderPropertyConstraintCollectionVtable
    getter query_interface : Proc(IProviderPropertyConstraintCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IProviderPropertyConstraintCollection*, UInt32)
    getter release : Proc(IProviderPropertyConstraintCollection*, UInt32)
    getter get_count : Proc(IProviderPropertyConstraintCollection*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get : Proc(IProviderPropertyConstraintCollection*, Win32cr::Foundation::PROPERTYKEY*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter item : Proc(IProviderPropertyConstraintCollection*, UInt32, Win32cr::Foundation::PROPERTYKEY*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter next__ : Proc(IProviderPropertyConstraintCollection*, Win32cr::Foundation::PROPERTYKEY*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, UInt32*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IProviderPropertyConstraintCollection*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IProviderPropertyConstraintCollection*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_count, @get, @item, @next__, @skip, @reset)
    end
  end

  @[Extern]
  struct IProviderPropertyConstraintCollection
    GUID = LibC::GUID.new(0xf4fae42f_u32, 0x5778_u16, 0x4a13_u16, StaticArray[0x85_u8, 0x40_u8, 0xb5_u8, 0xfd_u8, 0x8c_u8, 0x13_u8, 0x98_u8, 0xdd_u8])
    getter lpVtbl : IProviderPropertyConstraintCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IProviderPropertyConstraintCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IProviderPropertyConstraintCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IProviderPropertyConstraintCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_count(this : IProviderPropertyConstraintCollection*, pdwCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pdwCount)
    end
    def get(this : IProviderPropertyConstraintCollection*, key : Win32cr::Foundation::PROPERTYKEY*, pPropVar : Win32cr::System::Com::StructuredStorage::PROPVARIANT*, pdwPropertyConstraint : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get.call(this, key, pPropVar, pdwPropertyConstraint)
    end
    def item(this : IProviderPropertyConstraintCollection*, dwIndex : UInt32, pKey : Win32cr::Foundation::PROPERTYKEY*, pPropVar : Win32cr::System::Com::StructuredStorage::PROPVARIANT*, pdwPropertyConstraint : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.item.call(this, dwIndex, pKey, pPropVar, pdwPropertyConstraint)
    end
    def next__(this : IProviderPropertyConstraintCollection*, pKey : Win32cr::Foundation::PROPERTYKEY*, pPropVar : Win32cr::System::Com::StructuredStorage::PROPVARIANT*, pdwPropertyConstraint : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, pKey, pPropVar, pdwPropertyConstraint)
    end
    def skip(this : IProviderPropertyConstraintCollection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this)
    end
    def reset(this : IProviderPropertyConstraintCollection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end

  end

  @[Extern]
  struct IFunctionDiscoveryServiceProviderVtable
    getter query_interface : Proc(IFunctionDiscoveryServiceProvider*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFunctionDiscoveryServiceProvider*, UInt32)
    getter release : Proc(IFunctionDiscoveryServiceProvider*, UInt32)
    getter initialize__ : Proc(IFunctionDiscoveryServiceProvider*, Void*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__)
    end
  end

  @[Extern]
  struct IFunctionDiscoveryServiceProvider
    GUID = LibC::GUID.new(0x4c81ed02_u32, 0x1b04_u16, 0x43f2_u16, StaticArray[0xa4_u8, 0x51_u8, 0x69_u8, 0x96_u8, 0x6c_u8, 0xbc_u8, 0xd1_u8, 0xc2_u8])
    getter lpVtbl : IFunctionDiscoveryServiceProviderVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFunctionDiscoveryServiceProvider*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFunctionDiscoveryServiceProvider*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFunctionDiscoveryServiceProvider*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IFunctionDiscoveryServiceProvider*, pIFunctionInstance : Void*, riid : LibC::GUID*, ppv : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pIFunctionInstance, riid, ppv)
    end

  end

  @[Extern]
  struct IPNPXAssociationVtable
    getter query_interface : Proc(IPNPXAssociation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPNPXAssociation*, UInt32)
    getter release : Proc(IPNPXAssociation*, UInt32)
    getter associate : Proc(IPNPXAssociation*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter unassociate : Proc(IPNPXAssociation*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter delete : Proc(IPNPXAssociation*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @associate, @unassociate, @delete)
    end
  end

  @[Extern]
  struct IPNPXAssociation
    GUID = LibC::GUID.new(0xbd7e521_u32, 0x4da6_u16, 0x42d5_u16, StaticArray[0x81_u8, 0xba_u8, 0x19_u8, 0x81_u8, 0xb6_u8, 0xb9_u8, 0x40_u8, 0x75_u8])
    getter lpVtbl : IPNPXAssociationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPNPXAssociation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPNPXAssociation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPNPXAssociation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def associate(this : IPNPXAssociation*, pszSubcategory : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.associate.call(this, pszSubcategory)
    end
    def unassociate(this : IPNPXAssociation*, pszSubcategory : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unassociate.call(this, pszSubcategory)
    end
    def delete(this : IPNPXAssociation*, pszSubcategory : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete.call(this, pszSubcategory)
    end

  end

  @[Extern]
  struct IPNPXDeviceAssociationVtable
    getter query_interface : Proc(IPNPXDeviceAssociation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPNPXDeviceAssociation*, UInt32)
    getter release : Proc(IPNPXDeviceAssociation*, UInt32)
    getter associate : Proc(IPNPXDeviceAssociation*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    getter unassociate : Proc(IPNPXDeviceAssociation*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    getter delete : Proc(IPNPXDeviceAssociation*, Win32cr::Foundation::PWSTR, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @associate, @unassociate, @delete)
    end
  end

  @[Extern]
  struct IPNPXDeviceAssociation
    GUID = LibC::GUID.new(0xeed366d0_u32, 0x35b8_u16, 0x4fc5_u16, StaticArray[0x8d_u8, 0x20_u8, 0x7e_u8, 0x5b_u8, 0xd3_u8, 0x1f_u8, 0x6d_u8, 0xed_u8])
    getter lpVtbl : IPNPXDeviceAssociationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPNPXDeviceAssociation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPNPXDeviceAssociation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPNPXDeviceAssociation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def associate(this : IPNPXDeviceAssociation*, pszSubCategory : Win32cr::Foundation::PWSTR, pIFunctionDiscoveryNotification : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.associate.call(this, pszSubCategory, pIFunctionDiscoveryNotification)
    end
    def unassociate(this : IPNPXDeviceAssociation*, pszSubCategory : Win32cr::Foundation::PWSTR, pIFunctionDiscoveryNotification : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.unassociate.call(this, pszSubCategory, pIFunctionDiscoveryNotification)
    end
    def delete(this : IPNPXDeviceAssociation*, pszSubcategory : Win32cr::Foundation::PWSTR, pIFunctionDiscoveryNotification : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.delete.call(this, pszSubcategory, pIFunctionDiscoveryNotification)
    end

  end

end