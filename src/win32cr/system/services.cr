require "./../foundation.cr"
require "./../security.cr"
require "./registry.cr"
require "./../libc_bridge.cr"

module Win32cr::System::Services
  extend self
  alias SC_HANDLE = Void*
  alias SERVICE_STATUS_HANDLE = Void*
  alias PSC_NOTIFICATION_REGISTRATION = LibC::IntPtrT
  alias SERVICE_MAIN_FUNCTIONW = Proc(UInt32, Win32cr::Foundation::PWSTR*, Nil)

  alias SERVICE_MAIN_FUNCTIONA = Proc(UInt32, Int8**, Nil)

  alias LPSERVICE_MAIN_FUNCTIONW = Proc(UInt32, Win32cr::Foundation::PWSTR*, Nil)

  alias LPSERVICE_MAIN_FUNCTIONA = Proc(UInt32, Win32cr::Foundation::PSTR*, Nil)

  alias HANDLER_FUNCTION = Proc(UInt32, Nil)

  alias HANDLER_FUNCTION_EX = Proc(UInt32, UInt32, Void*, Void*, UInt32)

  alias LPHANDLER_FUNCTION = Proc(UInt32, Nil)

  alias LPHANDLER_FUNCTION_EX = Proc(UInt32, UInt32, Void*, Void*, UInt32)

  alias PFN_SC_NOTIFY_CALLBACK = Proc(Void*, Nil)

  alias PSC_NOTIFICATION_CALLBACK = Proc(UInt32, Void*, Nil)

  SERVICE_ALL_ACCESS = 983551_u32
  SC_MANAGER_ALL_ACCESS = 983103_u32
  SERVICES_ACTIVE_DATABASEW = "ServicesActive"
  SERVICES_FAILED_DATABASEW = "ServicesFailed"
  SERVICES_ACTIVE_DATABASEA = "ServicesActive"
  SERVICES_FAILED_DATABASEA = "ServicesFailed"
  SERVICES_ACTIVE_DATABASE = "ServicesActive"
  SERVICES_FAILED_DATABASE = "ServicesFailed"
  SERVICE_NO_CHANGE = 4294967295_u32
  SERVICE_CONTROL_STOP = 1_u32
  SERVICE_CONTROL_PAUSE = 2_u32
  SERVICE_CONTROL_CONTINUE = 3_u32
  SERVICE_CONTROL_INTERROGATE = 4_u32
  SERVICE_CONTROL_SHUTDOWN = 5_u32
  SERVICE_CONTROL_PARAMCHANGE = 6_u32
  SERVICE_CONTROL_NETBINDADD = 7_u32
  SERVICE_CONTROL_NETBINDREMOVE = 8_u32
  SERVICE_CONTROL_NETBINDENABLE = 9_u32
  SERVICE_CONTROL_NETBINDDISABLE = 10_u32
  SERVICE_CONTROL_DEVICEEVENT = 11_u32
  SERVICE_CONTROL_HARDWAREPROFILECHANGE = 12_u32
  SERVICE_CONTROL_POWEREVENT = 13_u32
  SERVICE_CONTROL_SESSIONCHANGE = 14_u32
  SERVICE_CONTROL_PRESHUTDOWN = 15_u32
  SERVICE_CONTROL_TIMECHANGE = 16_u32
  SERVICE_CONTROL_TRIGGEREVENT = 32_u32
  SERVICE_CONTROL_LOWRESOURCES = 96_u32
  SERVICE_CONTROL_SYSTEMLOWRESOURCES = 97_u32
  SERVICE_ACCEPT_STOP = 1_u32
  SERVICE_ACCEPT_PAUSE_CONTINUE = 2_u32
  SERVICE_ACCEPT_SHUTDOWN = 4_u32
  SERVICE_ACCEPT_PARAMCHANGE = 8_u32
  SERVICE_ACCEPT_NETBINDCHANGE = 16_u32
  SERVICE_ACCEPT_HARDWAREPROFILECHANGE = 32_u32
  SERVICE_ACCEPT_POWEREVENT = 64_u32
  SERVICE_ACCEPT_SESSIONCHANGE = 128_u32
  SERVICE_ACCEPT_PRESHUTDOWN = 256_u32
  SERVICE_ACCEPT_TIMECHANGE = 512_u32
  SERVICE_ACCEPT_TRIGGEREVENT = 1024_u32
  SERVICE_ACCEPT_USER_LOGOFF = 2048_u32
  SERVICE_ACCEPT_LOWRESOURCES = 8192_u32
  SERVICE_ACCEPT_SYSTEMLOWRESOURCES = 16384_u32
  SC_MANAGER_CONNECT = 1_u32
  SC_MANAGER_CREATE_SERVICE = 2_u32
  SC_MANAGER_ENUMERATE_SERVICE = 4_u32
  SC_MANAGER_LOCK = 8_u32
  SC_MANAGER_QUERY_LOCK_STATUS = 16_u32
  SC_MANAGER_MODIFY_BOOT_CONFIG = 32_u32
  SERVICE_QUERY_CONFIG = 1_u32
  SERVICE_CHANGE_CONFIG = 2_u32
  SERVICE_QUERY_STATUS = 4_u32
  SERVICE_ENUMERATE_DEPENDENTS = 8_u32
  SERVICE_START = 16_u32
  SERVICE_STOP = 32_u32
  SERVICE_PAUSE_CONTINUE = 64_u32
  SERVICE_INTERROGATE = 128_u32
  SERVICE_USER_DEFINED_CONTROL = 256_u32
  SERVICE_NOTIFY_STATUS_CHANGE_1 = 1_u32
  SERVICE_NOTIFY_STATUS_CHANGE_2 = 2_u32
  SERVICE_NOTIFY_STATUS_CHANGE = 2_u32
  SERVICE_STOP_REASON_FLAG_MIN = 0_u32
  SERVICE_STOP_REASON_FLAG_UNPLANNED = 268435456_u32
  SERVICE_STOP_REASON_FLAG_CUSTOM = 536870912_u32
  SERVICE_STOP_REASON_FLAG_PLANNED = 1073741824_u32
  SERVICE_STOP_REASON_FLAG_MAX = 2147483648_u32
  SERVICE_STOP_REASON_MAJOR_MIN = 0_u32
  SERVICE_STOP_REASON_MAJOR_OTHER = 65536_u32
  SERVICE_STOP_REASON_MAJOR_HARDWARE = 131072_u32
  SERVICE_STOP_REASON_MAJOR_OPERATINGSYSTEM = 196608_u32
  SERVICE_STOP_REASON_MAJOR_SOFTWARE = 262144_u32
  SERVICE_STOP_REASON_MAJOR_APPLICATION = 327680_u32
  SERVICE_STOP_REASON_MAJOR_NONE = 393216_u32
  SERVICE_STOP_REASON_MAJOR_MAX = 458752_u32
  SERVICE_STOP_REASON_MAJOR_MIN_CUSTOM = 4194304_u32
  SERVICE_STOP_REASON_MAJOR_MAX_CUSTOM = 16711680_u32
  SERVICE_STOP_REASON_MINOR_MIN = 0_u32
  SERVICE_STOP_REASON_MINOR_OTHER = 1_u32
  SERVICE_STOP_REASON_MINOR_MAINTENANCE = 2_u32
  SERVICE_STOP_REASON_MINOR_INSTALLATION = 3_u32
  SERVICE_STOP_REASON_MINOR_UPGRADE = 4_u32
  SERVICE_STOP_REASON_MINOR_RECONFIG = 5_u32
  SERVICE_STOP_REASON_MINOR_HUNG = 6_u32
  SERVICE_STOP_REASON_MINOR_UNSTABLE = 7_u32
  SERVICE_STOP_REASON_MINOR_DISK = 8_u32
  SERVICE_STOP_REASON_MINOR_NETWORKCARD = 9_u32
  SERVICE_STOP_REASON_MINOR_ENVIRONMENT = 10_u32
  SERVICE_STOP_REASON_MINOR_HARDWARE_DRIVER = 11_u32
  SERVICE_STOP_REASON_MINOR_OTHERDRIVER = 12_u32
  SERVICE_STOP_REASON_MINOR_SERVICEPACK = 13_u32
  SERVICE_STOP_REASON_MINOR_SOFTWARE_UPDATE = 14_u32
  SERVICE_STOP_REASON_MINOR_SECURITYFIX = 15_u32
  SERVICE_STOP_REASON_MINOR_SECURITY = 16_u32
  SERVICE_STOP_REASON_MINOR_NETWORK_CONNECTIVITY = 17_u32
  SERVICE_STOP_REASON_MINOR_WMI = 18_u32
  SERVICE_STOP_REASON_MINOR_SERVICEPACK_UNINSTALL = 19_u32
  SERVICE_STOP_REASON_MINOR_SOFTWARE_UPDATE_UNINSTALL = 20_u32
  SERVICE_STOP_REASON_MINOR_SECURITYFIX_UNINSTALL = 21_u32
  SERVICE_STOP_REASON_MINOR_MMC = 22_u32
  SERVICE_STOP_REASON_MINOR_NONE = 23_u32
  SERVICE_STOP_REASON_MINOR_MEMOTYLIMIT = 24_u32
  SERVICE_STOP_REASON_MINOR_MAX = 25_u32
  SERVICE_STOP_REASON_MINOR_MIN_CUSTOM = 256_u32
  SERVICE_STOP_REASON_MINOR_MAX_CUSTOM = 65535_u32
  SERVICE_CONTROL_STATUS_REASON_INFO = 1_u32
  SERVICE_SID_TYPE_NONE = 0_u32
  SERVICE_SID_TYPE_UNRESTRICTED = 1_u32
  SERVICE_TRIGGER_TYPE_CUSTOM_SYSTEM_STATE_CHANGE = 7_u32
  SERVICE_TRIGGER_TYPE_AGGREGATE = 30_u32
  SERVICE_START_REASON_DEMAND = 1_u32
  SERVICE_START_REASON_AUTO = 2_u32
  SERVICE_START_REASON_TRIGGER = 4_u32
  SERVICE_START_REASON_RESTART_ON_FAILURE = 8_u32
  SERVICE_START_REASON_DELAYEDAUTO = 16_u32
  SERVICE_DYNAMIC_INFORMATION_LEVEL_START_REASON = 1_u32
  SERVICE_LAUNCH_PROTECTED_NONE = 0_u32
  SERVICE_LAUNCH_PROTECTED_WINDOWS = 1_u32
  SERVICE_LAUNCH_PROTECTED_WINDOWS_LIGHT = 2_u32
  SERVICE_LAUNCH_PROTECTED_ANTIMALWARE_LIGHT = 3_u32
  NETWORK_MANAGER_FIRST_IP_ADDRESS_ARRIVAL_GUID = LibC::GUID.new(0x4f27f2de_u32, 0x14e2_u16, 0x430b_u16, StaticArray[0xa5_u8, 0x49_u8, 0x7c_u8, 0xd4_u8, 0x8c_u8, 0xbc_u8, 0x82_u8, 0x45_u8])
  NETWORK_MANAGER_LAST_IP_ADDRESS_REMOVAL_GUID = LibC::GUID.new(0xcc4ba62a_u32, 0x162e_u16, 0x4648_u16, StaticArray[0x84_u8, 0x7a_u8, 0xb6_u8, 0xbd_u8, 0xf9_u8, 0x93_u8, 0xe3_u8, 0x35_u8])
  DOMAIN_JOIN_GUID = LibC::GUID.new(0x1ce20aba_u32, 0x9851_u16, 0x4421_u16, StaticArray[0x94_u8, 0x30_u8, 0x1d_u8, 0xde_u8, 0xb7_u8, 0x66_u8, 0xe8_u8, 0x9_u8])
  DOMAIN_LEAVE_GUID = LibC::GUID.new(0xddaf516e_u32, 0x58c2_u16, 0x4866_u16, StaticArray[0x95_u8, 0x74_u8, 0xc3_u8, 0xb6_u8, 0x15_u8, 0xd4_u8, 0x2e_u8, 0xa1_u8])
  FIREWALL_PORT_OPEN_GUID = LibC::GUID.new(0xb7569e07_u32, 0x8421_u16, 0x4ee0_u16, StaticArray[0xad_u8, 0x10_u8, 0x86_u8, 0x91_u8, 0x5a_u8, 0xfd_u8, 0xad_u8, 0x9_u8])
  FIREWALL_PORT_CLOSE_GUID = LibC::GUID.new(0xa144ed38_u32, 0x8e12_u16, 0x4de4_u16, StaticArray[0x9d_u8, 0x96_u8, 0xe6_u8, 0x47_u8, 0x40_u8, 0xb1_u8, 0xa5_u8, 0x24_u8])
  MACHINE_POLICY_PRESENT_GUID = LibC::GUID.new(0x659fcae6_u32, 0x5bdb_u16, 0x4da9_u16, StaticArray[0xb1_u8, 0xff_u8, 0xca_u8, 0x2a_u8, 0x17_u8, 0x8d_u8, 0x46_u8, 0xe0_u8])
  USER_POLICY_PRESENT_GUID = LibC::GUID.new(0x54fb46c8_u32, 0xf089_u16, 0x464c_u16, StaticArray[0xb1_u8, 0xfd_u8, 0x59_u8, 0xd1_u8, 0xb6_u8, 0x2c_u8, 0x3b_u8, 0x50_u8])
  RPC_INTERFACE_EVENT_GUID = LibC::GUID.new(0xbc90d167_u32, 0x9470_u16, 0x4139_u16, StaticArray[0xa9_u8, 0xba_u8, 0xbe_u8, 0xb_u8, 0xbb_u8, 0xf5_u8, 0xb7_u8, 0x4d_u8])
  NAMED_PIPE_EVENT_GUID = LibC::GUID.new(0x1f81d131_u32, 0x3fac_u16, 0x4537_u16, StaticArray[0x9e_u8, 0xc_u8, 0x7e_u8, 0x7b_u8, 0xc_u8, 0x2f_u8, 0x4b_u8, 0x55_u8])
  CUSTOM_SYSTEM_STATE_CHANGE_EVENT_GUID = LibC::GUID.new(0x2d7a2816_u32, 0xc5e_u16, 0x45fc_u16, StaticArray[0x9c_u8, 0xe7_u8, 0x57_u8, 0xe_u8, 0x5e_u8, 0xcd_u8, 0xe9_u8, 0xc9_u8])
  SERVICE_TRIGGER_STARTED_ARGUMENT = "TriggerStarted"
  SC_AGGREGATE_STORAGE_KEY = "System\\CurrentControlSet\\Control\\ServiceAggregatedEvents"

  enum ENUM_SERVICE_STATE : UInt32
    SERVICE_ACTIVE = 1_u32
    SERVICE_INACTIVE = 2_u32
    SERVICE_STATE_ALL = 3_u32
  end
  enum SERVICE_ERROR : UInt32
    SERVICE_ERROR_CRITICAL = 3_u32
    SERVICE_ERROR_IGNORE = 0_u32
    SERVICE_ERROR_NORMAL = 1_u32
    SERVICE_ERROR_SEVERE = 2_u32
  end
  enum SERVICE_CONFIG : UInt32
    SERVICE_CONFIG_DELAYED_AUTO_START_INFO = 3_u32
    SERVICE_CONFIG_DESCRIPTION = 1_u32
    SERVICE_CONFIG_FAILURE_ACTIONS = 2_u32
    SERVICE_CONFIG_FAILURE_ACTIONS_FLAG = 4_u32
    SERVICE_CONFIG_PREFERRED_NODE = 9_u32
    SERVICE_CONFIG_PRESHUTDOWN_INFO = 7_u32
    SERVICE_CONFIG_REQUIRED_PRIVILEGES_INFO = 6_u32
    SERVICE_CONFIG_SERVICE_SID_INFO = 5_u32
    SERVICE_CONFIG_TRIGGER_INFO = 8_u32
    SERVICE_CONFIG_LAUNCH_PROTECTED = 12_u32
  end
  @[Flags]
  enum ENUM_SERVICE_TYPE : UInt32
    SERVICE_DRIVER = 11_u32
    SERVICE_KERNEL_DRIVER = 1_u32
    SERVICE_WIN32 = 48_u32
    SERVICE_WIN32_SHARE_PROCESS = 32_u32
    SERVICE_ADAPTER = 4_u32
    SERVICE_FILE_SYSTEM_DRIVER = 2_u32
    SERVICE_RECOGNIZER_DRIVER = 8_u32
    SERVICE_WIN32_OWN_PROCESS = 16_u32
    SERVICE_USER_OWN_PROCESS = 80_u32
    SERVICE_USER_SHARE_PROCESS = 96_u32
  end
  enum SERVICE_START_TYPE : UInt32
    SERVICE_AUTO_START = 2_u32
    SERVICE_BOOT_START = 0_u32
    SERVICE_DEMAND_START = 3_u32
    SERVICE_DISABLED = 4_u32
    SERVICE_SYSTEM_START = 1_u32
  end
  @[Flags]
  enum SERVICE_NOTIFY : UInt32
    SERVICE_NOTIFY_CREATED = 128_u32
    SERVICE_NOTIFY_CONTINUE_PENDING = 16_u32
    SERVICE_NOTIFY_DELETE_PENDING = 512_u32
    SERVICE_NOTIFY_DELETED = 256_u32
    SERVICE_NOTIFY_PAUSE_PENDING = 32_u32
    SERVICE_NOTIFY_PAUSED = 64_u32
    SERVICE_NOTIFY_RUNNING = 8_u32
    SERVICE_NOTIFY_START_PENDING = 2_u32
    SERVICE_NOTIFY_STOP_PENDING = 4_u32
    SERVICE_NOTIFY_STOPPED = 1_u32
  end
  enum SERVICE_RUNS_IN_PROCESS : UInt32
    SERVICE_RUNS_IN_NON_SYSTEM_OR_NOT_RUNNING = 0_u32
    SERVICE_RUNS_IN_SYSTEM_PROCESS = 1_u32
  end
  enum SERVICE_TRIGGER_ACTION : UInt32
    SERVICE_TRIGGER_ACTION_SERVICE_START = 1_u32
    SERVICE_TRIGGER_ACTION_SERVICE_STOP = 2_u32
  end
  enum SERVICE_TRIGGER_TYPE : UInt32
    SERVICE_TRIGGER_TYPE_CUSTOM = 20_u32
    SERVICE_TRIGGER_TYPE_DEVICE_INTERFACE_ARRIVAL = 1_u32
    SERVICE_TRIGGER_TYPE_DOMAIN_JOIN = 3_u32
    SERVICE_TRIGGER_TYPE_FIREWALL_PORT_EVENT = 4_u32
    SERVICE_TRIGGER_TYPE_GROUP_POLICY = 5_u32
    SERVICE_TRIGGER_TYPE_IP_ADDRESS_AVAILABILITY = 2_u32
    SERVICE_TRIGGER_TYPE_NETWORK_ENDPOINT = 6_u32
  end
  enum SERVICE_TRIGGER_SPECIFIC_DATA_ITEM_DATA_TYPE : UInt32
    SERVICE_TRIGGER_DATA_TYPE_BINARY = 1_u32
    SERVICE_TRIGGER_DATA_TYPE_STRING = 2_u32
    SERVICE_TRIGGER_DATA_TYPE_LEVEL = 3_u32
    SERVICE_TRIGGER_DATA_TYPE_KEYWORD_ANY = 4_u32
    SERVICE_TRIGGER_DATA_TYPE_KEYWORD_ALL = 5_u32
  end
  enum SERVICE_STATUS_CURRENT_STATE : UInt32
    SERVICE_CONTINUE_PENDING = 5_u32
    SERVICE_PAUSE_PENDING = 6_u32
    SERVICE_PAUSED = 7_u32
    SERVICE_RUNNING = 4_u32
    SERVICE_START_PENDING = 2_u32
    SERVICE_STOP_PENDING = 3_u32
    SERVICE_STOPPED = 1_u32
  end
  enum SC_ACTION_TYPE
    SC_ACTION_NONE = 0_i32
    SC_ACTION_RESTART = 1_i32
    SC_ACTION_REBOOT = 2_i32
    SC_ACTION_RUN_COMMAND = 3_i32
    SC_ACTION_OWN_RESTART = 4_i32
  end
  enum SC_STATUS_TYPE
    SC_STATUS_PROCESS_INFO = 0_i32
  end
  enum SC_ENUM_TYPE
    SC_ENUM_PROCESS_INFO = 0_i32
  end
  enum SC_EVENT_TYPE
    SC_EVENT_DATABASE_CHANGE = 0_i32
    SC_EVENT_PROPERTY_CHANGE = 1_i32
    SC_EVENT_STATUS_CHANGE = 2_i32
  end
  enum SERVICE_REGISTRY_STATE_TYPE
    ServiceRegistryStateParameters = 0_i32
    ServiceRegistryStatePersistent = 1_i32
    MaxServiceRegistryStateType = 2_i32
  end
  enum SERVICE_DIRECTORY_TYPE
    ServiceDirectoryPersistentState = 0_i32
    ServiceDirectoryTypeMax = 1_i32
  end
  enum SERVICE_SHARED_REGISTRY_STATE_TYPE
    ServiceSharedRegistryPersistentState = 0_i32
  end
  enum SERVICE_SHARED_DIRECTORY_TYPE
    ServiceSharedDirectoryPersistentState = 0_i32
  end

  @[Extern]
  struct SERVICE_TRIGGER_CUSTOM_STATE_ID
    property data : UInt32[2]
    def initialize(@data : UInt32[2])
    end
  end

  @[Extern]
  struct SERVICE_CUSTOM_SYSTEM_STATE_CHANGE_DATA_ITEM
    property u : U_e__union_

    # Nested Type U_e__union_
    @[Extern(union: true)]
    struct U_e__union_
    property custom_state_id : Win32cr::System::Services::SERVICE_TRIGGER_CUSTOM_STATE_ID
    property s : S_e__struct_

      # Nested Type S_e__struct_
      @[Extern]
      struct S_e__struct_
    property data_offset : UInt32
    property data : UInt8[1]
    def initialize(@data_offset : UInt32, @data : UInt8[1])
    end
      end

    def initialize(@custom_state_id : Win32cr::System::Services::SERVICE_TRIGGER_CUSTOM_STATE_ID, @s : S_e__struct_)
    end
    end

    def initialize(@u : U_e__union_)
    end
  end

  @[Extern]
  struct SERVICE_DESCRIPTIONA
    property lpDescription : Win32cr::Foundation::PSTR
    def initialize(@lpDescription : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct SERVICE_DESCRIPTIONW
    property lpDescription : Win32cr::Foundation::PWSTR
    def initialize(@lpDescription : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct SC_ACTION
    property type__ : Win32cr::System::Services::SC_ACTION_TYPE
    property delay : UInt32
    def initialize(@type__ : Win32cr::System::Services::SC_ACTION_TYPE, @delay : UInt32)
    end
  end

  @[Extern]
  struct SERVICE_FAILURE_ACTIONSA
    property dwResetPeriod : UInt32
    property lpRebootMsg : Win32cr::Foundation::PSTR
    property lpCommand : Win32cr::Foundation::PSTR
    property cActions : UInt32
    property lpsaActions : Win32cr::System::Services::SC_ACTION*
    def initialize(@dwResetPeriod : UInt32, @lpRebootMsg : Win32cr::Foundation::PSTR, @lpCommand : Win32cr::Foundation::PSTR, @cActions : UInt32, @lpsaActions : Win32cr::System::Services::SC_ACTION*)
    end
  end

  @[Extern]
  struct SERVICE_FAILURE_ACTIONSW
    property dwResetPeriod : UInt32
    property lpRebootMsg : Win32cr::Foundation::PWSTR
    property lpCommand : Win32cr::Foundation::PWSTR
    property cActions : UInt32
    property lpsaActions : Win32cr::System::Services::SC_ACTION*
    def initialize(@dwResetPeriod : UInt32, @lpRebootMsg : Win32cr::Foundation::PWSTR, @lpCommand : Win32cr::Foundation::PWSTR, @cActions : UInt32, @lpsaActions : Win32cr::System::Services::SC_ACTION*)
    end
  end

  @[Extern]
  struct SERVICE_DELAYED_AUTO_START_INFO
    property fDelayedAutostart : Win32cr::Foundation::BOOL
    def initialize(@fDelayedAutostart : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  struct SERVICE_FAILURE_ACTIONS_FLAG
    property fFailureActionsOnNonCrashFailures : Win32cr::Foundation::BOOL
    def initialize(@fFailureActionsOnNonCrashFailures : Win32cr::Foundation::BOOL)
    end
  end

  @[Extern]
  struct SERVICE_SID_INFO
    property dwServiceSidType : UInt32
    def initialize(@dwServiceSidType : UInt32)
    end
  end

  @[Extern]
  struct SERVICE_REQUIRED_PRIVILEGES_INFOA
    property pmszRequiredPrivileges : Win32cr::Foundation::PSTR
    def initialize(@pmszRequiredPrivileges : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct SERVICE_REQUIRED_PRIVILEGES_INFOW
    property pmszRequiredPrivileges : Win32cr::Foundation::PWSTR
    def initialize(@pmszRequiredPrivileges : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct SERVICE_PRESHUTDOWN_INFO
    property dwPreshutdownTimeout : UInt32
    def initialize(@dwPreshutdownTimeout : UInt32)
    end
  end

  @[Extern]
  struct SERVICE_TRIGGER_SPECIFIC_DATA_ITEM
    property dwDataType : Win32cr::System::Services::SERVICE_TRIGGER_SPECIFIC_DATA_ITEM_DATA_TYPE
    property cbData : UInt32
    property pData : UInt8*
    def initialize(@dwDataType : Win32cr::System::Services::SERVICE_TRIGGER_SPECIFIC_DATA_ITEM_DATA_TYPE, @cbData : UInt32, @pData : UInt8*)
    end
  end

  @[Extern]
  struct SERVICE_TRIGGER
    property dwTriggerType : Win32cr::System::Services::SERVICE_TRIGGER_TYPE
    property dwAction : Win32cr::System::Services::SERVICE_TRIGGER_ACTION
    property pTriggerSubtype : LibC::GUID*
    property cDataItems : UInt32
    property pDataItems : Win32cr::System::Services::SERVICE_TRIGGER_SPECIFIC_DATA_ITEM*
    def initialize(@dwTriggerType : Win32cr::System::Services::SERVICE_TRIGGER_TYPE, @dwAction : Win32cr::System::Services::SERVICE_TRIGGER_ACTION, @pTriggerSubtype : LibC::GUID*, @cDataItems : UInt32, @pDataItems : Win32cr::System::Services::SERVICE_TRIGGER_SPECIFIC_DATA_ITEM*)
    end
  end

  @[Extern]
  struct SERVICE_TRIGGER_INFO
    property cTriggers : UInt32
    property pTriggers : Win32cr::System::Services::SERVICE_TRIGGER*
    property pReserved : UInt8*
    def initialize(@cTriggers : UInt32, @pTriggers : Win32cr::System::Services::SERVICE_TRIGGER*, @pReserved : UInt8*)
    end
  end

  @[Extern]
  struct SERVICE_PREFERRED_NODE_INFO
    property usPreferredNode : UInt16
    property fDelete : Win32cr::Foundation::BOOLEAN
    def initialize(@usPreferredNode : UInt16, @fDelete : Win32cr::Foundation::BOOLEAN)
    end
  end

  @[Extern]
  struct SERVICE_TIMECHANGE_INFO
    property liNewTime : Int64
    property liOldTime : Int64
    def initialize(@liNewTime : Int64, @liOldTime : Int64)
    end
  end

  @[Extern]
  struct SERVICE_LAUNCH_PROTECTED_INFO
    property dwLaunchProtected : UInt32
    def initialize(@dwLaunchProtected : UInt32)
    end
  end

  @[Extern]
  struct SERVICE_STATUS
    property dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE
    property dwCurrentState : Win32cr::System::Services::SERVICE_STATUS_CURRENT_STATE
    property dwControlsAccepted : UInt32
    property dwWin32ExitCode : UInt32
    property dwServiceSpecificExitCode : UInt32
    property dwCheckPoint : UInt32
    property dwWaitHint : UInt32
    def initialize(@dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, @dwCurrentState : Win32cr::System::Services::SERVICE_STATUS_CURRENT_STATE, @dwControlsAccepted : UInt32, @dwWin32ExitCode : UInt32, @dwServiceSpecificExitCode : UInt32, @dwCheckPoint : UInt32, @dwWaitHint : UInt32)
    end
  end

  @[Extern]
  struct SERVICE_STATUS_PROCESS
    property dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE
    property dwCurrentState : Win32cr::System::Services::SERVICE_STATUS_CURRENT_STATE
    property dwControlsAccepted : UInt32
    property dwWin32ExitCode : UInt32
    property dwServiceSpecificExitCode : UInt32
    property dwCheckPoint : UInt32
    property dwWaitHint : UInt32
    property dwProcessId : UInt32
    property dwServiceFlags : Win32cr::System::Services::SERVICE_RUNS_IN_PROCESS
    def initialize(@dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, @dwCurrentState : Win32cr::System::Services::SERVICE_STATUS_CURRENT_STATE, @dwControlsAccepted : UInt32, @dwWin32ExitCode : UInt32, @dwServiceSpecificExitCode : UInt32, @dwCheckPoint : UInt32, @dwWaitHint : UInt32, @dwProcessId : UInt32, @dwServiceFlags : Win32cr::System::Services::SERVICE_RUNS_IN_PROCESS)
    end
  end

  @[Extern]
  struct ENUM_SERVICE_STATUSA
    property lpServiceName : Win32cr::Foundation::PSTR
    property lpDisplayName : Win32cr::Foundation::PSTR
    property service_status : Win32cr::System::Services::SERVICE_STATUS
    def initialize(@lpServiceName : Win32cr::Foundation::PSTR, @lpDisplayName : Win32cr::Foundation::PSTR, @service_status : Win32cr::System::Services::SERVICE_STATUS)
    end
  end

  @[Extern]
  struct ENUM_SERVICE_STATUSW
    property lpServiceName : Win32cr::Foundation::PWSTR
    property lpDisplayName : Win32cr::Foundation::PWSTR
    property service_status : Win32cr::System::Services::SERVICE_STATUS
    def initialize(@lpServiceName : Win32cr::Foundation::PWSTR, @lpDisplayName : Win32cr::Foundation::PWSTR, @service_status : Win32cr::System::Services::SERVICE_STATUS)
    end
  end

  @[Extern]
  struct ENUM_SERVICE_STATUS_PROCESSA
    property lpServiceName : Win32cr::Foundation::PSTR
    property lpDisplayName : Win32cr::Foundation::PSTR
    property service_status_process : Win32cr::System::Services::SERVICE_STATUS_PROCESS
    def initialize(@lpServiceName : Win32cr::Foundation::PSTR, @lpDisplayName : Win32cr::Foundation::PSTR, @service_status_process : Win32cr::System::Services::SERVICE_STATUS_PROCESS)
    end
  end

  @[Extern]
  struct ENUM_SERVICE_STATUS_PROCESSW
    property lpServiceName : Win32cr::Foundation::PWSTR
    property lpDisplayName : Win32cr::Foundation::PWSTR
    property service_status_process : Win32cr::System::Services::SERVICE_STATUS_PROCESS
    def initialize(@lpServiceName : Win32cr::Foundation::PWSTR, @lpDisplayName : Win32cr::Foundation::PWSTR, @service_status_process : Win32cr::System::Services::SERVICE_STATUS_PROCESS)
    end
  end

  @[Extern]
  struct QUERY_SERVICE_LOCK_STATUSA
    property fIsLocked : UInt32
    property lpLockOwner : Win32cr::Foundation::PSTR
    property dwLockDuration : UInt32
    def initialize(@fIsLocked : UInt32, @lpLockOwner : Win32cr::Foundation::PSTR, @dwLockDuration : UInt32)
    end
  end

  @[Extern]
  struct QUERY_SERVICE_LOCK_STATUSW
    property fIsLocked : UInt32
    property lpLockOwner : Win32cr::Foundation::PWSTR
    property dwLockDuration : UInt32
    def initialize(@fIsLocked : UInt32, @lpLockOwner : Win32cr::Foundation::PWSTR, @dwLockDuration : UInt32)
    end
  end

  @[Extern]
  struct QUERY_SERVICE_CONFIGA
    property dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE
    property dwStartType : Win32cr::System::Services::SERVICE_START_TYPE
    property dwErrorControl : Win32cr::System::Services::SERVICE_ERROR
    property lpBinaryPathName : Win32cr::Foundation::PSTR
    property lpLoadOrderGroup : Win32cr::Foundation::PSTR
    property dwTagId : UInt32
    property lpDependencies : Win32cr::Foundation::PSTR
    property lpServiceStartName : Win32cr::Foundation::PSTR
    property lpDisplayName : Win32cr::Foundation::PSTR
    def initialize(@dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, @dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, @dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, @lpBinaryPathName : Win32cr::Foundation::PSTR, @lpLoadOrderGroup : Win32cr::Foundation::PSTR, @dwTagId : UInt32, @lpDependencies : Win32cr::Foundation::PSTR, @lpServiceStartName : Win32cr::Foundation::PSTR, @lpDisplayName : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct QUERY_SERVICE_CONFIGW
    property dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE
    property dwStartType : Win32cr::System::Services::SERVICE_START_TYPE
    property dwErrorControl : Win32cr::System::Services::SERVICE_ERROR
    property lpBinaryPathName : Win32cr::Foundation::PWSTR
    property lpLoadOrderGroup : Win32cr::Foundation::PWSTR
    property dwTagId : UInt32
    property lpDependencies : Win32cr::Foundation::PWSTR
    property lpServiceStartName : Win32cr::Foundation::PWSTR
    property lpDisplayName : Win32cr::Foundation::PWSTR
    def initialize(@dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, @dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, @dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, @lpBinaryPathName : Win32cr::Foundation::PWSTR, @lpLoadOrderGroup : Win32cr::Foundation::PWSTR, @dwTagId : UInt32, @lpDependencies : Win32cr::Foundation::PWSTR, @lpServiceStartName : Win32cr::Foundation::PWSTR, @lpDisplayName : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct SERVICE_TABLE_ENTRYA
    property lpServiceName : Win32cr::Foundation::PSTR
    property lpServiceProc : Win32cr::System::Services::LPSERVICE_MAIN_FUNCTIONA
    def initialize(@lpServiceName : Win32cr::Foundation::PSTR, @lpServiceProc : Win32cr::System::Services::LPSERVICE_MAIN_FUNCTIONA)
    end
  end

  @[Extern]
  struct SERVICE_TABLE_ENTRYW
    property lpServiceName : Win32cr::Foundation::PWSTR
    property lpServiceProc : Win32cr::System::Services::LPSERVICE_MAIN_FUNCTIONW
    def initialize(@lpServiceName : Win32cr::Foundation::PWSTR, @lpServiceProc : Win32cr::System::Services::LPSERVICE_MAIN_FUNCTIONW)
    end
  end

  @[Extern]
  struct SERVICE_NOTIFY_1
    property dwVersion : UInt32
    property pfnNotifyCallback : Win32cr::System::Services::PFN_SC_NOTIFY_CALLBACK
    property pContext : Void*
    property dwNotificationStatus : UInt32
    property service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS
    def initialize(@dwVersion : UInt32, @pfnNotifyCallback : Win32cr::System::Services::PFN_SC_NOTIFY_CALLBACK, @pContext : Void*, @dwNotificationStatus : UInt32, @service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS)
    end
  end

  @[Extern]
  struct SERVICE_NOTIFY_2A
    property dwVersion : UInt32
    property pfnNotifyCallback : Win32cr::System::Services::PFN_SC_NOTIFY_CALLBACK
    property pContext : Void*
    property dwNotificationStatus : UInt32
    property service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS
    property dwNotificationTriggered : UInt32
    property pszServiceNames : Win32cr::Foundation::PSTR
    def initialize(@dwVersion : UInt32, @pfnNotifyCallback : Win32cr::System::Services::PFN_SC_NOTIFY_CALLBACK, @pContext : Void*, @dwNotificationStatus : UInt32, @service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS, @dwNotificationTriggered : UInt32, @pszServiceNames : Win32cr::Foundation::PSTR)
    end
  end

  @[Extern]
  struct SERVICE_NOTIFY_2W
    property dwVersion : UInt32
    property pfnNotifyCallback : Win32cr::System::Services::PFN_SC_NOTIFY_CALLBACK
    property pContext : Void*
    property dwNotificationStatus : UInt32
    property service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS
    property dwNotificationTriggered : UInt32
    property pszServiceNames : Win32cr::Foundation::PWSTR
    def initialize(@dwVersion : UInt32, @pfnNotifyCallback : Win32cr::System::Services::PFN_SC_NOTIFY_CALLBACK, @pContext : Void*, @dwNotificationStatus : UInt32, @service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS, @dwNotificationTriggered : UInt32, @pszServiceNames : Win32cr::Foundation::PWSTR)
    end
  end

  @[Extern]
  struct SERVICE_CONTROL_STATUS_REASON_PARAMSA
    property dwReason : UInt32
    property pszComment : Win32cr::Foundation::PSTR
    property service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS
    def initialize(@dwReason : UInt32, @pszComment : Win32cr::Foundation::PSTR, @service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS)
    end
  end

  @[Extern]
  struct SERVICE_CONTROL_STATUS_REASON_PARAMSW
    property dwReason : UInt32
    property pszComment : Win32cr::Foundation::PWSTR
    property service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS
    def initialize(@dwReason : UInt32, @pszComment : Win32cr::Foundation::PWSTR, @service_status : Win32cr::System::Services::SERVICE_STATUS_PROCESS)
    end
  end

  @[Extern]
  struct SERVICE_START_REASON
    property dwReason : UInt32
    def initialize(@dwReason : UInt32)
    end
  end

  def setServiceBits(hServiceStatus : Win32cr::System::Services::SERVICE_STATUS_HANDLE, dwServiceBits : UInt32, bSetBitsOn : Win32cr::Foundation::BOOL, bUpdateImmediately : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetServiceBits(hServiceStatus, dwServiceBits, bSetBitsOn, bUpdateImmediately), "advapi32.dll"
    {% end %}
  end

  def changeServiceConfigA(hService : Win32cr::System::Services::SC_HANDLE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, lpBinaryPathName : Win32cr::Foundation::PSTR, lpLoadOrderGroup : Win32cr::Foundation::PSTR, lpdwTagId : UInt32*, lpDependencies : Win32cr::Foundation::PSTR, lpServiceStartName : Win32cr::Foundation::PSTR, lpPassword : Win32cr::Foundation::PSTR, lpDisplayName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ChangeServiceConfigA(hService, dwServiceType, dwStartType, dwErrorControl, lpBinaryPathName, lpLoadOrderGroup, lpdwTagId, lpDependencies, lpServiceStartName, lpPassword, lpDisplayName), "advapi32.dll"
    {% end %}
  end

  def changeServiceConfigW(hService : Win32cr::System::Services::SC_HANDLE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, lpBinaryPathName : Win32cr::Foundation::PWSTR, lpLoadOrderGroup : Win32cr::Foundation::PWSTR, lpdwTagId : UInt32*, lpDependencies : Win32cr::Foundation::PWSTR, lpServiceStartName : Win32cr::Foundation::PWSTR, lpPassword : Win32cr::Foundation::PWSTR, lpDisplayName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ChangeServiceConfigW(hService, dwServiceType, dwStartType, dwErrorControl, lpBinaryPathName, lpLoadOrderGroup, lpdwTagId, lpDependencies, lpServiceStartName, lpPassword, lpDisplayName), "advapi32.dll"
    {% end %}
  end

  def changeServiceConfig2A(hService : Win32cr::System::Services::SC_HANDLE, dwInfoLevel : Win32cr::System::Services::SERVICE_CONFIG, lpInfo : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ChangeServiceConfig2A(hService, dwInfoLevel, lpInfo), "advapi32.dll"
    {% end %}
  end

  def changeServiceConfig2W(hService : Win32cr::System::Services::SC_HANDLE, dwInfoLevel : Win32cr::System::Services::SERVICE_CONFIG, lpInfo : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ChangeServiceConfig2W(hService, dwInfoLevel, lpInfo), "advapi32.dll"
    {% end %}
  end

  def closeServiceHandle(hSCObject : Win32cr::System::Services::SC_HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CloseServiceHandle(hSCObject), "advapi32.dll"
    {% end %}
  end

  def controlService(hService : Win32cr::System::Services::SC_HANDLE, dwControl : UInt32, lpServiceStatus : Win32cr::System::Services::SERVICE_STATUS*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ControlService(hService, dwControl, lpServiceStatus), "advapi32.dll"
    {% end %}
  end

  def createServiceA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PSTR, lpDisplayName : Win32cr::Foundation::PSTR, dwDesiredAccess : UInt32, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, lpBinaryPathName : Win32cr::Foundation::PSTR, lpLoadOrderGroup : Win32cr::Foundation::PSTR, lpdwTagId : UInt32*, lpDependencies : Win32cr::Foundation::PSTR, lpServiceStartName : Win32cr::Foundation::PSTR, lpPassword : Win32cr::Foundation::PSTR) : Win32cr::System::Services::SC_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateServiceA(hSCManager, lpServiceName, lpDisplayName, dwDesiredAccess, dwServiceType, dwStartType, dwErrorControl, lpBinaryPathName, lpLoadOrderGroup, lpdwTagId, lpDependencies, lpServiceStartName, lpPassword), "advapi32.dll"
    {% end %}
  end

  def createServiceW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PWSTR, lpDisplayName : Win32cr::Foundation::PWSTR, dwDesiredAccess : UInt32, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, lpBinaryPathName : Win32cr::Foundation::PWSTR, lpLoadOrderGroup : Win32cr::Foundation::PWSTR, lpdwTagId : UInt32*, lpDependencies : Win32cr::Foundation::PWSTR, lpServiceStartName : Win32cr::Foundation::PWSTR, lpPassword : Win32cr::Foundation::PWSTR) : Win32cr::System::Services::SC_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateServiceW(hSCManager, lpServiceName, lpDisplayName, dwDesiredAccess, dwServiceType, dwStartType, dwErrorControl, lpBinaryPathName, lpLoadOrderGroup, lpdwTagId, lpDependencies, lpServiceStartName, lpPassword), "advapi32.dll"
    {% end %}
  end

  def deleteService(hService : Win32cr::System::Services::SC_HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DeleteService(hService), "advapi32.dll"
    {% end %}
  end

  def enumDependentServicesA(hService : Win32cr::System::Services::SC_HANDLE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : Win32cr::System::Services::ENUM_SERVICE_STATUSA*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumDependentServicesA(hService, dwServiceState, lpServices, cbBufSize, pcbBytesNeeded, lpServicesReturned), "advapi32.dll"
    {% end %}
  end

  def enumDependentServicesW(hService : Win32cr::System::Services::SC_HANDLE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : Win32cr::System::Services::ENUM_SERVICE_STATUSW*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumDependentServicesW(hService, dwServiceState, lpServices, cbBufSize, pcbBytesNeeded, lpServicesReturned), "advapi32.dll"
    {% end %}
  end

  def enumServicesStatusA(hSCManager : Win32cr::System::Services::SC_HANDLE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : Win32cr::System::Services::ENUM_SERVICE_STATUSA*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*, lpResumeHandle : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumServicesStatusA(hSCManager, dwServiceType, dwServiceState, lpServices, cbBufSize, pcbBytesNeeded, lpServicesReturned, lpResumeHandle), "advapi32.dll"
    {% end %}
  end

  def enumServicesStatusW(hSCManager : Win32cr::System::Services::SC_HANDLE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : Win32cr::System::Services::ENUM_SERVICE_STATUSW*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*, lpResumeHandle : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumServicesStatusW(hSCManager, dwServiceType, dwServiceState, lpServices, cbBufSize, pcbBytesNeeded, lpServicesReturned, lpResumeHandle), "advapi32.dll"
    {% end %}
  end

  def enumServicesStatusExA(hSCManager : Win32cr::System::Services::SC_HANDLE, info_level : Win32cr::System::Services::SC_ENUM_TYPE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*, lpResumeHandle : UInt32*, pszGroupName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumServicesStatusExA(hSCManager, info_level, dwServiceType, dwServiceState, lpServices, cbBufSize, pcbBytesNeeded, lpServicesReturned, lpResumeHandle, pszGroupName), "advapi32.dll"
    {% end %}
  end

  def enumServicesStatusExW(hSCManager : Win32cr::System::Services::SC_HANDLE, info_level : Win32cr::System::Services::SC_ENUM_TYPE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*, lpResumeHandle : UInt32*, pszGroupName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumServicesStatusExW(hSCManager, info_level, dwServiceType, dwServiceState, lpServices, cbBufSize, pcbBytesNeeded, lpServicesReturned, lpResumeHandle, pszGroupName), "advapi32.dll"
    {% end %}
  end

  def getServiceKeyNameA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpDisplayName : Win32cr::Foundation::PSTR, lpServiceName : Win32cr::Foundation::PSTR, lpcchBuffer : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetServiceKeyNameA(hSCManager, lpDisplayName, lpServiceName, lpcchBuffer), "advapi32.dll"
    {% end %}
  end

  def getServiceKeyNameW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpDisplayName : Win32cr::Foundation::PWSTR, lpServiceName : Win32cr::Foundation::PWSTR, lpcchBuffer : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetServiceKeyNameW(hSCManager, lpDisplayName, lpServiceName, lpcchBuffer), "advapi32.dll"
    {% end %}
  end

  def getServiceDisplayNameA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PSTR, lpDisplayName : Win32cr::Foundation::PSTR, lpcchBuffer : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetServiceDisplayNameA(hSCManager, lpServiceName, lpDisplayName, lpcchBuffer), "advapi32.dll"
    {% end %}
  end

  def getServiceDisplayNameW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PWSTR, lpDisplayName : Win32cr::Foundation::PWSTR, lpcchBuffer : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetServiceDisplayNameW(hSCManager, lpServiceName, lpDisplayName, lpcchBuffer), "advapi32.dll"
    {% end %}
  end

  def lockServiceDatabase(hSCManager : Win32cr::System::Services::SC_HANDLE) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LockServiceDatabase(hSCManager), "advapi32.dll"
    {% end %}
  end

  def notifyBootConfigStatus(boot_acceptable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.NotifyBootConfigStatus(boot_acceptable), "advapi32.dll"
    {% end %}
  end

  def openSCManagerA(lpMachineName : Win32cr::Foundation::PSTR, lpDatabaseName : Win32cr::Foundation::PSTR, dwDesiredAccess : UInt32) : Win32cr::System::Services::SC_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenSCManagerA(lpMachineName, lpDatabaseName, dwDesiredAccess), "advapi32.dll"
    {% end %}
  end

  def openSCManagerW(lpMachineName : Win32cr::Foundation::PWSTR, lpDatabaseName : Win32cr::Foundation::PWSTR, dwDesiredAccess : UInt32) : Win32cr::System::Services::SC_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenSCManagerW(lpMachineName, lpDatabaseName, dwDesiredAccess), "advapi32.dll"
    {% end %}
  end

  def openServiceA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PSTR, dwDesiredAccess : UInt32) : Win32cr::System::Services::SC_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenServiceA(hSCManager, lpServiceName, dwDesiredAccess), "advapi32.dll"
    {% end %}
  end

  def openServiceW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PWSTR, dwDesiredAccess : UInt32) : Win32cr::System::Services::SC_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenServiceW(hSCManager, lpServiceName, dwDesiredAccess), "advapi32.dll"
    {% end %}
  end

  def queryServiceConfigA(hService : Win32cr::System::Services::SC_HANDLE, lpServiceConfig : Win32cr::System::Services::QUERY_SERVICE_CONFIGA*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceConfigA(hService, lpServiceConfig, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def queryServiceConfigW(hService : Win32cr::System::Services::SC_HANDLE, lpServiceConfig : Win32cr::System::Services::QUERY_SERVICE_CONFIGW*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceConfigW(hService, lpServiceConfig, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def queryServiceConfig2A(hService : Win32cr::System::Services::SC_HANDLE, dwInfoLevel : Win32cr::System::Services::SERVICE_CONFIG, lpBuffer : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceConfig2A(hService, dwInfoLevel, lpBuffer, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def queryServiceConfig2W(hService : Win32cr::System::Services::SC_HANDLE, dwInfoLevel : Win32cr::System::Services::SERVICE_CONFIG, lpBuffer : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceConfig2W(hService, dwInfoLevel, lpBuffer, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def queryServiceLockStatusA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpLockStatus : Win32cr::System::Services::QUERY_SERVICE_LOCK_STATUSA*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceLockStatusA(hSCManager, lpLockStatus, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def queryServiceLockStatusW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpLockStatus : Win32cr::System::Services::QUERY_SERVICE_LOCK_STATUSW*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceLockStatusW(hSCManager, lpLockStatus, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def queryServiceObjectSecurity(hService : Win32cr::System::Services::SC_HANDLE, dwSecurityInformation : UInt32, lpSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceObjectSecurity(hService, dwSecurityInformation, lpSecurityDescriptor, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def queryServiceStatus(hService : Win32cr::System::Services::SC_HANDLE, lpServiceStatus : Win32cr::System::Services::SERVICE_STATUS*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceStatus(hService, lpServiceStatus), "advapi32.dll"
    {% end %}
  end

  def queryServiceStatusEx(hService : Win32cr::System::Services::SC_HANDLE, info_level : Win32cr::System::Services::SC_STATUS_TYPE, lpBuffer : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceStatusEx(hService, info_level, lpBuffer, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def registerServiceCtrlHandlerA(lpServiceName : Win32cr::Foundation::PSTR, lpHandlerProc : Win32cr::System::Services::LPHANDLER_FUNCTION) : Win32cr::System::Services::SERVICE_STATUS_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RegisterServiceCtrlHandlerA(lpServiceName, lpHandlerProc), "advapi32.dll"
    {% end %}
  end

  def registerServiceCtrlHandlerW(lpServiceName : Win32cr::Foundation::PWSTR, lpHandlerProc : Win32cr::System::Services::LPHANDLER_FUNCTION) : Win32cr::System::Services::SERVICE_STATUS_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RegisterServiceCtrlHandlerW(lpServiceName, lpHandlerProc), "advapi32.dll"
    {% end %}
  end

  def registerServiceCtrlHandlerExA(lpServiceName : Win32cr::Foundation::PSTR, lpHandlerProc : Win32cr::System::Services::LPHANDLER_FUNCTION_EX, lpContext : Void*) : Win32cr::System::Services::SERVICE_STATUS_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RegisterServiceCtrlHandlerExA(lpServiceName, lpHandlerProc, lpContext), "advapi32.dll"
    {% end %}
  end

  def registerServiceCtrlHandlerExW(lpServiceName : Win32cr::Foundation::PWSTR, lpHandlerProc : Win32cr::System::Services::LPHANDLER_FUNCTION_EX, lpContext : Void*) : Win32cr::System::Services::SERVICE_STATUS_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RegisterServiceCtrlHandlerExW(lpServiceName, lpHandlerProc, lpContext), "advapi32.dll"
    {% end %}
  end

  def setServiceObjectSecurity(hService : Win32cr::System::Services::SC_HANDLE, dwSecurityInformation : Win32cr::Security::OBJECT_SECURITY_INFORMATION, lpSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetServiceObjectSecurity(hService, dwSecurityInformation, lpSecurityDescriptor), "advapi32.dll"
    {% end %}
  end

  def setServiceStatus(hServiceStatus : Win32cr::System::Services::SERVICE_STATUS_HANDLE, lpServiceStatus : Win32cr::System::Services::SERVICE_STATUS*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetServiceStatus(hServiceStatus, lpServiceStatus), "advapi32.dll"
    {% end %}
  end

  def startServiceCtrlDispatcherA(lpServiceStartTable : Win32cr::System::Services::SERVICE_TABLE_ENTRYA*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.StartServiceCtrlDispatcherA(lpServiceStartTable), "advapi32.dll"
    {% end %}
  end

  def startServiceCtrlDispatcherW(lpServiceStartTable : Win32cr::System::Services::SERVICE_TABLE_ENTRYW*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.StartServiceCtrlDispatcherW(lpServiceStartTable), "advapi32.dll"
    {% end %}
  end

  def startServiceA(hService : Win32cr::System::Services::SC_HANDLE, dwNumServiceArgs : UInt32, lpServiceArgVectors : Win32cr::Foundation::PSTR*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.StartServiceA(hService, dwNumServiceArgs, lpServiceArgVectors), "advapi32.dll"
    {% end %}
  end

  def startServiceW(hService : Win32cr::System::Services::SC_HANDLE, dwNumServiceArgs : UInt32, lpServiceArgVectors : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.StartServiceW(hService, dwNumServiceArgs, lpServiceArgVectors), "advapi32.dll"
    {% end %}
  end

  def unlockServiceDatabase(sc_lock : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UnlockServiceDatabase(sc_lock), "advapi32.dll"
    {% end %}
  end

  def notifyServiceStatusChangeA(hService : Win32cr::System::Services::SC_HANDLE, dwNotifyMask : Win32cr::System::Services::SERVICE_NOTIFY, pNotifyBuffer : Win32cr::System::Services::SERVICE_NOTIFY_2A*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.NotifyServiceStatusChangeA(hService, dwNotifyMask, pNotifyBuffer), "advapi32.dll"
    {% end %}
  end

  def notifyServiceStatusChangeW(hService : Win32cr::System::Services::SC_HANDLE, dwNotifyMask : Win32cr::System::Services::SERVICE_NOTIFY, pNotifyBuffer : Win32cr::System::Services::SERVICE_NOTIFY_2W*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.NotifyServiceStatusChangeW(hService, dwNotifyMask, pNotifyBuffer), "advapi32.dll"
    {% end %}
  end

  def controlServiceExA(hService : Win32cr::System::Services::SC_HANDLE, dwControl : UInt32, dwInfoLevel : UInt32, pControlParams : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ControlServiceExA(hService, dwControl, dwInfoLevel, pControlParams), "advapi32.dll"
    {% end %}
  end

  def controlServiceExW(hService : Win32cr::System::Services::SC_HANDLE, dwControl : UInt32, dwInfoLevel : UInt32, pControlParams : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ControlServiceExW(hService, dwControl, dwInfoLevel, pControlParams), "advapi32.dll"
    {% end %}
  end

  def queryServiceDynamicInformation(hServiceStatus : Win32cr::System::Services::SERVICE_STATUS_HANDLE, dwInfoLevel : UInt32, ppDynamicInfo : Void**) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryServiceDynamicInformation(hServiceStatus, dwInfoLevel, ppDynamicInfo), "advapi32.dll"
    {% end %}
  end

  # Loaded from `sechost.dll` at runtime: there is no import library for it.
  def subscribeServiceChangeNotifications(hService : Win32cr::System::Services::SC_HANDLE, eEventType : Win32cr::System::Services::SC_EVENT_TYPE, pCallback : Win32cr::System::Services::PSC_NOTIFICATION_CALLBACK, pCallbackContext : Void*, pSubscription : Win32cr::System::Services::PSC_NOTIFICATION_REGISTRATION*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SubscribeServiceChangeNotifications(hService, eEventType, pCallback, pCallbackContext, pSubscription), "sechost.dll", link: false
    {% end %}
  end

  # Loaded from `sechost.dll` at runtime: there is no import library for it.
  def unsubscribeServiceChangeNotifications(pSubscription : Win32cr::System::Services::PSC_NOTIFICATION_REGISTRATION) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UnsubscribeServiceChangeNotifications(pSubscription), "sechost.dll", link: false
    {% end %}
  end

  def waitServiceState(hService : Win32cr::System::Services::SC_HANDLE, dwNotify : UInt32, dwTimeout : UInt32, hCancelEvent : Win32cr::Foundation::HANDLE) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WaitServiceState(hService, dwNotify, dwTimeout, hCancelEvent), "advapi32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-service-core-l1-1-3.dll` at runtime: there is no import library for it.
  def getServiceRegistryStateKey(service_status_handle : Win32cr::System::Services::SERVICE_STATUS_HANDLE, state_type : Win32cr::System::Services::SERVICE_REGISTRY_STATE_TYPE, access_mask : UInt32, service_state_key : Win32cr::System::Registry::HKEY*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetServiceRegistryStateKey(service_status_handle, state_type, access_mask, service_state_key), "api-ms-win-service-core-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-service-core-l1-1-4.dll` at runtime: there is no import library for it.
  def getServiceDirectory(hServiceStatus : Win32cr::System::Services::SERVICE_STATUS_HANDLE, eDirectoryType : Win32cr::System::Services::SERVICE_DIRECTORY_TYPE, lpPathBuffer : Win32cr::Foundation::PWSTR, cchPathBufferLength : UInt32, lpcchRequiredBufferLength : UInt32*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetServiceDirectory(hServiceStatus, eDirectoryType, lpPathBuffer, cchPathBufferLength, lpcchRequiredBufferLength), "api-ms-win-service-core-l1-1-4.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-service-core-l1-1-5.dll` at runtime: there is no import library for it.
  def getSharedServiceRegistryStateKey(service_handle : Win32cr::System::Services::SC_HANDLE, state_type : Win32cr::System::Services::SERVICE_SHARED_REGISTRY_STATE_TYPE, access_mask : UInt32, service_state_key : Win32cr::System::Registry::HKEY*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSharedServiceRegistryStateKey(service_handle, state_type, access_mask, service_state_key), "api-ms-win-service-core-l1-1-5.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-service-core-l1-1-5.dll` at runtime: there is no import library for it.
  def getSharedServiceDirectory(service_handle : Win32cr::System::Services::SC_HANDLE, directory_type : Win32cr::System::Services::SERVICE_SHARED_DIRECTORY_TYPE, path_buffer : Win32cr::Foundation::PWSTR, path_buffer_length : UInt32, required_buffer_length : UInt32*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSharedServiceDirectory(service_handle, directory_type, path_buffer, path_buffer_length, required_buffer_length), "api-ms-win-service-core-l1-1-5.dll", link: false
    {% end %}
  end

  @[Link("advapi32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun SetServiceBits(hServiceStatus : Win32cr::System::Services::SERVICE_STATUS_HANDLE, dwServiceBits : UInt32, bSetBitsOn : Win32cr::Foundation::BOOL, bUpdateImmediately : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ChangeServiceConfigA(hService : Win32cr::System::Services::SC_HANDLE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, lpBinaryPathName : Win32cr::Foundation::PSTR, lpLoadOrderGroup : Win32cr::Foundation::PSTR, lpdwTagId : UInt32*, lpDependencies : Win32cr::Foundation::PSTR, lpServiceStartName : Win32cr::Foundation::PSTR, lpPassword : Win32cr::Foundation::PSTR, lpDisplayName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ChangeServiceConfigW(hService : Win32cr::System::Services::SC_HANDLE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, lpBinaryPathName : Win32cr::Foundation::PWSTR, lpLoadOrderGroup : Win32cr::Foundation::PWSTR, lpdwTagId : UInt32*, lpDependencies : Win32cr::Foundation::PWSTR, lpServiceStartName : Win32cr::Foundation::PWSTR, lpPassword : Win32cr::Foundation::PWSTR, lpDisplayName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ChangeServiceConfig2A(hService : Win32cr::System::Services::SC_HANDLE, dwInfoLevel : Win32cr::System::Services::SERVICE_CONFIG, lpInfo : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ChangeServiceConfig2W(hService : Win32cr::System::Services::SC_HANDLE, dwInfoLevel : Win32cr::System::Services::SERVICE_CONFIG, lpInfo : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CloseServiceHandle(hSCObject : Win32cr::System::Services::SC_HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ControlService(hService : Win32cr::System::Services::SC_HANDLE, dwControl : UInt32, lpServiceStatus : Win32cr::System::Services::SERVICE_STATUS*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CreateServiceA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PSTR, lpDisplayName : Win32cr::Foundation::PSTR, dwDesiredAccess : UInt32, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, lpBinaryPathName : Win32cr::Foundation::PSTR, lpLoadOrderGroup : Win32cr::Foundation::PSTR, lpdwTagId : UInt32*, lpDependencies : Win32cr::Foundation::PSTR, lpServiceStartName : Win32cr::Foundation::PSTR, lpPassword : Win32cr::Foundation::PSTR) : Win32cr::System::Services::SC_HANDLE

    # :nodoc:
    fun CreateServiceW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PWSTR, lpDisplayName : Win32cr::Foundation::PWSTR, dwDesiredAccess : UInt32, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwStartType : Win32cr::System::Services::SERVICE_START_TYPE, dwErrorControl : Win32cr::System::Services::SERVICE_ERROR, lpBinaryPathName : Win32cr::Foundation::PWSTR, lpLoadOrderGroup : Win32cr::Foundation::PWSTR, lpdwTagId : UInt32*, lpDependencies : Win32cr::Foundation::PWSTR, lpServiceStartName : Win32cr::Foundation::PWSTR, lpPassword : Win32cr::Foundation::PWSTR) : Win32cr::System::Services::SC_HANDLE

    # :nodoc:
    fun DeleteService(hService : Win32cr::System::Services::SC_HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumDependentServicesA(hService : Win32cr::System::Services::SC_HANDLE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : Win32cr::System::Services::ENUM_SERVICE_STATUSA*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumDependentServicesW(hService : Win32cr::System::Services::SC_HANDLE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : Win32cr::System::Services::ENUM_SERVICE_STATUSW*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumServicesStatusA(hSCManager : Win32cr::System::Services::SC_HANDLE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : Win32cr::System::Services::ENUM_SERVICE_STATUSA*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*, lpResumeHandle : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumServicesStatusW(hSCManager : Win32cr::System::Services::SC_HANDLE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : Win32cr::System::Services::ENUM_SERVICE_STATUSW*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*, lpResumeHandle : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumServicesStatusExA(hSCManager : Win32cr::System::Services::SC_HANDLE, info_level : Win32cr::System::Services::SC_ENUM_TYPE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*, lpResumeHandle : UInt32*, pszGroupName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumServicesStatusExW(hSCManager : Win32cr::System::Services::SC_HANDLE, info_level : Win32cr::System::Services::SC_ENUM_TYPE, dwServiceType : Win32cr::System::Services::ENUM_SERVICE_TYPE, dwServiceState : Win32cr::System::Services::ENUM_SERVICE_STATE, lpServices : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*, lpServicesReturned : UInt32*, lpResumeHandle : UInt32*, pszGroupName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetServiceKeyNameA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpDisplayName : Win32cr::Foundation::PSTR, lpServiceName : Win32cr::Foundation::PSTR, lpcchBuffer : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetServiceKeyNameW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpDisplayName : Win32cr::Foundation::PWSTR, lpServiceName : Win32cr::Foundation::PWSTR, lpcchBuffer : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetServiceDisplayNameA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PSTR, lpDisplayName : Win32cr::Foundation::PSTR, lpcchBuffer : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetServiceDisplayNameW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PWSTR, lpDisplayName : Win32cr::Foundation::PWSTR, lpcchBuffer : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun LockServiceDatabase(hSCManager : Win32cr::System::Services::SC_HANDLE) : Void*

    # :nodoc:
    fun NotifyBootConfigStatus(boot_acceptable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun OpenSCManagerA(lpMachineName : Win32cr::Foundation::PSTR, lpDatabaseName : Win32cr::Foundation::PSTR, dwDesiredAccess : UInt32) : Win32cr::System::Services::SC_HANDLE

    # :nodoc:
    fun OpenSCManagerW(lpMachineName : Win32cr::Foundation::PWSTR, lpDatabaseName : Win32cr::Foundation::PWSTR, dwDesiredAccess : UInt32) : Win32cr::System::Services::SC_HANDLE

    # :nodoc:
    fun OpenServiceA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PSTR, dwDesiredAccess : UInt32) : Win32cr::System::Services::SC_HANDLE

    # :nodoc:
    fun OpenServiceW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpServiceName : Win32cr::Foundation::PWSTR, dwDesiredAccess : UInt32) : Win32cr::System::Services::SC_HANDLE

    # :nodoc:
    fun QueryServiceConfigA(hService : Win32cr::System::Services::SC_HANDLE, lpServiceConfig : Win32cr::System::Services::QUERY_SERVICE_CONFIGA*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceConfigW(hService : Win32cr::System::Services::SC_HANDLE, lpServiceConfig : Win32cr::System::Services::QUERY_SERVICE_CONFIGW*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceConfig2A(hService : Win32cr::System::Services::SC_HANDLE, dwInfoLevel : Win32cr::System::Services::SERVICE_CONFIG, lpBuffer : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceConfig2W(hService : Win32cr::System::Services::SC_HANDLE, dwInfoLevel : Win32cr::System::Services::SERVICE_CONFIG, lpBuffer : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceLockStatusA(hSCManager : Win32cr::System::Services::SC_HANDLE, lpLockStatus : Win32cr::System::Services::QUERY_SERVICE_LOCK_STATUSA*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceLockStatusW(hSCManager : Win32cr::System::Services::SC_HANDLE, lpLockStatus : Win32cr::System::Services::QUERY_SERVICE_LOCK_STATUSW*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceObjectSecurity(hService : Win32cr::System::Services::SC_HANDLE, dwSecurityInformation : UInt32, lpSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceStatus(hService : Win32cr::System::Services::SC_HANDLE, lpServiceStatus : Win32cr::System::Services::SERVICE_STATUS*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceStatusEx(hService : Win32cr::System::Services::SC_HANDLE, info_level : Win32cr::System::Services::SC_STATUS_TYPE, lpBuffer : UInt8*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun RegisterServiceCtrlHandlerA(lpServiceName : Win32cr::Foundation::PSTR, lpHandlerProc : Win32cr::System::Services::LPHANDLER_FUNCTION) : Win32cr::System::Services::SERVICE_STATUS_HANDLE

    # :nodoc:
    fun RegisterServiceCtrlHandlerW(lpServiceName : Win32cr::Foundation::PWSTR, lpHandlerProc : Win32cr::System::Services::LPHANDLER_FUNCTION) : Win32cr::System::Services::SERVICE_STATUS_HANDLE

    # :nodoc:
    fun RegisterServiceCtrlHandlerExA(lpServiceName : Win32cr::Foundation::PSTR, lpHandlerProc : Win32cr::System::Services::LPHANDLER_FUNCTION_EX, lpContext : Void*) : Win32cr::System::Services::SERVICE_STATUS_HANDLE

    # :nodoc:
    fun RegisterServiceCtrlHandlerExW(lpServiceName : Win32cr::Foundation::PWSTR, lpHandlerProc : Win32cr::System::Services::LPHANDLER_FUNCTION_EX, lpContext : Void*) : Win32cr::System::Services::SERVICE_STATUS_HANDLE

    # :nodoc:
    fun SetServiceObjectSecurity(hService : Win32cr::System::Services::SC_HANDLE, dwSecurityInformation : Win32cr::Security::OBJECT_SECURITY_INFORMATION, lpSecurityDescriptor : Win32cr::Security::PSECURITY_DESCRIPTOR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetServiceStatus(hServiceStatus : Win32cr::System::Services::SERVICE_STATUS_HANDLE, lpServiceStatus : Win32cr::System::Services::SERVICE_STATUS*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun StartServiceCtrlDispatcherA(lpServiceStartTable : Win32cr::System::Services::SERVICE_TABLE_ENTRYA*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun StartServiceCtrlDispatcherW(lpServiceStartTable : Win32cr::System::Services::SERVICE_TABLE_ENTRYW*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun StartServiceA(hService : Win32cr::System::Services::SC_HANDLE, dwNumServiceArgs : UInt32, lpServiceArgVectors : Win32cr::Foundation::PSTR*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun StartServiceW(hService : Win32cr::System::Services::SC_HANDLE, dwNumServiceArgs : UInt32, lpServiceArgVectors : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun UnlockServiceDatabase(sc_lock : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun NotifyServiceStatusChangeA(hService : Win32cr::System::Services::SC_HANDLE, dwNotifyMask : Win32cr::System::Services::SERVICE_NOTIFY, pNotifyBuffer : Win32cr::System::Services::SERVICE_NOTIFY_2A*) : UInt32

    # :nodoc:
    fun NotifyServiceStatusChangeW(hService : Win32cr::System::Services::SC_HANDLE, dwNotifyMask : Win32cr::System::Services::SERVICE_NOTIFY, pNotifyBuffer : Win32cr::System::Services::SERVICE_NOTIFY_2W*) : UInt32

    # :nodoc:
    fun ControlServiceExA(hService : Win32cr::System::Services::SC_HANDLE, dwControl : UInt32, dwInfoLevel : UInt32, pControlParams : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ControlServiceExW(hService : Win32cr::System::Services::SC_HANDLE, dwControl : UInt32, dwInfoLevel : UInt32, pControlParams : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryServiceDynamicInformation(hServiceStatus : Win32cr::System::Services::SERVICE_STATUS_HANDLE, dwInfoLevel : UInt32, ppDynamicInfo : Void**) : Win32cr::Foundation::BOOL

    # SubscribeServiceChangeNotifications is loaded from sechost.dll at runtime; there is no import library for it.

    # UnsubscribeServiceChangeNotifications is loaded from sechost.dll at runtime; there is no import library for it.

    # :nodoc:
    fun WaitServiceState(hService : Win32cr::System::Services::SC_HANDLE, dwNotify : UInt32, dwTimeout : UInt32, hCancelEvent : Win32cr::Foundation::HANDLE) : UInt32

    # GetServiceRegistryStateKey is loaded from api-ms-win-service-core-l1-1-3.dll at runtime; there is no import library for it.

    # GetServiceDirectory is loaded from api-ms-win-service-core-l1-1-4.dll at runtime; there is no import library for it.

    # GetSharedServiceRegistryStateKey is loaded from api-ms-win-service-core-l1-1-5.dll at runtime; there is no import library for it.

    # GetSharedServiceDirectory is loaded from api-ms-win-service-core-l1-1-5.dll at runtime; there is no import library for it.

  end
  {% end %}
end