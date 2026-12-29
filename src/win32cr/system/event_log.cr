require "./../foundation.cr"
require "./../security.cr"
require "./../libc_bridge.cr"

module Win32cr::System::EventLog
  extend self
  alias EVT_HANDLE = LibC::IntPtrT
  alias EVT_SUBSCRIBE_CALLBACK = Proc(Win32cr::System::EventLog::EVT_SUBSCRIBE_NOTIFY_ACTION, Void*, Win32cr::System::EventLog::EVT_HANDLE, UInt32)

  EVT_VARIANT_TYPE_MASK = 127_u32
  EVT_VARIANT_TYPE_ARRAY = 128_u32
  EVT_READ_ACCESS = 1_u32
  EVT_WRITE_ACCESS = 2_u32
  EVT_CLEAR_ACCESS = 4_u32
  EVT_ALL_ACCESS = 7_u32

  enum REPORT_EVENT_TYPE : UInt16
    EVENTLOG_SUCCESS = 0_u16
    EVENTLOG_AUDIT_FAILURE = 16_u16
    EVENTLOG_AUDIT_SUCCESS = 8_u16
    EVENTLOG_ERROR_TYPE = 1_u16
    EVENTLOG_INFORMATION_TYPE = 4_u16
    EVENTLOG_WARNING_TYPE = 2_u16
  end
  @[Flags]
  enum READ_EVENT_LOG_READ_FLAGS : UInt32
    EVENTLOG_SEEK_READ = 2_u32
    EVENTLOG_SEQUENTIAL_READ = 1_u32
    EVENTLOG_FORWARDS_READ = 4_u32
    EVENTLOG_BACKWARDS_READ = 8_u32
  end
  enum EVT_VARIANT_TYPE
    EvtVarTypeNull = 0_i32
    EvtVarTypeString = 1_i32
    EvtVarTypeAnsiString = 2_i32
    EvtVarTypeSByte = 3_i32
    EvtVarTypeByte = 4_i32
    EvtVarTypeInt16 = 5_i32
    EvtVarTypeUInt16 = 6_i32
    EvtVarTypeInt32 = 7_i32
    EvtVarTypeUInt32 = 8_i32
    EvtVarTypeInt64 = 9_i32
    EvtVarTypeUInt64 = 10_i32
    EvtVarTypeSingle = 11_i32
    EvtVarTypeDouble = 12_i32
    EvtVarTypeBoolean = 13_i32
    EvtVarTypeBinary = 14_i32
    EvtVarTypeGuid = 15_i32
    EvtVarTypeSizeT = 16_i32
    EvtVarTypeFileTime = 17_i32
    EvtVarTypeSysTime = 18_i32
    EvtVarTypeSid = 19_i32
    EvtVarTypeHexInt32 = 20_i32
    EvtVarTypeHexInt64 = 21_i32
    EvtVarTypeEvtHandle = 32_i32
    EvtVarTypeEvtXml = 35_i32
  end
  enum EVT_LOGIN_CLASS
    EvtRpcLogin = 1_i32
  end
  enum EVT_RPC_LOGIN_FLAGS : UInt32
    EvtRpcLoginAuthDefault = 0_u32
    EvtRpcLoginAuthNegotiate = 1_u32
    EvtRpcLoginAuthKerberos = 2_u32
    EvtRpcLoginAuthNTLM = 3_u32
  end
  enum EVT_QUERY_FLAGS : UInt32
    EvtQueryChannelPath = 1_u32
    EvtQueryFilePath = 2_u32
    EvtQueryForwardDirection = 256_u32
    EvtQueryReverseDirection = 512_u32
    EvtQueryTolerateQueryErrors = 4096_u32
  end
  enum EVT_SEEK_FLAGS : UInt32
    EvtSeekRelativeToFirst = 1_u32
    EvtSeekRelativeToLast = 2_u32
    EvtSeekRelativeToCurrent = 3_u32
    EvtSeekRelativeToBookmark = 4_u32
    EvtSeekOriginMask = 7_u32
    EvtSeekStrict = 65536_u32
  end
  enum EVT_SUBSCRIBE_FLAGS : UInt32
    EvtSubscribeToFutureEvents = 1_u32
    EvtSubscribeStartAtOldestRecord = 2_u32
    EvtSubscribeStartAfterBookmark = 3_u32
    EvtSubscribeOriginMask = 3_u32
    EvtSubscribeTolerateQueryErrors = 4096_u32
    EvtSubscribeStrict = 65536_u32
  end
  enum EVT_SUBSCRIBE_NOTIFY_ACTION
    EvtSubscribeActionError = 0_i32
    EvtSubscribeActionDeliver = 1_i32
  end
  enum EVT_SYSTEM_PROPERTY_ID
    EvtSystemProviderName = 0_i32
    EvtSystemProviderGuid = 1_i32
    EvtSystemEventID = 2_i32
    EvtSystemQualifiers = 3_i32
    EvtSystemLevel = 4_i32
    EvtSystemTask = 5_i32
    EvtSystemOpcode = 6_i32
    EvtSystemKeywords = 7_i32
    EvtSystemTimeCreated = 8_i32
    EvtSystemEventRecordId = 9_i32
    EvtSystemActivityID = 10_i32
    EvtSystemRelatedActivityID = 11_i32
    EvtSystemProcessID = 12_i32
    EvtSystemThreadID = 13_i32
    EvtSystemChannel = 14_i32
    EvtSystemComputer = 15_i32
    EvtSystemUserID = 16_i32
    EvtSystemVersion = 17_i32
    EvtSystemPropertyIdEND = 18_i32
  end
  enum EVT_RENDER_CONTEXT_FLAGS : UInt32
    EvtRenderContextValues = 0_u32
    EvtRenderContextSystem = 1_u32
    EvtRenderContextUser = 2_u32
  end
  enum EVT_RENDER_FLAGS : UInt32
    EvtRenderEventValues = 0_u32
    EvtRenderEventXml = 1_u32
    EvtRenderBookmark = 2_u32
  end
  enum EVT_FORMAT_MESSAGE_FLAGS : UInt32
    EvtFormatMessageEvent = 1_u32
    EvtFormatMessageLevel = 2_u32
    EvtFormatMessageTask = 3_u32
    EvtFormatMessageOpcode = 4_u32
    EvtFormatMessageKeyword = 5_u32
    EvtFormatMessageChannel = 6_u32
    EvtFormatMessageProvider = 7_u32
    EvtFormatMessageId = 8_u32
    EvtFormatMessageXml = 9_u32
  end
  enum EVT_OPEN_LOG_FLAGS : UInt32
    EvtOpenChannelPath = 1_u32
    EvtOpenFilePath = 2_u32
  end
  enum EVT_LOG_PROPERTY_ID
    EvtLogCreationTime = 0_i32
    EvtLogLastAccessTime = 1_i32
    EvtLogLastWriteTime = 2_i32
    EvtLogFileSize = 3_i32
    EvtLogAttributes = 4_i32
    EvtLogNumberOfLogRecords = 5_i32
    EvtLogOldestRecordNumber = 6_i32
    EvtLogFull = 7_i32
  end
  enum EVT_EXPORTLOG_FLAGS : UInt32
    EvtExportLogChannelPath = 1_u32
    EvtExportLogFilePath = 2_u32
    EvtExportLogTolerateQueryErrors = 4096_u32
    EvtExportLogOverwrite = 8192_u32
  end
  enum EVT_CHANNEL_CONFIG_PROPERTY_ID
    EvtChannelConfigEnabled = 0_i32
    EvtChannelConfigIsolation = 1_i32
    EvtChannelConfigType = 2_i32
    EvtChannelConfigOwningPublisher = 3_i32
    EvtChannelConfigClassicEventlog = 4_i32
    EvtChannelConfigAccess = 5_i32
    EvtChannelLoggingConfigRetention = 6_i32
    EvtChannelLoggingConfigAutoBackup = 7_i32
    EvtChannelLoggingConfigMaxSize = 8_i32
    EvtChannelLoggingConfigLogFilePath = 9_i32
    EvtChannelPublishingConfigLevel = 10_i32
    EvtChannelPublishingConfigKeywords = 11_i32
    EvtChannelPublishingConfigControlGuid = 12_i32
    EvtChannelPublishingConfigBufferSize = 13_i32
    EvtChannelPublishingConfigMinBuffers = 14_i32
    EvtChannelPublishingConfigMaxBuffers = 15_i32
    EvtChannelPublishingConfigLatency = 16_i32
    EvtChannelPublishingConfigClockType = 17_i32
    EvtChannelPublishingConfigSidType = 18_i32
    EvtChannelPublisherList = 19_i32
    EvtChannelPublishingConfigFileMax = 20_i32
    EvtChannelConfigPropertyIdEND = 21_i32
  end
  enum EVT_CHANNEL_TYPE
    EvtChannelTypeAdmin = 0_i32
    EvtChannelTypeOperational = 1_i32
    EvtChannelTypeAnalytic = 2_i32
    EvtChannelTypeDebug = 3_i32
  end
  enum EVT_CHANNEL_ISOLATION_TYPE
    EvtChannelIsolationTypeApplication = 0_i32
    EvtChannelIsolationTypeSystem = 1_i32
    EvtChannelIsolationTypeCustom = 2_i32
  end
  enum EVT_CHANNEL_CLOCK_TYPE
    EvtChannelClockTypeSystemTime = 0_i32
    EvtChannelClockTypeQPC = 1_i32
  end
  enum EVT_CHANNEL_SID_TYPE
    EvtChannelSidTypeNone = 0_i32
    EvtChannelSidTypePublishing = 1_i32
  end
  enum EVT_CHANNEL_REFERENCE_FLAGS : UInt32
    EvtChannelReferenceImported = 1_u32
  end
  enum EVT_PUBLISHER_METADATA_PROPERTY_ID
    EvtPublisherMetadataPublisherGuid = 0_i32
    EvtPublisherMetadataResourceFilePath = 1_i32
    EvtPublisherMetadataParameterFilePath = 2_i32
    EvtPublisherMetadataMessageFilePath = 3_i32
    EvtPublisherMetadataHelpLink = 4_i32
    EvtPublisherMetadataPublisherMessageID = 5_i32
    EvtPublisherMetadataChannelReferences = 6_i32
    EvtPublisherMetadataChannelReferencePath = 7_i32
    EvtPublisherMetadataChannelReferenceIndex = 8_i32
    EvtPublisherMetadataChannelReferenceID = 9_i32
    EvtPublisherMetadataChannelReferenceFlags = 10_i32
    EvtPublisherMetadataChannelReferenceMessageID = 11_i32
    EvtPublisherMetadataLevels = 12_i32
    EvtPublisherMetadataLevelName = 13_i32
    EvtPublisherMetadataLevelValue = 14_i32
    EvtPublisherMetadataLevelMessageID = 15_i32
    EvtPublisherMetadataTasks = 16_i32
    EvtPublisherMetadataTaskName = 17_i32
    EvtPublisherMetadataTaskEventGuid = 18_i32
    EvtPublisherMetadataTaskValue = 19_i32
    EvtPublisherMetadataTaskMessageID = 20_i32
    EvtPublisherMetadataOpcodes = 21_i32
    EvtPublisherMetadataOpcodeName = 22_i32
    EvtPublisherMetadataOpcodeValue = 23_i32
    EvtPublisherMetadataOpcodeMessageID = 24_i32
    EvtPublisherMetadataKeywords = 25_i32
    EvtPublisherMetadataKeywordName = 26_i32
    EvtPublisherMetadataKeywordValue = 27_i32
    EvtPublisherMetadataKeywordMessageID = 28_i32
    EvtPublisherMetadataPropertyIdEND = 29_i32
  end
  enum EVT_EVENT_METADATA_PROPERTY_ID
    EventMetadataEventID = 0_i32
    EventMetadataEventVersion = 1_i32
    EventMetadataEventChannel = 2_i32
    EventMetadataEventLevel = 3_i32
    EventMetadataEventOpcode = 4_i32
    EventMetadataEventTask = 5_i32
    EventMetadataEventKeyword = 6_i32
    EventMetadataEventMessageID = 7_i32
    EventMetadataEventTemplate = 8_i32
    EvtEventMetadataPropertyIdEND = 9_i32
  end
  enum EVT_QUERY_PROPERTY_ID
    EvtQueryNames = 0_i32
    EvtQueryStatuses = 1_i32
    EvtQueryPropertyIdEND = 2_i32
  end
  enum EVT_EVENT_PROPERTY_ID
    EvtEventQueryIDs = 0_i32
    EvtEventPath = 1_i32
    EvtEventPropertyIdEND = 2_i32
  end

  @[Extern]
  struct EVT_VARIANT
    property anonymous : Anonymous_e__Union_
    property count : UInt32
    property type__ : UInt32

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property boolean_val : Win32cr::Foundation::BOOL
    property s_byte_val : Int8
    property int16_val : Int16
    property int32_val : Int32
    property int64_val : Int64
    property byte_val : UInt8
    property u_int16_val : UInt16
    property u_int32_val : UInt32
    property u_int64_val : UInt64
    property single_val : Float32
    property double_val : Float64
    property file_time_val : UInt64
    property sys_time_val : Win32cr::Foundation::SYSTEMTIME*
    property guid_val : LibC::GUID*
    property string_val : Win32cr::Foundation::PWSTR
    property ansi_string_val : Win32cr::Foundation::PSTR
    property binary_val : UInt8*
    property sid_val : Win32cr::Security::PSID
    property size_t_val : LibC::UIntPtrT
    property boolean_arr : Win32cr::Foundation::BOOL*
    property s_byte_arr : Int8*
    property int16_arr : Int16*
    property int32_arr : Int32*
    property int64_arr : Int64*
    property byte_arr : UInt8*
    property u_int16_arr : UInt16*
    property u_int32_arr : UInt32*
    property u_int64_arr : UInt64*
    property single_arr : Float32*
    property double_arr : Float64*
    property file_time_arr : Win32cr::Foundation::FILETIME*
    property sys_time_arr : Win32cr::Foundation::SYSTEMTIME*
    property guid_arr : LibC::GUID*
    property string_arr : Win32cr::Foundation::PWSTR*
    property ansi_string_arr : Win32cr::Foundation::PSTR*
    property sid_arr : Win32cr::Security::PSID*
    property size_t_arr : LibC::UIntPtrT*
    property evt_handle_val : Win32cr::System::EventLog::EVT_HANDLE
    property xml_val : Win32cr::Foundation::PWSTR
    property xml_val_arr : Win32cr::Foundation::PWSTR*
    def initialize(@boolean_val : Win32cr::Foundation::BOOL, @s_byte_val : Int8, @int16_val : Int16, @int32_val : Int32, @int64_val : Int64, @byte_val : UInt8, @u_int16_val : UInt16, @u_int32_val : UInt32, @u_int64_val : UInt64, @single_val : Float32, @double_val : Float64, @file_time_val : UInt64, @sys_time_val : Win32cr::Foundation::SYSTEMTIME*, @guid_val : LibC::GUID*, @string_val : Win32cr::Foundation::PWSTR, @ansi_string_val : Win32cr::Foundation::PSTR, @binary_val : UInt8*, @sid_val : Win32cr::Security::PSID, @size_t_val : LibC::UIntPtrT, @boolean_arr : Win32cr::Foundation::BOOL*, @s_byte_arr : Int8*, @int16_arr : Int16*, @int32_arr : Int32*, @int64_arr : Int64*, @byte_arr : UInt8*, @u_int16_arr : UInt16*, @u_int32_arr : UInt32*, @u_int64_arr : UInt64*, @single_arr : Float32*, @double_arr : Float64*, @file_time_arr : Win32cr::Foundation::FILETIME*, @sys_time_arr : Win32cr::Foundation::SYSTEMTIME*, @guid_arr : LibC::GUID*, @string_arr : Win32cr::Foundation::PWSTR*, @ansi_string_arr : Win32cr::Foundation::PSTR*, @sid_arr : Win32cr::Security::PSID*, @size_t_arr : LibC::UIntPtrT*, @evt_handle_val : Win32cr::System::EventLog::EVT_HANDLE, @xml_val : Win32cr::Foundation::PWSTR, @xml_val_arr : Win32cr::Foundation::PWSTR*)
    end
    end

    def initialize(@anonymous : Anonymous_e__Union_, @count : UInt32, @type__ : UInt32)
    end
  end

  @[Extern]
  struct EVT_RPC_LOGIN
    property server : Win32cr::Foundation::PWSTR
    property user : Win32cr::Foundation::PWSTR
    property domain : Win32cr::Foundation::PWSTR
    property password : Win32cr::Foundation::PWSTR
    property flags : UInt32
    def initialize(@server : Win32cr::Foundation::PWSTR, @user : Win32cr::Foundation::PWSTR, @domain : Win32cr::Foundation::PWSTR, @password : Win32cr::Foundation::PWSTR, @flags : UInt32)
    end
  end

  @[Extern]
  struct EVENTLOGRECORD
    property length : UInt32
    property reserved : UInt32
    property record_number : UInt32
    property time_generated : UInt32
    property time_written : UInt32
    property event_id : UInt32
    property event_type : Win32cr::System::EventLog::REPORT_EVENT_TYPE
    property num_strings : UInt16
    property event_category : UInt16
    property reserved_flags : UInt16
    property closing_record_number : UInt32
    property string_offset : UInt32
    property user_sid_length : UInt32
    property user_sid_offset : UInt32
    property data_length : UInt32
    property data_offset : UInt32
    def initialize(@length : UInt32, @reserved : UInt32, @record_number : UInt32, @time_generated : UInt32, @time_written : UInt32, @event_id : UInt32, @event_type : Win32cr::System::EventLog::REPORT_EVENT_TYPE, @num_strings : UInt16, @event_category : UInt16, @reserved_flags : UInt16, @closing_record_number : UInt32, @string_offset : UInt32, @user_sid_length : UInt32, @user_sid_offset : UInt32, @data_length : UInt32, @data_offset : UInt32)
    end
  end

  @[Extern]
  struct EVENTSFORLOGFILE
    property ulSize : UInt32
    property szLogicalLogFile : UInt16[256]
    property ulNumRecords : UInt32
    property pEventLogRecords : Win32cr::System::EventLog::EVENTLOGRECORD[1]
    def initialize(@ulSize : UInt32, @szLogicalLogFile : UInt16[256], @ulNumRecords : UInt32, @pEventLogRecords : Win32cr::System::EventLog::EVENTLOGRECORD[1])
    end
  end

  @[Extern]
  struct EVENTLOG_FULL_INFORMATION
    property dwFull : UInt32
    def initialize(@dwFull : UInt32)
    end
  end

  def evtOpenSession(login_class : Win32cr::System::EventLog::EVT_LOGIN_CLASS, login : Void*, timeout : UInt32, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtOpenSession(login_class, login, timeout, flags), "wevtapi.dll"
    {% end %}
  end

  def evtClose(object : Win32cr::System::EventLog::EVT_HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtClose(object), "wevtapi.dll"
    {% end %}
  end

  def evtCancel(object : Win32cr::System::EventLog::EVT_HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtCancel(object), "wevtapi.dll"
    {% end %}
  end

  def evtGetExtendedStatus(buffer_size : UInt32, buffer : Win32cr::Foundation::PWSTR, buffer_used : UInt32*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetExtendedStatus(buffer_size, buffer, buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtQuery(session : Win32cr::System::EventLog::EVT_HANDLE, path : Win32cr::Foundation::PWSTR, query : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtQuery(session, path, query, flags), "wevtapi.dll"
    {% end %}
  end

  def evtNext(result_set : Win32cr::System::EventLog::EVT_HANDLE, events_size : UInt32, events : LibC::IntPtrT*, timeout : UInt32, flags : UInt32, returned : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtNext(result_set, events_size, events, timeout, flags, returned), "wevtapi.dll"
    {% end %}
  end

  def evtSeek(result_set : Win32cr::System::EventLog::EVT_HANDLE, position : Int64, bookmark : Win32cr::System::EventLog::EVT_HANDLE, timeout : UInt32, flags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtSeek(result_set, position, bookmark, timeout, flags), "wevtapi.dll"
    {% end %}
  end

  def evtSubscribe(session : Win32cr::System::EventLog::EVT_HANDLE, signal_event : Win32cr::Foundation::HANDLE, channel_path : Win32cr::Foundation::PWSTR, query : Win32cr::Foundation::PWSTR, bookmark : Win32cr::System::EventLog::EVT_HANDLE, context : Void*, callback : Win32cr::System::EventLog::EVT_SUBSCRIBE_CALLBACK, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtSubscribe(session, signal_event, channel_path, query, bookmark, context, callback, flags), "wevtapi.dll"
    {% end %}
  end

  def evtCreateRenderContext(value_paths_count : UInt32, value_paths : Win32cr::Foundation::PWSTR*, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtCreateRenderContext(value_paths_count, value_paths, flags), "wevtapi.dll"
    {% end %}
  end

  def evtRender(context : Win32cr::System::EventLog::EVT_HANDLE, fragment : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32, buffer_size : UInt32, buffer : Void*, buffer_used : UInt32*, property_count : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtRender(context, fragment, flags, buffer_size, buffer, buffer_used, property_count), "wevtapi.dll"
    {% end %}
  end

  def evtFormatMessage(publisher_metadata : Win32cr::System::EventLog::EVT_HANDLE, event : Win32cr::System::EventLog::EVT_HANDLE, message_id : UInt32, value_count : UInt32, values : Win32cr::System::EventLog::EVT_VARIANT*, flags : UInt32, buffer_size : UInt32, buffer : Win32cr::Foundation::PWSTR, buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtFormatMessage(publisher_metadata, event, message_id, value_count, values, flags, buffer_size, buffer, buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtOpenLog(session : Win32cr::System::EventLog::EVT_HANDLE, path : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtOpenLog(session, path, flags), "wevtapi.dll"
    {% end %}
  end

  def evtGetLogInfo(log : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_LOG_PROPERTY_ID, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetLogInfo(log, property_id, property_value_buffer_size, property_value_buffer, property_value_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtClearLog(session : Win32cr::System::EventLog::EVT_HANDLE, channel_path : Win32cr::Foundation::PWSTR, target_file_path : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtClearLog(session, channel_path, target_file_path, flags), "wevtapi.dll"
    {% end %}
  end

  def evtExportLog(session : Win32cr::System::EventLog::EVT_HANDLE, path : Win32cr::Foundation::PWSTR, query : Win32cr::Foundation::PWSTR, target_file_path : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtExportLog(session, path, query, target_file_path, flags), "wevtapi.dll"
    {% end %}
  end

  def evtArchiveExportedLog(session : Win32cr::System::EventLog::EVT_HANDLE, log_file_path : Win32cr::Foundation::PWSTR, locale : UInt32, flags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtArchiveExportedLog(session, log_file_path, locale, flags), "wevtapi.dll"
    {% end %}
  end

  def evtOpenChannelEnum(session : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtOpenChannelEnum(session, flags), "wevtapi.dll"
    {% end %}
  end

  def evtNextChannelPath(channel_enum : Win32cr::System::EventLog::EVT_HANDLE, channel_path_buffer_size : UInt32, channel_path_buffer : Win32cr::Foundation::PWSTR, channel_path_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtNextChannelPath(channel_enum, channel_path_buffer_size, channel_path_buffer, channel_path_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtOpenChannelConfig(session : Win32cr::System::EventLog::EVT_HANDLE, channel_path : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtOpenChannelConfig(session, channel_path, flags), "wevtapi.dll"
    {% end %}
  end

  def evtSaveChannelConfig(channel_config : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtSaveChannelConfig(channel_config, flags), "wevtapi.dll"
    {% end %}
  end

  def evtSetChannelConfigProperty(channel_config : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_CHANNEL_CONFIG_PROPERTY_ID, flags : UInt32, property_value : Win32cr::System::EventLog::EVT_VARIANT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtSetChannelConfigProperty(channel_config, property_id, flags, property_value), "wevtapi.dll"
    {% end %}
  end

  def evtGetChannelConfigProperty(channel_config : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_CHANNEL_CONFIG_PROPERTY_ID, flags : UInt32, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetChannelConfigProperty(channel_config, property_id, flags, property_value_buffer_size, property_value_buffer, property_value_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtOpenPublisherEnum(session : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtOpenPublisherEnum(session, flags), "wevtapi.dll"
    {% end %}
  end

  def evtNextPublisherId(publisher_enum : Win32cr::System::EventLog::EVT_HANDLE, publisher_id_buffer_size : UInt32, publisher_id_buffer : Win32cr::Foundation::PWSTR, publisher_id_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtNextPublisherId(publisher_enum, publisher_id_buffer_size, publisher_id_buffer, publisher_id_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtOpenPublisherMetadata(session : Win32cr::System::EventLog::EVT_HANDLE, publisher_id : Win32cr::Foundation::PWSTR, log_file_path : Win32cr::Foundation::PWSTR, locale : UInt32, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtOpenPublisherMetadata(session, publisher_id, log_file_path, locale, flags), "wevtapi.dll"
    {% end %}
  end

  def evtGetPublisherMetadataProperty(publisher_metadata : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_PUBLISHER_METADATA_PROPERTY_ID, flags : UInt32, publisher_metadata_property_buffer_size : UInt32, publisher_metadata_property_buffer : Win32cr::System::EventLog::EVT_VARIANT*, publisher_metadata_property_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetPublisherMetadataProperty(publisher_metadata, property_id, flags, publisher_metadata_property_buffer_size, publisher_metadata_property_buffer, publisher_metadata_property_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtOpenEventMetadataEnum(publisher_metadata : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtOpenEventMetadataEnum(publisher_metadata, flags), "wevtapi.dll"
    {% end %}
  end

  def evtNextEventMetadata(event_metadata_enum : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtNextEventMetadata(event_metadata_enum, flags), "wevtapi.dll"
    {% end %}
  end

  def evtGetEventMetadataProperty(event_metadata : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_EVENT_METADATA_PROPERTY_ID, flags : UInt32, event_metadata_property_buffer_size : UInt32, event_metadata_property_buffer : Win32cr::System::EventLog::EVT_VARIANT*, event_metadata_property_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetEventMetadataProperty(event_metadata, property_id, flags, event_metadata_property_buffer_size, event_metadata_property_buffer, event_metadata_property_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtGetObjectArraySize(object_array : LibC::IntPtrT, object_array_size : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetObjectArraySize(object_array, object_array_size), "wevtapi.dll"
    {% end %}
  end

  def evtGetObjectArrayProperty(object_array : LibC::IntPtrT, property_id : UInt32, array_index : UInt32, flags : UInt32, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetObjectArrayProperty(object_array, property_id, array_index, flags, property_value_buffer_size, property_value_buffer, property_value_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtGetQueryInfo(query_or_subscription : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_QUERY_PROPERTY_ID, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetQueryInfo(query_or_subscription, property_id, property_value_buffer_size, property_value_buffer, property_value_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def evtCreateBookmark(bookmark_xml : Win32cr::Foundation::PWSTR) : Win32cr::System::EventLog::EVT_HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtCreateBookmark(bookmark_xml), "wevtapi.dll"
    {% end %}
  end

  def evtUpdateBookmark(bookmark : Win32cr::System::EventLog::EVT_HANDLE, event : Win32cr::System::EventLog::EVT_HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtUpdateBookmark(bookmark, event), "wevtapi.dll"
    {% end %}
  end

  def evtGetEventInfo(event : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_EVENT_PROPERTY_ID, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EvtGetEventInfo(event, property_id, property_value_buffer_size, property_value_buffer, property_value_buffer_used), "wevtapi.dll"
    {% end %}
  end

  def clearEventLogA(hEventLog : Win32cr::Foundation::HANDLE, lpBackupFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ClearEventLogA(hEventLog, lpBackupFileName), "advapi32.dll"
    {% end %}
  end

  def clearEventLogW(hEventLog : Win32cr::Foundation::HANDLE, lpBackupFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ClearEventLogW(hEventLog, lpBackupFileName), "advapi32.dll"
    {% end %}
  end

  def backupEventLogA(hEventLog : Win32cr::Foundation::HANDLE, lpBackupFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BackupEventLogA(hEventLog, lpBackupFileName), "advapi32.dll"
    {% end %}
  end

  def backupEventLogW(hEventLog : Win32cr::Foundation::HANDLE, lpBackupFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BackupEventLogW(hEventLog, lpBackupFileName), "advapi32.dll"
    {% end %}
  end

  def closeEventLog(hEventLog : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CloseEventLog(hEventLog), "advapi32.dll"
    {% end %}
  end

  def deregisterEventSource(hEventLog : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DeregisterEventSource(hEventLog), "advapi32.dll"
    {% end %}
  end

  def notifyChangeEventLog(hEventLog : Win32cr::Foundation::HANDLE, hEvent : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.NotifyChangeEventLog(hEventLog, hEvent), "advapi32.dll"
    {% end %}
  end

  def getNumberOfEventLogRecords(hEventLog : Win32cr::Foundation::HANDLE, number_of_records : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNumberOfEventLogRecords(hEventLog, number_of_records), "advapi32.dll"
    {% end %}
  end

  def getOldestEventLogRecord(hEventLog : Win32cr::Foundation::HANDLE, oldest_record : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetOldestEventLogRecord(hEventLog, oldest_record), "advapi32.dll"
    {% end %}
  end

  def openEventLogA(lpUNCServerName : Win32cr::Foundation::PSTR, lpSourceName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenEventLogA(lpUNCServerName, lpSourceName), "advapi32.dll"
    {% end %}
  end

  def openEventLogW(lpUNCServerName : Win32cr::Foundation::PWSTR, lpSourceName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenEventLogW(lpUNCServerName, lpSourceName), "advapi32.dll"
    {% end %}
  end

  def registerEventSourceA(lpUNCServerName : Win32cr::Foundation::PSTR, lpSourceName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RegisterEventSourceA(lpUNCServerName, lpSourceName), "advapi32.dll"
    {% end %}
  end

  def registerEventSourceW(lpUNCServerName : Win32cr::Foundation::PWSTR, lpSourceName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RegisterEventSourceW(lpUNCServerName, lpSourceName), "advapi32.dll"
    {% end %}
  end

  def openBackupEventLogA(lpUNCServerName : Win32cr::Foundation::PSTR, lpFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenBackupEventLogA(lpUNCServerName, lpFileName), "advapi32.dll"
    {% end %}
  end

  def openBackupEventLogW(lpUNCServerName : Win32cr::Foundation::PWSTR, lpFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenBackupEventLogW(lpUNCServerName, lpFileName), "advapi32.dll"
    {% end %}
  end

  def readEventLogA(hEventLog : Win32cr::Foundation::HANDLE, dwReadFlags : Win32cr::System::EventLog::READ_EVENT_LOG_READ_FLAGS, dwRecordOffset : UInt32, lpBuffer : Void*, nNumberOfBytesToRead : UInt32, pnBytesRead : UInt32*, pnMinNumberOfBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ReadEventLogA(hEventLog, dwReadFlags, dwRecordOffset, lpBuffer, nNumberOfBytesToRead, pnBytesRead, pnMinNumberOfBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def readEventLogW(hEventLog : Win32cr::Foundation::HANDLE, dwReadFlags : Win32cr::System::EventLog::READ_EVENT_LOG_READ_FLAGS, dwRecordOffset : UInt32, lpBuffer : Void*, nNumberOfBytesToRead : UInt32, pnBytesRead : UInt32*, pnMinNumberOfBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ReadEventLogW(hEventLog, dwReadFlags, dwRecordOffset, lpBuffer, nNumberOfBytesToRead, pnBytesRead, pnMinNumberOfBytesNeeded), "advapi32.dll"
    {% end %}
  end

  def reportEventA(hEventLog : Win32cr::Foundation::HANDLE, wType : Win32cr::System::EventLog::REPORT_EVENT_TYPE, wCategory : UInt16, dwEventID : UInt32, lpUserSid : Win32cr::Security::PSID, wNumStrings : UInt16, dwDataSize : UInt32, lpStrings : Win32cr::Foundation::PSTR*, lpRawData : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ReportEventA(hEventLog, wType, wCategory, dwEventID, lpUserSid, wNumStrings, dwDataSize, lpStrings, lpRawData), "advapi32.dll"
    {% end %}
  end

  def reportEventW(hEventLog : Win32cr::Foundation::HANDLE, wType : Win32cr::System::EventLog::REPORT_EVENT_TYPE, wCategory : UInt16, dwEventID : UInt32, lpUserSid : Win32cr::Security::PSID, wNumStrings : UInt16, dwDataSize : UInt32, lpStrings : Win32cr::Foundation::PWSTR*, lpRawData : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ReportEventW(hEventLog, wType, wCategory, dwEventID, lpUserSid, wNumStrings, dwDataSize, lpStrings, lpRawData), "advapi32.dll"
    {% end %}
  end

  def getEventLogInformation(hEventLog : Win32cr::Foundation::HANDLE, dwInfoLevel : UInt32, lpBuffer : Void*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetEventLogInformation(hEventLog, dwInfoLevel, lpBuffer, cbBufSize, pcbBytesNeeded), "advapi32.dll"
    {% end %}
  end

  @[Link("wevtapi")]
  @[Link("advapi32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun EvtOpenSession(login_class : Win32cr::System::EventLog::EVT_LOGIN_CLASS, login : Void*, timeout : UInt32, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtClose(object : Win32cr::System::EventLog::EVT_HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtCancel(object : Win32cr::System::EventLog::EVT_HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtGetExtendedStatus(buffer_size : UInt32, buffer : Win32cr::Foundation::PWSTR, buffer_used : UInt32*) : UInt32

    # :nodoc:
    fun EvtQuery(session : Win32cr::System::EventLog::EVT_HANDLE, path : Win32cr::Foundation::PWSTR, query : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtNext(result_set : Win32cr::System::EventLog::EVT_HANDLE, events_size : UInt32, events : LibC::IntPtrT*, timeout : UInt32, flags : UInt32, returned : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtSeek(result_set : Win32cr::System::EventLog::EVT_HANDLE, position : Int64, bookmark : Win32cr::System::EventLog::EVT_HANDLE, timeout : UInt32, flags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtSubscribe(session : Win32cr::System::EventLog::EVT_HANDLE, signal_event : Win32cr::Foundation::HANDLE, channel_path : Win32cr::Foundation::PWSTR, query : Win32cr::Foundation::PWSTR, bookmark : Win32cr::System::EventLog::EVT_HANDLE, context : Void*, callback : Win32cr::System::EventLog::EVT_SUBSCRIBE_CALLBACK, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtCreateRenderContext(value_paths_count : UInt32, value_paths : Win32cr::Foundation::PWSTR*, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtRender(context : Win32cr::System::EventLog::EVT_HANDLE, fragment : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32, buffer_size : UInt32, buffer : Void*, buffer_used : UInt32*, property_count : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtFormatMessage(publisher_metadata : Win32cr::System::EventLog::EVT_HANDLE, event : Win32cr::System::EventLog::EVT_HANDLE, message_id : UInt32, value_count : UInt32, values : Win32cr::System::EventLog::EVT_VARIANT*, flags : UInt32, buffer_size : UInt32, buffer : Win32cr::Foundation::PWSTR, buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtOpenLog(session : Win32cr::System::EventLog::EVT_HANDLE, path : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtGetLogInfo(log : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_LOG_PROPERTY_ID, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtClearLog(session : Win32cr::System::EventLog::EVT_HANDLE, channel_path : Win32cr::Foundation::PWSTR, target_file_path : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtExportLog(session : Win32cr::System::EventLog::EVT_HANDLE, path : Win32cr::Foundation::PWSTR, query : Win32cr::Foundation::PWSTR, target_file_path : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtArchiveExportedLog(session : Win32cr::System::EventLog::EVT_HANDLE, log_file_path : Win32cr::Foundation::PWSTR, locale : UInt32, flags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtOpenChannelEnum(session : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtNextChannelPath(channel_enum : Win32cr::System::EventLog::EVT_HANDLE, channel_path_buffer_size : UInt32, channel_path_buffer : Win32cr::Foundation::PWSTR, channel_path_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtOpenChannelConfig(session : Win32cr::System::EventLog::EVT_HANDLE, channel_path : Win32cr::Foundation::PWSTR, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtSaveChannelConfig(channel_config : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtSetChannelConfigProperty(channel_config : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_CHANNEL_CONFIG_PROPERTY_ID, flags : UInt32, property_value : Win32cr::System::EventLog::EVT_VARIANT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtGetChannelConfigProperty(channel_config : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_CHANNEL_CONFIG_PROPERTY_ID, flags : UInt32, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtOpenPublisherEnum(session : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtNextPublisherId(publisher_enum : Win32cr::System::EventLog::EVT_HANDLE, publisher_id_buffer_size : UInt32, publisher_id_buffer : Win32cr::Foundation::PWSTR, publisher_id_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtOpenPublisherMetadata(session : Win32cr::System::EventLog::EVT_HANDLE, publisher_id : Win32cr::Foundation::PWSTR, log_file_path : Win32cr::Foundation::PWSTR, locale : UInt32, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtGetPublisherMetadataProperty(publisher_metadata : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_PUBLISHER_METADATA_PROPERTY_ID, flags : UInt32, publisher_metadata_property_buffer_size : UInt32, publisher_metadata_property_buffer : Win32cr::System::EventLog::EVT_VARIANT*, publisher_metadata_property_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtOpenEventMetadataEnum(publisher_metadata : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtNextEventMetadata(event_metadata_enum : Win32cr::System::EventLog::EVT_HANDLE, flags : UInt32) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtGetEventMetadataProperty(event_metadata : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_EVENT_METADATA_PROPERTY_ID, flags : UInt32, event_metadata_property_buffer_size : UInt32, event_metadata_property_buffer : Win32cr::System::EventLog::EVT_VARIANT*, event_metadata_property_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtGetObjectArraySize(object_array : LibC::IntPtrT, object_array_size : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtGetObjectArrayProperty(object_array : LibC::IntPtrT, property_id : UInt32, array_index : UInt32, flags : UInt32, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtGetQueryInfo(query_or_subscription : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_QUERY_PROPERTY_ID, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtCreateBookmark(bookmark_xml : Win32cr::Foundation::PWSTR) : Win32cr::System::EventLog::EVT_HANDLE

    # :nodoc:
    fun EvtUpdateBookmark(bookmark : Win32cr::System::EventLog::EVT_HANDLE, event : Win32cr::System::EventLog::EVT_HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EvtGetEventInfo(event : Win32cr::System::EventLog::EVT_HANDLE, property_id : Win32cr::System::EventLog::EVT_EVENT_PROPERTY_ID, property_value_buffer_size : UInt32, property_value_buffer : Win32cr::System::EventLog::EVT_VARIANT*, property_value_buffer_used : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ClearEventLogA(hEventLog : Win32cr::Foundation::HANDLE, lpBackupFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ClearEventLogW(hEventLog : Win32cr::Foundation::HANDLE, lpBackupFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun BackupEventLogA(hEventLog : Win32cr::Foundation::HANDLE, lpBackupFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun BackupEventLogW(hEventLog : Win32cr::Foundation::HANDLE, lpBackupFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CloseEventLog(hEventLog : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun DeregisterEventSource(hEventLog : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun NotifyChangeEventLog(hEventLog : Win32cr::Foundation::HANDLE, hEvent : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNumberOfEventLogRecords(hEventLog : Win32cr::Foundation::HANDLE, number_of_records : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetOldestEventLogRecord(hEventLog : Win32cr::Foundation::HANDLE, oldest_record : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun OpenEventLogA(lpUNCServerName : Win32cr::Foundation::PSTR, lpSourceName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun OpenEventLogW(lpUNCServerName : Win32cr::Foundation::PWSTR, lpSourceName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun RegisterEventSourceA(lpUNCServerName : Win32cr::Foundation::PSTR, lpSourceName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun RegisterEventSourceW(lpUNCServerName : Win32cr::Foundation::PWSTR, lpSourceName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun OpenBackupEventLogA(lpUNCServerName : Win32cr::Foundation::PSTR, lpFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun OpenBackupEventLogW(lpUNCServerName : Win32cr::Foundation::PWSTR, lpFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun ReadEventLogA(hEventLog : Win32cr::Foundation::HANDLE, dwReadFlags : Win32cr::System::EventLog::READ_EVENT_LOG_READ_FLAGS, dwRecordOffset : UInt32, lpBuffer : Void*, nNumberOfBytesToRead : UInt32, pnBytesRead : UInt32*, pnMinNumberOfBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ReadEventLogW(hEventLog : Win32cr::Foundation::HANDLE, dwReadFlags : Win32cr::System::EventLog::READ_EVENT_LOG_READ_FLAGS, dwRecordOffset : UInt32, lpBuffer : Void*, nNumberOfBytesToRead : UInt32, pnBytesRead : UInt32*, pnMinNumberOfBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ReportEventA(hEventLog : Win32cr::Foundation::HANDLE, wType : Win32cr::System::EventLog::REPORT_EVENT_TYPE, wCategory : UInt16, dwEventID : UInt32, lpUserSid : Win32cr::Security::PSID, wNumStrings : UInt16, dwDataSize : UInt32, lpStrings : Win32cr::Foundation::PSTR*, lpRawData : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ReportEventW(hEventLog : Win32cr::Foundation::HANDLE, wType : Win32cr::System::EventLog::REPORT_EVENT_TYPE, wCategory : UInt16, dwEventID : UInt32, lpUserSid : Win32cr::Security::PSID, wNumStrings : UInt16, dwDataSize : UInt32, lpStrings : Win32cr::Foundation::PWSTR*, lpRawData : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetEventLogInformation(hEventLog : Win32cr::Foundation::HANDLE, dwInfoLevel : UInt32, lpBuffer : Void*, cbBufSize : UInt32, pcbBytesNeeded : UInt32*) : Win32cr::Foundation::BOOL

  end
  {% end %}
end