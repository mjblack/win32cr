require "./../foundation.cr"
require "./../security.cr"
require "./../libc_bridge.cr"

module Win32cr::System::HostComputeSystem
  extend self
  alias HCS_OPERATION = Void*
  alias HCS_SYSTEM = Void*
  alias HCS_PROCESS = Void*
  alias HCS_OPERATION_COMPLETION = Proc(Win32cr::System::HostComputeSystem::HCS_OPERATION, Void*, Nil)

  alias HCS_EVENT_CALLBACK = Proc(Win32cr::System::HostComputeSystem::HCS_EVENT*, Void*, Nil)

  alias HCS_NOTIFICATION_CALLBACK = Proc(UInt32, Void*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::PWSTR, Nil)


  enum HCS_OPERATION_TYPE
    HcsOperationTypeNone = -1_i32
    HcsOperationTypeEnumerate = 0_i32
    HcsOperationTypeCreate = 1_i32
    HcsOperationTypeStart = 2_i32
    HcsOperationTypeShutdown = 3_i32
    HcsOperationTypePause = 4_i32
    HcsOperationTypeResume = 5_i32
    HcsOperationTypeSave = 6_i32
    HcsOperationTypeTerminate = 7_i32
    HcsOperationTypeModify = 8_i32
    HcsOperationTypeGetProperties = 9_i32
    HcsOperationTypeCreateProcess = 10_i32
    HcsOperationTypeSignalProcess = 11_i32
    HcsOperationTypeGetProcessInfo = 12_i32
    HcsOperationTypeGetProcessProperties = 13_i32
    HcsOperationTypeModifyProcess = 14_i32
    HcsOperationTypeCrash = 15_i32
    HcsOperationTypeLiveMigration = 19_i32
    HcsOperationTypeReserved1 = 16_i32
    HcsOperationTypeReserved2 = 17_i32
    HcsOperationTypeReserved3 = 18_i32
  end
  enum HCS_EVENT_TYPE
    HcsEventInvalid = 0_i32
    HcsEventSystemExited = 1_i32
    HcsEventSystemCrashInitiated = 2_i32
    HcsEventSystemCrashReport = 3_i32
    HcsEventSystemRdpEnhancedModeStateChanged = 4_i32
    HcsEventSystemSiloJobCreated = 5_i32
    HcsEventSystemGuestConnectionClosed = 6_i32
    HcsEventProcessExited = 65536_i32
    HcsEventOperationCallback = 16777216_i32
    HcsEventServiceDisconnect = 33554432_i32
    HcsEventGroupVmLifecycle = -2147483646_i32
    HcsEventGroupLiveMigration = -2147483645_i32
    HcsEventGroupOperationInfo = -1073741823_i32
  end
  @[Flags]
  enum HCS_EVENT_OPTIONS
    HcsEventOptionNone = 0_i32
    HcsEventOptionEnableOperationCallbacks = 1_i32
    HcsEventOptionEnableVmLifecycle = 2_i32
    HcsEventOptionEnableLiveMigrationEvents = 4_i32
  end
  @[Flags]
  enum HCS_OPERATION_OPTIONS
    HcsOperationOptionNone = 0_i32
    HcsOperationOptionProgressUpdate = 1_i32
    HcsOperationOptionReserved1 = 2_i32
  end
  enum HCS_RESOURCE_TYPE
    HcsResourceTypeNone = 0_i32
    HcsResourceTypeFile = 1_i32
    HcsResourceTypeJob = 2_i32
    HcsResourceTypeComObject = 3_i32
    HcsResourceTypeSocket = 4_i32
    HcsResourceTypeSection = 5_i32
  end
  enum HCS_NOTIFICATION_FLAGS
    HcsNotificationFlagSuccess = 0_i32
    HcsNotificationFlagFailure = -2147483648_i32
  end
  enum HCS_NOTIFICATIONS
    HcsNotificationInvalid = 0_i32
    HcsNotificationSystemExited = 1_i32
    HcsNotificationSystemCreateCompleted = 2_i32
    HcsNotificationSystemStartCompleted = 3_i32
    HcsNotificationSystemPauseCompleted = 4_i32
    HcsNotificationSystemResumeCompleted = 5_i32
    HcsNotificationSystemCrashReport = 6_i32
    HcsNotificationSystemSiloJobCreated = 7_i32
    HcsNotificationSystemSaveCompleted = 8_i32
    HcsNotificationSystemRdpEnhancedModeStateChanged = 9_i32
    HcsNotificationSystemShutdownFailed = 10_i32
    HcsNotificationSystemShutdownCompleted = 10_i32
    HcsNotificationSystemGetPropertiesCompleted = 11_i32
    HcsNotificationSystemModifyCompleted = 12_i32
    HcsNotificationSystemCrashInitiated = 13_i32
    HcsNotificationSystemGuestConnectionClosed = 14_i32
    HcsNotificationSystemOperationCompletion = 15_i32
    HcsNotificationSystemPassThru = 16_i32
    HcsNotificationOperationProgressUpdate = 256_i32
    HcsNotificationProcessExited = 65536_i32
    HcsNotificationServiceDisconnect = 16777216_i32
    HcsNotificationFlagsReserved = -268435456_i32
  end
  enum HCS_CREATE_OPTIONS
    HcsCreateOptions_1 = 65536_i32
  end

  @[Extern]
  struct HCS_EVENT
    property type__ : Win32cr::System::HostComputeSystem::HCS_EVENT_TYPE
    property event_data : Win32cr::Foundation::PWSTR
    property operation : Win32cr::System::HostComputeSystem::HCS_OPERATION
    def initialize(@type__ : Win32cr::System::HostComputeSystem::HCS_EVENT_TYPE, @event_data : Win32cr::Foundation::PWSTR, @operation : Win32cr::System::HostComputeSystem::HCS_OPERATION)
    end
  end

  @[Extern]
  struct HCS_PROCESS_INFORMATION
    property process_id : UInt32
    property reserved : UInt32
    property std_input : Win32cr::Foundation::HANDLE
    property std_output : Win32cr::Foundation::HANDLE
    property std_error : Win32cr::Foundation::HANDLE
    def initialize(@process_id : UInt32, @reserved : UInt32, @std_input : Win32cr::Foundation::HANDLE, @std_output : Win32cr::Foundation::HANDLE, @std_error : Win32cr::Foundation::HANDLE)
    end
  end

  @[Extern]
  struct HCS_CREATE_OPTIONS_1
    property version : Win32cr::System::HostComputeSystem::HCS_CREATE_OPTIONS
    property user_token : Win32cr::Foundation::HANDLE
    property security_descriptor : Win32cr::Security::SECURITY_DESCRIPTOR*
    property callback_options : Win32cr::System::HostComputeSystem::HCS_EVENT_OPTIONS
    property callback_context : Void*
    property callback : Win32cr::System::HostComputeSystem::HCS_EVENT_CALLBACK
    def initialize(@version : Win32cr::System::HostComputeSystem::HCS_CREATE_OPTIONS, @user_token : Win32cr::Foundation::HANDLE, @security_descriptor : Win32cr::Security::SECURITY_DESCRIPTOR*, @callback_options : Win32cr::System::HostComputeSystem::HCS_EVENT_OPTIONS, @callback_context : Void*, @callback : Win32cr::System::HostComputeSystem::HCS_EVENT_CALLBACK)
    end
  end

  def hcsEnumerateComputeSystems(query : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsEnumerateComputeSystems(query, operation), "computecore.dll"
    {% end %}
  end

  def hcsEnumerateComputeSystemsInNamespace(idNamespace : Win32cr::Foundation::PWSTR, query : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsEnumerateComputeSystemsInNamespace(idNamespace, query, operation), "computecore.dll"
    {% end %}
  end

  def hcsCreateOperation(context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_OPERATION_COMPLETION) : Win32cr::System::HostComputeSystem::HCS_OPERATION
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCreateOperation(context, callback), "computecore.dll"
    {% end %}
  end

  def hcsCreateOperationWithNotifications(eventTypes : Win32cr::System::HostComputeSystem::HCS_OPERATION_OPTIONS, context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_EVENT_CALLBACK) : Win32cr::System::HostComputeSystem::HCS_OPERATION
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCreateOperationWithNotifications(eventTypes, context, callback), "computecore.dll"
    {% end %}
  end

  def hcsCloseOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCloseOperation(operation), "computecore.dll"
    {% end %}
  end

  def hcsGetOperationContext(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetOperationContext(operation), "computecore.dll"
    {% end %}
  end

  def hcsSetOperationContext(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, context : Void*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSetOperationContext(operation, context), "computecore.dll"
    {% end %}
  end

  def hcsGetComputeSystemFromOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::System::HostComputeSystem::HCS_SYSTEM
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetComputeSystemFromOperation(operation), "computecore.dll"
    {% end %}
  end

  def hcsGetProcessFromOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::System::HostComputeSystem::HCS_PROCESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetProcessFromOperation(operation), "computecore.dll"
    {% end %}
  end

  def hcsGetOperationType(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::System::HostComputeSystem::HCS_OPERATION_TYPE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetOperationType(operation), "computecore.dll"
    {% end %}
  end

  def hcsGetOperationId(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : UInt64
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetOperationId(operation), "computecore.dll"
    {% end %}
  end

  def hcsGetOperationResult(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetOperationResult(operation, resultDocument), "computecore.dll"
    {% end %}
  end

  def hcsGetOperationResultAndProcessInfo(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, processInformation : Win32cr::System::HostComputeSystem::HCS_PROCESS_INFORMATION*, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetOperationResultAndProcessInfo(operation, processInformation, resultDocument), "computecore.dll"
    {% end %}
  end

  def hcsAddResourceToOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, type__ : Win32cr::System::HostComputeSystem::HCS_RESOURCE_TYPE, uri : Win32cr::Foundation::PWSTR, handle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsAddResourceToOperation(operation, type__, uri, handle), "computecore.dll"
    {% end %}
  end

  def hcsGetProcessorCompatibilityFromSavedState(runtime_file_name : Win32cr::Foundation::PWSTR, processor_features_string : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetProcessorCompatibilityFromSavedState(runtime_file_name, processor_features_string), "computecore.dll"
    {% end %}
  end

  def hcsWaitForOperationResult(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, timeoutMs : UInt32, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsWaitForOperationResult(operation, timeoutMs, resultDocument), "computecore.dll"
    {% end %}
  end

  def hcsWaitForOperationResultAndProcessInfo(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, timeoutMs : UInt32, processInformation : Win32cr::System::HostComputeSystem::HCS_PROCESS_INFORMATION*, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsWaitForOperationResultAndProcessInfo(operation, timeoutMs, processInformation, resultDocument), "computecore.dll"
    {% end %}
  end

  def hcsSetOperationCallback(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_OPERATION_COMPLETION) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSetOperationCallback(operation, context, callback), "computecore.dll"
    {% end %}
  end

  def hcsCancelOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCancelOperation(operation), "computecore.dll"
    {% end %}
  end

  def hcsGetOperationProperties(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetOperationProperties(operation, options, resultDocument), "computecore.dll"
    {% end %}
  end

  def hcsCreateComputeSystem(id : Win32cr::Foundation::PWSTR, configuration : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, securityDescriptor : Win32cr::Security::SECURITY_DESCRIPTOR*, computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCreateComputeSystem(id, configuration, operation, securityDescriptor, computeSystem), "computecore.dll"
    {% end %}
  end

  def hcsCreateComputeSystemInNamespace(idNamespace : Win32cr::Foundation::PWSTR, id : Win32cr::Foundation::PWSTR, configuration : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::System::HostComputeSystem::HCS_CREATE_OPTIONS*, computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCreateComputeSystemInNamespace(idNamespace, id, configuration, operation, options, computeSystem), "computecore.dll"
    {% end %}
  end

  def hcsOpenComputeSystem(id : Win32cr::Foundation::PWSTR, requestedAccess : UInt32, computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsOpenComputeSystem(id, requestedAccess, computeSystem), "computecore.dll"
    {% end %}
  end

  def hcsOpenComputeSystemInNamespace(idNamespace : Win32cr::Foundation::PWSTR, id : Win32cr::Foundation::PWSTR, requestedAccess : UInt32, computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsOpenComputeSystemInNamespace(idNamespace, id, requestedAccess, computeSystem), "computecore.dll"
    {% end %}
  end

  def hcsCloseComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCloseComputeSystem(computeSystem), "computecore.dll"
    {% end %}
  end

  def hcsStartComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsStartComputeSystem(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsShutDownComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsShutDownComputeSystem(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsTerminateComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsTerminateComputeSystem(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsCrashComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCrashComputeSystem(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsPauseComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsPauseComputeSystem(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsResumeComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsResumeComputeSystem(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsSaveComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSaveComputeSystem(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsGetComputeSystemProperties(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, propertyQuery : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetComputeSystemProperties(computeSystem, operation, propertyQuery), "computecore.dll"
    {% end %}
  end

  def hcsModifyComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, configuration : Win32cr::Foundation::PWSTR, identity : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsModifyComputeSystem(computeSystem, operation, configuration, identity), "computecore.dll"
    {% end %}
  end

  def hcsWaitForComputeSystemExit(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, timeoutMs : UInt32, result : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsWaitForComputeSystemExit(computeSystem, timeoutMs, result), "computecore.dll"
    {% end %}
  end

  def hcsSetComputeSystemCallback(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, callbackOptions : Win32cr::System::HostComputeSystem::HCS_EVENT_OPTIONS, context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_EVENT_CALLBACK) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSetComputeSystemCallback(computeSystem, callbackOptions, context, callback), "computecore.dll"
    {% end %}
  end

  def hcsInitializeLiveMigrationOnSource(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsInitializeLiveMigrationOnSource(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsStartLiveMigrationOnSource(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsStartLiveMigrationOnSource(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsStartLiveMigrationTransfer(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsStartLiveMigrationTransfer(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsFinalizeLiveMigration(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsFinalizeLiveMigration(computeSystem, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsCreateProcess(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, processParameters : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, securityDescriptor : Win32cr::Security::SECURITY_DESCRIPTOR*, process : Win32cr::System::HostComputeSystem::HCS_PROCESS*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCreateProcess(computeSystem, processParameters, operation, securityDescriptor, process), "computecore.dll"
    {% end %}
  end

  def hcsOpenProcess(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, processId : UInt32, requestedAccess : UInt32, process : Win32cr::System::HostComputeSystem::HCS_PROCESS*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsOpenProcess(computeSystem, processId, requestedAccess, process), "computecore.dll"
    {% end %}
  end

  def hcsCloseProcess(process : Win32cr::System::HostComputeSystem::HCS_PROCESS) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCloseProcess(process), "computecore.dll"
    {% end %}
  end

  def hcsTerminateProcess(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsTerminateProcess(process, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsSignalProcess(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSignalProcess(process, operation, options), "computecore.dll"
    {% end %}
  end

  def hcsGetProcessInfo(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetProcessInfo(process, operation), "computecore.dll"
    {% end %}
  end

  def hcsGetProcessProperties(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, propertyQuery : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetProcessProperties(process, operation, propertyQuery), "computecore.dll"
    {% end %}
  end

  def hcsModifyProcess(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, settings : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsModifyProcess(process, operation, settings), "computecore.dll"
    {% end %}
  end

  def hcsSetProcessCallback(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, callbackOptions : Win32cr::System::HostComputeSystem::HCS_EVENT_OPTIONS, context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_EVENT_CALLBACK) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSetProcessCallback(process, callbackOptions, context, callback), "computecore.dll"
    {% end %}
  end

  def hcsWaitForProcessExit(computeSystem : Win32cr::System::HostComputeSystem::HCS_PROCESS, timeoutMs : UInt32, result : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsWaitForProcessExit(computeSystem, timeoutMs, result), "computecore.dll"
    {% end %}
  end

  def hcsGetServiceProperties(propertyQuery : Win32cr::Foundation::PWSTR, result : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetServiceProperties(propertyQuery, result), "computecore.dll"
    {% end %}
  end

  def hcsModifyServiceSettings(settings : Win32cr::Foundation::PWSTR, result : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsModifyServiceSettings(settings, result), "computecore.dll"
    {% end %}
  end

  def hcsSubmitWerReport(settings : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSubmitWerReport(settings), "computecore.dll"
    {% end %}
  end

  def hcsCreateEmptyGuestStateFile(guestStateFilePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCreateEmptyGuestStateFile(guestStateFilePath), "computecore.dll"
    {% end %}
  end

  def hcsCreateEmptyRuntimeStateFile(runtimeStateFilePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsCreateEmptyRuntimeStateFile(runtimeStateFilePath), "computecore.dll"
    {% end %}
  end

  def hcsGrantVmAccess(vmId : Win32cr::Foundation::PWSTR, filePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGrantVmAccess(vmId, filePath), "computecore.dll"
    {% end %}
  end

  def hcsRevokeVmAccess(vmId : Win32cr::Foundation::PWSTR, filePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsRevokeVmAccess(vmId, filePath), "computecore.dll"
    {% end %}
  end

  def hcsGrantVmGroupAccess(filePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGrantVmGroupAccess(filePath), "computecore.dll"
    {% end %}
  end

  def hcsRevokeVmGroupAccess(filePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsRevokeVmGroupAccess(filePath), "computecore.dll"
    {% end %}
  end

  def hcsImportLayer(layerPath : Win32cr::Foundation::PWSTR, sourceFolderPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsImportLayer(layerPath, sourceFolderPath, layerData), "computestorage.dll"
    {% end %}
  end

  def hcsExportLayer(layerPath : Win32cr::Foundation::PWSTR, exportFolderPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsExportLayer(layerPath, exportFolderPath, layerData, options), "computestorage.dll"
    {% end %}
  end

  def hcsExportLegacyWritableLayer(writableLayerMountPath : Win32cr::Foundation::PWSTR, writableLayerFolderPath : Win32cr::Foundation::PWSTR, exportFolderPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsExportLegacyWritableLayer(writableLayerMountPath, writableLayerFolderPath, exportFolderPath, layerData), "computestorage.dll"
    {% end %}
  end

  def hcsDestroyLayer(layerPath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsDestroyLayer(layerPath), "computestorage.dll"
    {% end %}
  end

  def hcsSetupBaseOSLayer(layerPath : Win32cr::Foundation::PWSTR, vhdHandle : Win32cr::Foundation::HANDLE, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSetupBaseOSLayer(layerPath, vhdHandle, options), "computestorage.dll"
    {% end %}
  end

  def hcsInitializeWritableLayer(writableLayerPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsInitializeWritableLayer(writableLayerPath, layerData, options), "computestorage.dll"
    {% end %}
  end

  def hcsInitializeLegacyWritableLayer(writableLayerMountPath : Win32cr::Foundation::PWSTR, writableLayerFolderPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsInitializeLegacyWritableLayer(writableLayerMountPath, writableLayerFolderPath, layerData, options), "computestorage.dll"
    {% end %}
  end

  def hcsAttachLayerStorageFilter(layerPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsAttachLayerStorageFilter(layerPath, layerData), "computestorage.dll"
    {% end %}
  end

  def hcsDetachLayerStorageFilter(layerPath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsDetachLayerStorageFilter(layerPath), "computestorage.dll"
    {% end %}
  end

  def hcsFormatWritableLayerVhd(vhdHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsFormatWritableLayerVhd(vhdHandle), "computestorage.dll"
    {% end %}
  end

  def hcsGetLayerVhdMountPath(vhdHandle : Win32cr::Foundation::HANDLE, mountPath : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsGetLayerVhdMountPath(vhdHandle, mountPath), "computestorage.dll"
    {% end %}
  end

  def hcsSetupBaseOSVolume(layerPath : Win32cr::Foundation::PWSTR, volumePath : Win32cr::Foundation::PWSTR, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsSetupBaseOSVolume(layerPath, volumePath, options), "computestorage.dll"
    {% end %}
  end

  def hcsAttachOverlayFilter(volume_mount_point : Win32cr::Foundation::PWSTR, layer_data : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsAttachOverlayFilter(volume_mount_point, layer_data), "computestorage.dll"
    {% end %}
  end

  def hcsDetachOverlayFilter(volume_mount_point : Win32cr::Foundation::PWSTR, layer_data : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HcsDetachOverlayFilter(volume_mount_point, layer_data), "computestorage.dll"
    {% end %}
  end

  @[Link("computecore")]
  @[Link("computestorage")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun HcsEnumerateComputeSystems(query : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsEnumerateComputeSystemsInNamespace(idNamespace : Win32cr::Foundation::PWSTR, query : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCreateOperation(context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_OPERATION_COMPLETION) : Win32cr::System::HostComputeSystem::HCS_OPERATION

    # :nodoc:
    fun HcsCreateOperationWithNotifications(eventTypes : Win32cr::System::HostComputeSystem::HCS_OPERATION_OPTIONS, context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_EVENT_CALLBACK) : Win32cr::System::HostComputeSystem::HCS_OPERATION

    # :nodoc:
    fun HcsCloseOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Void

    # :nodoc:
    fun HcsGetOperationContext(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Void*

    # :nodoc:
    fun HcsSetOperationContext(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, context : Void*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetComputeSystemFromOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::System::HostComputeSystem::HCS_SYSTEM

    # :nodoc:
    fun HcsGetProcessFromOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::System::HostComputeSystem::HCS_PROCESS

    # :nodoc:
    fun HcsGetOperationType(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::System::HostComputeSystem::HCS_OPERATION_TYPE

    # :nodoc:
    fun HcsGetOperationId(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : UInt64

    # :nodoc:
    fun HcsGetOperationResult(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetOperationResultAndProcessInfo(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, processInformation : Win32cr::System::HostComputeSystem::HCS_PROCESS_INFORMATION*, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsAddResourceToOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, type__ : Win32cr::System::HostComputeSystem::HCS_RESOURCE_TYPE, uri : Win32cr::Foundation::PWSTR, handle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetProcessorCompatibilityFromSavedState(runtime_file_name : Win32cr::Foundation::PWSTR, processor_features_string : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsWaitForOperationResult(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, timeoutMs : UInt32, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsWaitForOperationResultAndProcessInfo(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, timeoutMs : UInt32, processInformation : Win32cr::System::HostComputeSystem::HCS_PROCESS_INFORMATION*, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsSetOperationCallback(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_OPERATION_COMPLETION) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCancelOperation(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetOperationProperties(operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR, resultDocument : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCreateComputeSystem(id : Win32cr::Foundation::PWSTR, configuration : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, securityDescriptor : Win32cr::Security::SECURITY_DESCRIPTOR*, computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCreateComputeSystemInNamespace(idNamespace : Win32cr::Foundation::PWSTR, id : Win32cr::Foundation::PWSTR, configuration : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::System::HostComputeSystem::HCS_CREATE_OPTIONS*, computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsOpenComputeSystem(id : Win32cr::Foundation::PWSTR, requestedAccess : UInt32, computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsOpenComputeSystemInNamespace(idNamespace : Win32cr::Foundation::PWSTR, id : Win32cr::Foundation::PWSTR, requestedAccess : UInt32, computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCloseComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM) : Void

    # :nodoc:
    fun HcsStartComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsShutDownComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsTerminateComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCrashComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsPauseComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsResumeComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsSaveComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetComputeSystemProperties(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, propertyQuery : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsModifyComputeSystem(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, configuration : Win32cr::Foundation::PWSTR, identity : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsWaitForComputeSystemExit(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, timeoutMs : UInt32, result : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsSetComputeSystemCallback(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, callbackOptions : Win32cr::System::HostComputeSystem::HCS_EVENT_OPTIONS, context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_EVENT_CALLBACK) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsInitializeLiveMigrationOnSource(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsStartLiveMigrationOnSource(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsStartLiveMigrationTransfer(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsFinalizeLiveMigration(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCreateProcess(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, processParameters : Win32cr::Foundation::PWSTR, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, securityDescriptor : Win32cr::Security::SECURITY_DESCRIPTOR*, process : Win32cr::System::HostComputeSystem::HCS_PROCESS*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsOpenProcess(computeSystem : Win32cr::System::HostComputeSystem::HCS_SYSTEM, processId : UInt32, requestedAccess : UInt32, process : Win32cr::System::HostComputeSystem::HCS_PROCESS*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCloseProcess(process : Win32cr::System::HostComputeSystem::HCS_PROCESS) : Void

    # :nodoc:
    fun HcsTerminateProcess(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsSignalProcess(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetProcessInfo(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetProcessProperties(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, propertyQuery : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsModifyProcess(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, operation : Win32cr::System::HostComputeSystem::HCS_OPERATION, settings : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsSetProcessCallback(process : Win32cr::System::HostComputeSystem::HCS_PROCESS, callbackOptions : Win32cr::System::HostComputeSystem::HCS_EVENT_OPTIONS, context : Void*, callback : Win32cr::System::HostComputeSystem::HCS_EVENT_CALLBACK) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsWaitForProcessExit(computeSystem : Win32cr::System::HostComputeSystem::HCS_PROCESS, timeoutMs : UInt32, result : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetServiceProperties(propertyQuery : Win32cr::Foundation::PWSTR, result : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsModifyServiceSettings(settings : Win32cr::Foundation::PWSTR, result : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsSubmitWerReport(settings : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCreateEmptyGuestStateFile(guestStateFilePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsCreateEmptyRuntimeStateFile(runtimeStateFilePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGrantVmAccess(vmId : Win32cr::Foundation::PWSTR, filePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsRevokeVmAccess(vmId : Win32cr::Foundation::PWSTR, filePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGrantVmGroupAccess(filePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsRevokeVmGroupAccess(filePath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsImportLayer(layerPath : Win32cr::Foundation::PWSTR, sourceFolderPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsExportLayer(layerPath : Win32cr::Foundation::PWSTR, exportFolderPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsExportLegacyWritableLayer(writableLayerMountPath : Win32cr::Foundation::PWSTR, writableLayerFolderPath : Win32cr::Foundation::PWSTR, exportFolderPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsDestroyLayer(layerPath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsSetupBaseOSLayer(layerPath : Win32cr::Foundation::PWSTR, vhdHandle : Win32cr::Foundation::HANDLE, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsInitializeWritableLayer(writableLayerPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsInitializeLegacyWritableLayer(writableLayerMountPath : Win32cr::Foundation::PWSTR, writableLayerFolderPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsAttachLayerStorageFilter(layerPath : Win32cr::Foundation::PWSTR, layerData : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsDetachLayerStorageFilter(layerPath : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsFormatWritableLayerVhd(vhdHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsGetLayerVhdMountPath(vhdHandle : Win32cr::Foundation::HANDLE, mountPath : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsSetupBaseOSVolume(layerPath : Win32cr::Foundation::PWSTR, volumePath : Win32cr::Foundation::PWSTR, options : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsAttachOverlayFilter(volume_mount_point : Win32cr::Foundation::PWSTR, layer_data : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun HcsDetachOverlayFilter(volume_mount_point : Win32cr::Foundation::PWSTR, layer_data : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end