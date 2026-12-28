require "./../foundation.cr"
require "./../security.cr"
require "./../libc_bridge.cr"

module Win32cr::Devices::AllJoyn
  extend self
  alias Alljoyn_aboutdata = LibC::IntPtrT
  alias Alljoyn_aboutdatalistener = LibC::IntPtrT
  alias Alljoyn_abouticon = LibC::IntPtrT
  alias Alljoyn_abouticonobj = LibC::IntPtrT
  alias Alljoyn_abouticonproxy = LibC::IntPtrT
  alias Alljoyn_aboutlistener = LibC::IntPtrT
  alias Alljoyn_aboutobj = LibC::IntPtrT
  alias Alljoyn_aboutobjectdescription = LibC::IntPtrT
  alias Alljoyn_aboutproxy = LibC::IntPtrT
  alias Alljoyn_applicationstatelistener = LibC::IntPtrT
  alias Alljoyn_authlistener = LibC::IntPtrT
  alias Alljoyn_autopinger = LibC::IntPtrT
  alias Alljoyn_busattachment = LibC::IntPtrT
  alias Alljoyn_buslistener = LibC::IntPtrT
  alias Alljoyn_busobject = LibC::IntPtrT
  alias Alljoyn_credentials = LibC::IntPtrT
  alias Alljoyn_interfacedescription = LibC::IntPtrT
  alias Alljoyn_keystore = LibC::IntPtrT
  alias Alljoyn_keystorelistener = LibC::IntPtrT
  alias Alljoyn_message = LibC::IntPtrT
  alias Alljoyn_msgarg = LibC::IntPtrT
  alias Alljoyn_observer = LibC::IntPtrT
  alias Alljoyn_observerlistener = LibC::IntPtrT
  alias Alljoyn_permissionconfigurationlistener = LibC::IntPtrT
  alias Alljoyn_permissionconfigurator = LibC::IntPtrT
  alias Alljoyn_pinglistener = LibC::IntPtrT
  alias Alljoyn_proxybusobject = LibC::IntPtrT
  alias Alljoyn_proxybusobject_ref = LibC::IntPtrT
  alias Alljoyn_securityapplicationproxy = LibC::IntPtrT
  alias Alljoyn_sessionlistener = LibC::IntPtrT
  alias Alljoyn_sessionopts = LibC::IntPtrT
  alias Alljoyn_sessionportlistener = LibC::IntPtrT
  alias Alljoyn_applicationstatelistener_state_ptr = Proc(Int8*, Int8*, Win32cr::Devices::AllJoyn::Alljoyn_applicationstate, Void*, Nil)

  alias Alljoyn_keystorelistener_loadrequest_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, Win32cr::Devices::AllJoyn::Alljoyn_keystore, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_keystorelistener_storerequest_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, Win32cr::Devices::AllJoyn::Alljoyn_keystore, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_keystorelistener_acquireexclusivelock_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_keystorelistener_releaseexclusivelock_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, Nil)

  alias Alljoyn_authlistener_requestcredentials_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt16, Win32cr::Foundation::PSTR, UInt16, Win32cr::Devices::AllJoyn::Alljoyn_credentials, Int32)

  alias Alljoyn_authlistener_requestcredentialsasync_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_authlistener, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt16, Win32cr::Foundation::PSTR, UInt16, Void*, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_authlistener_verifycredentials_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_credentials, Int32)

  alias Alljoyn_authlistener_verifycredentialsasync_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_authlistener, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_credentials, Void*, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_authlistener_securityviolation_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::QStatus, Win32cr::Devices::AllJoyn::Alljoyn_message, Nil)

  alias Alljoyn_authlistener_authenticationcomplete_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Int32, Nil)

  alias Alljoyn_buslistener_listener_registered_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Nil)

  alias Alljoyn_buslistener_listener_unregistered_ptr = Proc(Void*, Nil)

  alias Alljoyn_buslistener_found_advertised_name_ptr = Proc(Void*, Win32cr::Foundation::PSTR, UInt16, Win32cr::Foundation::PSTR, Nil)

  alias Alljoyn_buslistener_lost_advertised_name_ptr = Proc(Void*, Win32cr::Foundation::PSTR, UInt16, Win32cr::Foundation::PSTR, Nil)

  alias Alljoyn_buslistener_name_owner_changed_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Nil)

  alias Alljoyn_buslistener_bus_stopping_ptr = Proc(Void*, Nil)

  alias Alljoyn_buslistener_bus_disconnected_ptr = Proc(Void*, Nil)

  alias Alljoyn_buslistener_bus_prop_changed_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Nil)

  alias Alljoyn_interfacedescription_translation_callback_ptr = Proc(Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR)

  alias Alljoyn_messagereceiver_methodhandler_ptr = Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*, Win32cr::Devices::AllJoyn::Alljoyn_message, Nil)

  alias Alljoyn_messagereceiver_replyhandler_ptr = Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Void*, Nil)

  alias Alljoyn_messagereceiver_signalhandler_ptr = Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_message, Nil)

  alias Alljoyn_busobject_prop_get_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_busobject_prop_set_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_busobject_object_registration_ptr = Proc(Void*, Nil)

  alias Alljoyn_proxybusobject_listener_introspectcb_ptr = Proc(Win32cr::Devices::AllJoyn::QStatus, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Void*, Nil)

  alias Alljoyn_proxybusobject_listener_getpropertycb_ptr = Proc(Win32cr::Devices::AllJoyn::QStatus, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Void*, Nil)

  alias Alljoyn_proxybusobject_listener_getallpropertiescb_ptr = Proc(Win32cr::Devices::AllJoyn::QStatus, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Void*, Nil)

  alias Alljoyn_proxybusobject_listener_setpropertycb_ptr = Proc(Win32cr::Devices::AllJoyn::QStatus, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Void*, Nil)

  alias Alljoyn_proxybusobject_listener_propertieschanged_ptr = Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Void*, Nil)

  alias Alljoyn_permissionconfigurationlistener_factoryreset_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_permissionconfigurationlistener_policychanged_ptr = Proc(Void*, Nil)

  alias Alljoyn_permissionconfigurationlistener_startmanagement_ptr = Proc(Void*, Nil)

  alias Alljoyn_permissionconfigurationlistener_endmanagement_ptr = Proc(Void*, Nil)

  alias Alljoyn_sessionlistener_sessionlost_ptr = Proc(Void*, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_sessionlostreason, Nil)

  alias Alljoyn_sessionlistener_sessionmemberadded_ptr = Proc(Void*, UInt32, Win32cr::Foundation::PSTR, Nil)

  alias Alljoyn_sessionlistener_sessionmemberremoved_ptr = Proc(Void*, UInt32, Win32cr::Foundation::PSTR, Nil)

  alias Alljoyn_sessionportlistener_acceptsessionjoiner_ptr = Proc(Void*, UInt16, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Int32)

  alias Alljoyn_sessionportlistener_sessionjoined_ptr = Proc(Void*, UInt16, UInt32, Win32cr::Foundation::PSTR, Nil)

  alias Alljoyn_about_announced_ptr = Proc(Void*, Win32cr::Foundation::PSTR, UInt16, UInt16, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Nil)

  alias Alljoyn_busattachment_joinsessioncb_ptr = Proc(Win32cr::Devices::AllJoyn::QStatus, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Void*, Nil)

  alias Alljoyn_busattachment_setlinktimeoutcb_ptr = Proc(Win32cr::Devices::AllJoyn::QStatus, UInt32, Void*, Nil)

  alias Alljoyn_aboutdatalistener_getaboutdata_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_aboutdatalistener_getannouncedaboutdata_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)

  alias Alljoyn_autopinger_destination_lost_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Nil)

  alias Alljoyn_autopinger_destination_found_ptr = Proc(Void*, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Nil)

  alias Alljoyn_observer_object_discovered_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref, Nil)

  alias Alljoyn_observer_object_lost_ptr = Proc(Void*, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref, Nil)

  QCC_TRUE = 1_u32
  QCC_FALSE = 0_u32
  ALLJOYN_MESSAGE_FLAG_NO_REPLY_EXPECTED = 1_u32
  ALLJOYN_MESSAGE_FLAG_AUTO_START = 2_u32
  ALLJOYN_MESSAGE_FLAG_ALLOW_REMOTE_MSG = 4_u32
  ALLJOYN_MESSAGE_FLAG_SESSIONLESS = 16_u32
  ALLJOYN_MESSAGE_FLAG_GLOBAL_BROADCAST = 32_u32
  ALLJOYN_MESSAGE_FLAG_ENCRYPTED = 128_u32
  ALLJOYN_TRAFFIC_TYPE_MESSAGES = 1_u32
  ALLJOYN_TRAFFIC_TYPE_RAW_UNRELIABLE = 2_u32
  ALLJOYN_TRAFFIC_TYPE_RAW_RELIABLE = 4_u32
  ALLJOYN_PROXIMITY_ANY = 255_u32
  ALLJOYN_PROXIMITY_PHYSICAL = 1_u32
  ALLJOYN_PROXIMITY_NETWORK = 2_u32
  ALLJOYN_NAMED_PIPE_CONNECT_SPEC = "npipe:"
  ALLJOYN_READ_READY = 1_u32
  ALLJOYN_WRITE_READY = 2_u32
  ALLJOYN_DISCONNECTED = 4_u32
  ALLJOYN_LITTLE_ENDIAN = 108
  ALLJOYN_BIG_ENDIAN = 66
  ALLJOYN_MESSAGE_DEFAULT_TIMEOUT = 25000_u32
  ALLJOYN_CRED_PASSWORD = 1_u16
  ALLJOYN_CRED_USER_NAME = 2_u16
  ALLJOYN_CRED_CERT_CHAIN = 4_u16
  ALLJOYN_CRED_PRIVATE_KEY = 8_u16
  ALLJOYN_CRED_LOGON_ENTRY = 16_u16
  ALLJOYN_CRED_EXPIRATION = 32_u16
  ALLJOYN_CRED_NEW_PASSWORD = 4097_u16
  ALLJOYN_CRED_ONE_TIME_PWD = 8193_u16
  ALLJOYN_PROP_ACCESS_READ = 1
  ALLJOYN_PROP_ACCESS_WRITE = 2
  ALLJOYN_PROP_ACCESS_RW = 3
  ALLJOYN_MEMBER_ANNOTATE_NO_REPLY = 1
  ALLJOYN_MEMBER_ANNOTATE_DEPRECATED = 2
  ALLJOYN_MEMBER_ANNOTATE_SESSIONCAST = 4
  ALLJOYN_MEMBER_ANNOTATE_SESSIONLESS = 8
  ALLJOYN_MEMBER_ANNOTATE_UNICAST = 16
  ALLJOYN_MEMBER_ANNOTATE_GLOBAL_BROADCAST = 32

  enum Alljoyn_about_announceflag
    UNANNOUNCED = 0_i32
    ANNOUNCED = 1_i32
  end
  enum QStatus
    ER_OK = 0_i32
    ER_FAIL = 1_i32
    ER_UTF_CONVERSION_FAILED = 2_i32
    ER_BUFFER_TOO_SMALL = 3_i32
    ER_OS_ERROR = 4_i32
    ER_OUT_OF_MEMORY = 5_i32
    ER_SOCKET_BIND_ERROR = 6_i32
    ER_INIT_FAILED = 7_i32
    ER_WOULDBLOCK = 8_i32
    ER_NOT_IMPLEMENTED = 9_i32
    ER_TIMEOUT = 10_i32
    ER_SOCK_OTHER_END_CLOSED = 11_i32
    ER_BAD_ARG_1 = 12_i32
    ER_BAD_ARG_2 = 13_i32
    ER_BAD_ARG_3 = 14_i32
    ER_BAD_ARG_4 = 15_i32
    ER_BAD_ARG_5 = 16_i32
    ER_BAD_ARG_6 = 17_i32
    ER_BAD_ARG_7 = 18_i32
    ER_BAD_ARG_8 = 19_i32
    ER_INVALID_ADDRESS = 20_i32
    ER_INVALID_DATA = 21_i32
    ER_READ_ERROR = 22_i32
    ER_WRITE_ERROR = 23_i32
    ER_OPEN_FAILED = 24_i32
    ER_PARSE_ERROR = 25_i32
    ER_END_OF_DATA = 26_i32
    ER_CONN_REFUSED = 27_i32
    ER_BAD_ARG_COUNT = 28_i32
    ER_WARNING = 29_i32
    ER_EOF = 30_i32
    ER_DEADLOCK = 31_i32
    ER_COMMON_ERRORS = 4096_i32
    ER_STOPPING_THREAD = 4097_i32
    ER_ALERTED_THREAD = 4098_i32
    ER_XML_MALFORMED = 4099_i32
    ER_AUTH_FAIL = 4100_i32
    ER_AUTH_USER_REJECT = 4101_i32
    ER_NO_SUCH_ALARM = 4102_i32
    ER_TIMER_FALLBEHIND = 4103_i32
    ER_SSL_ERRORS = 4104_i32
    ER_SSL_INIT = 4105_i32
    ER_SSL_CONNECT = 4106_i32
    ER_SSL_VERIFY = 4107_i32
    ER_EXTERNAL_THREAD = 4108_i32
    ER_CRYPTO_ERROR = 4109_i32
    ER_CRYPTO_TRUNCATED = 4110_i32
    ER_CRYPTO_KEY_UNAVAILABLE = 4111_i32
    ER_BAD_HOSTNAME = 4112_i32
    ER_CRYPTO_KEY_UNUSABLE = 4113_i32
    ER_EMPTY_KEY_BLOB = 4114_i32
    ER_CORRUPT_KEYBLOB = 4115_i32
    ER_INVALID_KEY_ENCODING = 4116_i32
    ER_DEAD_THREAD = 4117_i32
    ER_THREAD_RUNNING = 4118_i32
    ER_THREAD_STOPPING = 4119_i32
    ER_BAD_STRING_ENCODING = 4120_i32
    ER_CRYPTO_INSUFFICIENT_SECURITY = 4121_i32
    ER_CRYPTO_ILLEGAL_PARAMETERS = 4122_i32
    ER_CRYPTO_HASH_UNINITIALIZED = 4123_i32
    ER_THREAD_NO_WAIT = 4124_i32
    ER_TIMER_EXITING = 4125_i32
    ER_INVALID_GUID = 4126_i32
    ER_THREADPOOL_EXHAUSTED = 4127_i32
    ER_THREADPOOL_STOPPING = 4128_i32
    ER_INVALID_STREAM = 4129_i32
    ER_TIMER_FULL = 4130_i32
    ER_IODISPATCH_STOPPING = 4131_i32
    ER_SLAP_INVALID_PACKET_LEN = 4132_i32
    ER_SLAP_HDR_CHECKSUM_ERROR = 4133_i32
    ER_SLAP_INVALID_PACKET_TYPE = 4134_i32
    ER_SLAP_LEN_MISMATCH = 4135_i32
    ER_SLAP_PACKET_TYPE_MISMATCH = 4136_i32
    ER_SLAP_CRC_ERROR = 4137_i32
    ER_SLAP_ERROR = 4138_i32
    ER_SLAP_OTHER_END_CLOSED = 4139_i32
    ER_TIMER_NOT_ALLOWED = 4140_i32
    ER_NOT_CONN = 4141_i32
    ER_XML_CONVERTER_ERROR = 8192_i32
    ER_XML_INVALID_RULES_COUNT = 8193_i32
    ER_XML_INTERFACE_MEMBERS_MISSING = 8194_i32
    ER_XML_INVALID_MEMBER_TYPE = 8195_i32
    ER_XML_INVALID_MEMBER_ACTION = 8196_i32
    ER_XML_MEMBER_DENY_ACTION_WITH_OTHER = 8197_i32
    ER_XML_INVALID_ANNOTATIONS_COUNT = 8198_i32
    ER_XML_INVALID_ELEMENT_NAME = 8199_i32
    ER_XML_INVALID_ATTRIBUTE_VALUE = 8200_i32
    ER_XML_INVALID_SECURITY_LEVEL_ANNOTATION_VALUE = 8201_i32
    ER_XML_INVALID_ELEMENT_CHILDREN_COUNT = 8202_i32
    ER_XML_INVALID_POLICY_VERSION = 8203_i32
    ER_XML_INVALID_POLICY_SERIAL_NUMBER = 8204_i32
    ER_XML_INVALID_ACL_PEER_TYPE = 8205_i32
    ER_XML_INVALID_ACL_PEER_CHILDREN_COUNT = 8206_i32
    ER_XML_ACL_ALL_TYPE_PEER_WITH_OTHERS = 8207_i32
    ER_XML_INVALID_ACL_PEER_PUBLIC_KEY = 8208_i32
    ER_XML_ACL_PEER_NOT_UNIQUE = 8209_i32
    ER_XML_ACL_PEER_PUBLIC_KEY_SET = 8210_i32
    ER_XML_ACLS_MISSING = 8211_i32
    ER_XML_ACL_PEERS_MISSING = 8212_i32
    ER_XML_INVALID_OBJECT_PATH = 8213_i32
    ER_XML_INVALID_INTERFACE_NAME = 8214_i32
    ER_XML_INVALID_MEMBER_NAME = 8215_i32
    ER_XML_INVALID_MANIFEST_VERSION = 8216_i32
    ER_XML_INVALID_OID = 8217_i32
    ER_XML_INVALID_BASE64 = 8218_i32
    ER_XML_INTERFACE_NAME_NOT_UNIQUE = 8219_i32
    ER_XML_MEMBER_NAME_NOT_UNIQUE = 8220_i32
    ER_XML_OBJECT_PATH_NOT_UNIQUE = 8221_i32
    ER_XML_ANNOTATION_NOT_UNIQUE = 8222_i32
    ER_NONE = 65535_i32
    ER_BUS_ERRORS = 36864_i32
    ER_BUS_READ_ERROR = 36865_i32
    ER_BUS_WRITE_ERROR = 36866_i32
    ER_BUS_BAD_VALUE_TYPE = 36867_i32
    ER_BUS_BAD_HEADER_FIELD = 36868_i32
    ER_BUS_BAD_SIGNATURE = 36869_i32
    ER_BUS_BAD_OBJ_PATH = 36870_i32
    ER_BUS_BAD_MEMBER_NAME = 36871_i32
    ER_BUS_BAD_INTERFACE_NAME = 36872_i32
    ER_BUS_BAD_ERROR_NAME = 36873_i32
    ER_BUS_BAD_BUS_NAME = 36874_i32
    ER_BUS_NAME_TOO_LONG = 36875_i32
    ER_BUS_BAD_LENGTH = 36876_i32
    ER_BUS_BAD_VALUE = 36877_i32
    ER_BUS_BAD_HDR_FLAGS = 36878_i32
    ER_BUS_BAD_BODY_LEN = 36879_i32
    ER_BUS_BAD_HEADER_LEN = 36880_i32
    ER_BUS_UNKNOWN_SERIAL = 36881_i32
    ER_BUS_UNKNOWN_PATH = 36882_i32
    ER_BUS_UNKNOWN_INTERFACE = 36883_i32
    ER_BUS_ESTABLISH_FAILED = 36884_i32
    ER_BUS_UNEXPECTED_SIGNATURE = 36885_i32
    ER_BUS_INTERFACE_MISSING = 36886_i32
    ER_BUS_PATH_MISSING = 36887_i32
    ER_BUS_MEMBER_MISSING = 36888_i32
    ER_BUS_REPLY_SERIAL_MISSING = 36889_i32
    ER_BUS_ERROR_NAME_MISSING = 36890_i32
    ER_BUS_INTERFACE_NO_SUCH_MEMBER = 36891_i32
    ER_BUS_NO_SUCH_OBJECT = 36892_i32
    ER_BUS_OBJECT_NO_SUCH_MEMBER = 36893_i32
    ER_BUS_OBJECT_NO_SUCH_INTERFACE = 36894_i32
    ER_BUS_NO_SUCH_INTERFACE = 36895_i32
    ER_BUS_MEMBER_NO_SUCH_SIGNATURE = 36896_i32
    ER_BUS_NOT_NUL_TERMINATED = 36897_i32
    ER_BUS_NO_SUCH_PROPERTY = 36898_i32
    ER_BUS_SET_WRONG_SIGNATURE = 36899_i32
    ER_BUS_PROPERTY_VALUE_NOT_SET = 36900_i32
    ER_BUS_PROPERTY_ACCESS_DENIED = 36901_i32
    ER_BUS_NO_TRANSPORTS = 36902_i32
    ER_BUS_BAD_TRANSPORT_ARGS = 36903_i32
    ER_BUS_NO_ROUTE = 36904_i32
    ER_BUS_NO_ENDPOINT = 36905_i32
    ER_BUS_BAD_SEND_PARAMETER = 36906_i32
    ER_BUS_UNMATCHED_REPLY_SERIAL = 36907_i32
    ER_BUS_BAD_SENDER_ID = 36908_i32
    ER_BUS_TRANSPORT_NOT_STARTED = 36909_i32
    ER_BUS_EMPTY_MESSAGE = 36910_i32
    ER_BUS_NOT_OWNER = 36911_i32
    ER_BUS_SET_PROPERTY_REJECTED = 36912_i32
    ER_BUS_CONNECT_FAILED = 36913_i32
    ER_BUS_REPLY_IS_ERROR_MESSAGE = 36914_i32
    ER_BUS_NOT_AUTHENTICATING = 36915_i32
    ER_BUS_NO_LISTENER = 36916_i32
    ER_BUS_NOT_ALLOWED = 36918_i32
    ER_BUS_WRITE_QUEUE_FULL = 36919_i32
    ER_BUS_ENDPOINT_CLOSING = 36920_i32
    ER_BUS_INTERFACE_MISMATCH = 36921_i32
    ER_BUS_MEMBER_ALREADY_EXISTS = 36922_i32
    ER_BUS_PROPERTY_ALREADY_EXISTS = 36923_i32
    ER_BUS_IFACE_ALREADY_EXISTS = 36924_i32
    ER_BUS_ERROR_RESPONSE = 36925_i32
    ER_BUS_BAD_XML = 36926_i32
    ER_BUS_BAD_CHILD_PATH = 36927_i32
    ER_BUS_OBJ_ALREADY_EXISTS = 36928_i32
    ER_BUS_OBJ_NOT_FOUND = 36929_i32
    ER_BUS_CANNOT_EXPAND_MESSAGE = 36930_i32
    ER_BUS_NOT_COMPRESSED = 36931_i32
    ER_BUS_ALREADY_CONNECTED = 36932_i32
    ER_BUS_NOT_CONNECTED = 36933_i32
    ER_BUS_ALREADY_LISTENING = 36934_i32
    ER_BUS_KEY_UNAVAILABLE = 36935_i32
    ER_BUS_TRUNCATED = 36936_i32
    ER_BUS_KEY_STORE_NOT_LOADED = 36937_i32
    ER_BUS_NO_AUTHENTICATION_MECHANISM = 36938_i32
    ER_BUS_BUS_ALREADY_STARTED = 36939_i32
    ER_BUS_BUS_NOT_STARTED = 36940_i32
    ER_BUS_KEYBLOB_OP_INVALID = 36941_i32
    ER_BUS_INVALID_HEADER_CHECKSUM = 36942_i32
    ER_BUS_MESSAGE_NOT_ENCRYPTED = 36943_i32
    ER_BUS_INVALID_HEADER_SERIAL = 36944_i32
    ER_BUS_TIME_TO_LIVE_EXPIRED = 36945_i32
    ER_BUS_HDR_EXPANSION_INVALID = 36946_i32
    ER_BUS_MISSING_COMPRESSION_TOKEN = 36947_i32
    ER_BUS_NO_PEER_GUID = 36948_i32
    ER_BUS_MESSAGE_DECRYPTION_FAILED = 36949_i32
    ER_BUS_SECURITY_FATAL = 36950_i32
    ER_BUS_KEY_EXPIRED = 36951_i32
    ER_BUS_CORRUPT_KEYSTORE = 36952_i32
    ER_BUS_NO_CALL_FOR_REPLY = 36953_i32
    ER_BUS_NOT_A_COMPLETE_TYPE = 36954_i32
    ER_BUS_POLICY_VIOLATION = 36955_i32
    ER_BUS_NO_SUCH_SERVICE = 36956_i32
    ER_BUS_TRANSPORT_NOT_AVAILABLE = 36957_i32
    ER_BUS_INVALID_AUTH_MECHANISM = 36958_i32
    ER_BUS_KEYSTORE_VERSION_MISMATCH = 36959_i32
    ER_BUS_BLOCKING_CALL_NOT_ALLOWED = 36960_i32
    ER_BUS_SIGNATURE_MISMATCH = 36961_i32
    ER_BUS_STOPPING = 36962_i32
    ER_BUS_METHOD_CALL_ABORTED = 36963_i32
    ER_BUS_CANNOT_ADD_INTERFACE = 36964_i32
    ER_BUS_CANNOT_ADD_HANDLER = 36965_i32
    ER_BUS_KEYSTORE_NOT_LOADED = 36966_i32
    ER_BUS_NO_SUCH_HANDLE = 36971_i32
    ER_BUS_HANDLES_NOT_ENABLED = 36972_i32
    ER_BUS_HANDLES_MISMATCH = 36973_i32
    ER_BUS_NO_SESSION = 36975_i32
    ER_BUS_ELEMENT_NOT_FOUND = 36976_i32
    ER_BUS_NOT_A_DICTIONARY = 36977_i32
    ER_BUS_WAIT_FAILED = 36978_i32
    ER_BUS_BAD_SESSION_OPTS = 36980_i32
    ER_BUS_CONNECTION_REJECTED = 36981_i32
    ER_DBUS_REQUEST_NAME_REPLY_PRIMARY_OWNER = 36982_i32
    ER_DBUS_REQUEST_NAME_REPLY_IN_QUEUE = 36983_i32
    ER_DBUS_REQUEST_NAME_REPLY_EXISTS = 36984_i32
    ER_DBUS_REQUEST_NAME_REPLY_ALREADY_OWNER = 36985_i32
    ER_DBUS_RELEASE_NAME_REPLY_RELEASED = 36986_i32
    ER_DBUS_RELEASE_NAME_REPLY_NON_EXISTENT = 36987_i32
    ER_DBUS_RELEASE_NAME_REPLY_NOT_OWNER = 36988_i32
    ER_DBUS_START_REPLY_ALREADY_RUNNING = 36990_i32
    ER_ALLJOYN_BINDSESSIONPORT_REPLY_ALREADY_EXISTS = 36992_i32
    ER_ALLJOYN_BINDSESSIONPORT_REPLY_FAILED = 36993_i32
    ER_ALLJOYN_JOINSESSION_REPLY_NO_SESSION = 36995_i32
    ER_ALLJOYN_JOINSESSION_REPLY_UNREACHABLE = 36996_i32
    ER_ALLJOYN_JOINSESSION_REPLY_CONNECT_FAILED = 36997_i32
    ER_ALLJOYN_JOINSESSION_REPLY_REJECTED = 36998_i32
    ER_ALLJOYN_JOINSESSION_REPLY_BAD_SESSION_OPTS = 36999_i32
    ER_ALLJOYN_JOINSESSION_REPLY_FAILED = 37000_i32
    ER_ALLJOYN_LEAVESESSION_REPLY_NO_SESSION = 37002_i32
    ER_ALLJOYN_LEAVESESSION_REPLY_FAILED = 37003_i32
    ER_ALLJOYN_ADVERTISENAME_REPLY_TRANSPORT_NOT_AVAILABLE = 37004_i32
    ER_ALLJOYN_ADVERTISENAME_REPLY_ALREADY_ADVERTISING = 37005_i32
    ER_ALLJOYN_ADVERTISENAME_REPLY_FAILED = 37006_i32
    ER_ALLJOYN_CANCELADVERTISENAME_REPLY_FAILED = 37008_i32
    ER_ALLJOYN_FINDADVERTISEDNAME_REPLY_TRANSPORT_NOT_AVAILABLE = 37009_i32
    ER_ALLJOYN_FINDADVERTISEDNAME_REPLY_ALREADY_DISCOVERING = 37010_i32
    ER_ALLJOYN_FINDADVERTISEDNAME_REPLY_FAILED = 37011_i32
    ER_ALLJOYN_CANCELFINDADVERTISEDNAME_REPLY_FAILED = 37013_i32
    ER_BUS_UNEXPECTED_DISPOSITION = 37014_i32
    ER_BUS_INTERFACE_ACTIVATED = 37015_i32
    ER_ALLJOYN_UNBINDSESSIONPORT_REPLY_BAD_PORT = 37016_i32
    ER_ALLJOYN_UNBINDSESSIONPORT_REPLY_FAILED = 37017_i32
    ER_ALLJOYN_BINDSESSIONPORT_REPLY_INVALID_OPTS = 37018_i32
    ER_ALLJOYN_JOINSESSION_REPLY_ALREADY_JOINED = 37019_i32
    ER_BUS_SELF_CONNECT = 37020_i32
    ER_BUS_SECURITY_NOT_ENABLED = 37021_i32
    ER_BUS_LISTENER_ALREADY_SET = 37022_i32
    ER_BUS_PEER_AUTH_VERSION_MISMATCH = 37023_i32
    ER_ALLJOYN_SETLINKTIMEOUT_REPLY_NOT_SUPPORTED = 37024_i32
    ER_ALLJOYN_SETLINKTIMEOUT_REPLY_NO_DEST_SUPPORT = 37025_i32
    ER_ALLJOYN_SETLINKTIMEOUT_REPLY_FAILED = 37026_i32
    ER_ALLJOYN_ACCESS_PERMISSION_WARNING = 37027_i32
    ER_ALLJOYN_ACCESS_PERMISSION_ERROR = 37028_i32
    ER_BUS_DESTINATION_NOT_AUTHENTICATED = 37029_i32
    ER_BUS_ENDPOINT_REDIRECTED = 37030_i32
    ER_BUS_AUTHENTICATION_PENDING = 37031_i32
    ER_BUS_NOT_AUTHORIZED = 37032_i32
    ER_PACKET_BUS_NO_SUCH_CHANNEL = 37033_i32
    ER_PACKET_BAD_FORMAT = 37034_i32
    ER_PACKET_CONNECT_TIMEOUT = 37035_i32
    ER_PACKET_CHANNEL_FAIL = 37036_i32
    ER_PACKET_TOO_LARGE = 37037_i32
    ER_PACKET_BAD_PARAMETER = 37038_i32
    ER_PACKET_BAD_CRC = 37039_i32
    ER_RENDEZVOUS_SERVER_DEACTIVATED_USER = 37067_i32
    ER_RENDEZVOUS_SERVER_UNKNOWN_USER = 37068_i32
    ER_UNABLE_TO_CONNECT_TO_RENDEZVOUS_SERVER = 37069_i32
    ER_NOT_CONNECTED_TO_RENDEZVOUS_SERVER = 37070_i32
    ER_UNABLE_TO_SEND_MESSAGE_TO_RENDEZVOUS_SERVER = 37071_i32
    ER_INVALID_RENDEZVOUS_SERVER_INTERFACE_MESSAGE = 37072_i32
    ER_INVALID_PERSISTENT_CONNECTION_MESSAGE_RESPONSE = 37073_i32
    ER_INVALID_ON_DEMAND_CONNECTION_MESSAGE_RESPONSE = 37074_i32
    ER_INVALID_HTTP_METHOD_USED_FOR_RENDEZVOUS_SERVER_INTERFACE_MESSAGE = 37075_i32
    ER_RENDEZVOUS_SERVER_ERR500_INTERNAL_ERROR = 37076_i32
    ER_RENDEZVOUS_SERVER_ERR503_STATUS_UNAVAILABLE = 37077_i32
    ER_RENDEZVOUS_SERVER_ERR401_UNAUTHORIZED_REQUEST = 37078_i32
    ER_RENDEZVOUS_SERVER_UNRECOVERABLE_ERROR = 37079_i32
    ER_RENDEZVOUS_SERVER_ROOT_CERTIFICATE_UNINITIALIZED = 37080_i32
    ER_BUS_NO_SUCH_ANNOTATION = 37081_i32
    ER_BUS_ANNOTATION_ALREADY_EXISTS = 37082_i32
    ER_SOCK_CLOSING = 37083_i32
    ER_NO_SUCH_DEVICE = 37084_i32
    ER_P2P = 37085_i32
    ER_P2P_TIMEOUT = 37086_i32
    ER_P2P_NOT_CONNECTED = 37087_i32
    ER_BAD_TRANSPORT_MASK = 37088_i32
    ER_PROXIMITY_CONNECTION_ESTABLISH_FAIL = 37089_i32
    ER_PROXIMITY_NO_PEERS_FOUND = 37090_i32
    ER_BUS_OBJECT_NOT_REGISTERED = 37091_i32
    ER_P2P_DISABLED = 37092_i32
    ER_P2P_BUSY = 37093_i32
    ER_BUS_INCOMPATIBLE_DAEMON = 37094_i32
    ER_P2P_NO_GO = 37095_i32
    ER_P2P_NO_STA = 37096_i32
    ER_P2P_FORBIDDEN = 37097_i32
    ER_ALLJOYN_ONAPPSUSPEND_REPLY_FAILED = 37098_i32
    ER_ALLJOYN_ONAPPSUSPEND_REPLY_UNSUPPORTED = 37099_i32
    ER_ALLJOYN_ONAPPRESUME_REPLY_FAILED = 37100_i32
    ER_ALLJOYN_ONAPPRESUME_REPLY_UNSUPPORTED = 37101_i32
    ER_BUS_NO_SUCH_MESSAGE = 37102_i32
    ER_ALLJOYN_REMOVESESSIONMEMBER_REPLY_NO_SESSION = 37103_i32
    ER_ALLJOYN_REMOVESESSIONMEMBER_NOT_BINDER = 37104_i32
    ER_ALLJOYN_REMOVESESSIONMEMBER_NOT_MULTIPOINT = 37105_i32
    ER_ALLJOYN_REMOVESESSIONMEMBER_NOT_FOUND = 37106_i32
    ER_ALLJOYN_REMOVESESSIONMEMBER_INCOMPATIBLE_REMOTE_DAEMON = 37107_i32
    ER_ALLJOYN_REMOVESESSIONMEMBER_REPLY_FAILED = 37108_i32
    ER_BUS_REMOVED_BY_BINDER = 37109_i32
    ER_BUS_MATCH_RULE_NOT_FOUND = 37110_i32
    ER_ALLJOYN_PING_FAILED = 37111_i32
    ER_ALLJOYN_PING_REPLY_UNREACHABLE = 37112_i32
    ER_UDP_MSG_TOO_LONG = 37113_i32
    ER_UDP_DEMUX_NO_ENDPOINT = 37114_i32
    ER_UDP_NO_NETWORK = 37115_i32
    ER_UDP_UNEXPECTED_LENGTH = 37116_i32
    ER_UDP_UNEXPECTED_FLOW = 37117_i32
    ER_UDP_DISCONNECT = 37118_i32
    ER_UDP_NOT_IMPLEMENTED = 37119_i32
    ER_UDP_NO_LISTENER = 37120_i32
    ER_UDP_STOPPING = 37121_i32
    ER_ARDP_BACKPRESSURE = 37122_i32
    ER_UDP_BACKPRESSURE = 37123_i32
    ER_ARDP_INVALID_STATE = 37124_i32
    ER_ARDP_TTL_EXPIRED = 37125_i32
    ER_ARDP_PERSIST_TIMEOUT = 37126_i32
    ER_ARDP_PROBE_TIMEOUT = 37127_i32
    ER_ARDP_REMOTE_CONNECTION_RESET = 37128_i32
    ER_UDP_BUSHELLO = 37129_i32
    ER_UDP_MESSAGE = 37130_i32
    ER_UDP_INVALID = 37131_i32
    ER_UDP_UNSUPPORTED = 37132_i32
    ER_UDP_ENDPOINT_STALLED = 37133_i32
    ER_ARDP_INVALID_RESPONSE = 37134_i32
    ER_ARDP_INVALID_CONNECTION = 37135_i32
    ER_UDP_LOCAL_DISCONNECT = 37136_i32
    ER_UDP_EARLY_EXIT = 37137_i32
    ER_UDP_LOCAL_DISCONNECT_FAIL = 37138_i32
    ER_ARDP_DISCONNECTING = 37139_i32
    ER_ALLJOYN_PING_REPLY_INCOMPATIBLE_REMOTE_ROUTING_NODE = 37140_i32
    ER_ALLJOYN_PING_REPLY_TIMEOUT = 37141_i32
    ER_ALLJOYN_PING_REPLY_UNKNOWN_NAME = 37142_i32
    ER_ALLJOYN_PING_REPLY_FAILED = 37143_i32
    ER_TCP_MAX_UNTRUSTED = 37144_i32
    ER_ALLJOYN_PING_REPLY_IN_PROGRESS = 37145_i32
    ER_LANGUAGE_NOT_SUPPORTED = 37146_i32
    ER_ABOUT_FIELD_ALREADY_SPECIFIED = 37147_i32
    ER_UDP_NOT_DISCONNECTED = 37148_i32
    ER_UDP_ENDPOINT_NOT_STARTED = 37149_i32
    ER_UDP_ENDPOINT_REMOVED = 37150_i32
    ER_ARDP_VERSION_NOT_SUPPORTED = 37151_i32
    ER_CONNECTION_LIMIT_EXCEEDED = 37152_i32
    ER_ARDP_WRITE_BLOCKED = 37153_i32
    ER_PERMISSION_DENIED = 37154_i32
    ER_ABOUT_DEFAULT_LANGUAGE_NOT_SPECIFIED = 37155_i32
    ER_ABOUT_SESSIONPORT_NOT_BOUND = 37156_i32
    ER_ABOUT_ABOUTDATA_MISSING_REQUIRED_FIELD = 37157_i32
    ER_ABOUT_INVALID_ABOUTDATA_LISTENER = 37158_i32
    ER_BUS_PING_GROUP_NOT_FOUND = 37159_i32
    ER_BUS_REMOVED_BY_BINDER_SELF = 37160_i32
    ER_INVALID_CONFIG = 37161_i32
    ER_ABOUT_INVALID_ABOUTDATA_FIELD_VALUE = 37162_i32
    ER_ABOUT_INVALID_ABOUTDATA_FIELD_APPID_SIZE = 37163_i32
    ER_BUS_TRANSPORT_ACCESS_DENIED = 37164_i32
    ER_INVALID_CERTIFICATE = 37165_i32
    ER_CERTIFICATE_NOT_FOUND = 37166_i32
    ER_DUPLICATE_CERTIFICATE = 37167_i32
    ER_UNKNOWN_CERTIFICATE = 37168_i32
    ER_MISSING_DIGEST_IN_CERTIFICATE = 37169_i32
    ER_DIGEST_MISMATCH = 37170_i32
    ER_DUPLICATE_KEY = 37171_i32
    ER_NO_COMMON_TRUST = 37172_i32
    ER_MANIFEST_NOT_FOUND = 37173_i32
    ER_INVALID_CERT_CHAIN = 37174_i32
    ER_NO_TRUST_ANCHOR = 37175_i32
    ER_INVALID_APPLICATION_STATE = 37176_i32
    ER_FEATURE_NOT_AVAILABLE = 37177_i32
    ER_KEY_STORE_ALREADY_INITIALIZED = 37178_i32
    ER_KEY_STORE_ID_NOT_YET_SET = 37179_i32
    ER_POLICY_NOT_NEWER = 37180_i32
    ER_MANIFEST_REJECTED = 37181_i32
    ER_INVALID_CERTIFICATE_USAGE = 37182_i32
    ER_INVALID_SIGNAL_EMISSION_TYPE = 37183_i32
    ER_APPLICATION_STATE_LISTENER_ALREADY_EXISTS = 37184_i32
    ER_APPLICATION_STATE_LISTENER_NO_SUCH_LISTENER = 37185_i32
    ER_MANAGEMENT_ALREADY_STARTED = 37186_i32
    ER_MANAGEMENT_NOT_STARTED = 37187_i32
    ER_BUS_DESCRIPTION_ALREADY_EXISTS = 37188_i32
  end
  enum Alljoyn_typeid
    ALLJOYN_INVALID = 0_i32
    ALLJOYN_ARRAY = 97_i32
    ALLJOYN_BOOLEAN = 98_i32
    ALLJOYN_DOUBLE = 100_i32
    ALLJOYN_DICT_ENTRY = 101_i32
    ALLJOYN_SIGNATURE = 103_i32
    ALLJOYN_HANDLE = 104_i32
    ALLJOYN_INT32 = 105_i32
    ALLJOYN_INT16 = 110_i32
    ALLJOYN_OBJECT_PATH = 111_i32
    ALLJOYN_UINT16 = 113_i32
    ALLJOYN_STRUCT = 114_i32
    ALLJOYN_STRING = 115_i32
    ALLJOYN_UINT64 = 116_i32
    ALLJOYN_UINT32 = 117_i32
    ALLJOYN_VARIANT = 118_i32
    ALLJOYN_INT64 = 120_i32
    ALLJOYN_BYTE = 121_i32
    ALLJOYN_STRUCT_OPEN = 40_i32
    ALLJOYN_STRUCT_CLOSE = 41_i32
    ALLJOYN_DICT_ENTRY_OPEN = 123_i32
    ALLJOYN_DICT_ENTRY_CLOSE = 125_i32
    ALLJOYN_BOOLEAN_ARRAY = 25185_i32
    ALLJOYN_DOUBLE_ARRAY = 25697_i32
    ALLJOYN_INT32_ARRAY = 26977_i32
    ALLJOYN_INT16_ARRAY = 28257_i32
    ALLJOYN_UINT16_ARRAY = 29025_i32
    ALLJOYN_UINT64_ARRAY = 29793_i32
    ALLJOYN_UINT32_ARRAY = 30049_i32
    ALLJOYN_INT64_ARRAY = 30817_i32
    ALLJOYN_BYTE_ARRAY = 31073_i32
    ALLJOYN_WILDCARD = 42_i32
  end
  enum Alljoyn_applicationstate
    NOT_CLAIMABLE = 0_i32
    CLAIMABLE = 1_i32
    CLAIMED = 2_i32
    NEED_UPDATE = 3_i32
  end
  enum Alljoyn_claimcapability_masks
    CAPABLE_ECDHE_NULL = 1_i32
    CAPABLE_ECDHE_ECDSA = 4_i32
    CAPABLE_ECDHE_SPEKE = 8_i32
  end
  enum Alljoyn_claimcapabilityadditionalinfo_masks
    PASSWORD_GENERATED_BY_SECURITY_MANAGER = 1_i32
    PASSWORD_GENERATED_BY_APPLICATION = 2_i32
  end
  enum Alljoyn_messagetype
    ALLJOYN_MESSAGE_INVALID = 0_i32
    ALLJOYN_MESSAGE_METHOD_CALL = 1_i32
    ALLJOYN_MESSAGE_METHOD_RET = 2_i32
    ALLJOYN_MESSAGE_ERROR = 3_i32
    ALLJOYN_MESSAGE_SIGNAL = 4_i32
  end
  enum Alljoyn_interfacedescription_securitypolicy
    AJ_IFC_SECURITY_INHERIT = 0_i32
    AJ_IFC_SECURITY_REQUIRED = 1_i32
    AJ_IFC_SECURITY_OFF = 2_i32
  end
  enum Alljoyn_sessionlostreason
    ALLJOYN_SESSIONLOST_INVALID = 0_i32
    ALLJOYN_SESSIONLOST_REMOTE_END_LEFT_SESSION = 1_i32
    ALLJOYN_SESSIONLOST_REMOTE_END_CLOSED_ABRUPTLY = 2_i32
    ALLJOYN_SESSIONLOST_REMOVED_BY_BINDER = 3_i32
    ALLJOYN_SESSIONLOST_LINK_TIMEOUT = 4_i32
    ALLJOYN_SESSIONLOST_REASON_OTHER = 5_i32
  end

  @[Extern]
  struct Alljoyn_certificateid
    property serial : UInt8*
    property serialLen : LibC::UIntPtrT
    property issuerPublicKey : Int8*
    property issuerAki : UInt8*
    property issuerAkiLen : LibC::UIntPtrT
    def initialize(@serial : UInt8*, @serialLen : LibC::UIntPtrT, @issuerPublicKey : Int8*, @issuerAki : UInt8*, @issuerAkiLen : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct Alljoyn_certificateidarray
    property count : LibC::UIntPtrT
    property ids : Win32cr::Devices::AllJoyn::Alljoyn_certificateid*
    def initialize(@count : LibC::UIntPtrT, @ids : Win32cr::Devices::AllJoyn::Alljoyn_certificateid*)
    end
  end

  @[Extern]
  struct Alljoyn_manifestarray
    property count : LibC::UIntPtrT
    property xmls : Int8**
    def initialize(@count : LibC::UIntPtrT, @xmls : Int8**)
    end
  end

  @[Extern]
  struct Alljoyn_applicationstatelistener_callbacks
    property state : Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener_state_ptr
    def initialize(@state : Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener_state_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_keystorelistener_callbacks
    property load_request : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_loadrequest_ptr
    property store_request : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_storerequest_ptr
    def initialize(@load_request : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_loadrequest_ptr, @store_request : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_storerequest_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_keystorelistener_with_synchronization_callbacks
    property load_request : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_loadrequest_ptr
    property store_request : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_storerequest_ptr
    property acquire_exclusive_lock : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_acquireexclusivelock_ptr
    property release_exclusive_lock : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_releaseexclusivelock_ptr
    def initialize(@load_request : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_loadrequest_ptr, @store_request : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_storerequest_ptr, @acquire_exclusive_lock : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_acquireexclusivelock_ptr, @release_exclusive_lock : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_releaseexclusivelock_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_authlistener_callbacks
    property request_credentials : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_requestcredentials_ptr
    property verify_credentials : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_verifycredentials_ptr
    property security_violation : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_securityviolation_ptr
    property authentication_complete : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_authenticationcomplete_ptr
    def initialize(@request_credentials : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_requestcredentials_ptr, @verify_credentials : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_verifycredentials_ptr, @security_violation : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_securityviolation_ptr, @authentication_complete : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_authenticationcomplete_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_authlistenerasync_callbacks
    property request_credentials : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_requestcredentialsasync_ptr
    property verify_credentials : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_verifycredentialsasync_ptr
    property security_violation : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_securityviolation_ptr
    property authentication_complete : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_authenticationcomplete_ptr
    def initialize(@request_credentials : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_requestcredentialsasync_ptr, @verify_credentials : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_verifycredentialsasync_ptr, @security_violation : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_securityviolation_ptr, @authentication_complete : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_authenticationcomplete_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_buslistener_callbacks
    property listener_registered : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_listener_registered_ptr
    property listener_unregistered : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_listener_unregistered_ptr
    property found_advertised_name : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_found_advertised_name_ptr
    property lost_advertised_name : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_lost_advertised_name_ptr
    property name_owner_changed : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_name_owner_changed_ptr
    property bus_stopping : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_bus_stopping_ptr
    property bus_disconnected : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_bus_disconnected_ptr
    property property_changed : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_bus_prop_changed_ptr
    def initialize(@listener_registered : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_listener_registered_ptr, @listener_unregistered : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_listener_unregistered_ptr, @found_advertised_name : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_found_advertised_name_ptr, @lost_advertised_name : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_lost_advertised_name_ptr, @name_owner_changed : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_name_owner_changed_ptr, @bus_stopping : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_bus_stopping_ptr, @bus_disconnected : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_bus_disconnected_ptr, @property_changed : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_bus_prop_changed_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_interfacedescription_member
    property iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription
    property memberType : Win32cr::Devices::AllJoyn::Alljoyn_messagetype
    property name : Win32cr::Foundation::PSTR
    property signature : Win32cr::Foundation::PSTR
    property returnSignature : Win32cr::Foundation::PSTR
    property argNames : Win32cr::Foundation::PSTR
    property internal_member : Void*
    def initialize(@iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, @memberType : Win32cr::Devices::AllJoyn::Alljoyn_messagetype, @name : Win32cr::Foundation::PSTR, @signature : Win32cr::Foundation::PSTR, @returnSignature : Win32cr::Foundation::PSTR, @argNames : Win32cr::Foundation::PSTR, @internal_member : Void*)
    end
  end

  @[Extern]
  struct Alljoyn_interfacedescription_property
    property name : Win32cr::Foundation::PSTR
    property signature : Win32cr::Foundation::PSTR
    property access : UInt8
    property internal_property : Void*
    def initialize(@name : Win32cr::Foundation::PSTR, @signature : Win32cr::Foundation::PSTR, @access : UInt8, @internal_property : Void*)
    end
  end

  @[Extern]
  struct Alljoyn_busobject_callbacks
    property property_get : Win32cr::Devices::AllJoyn::Alljoyn_busobject_prop_get_ptr
    property property_set : Win32cr::Devices::AllJoyn::Alljoyn_busobject_prop_set_ptr
    property object_registered : Win32cr::Devices::AllJoyn::Alljoyn_busobject_object_registration_ptr
    property object_unregistered : Win32cr::Devices::AllJoyn::Alljoyn_busobject_object_registration_ptr
    def initialize(@property_get : Win32cr::Devices::AllJoyn::Alljoyn_busobject_prop_get_ptr, @property_set : Win32cr::Devices::AllJoyn::Alljoyn_busobject_prop_set_ptr, @object_registered : Win32cr::Devices::AllJoyn::Alljoyn_busobject_object_registration_ptr, @object_unregistered : Win32cr::Devices::AllJoyn::Alljoyn_busobject_object_registration_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_busobject_methodentry
    property member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*
    property method_handler : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_methodhandler_ptr
    def initialize(@member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*, @method_handler : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_methodhandler_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_permissionconfigurationlistener_callbacks
    property factory_reset : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_factoryreset_ptr
    property policy_changed : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_policychanged_ptr
    property start_management : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_startmanagement_ptr
    property end_management : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_endmanagement_ptr
    def initialize(@factory_reset : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_factoryreset_ptr, @policy_changed : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_policychanged_ptr, @start_management : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_startmanagement_ptr, @end_management : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_endmanagement_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_sessionlistener_callbacks
    property session_lost : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener_sessionlost_ptr
    property session_member_added : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener_sessionmemberadded_ptr
    property session_member_removed : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener_sessionmemberremoved_ptr
    def initialize(@session_lost : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener_sessionlost_ptr, @session_member_added : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener_sessionmemberadded_ptr, @session_member_removed : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener_sessionmemberremoved_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_sessionportlistener_callbacks
    property accept_session_joiner : Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener_acceptsessionjoiner_ptr
    property session_joined : Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener_sessionjoined_ptr
    def initialize(@accept_session_joiner : Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener_acceptsessionjoiner_ptr, @session_joined : Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener_sessionjoined_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_aboutlistener_callback
    property about_listener_announced : Win32cr::Devices::AllJoyn::Alljoyn_about_announced_ptr
    def initialize(@about_listener_announced : Win32cr::Devices::AllJoyn::Alljoyn_about_announced_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_aboutdatalistener_callbacks
    property about_datalistener_getaboutdata : Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener_getaboutdata_ptr
    property about_datalistener_getannouncedaboutdata : Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener_getannouncedaboutdata_ptr
    def initialize(@about_datalistener_getaboutdata : Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener_getaboutdata_ptr, @about_datalistener_getannouncedaboutdata : Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener_getannouncedaboutdata_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_pinglistener_callback
    property destination_found : Win32cr::Devices::AllJoyn::Alljoyn_autopinger_destination_found_ptr
    property destination_lost : Win32cr::Devices::AllJoyn::Alljoyn_autopinger_destination_lost_ptr
    def initialize(@destination_found : Win32cr::Devices::AllJoyn::Alljoyn_autopinger_destination_found_ptr, @destination_lost : Win32cr::Devices::AllJoyn::Alljoyn_autopinger_destination_lost_ptr)
    end
  end

  @[Extern]
  struct Alljoyn_observerlistener_callback
    property object_discovered : Win32cr::Devices::AllJoyn::Alljoyn_observer_object_discovered_ptr
    property object_lost : Win32cr::Devices::AllJoyn::Alljoyn_observer_object_lost_ptr
    def initialize(@object_discovered : Win32cr::Devices::AllJoyn::Alljoyn_observer_object_discovered_ptr, @object_lost : Win32cr::Devices::AllJoyn::Alljoyn_observer_object_lost_ptr)
    end
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def allJoynConnectToBus(connectionSpec : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "AllJoynConnectToBus", Proc(Win32cr::Foundation::PWSTR, Win32cr::Foundation::HANDLE)).call(connectionSpec)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def allJoynCloseBusHandle(busHandle : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "AllJoynCloseBusHandle", Proc(Win32cr::Foundation::HANDLE, Win32cr::Foundation::BOOL)).call(busHandle)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def allJoynSendToBus(connectedBusHandle : Win32cr::Foundation::HANDLE, buffer : Void*, bytesToWrite : UInt32, bytesTransferred : UInt32*, reserved : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "AllJoynSendToBus", Proc(Win32cr::Foundation::HANDLE, Void*, UInt32, UInt32*, Void*, Win32cr::Foundation::BOOL)).call(connectedBusHandle, buffer, bytesToWrite, bytesTransferred, reserved)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def allJoynReceiveFromBus(connectedBusHandle : Win32cr::Foundation::HANDLE, buffer : Void*, bytesToRead : UInt32, bytesTransferred : UInt32*, reserved : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "AllJoynReceiveFromBus", Proc(Win32cr::Foundation::HANDLE, Void*, UInt32, UInt32*, Void*, Win32cr::Foundation::BOOL)).call(connectedBusHandle, buffer, bytesToRead, bytesTransferred, reserved)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def allJoynEventSelect(connectedBusHandle : Win32cr::Foundation::HANDLE, eventHandle : Win32cr::Foundation::HANDLE, eventTypes : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "AllJoynEventSelect", Proc(Win32cr::Foundation::HANDLE, Win32cr::Foundation::HANDLE, UInt32, Win32cr::Foundation::BOOL)).call(connectedBusHandle, eventHandle, eventTypes)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def allJoynEnumEvents(connectedBusHandle : Win32cr::Foundation::HANDLE, eventToReset : Win32cr::Foundation::HANDLE, eventTypes : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "AllJoynEnumEvents", Proc(Win32cr::Foundation::HANDLE, Win32cr::Foundation::HANDLE, UInt32*, Win32cr::Foundation::BOOL)).call(connectedBusHandle, eventToReset, eventTypes)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def allJoynCreateBus(outBufferSize : UInt32, inBufferSize : UInt32, lpSecurityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "AllJoynCreateBus", Proc(UInt32, UInt32, Win32cr::Security::SECURITY_ATTRIBUTES*, Win32cr::Foundation::HANDLE)).call(outBufferSize, inBufferSize, lpSecurityAttributes)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def allJoynAcceptBusConnection(serverBusHandle : Win32cr::Foundation::HANDLE, abortEvent : Win32cr::Foundation::HANDLE) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "AllJoynAcceptBusConnection", Proc(Win32cr::Foundation::HANDLE, Win32cr::Foundation::HANDLE, UInt32)).call(serverBusHandle, abortEvent)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynUnityDeferredCallbacksProcess : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_unity_deferred_callbacks_process", Proc(Int32)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynUnitySetDeferredCallbackMainthreadOnly(mainthread_only : Int32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_unity_set_deferred_callback_mainthread_only", Proc(Int32, Nil)).call(mainthread_only)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def qCCStatusText(status : Win32cr::Devices::AllJoyn::QStatus) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "QCC_StatusText", Proc(Win32cr::Devices::AllJoyn::QStatus, Win32cr::Foundation::PSTR)).call(status)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargCreate : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargCreateAndSet(signature : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_create_and_set", Proc(Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call(signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargDestroy(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Nil)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargArrayCreate(size : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_array_create", Proc(LibC::UIntPtrT, Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call(size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargArrayElement(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, index : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_array_element", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call(arg, index)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSet(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, signature : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(arg, signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGet(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, signature : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(arg, signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargCopy(source : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_copy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call(source)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargClone(destination : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, source : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_clone", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Nil)).call(destination, source)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargEqual(lhv : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, rhv : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_equal", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int32)).call(lhv, rhv)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargArraySet(args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT*, signature : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_array_set", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(args, numArgs, signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargArrayGet(args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, signature : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_array_get", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(args, numArgs, signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargTostring(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, str : Win32cr::Foundation::PSTR, buf : LibC::UIntPtrT, indent : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_tostring", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT, LibC::UIntPtrT)).call(arg, str, buf, indent)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargArrayTostring(args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, str : Win32cr::Foundation::PSTR, buf : LibC::UIntPtrT, indent : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_array_tostring", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT, LibC::UIntPtrT)).call(args, numArgs, str, buf, indent)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSignature(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, str : Win32cr::Foundation::PSTR, buf : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_signature", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT)).call(arg, str, buf)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargArraySignature(values : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numValues : LibC::UIntPtrT, str : Win32cr::Foundation::PSTR, buf : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_array_signature", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT)).call(values, numValues, str, buf)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargHassignature(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, signature : Win32cr::Foundation::PSTR) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_hassignature", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Int32)).call(arg, signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetdictelement(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, elemSig : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_getdictelement", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(arg, elemSig)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGettype(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::Alljoyn_typeid
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_gettype", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_typeid)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargClear(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_clear", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Nil)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargStabilize(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_stabilize", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Nil)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargArraySetOffset(args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, argOffset : LibC::UIntPtrT, numArgs : LibC::UIntPtrT*, signature : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_array_set_offset", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, LibC::UIntPtrT*, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(args, argOffset, numArgs, signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetAndStabilize(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, signature : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_and_stabilize", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(arg, signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetUint8(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, y : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_uint8", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(arg, y)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetBool(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, b : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_bool", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(arg, b)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetInt16(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, n : Int16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_int16", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int16, Win32cr::Devices::AllJoyn::QStatus)).call(arg, n)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetUint16(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, q : UInt16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_uint16", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt16, Win32cr::Devices::AllJoyn::QStatus)).call(arg, q)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetInt32(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, i : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_int32", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(arg, i)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetUint32(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, u : UInt32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_uint32", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt32, Win32cr::Devices::AllJoyn::QStatus)).call(arg, u)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetInt64(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, x : Int64) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_int64", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int64, Win32cr::Devices::AllJoyn::QStatus)).call(arg, x)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetUint64(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, t : UInt64) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_uint64", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt64, Win32cr::Devices::AllJoyn::QStatus)).call(arg, t)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetDouble(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, d : Float64) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_double", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Float64, Win32cr::Devices::AllJoyn::QStatus)).call(arg, d)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetString(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, s : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_string", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(arg, s)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetObjectpath(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, o : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_objectpath", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(arg, o)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetSignature(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, g : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_signature", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(arg, g)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetUint8(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, y : UInt8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_uint8", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt8*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, y)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetBool(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, b : Int32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_bool", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, b)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetInt16(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, n : Int16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_int16", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int16*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, n)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetUint16(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, q : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_uint16", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, q)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetInt32(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, i : Int32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_int32", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, i)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetUint32(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, u : UInt32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_uint32", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, u)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetInt64(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, x : Int64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_int64", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, x)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetUint64(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, t : UInt64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_uint64", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, t)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetDouble(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, d : Float64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_double", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Float64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, d)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetString(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, s : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_string", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(arg, s)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetObjectpath(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, o : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_objectpath", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(arg, o)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetSignature(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, g : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_signature", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(arg, g)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetVariant(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, v : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_variant", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(arg, v)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetUint8Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, ay : UInt8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_uint8_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, UInt8*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ay)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetBoolArray(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, ab : Int32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_bool_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Int32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ab)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetInt16Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, an : Int16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_int16_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Int16*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, an)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetUint16Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, aq : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_uint16_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, aq)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetInt32Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, ai : Int32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_int32_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Int32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ai)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetUint32Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, au : UInt32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_uint32_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, UInt32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, au)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetInt64Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, ax : Int64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_int64_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Int64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ax)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetUint64Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, at : UInt64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_uint64_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, UInt64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, at)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetDoubleArray(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, ad : Float64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_double_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Float64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ad)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetStringArray(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, as__ : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_string_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, as__)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetObjectpathArray(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, ao : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_objectpath_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ao)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetSignatureArray(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT, ag : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_set_signature_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetUint8Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, ay : UInt8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_uint8_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, UInt8*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ay)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetBoolArray(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, ab : Int32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_bool_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, Int32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ab)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetInt16Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, an : Int16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_int16_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, Int16*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, an)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetUint16Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, aq : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_uint16_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, aq)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetInt32Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, ai : Int32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_int32_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, Int32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ai)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetUint32Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, au : UInt32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_uint32_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, UInt32*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, au)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetInt64Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, ax : Int64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_int64_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, Int64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ax)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetUint64Array(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, at : UInt64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_uint64_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, UInt64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, at)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetDoubleArray(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, length : LibC::UIntPtrT*, ad : Float64*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_double_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT*, Float64*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, length, ad)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetVariantArray(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, signature : Win32cr::Foundation::PSTR, length : LibC::UIntPtrT*, av : Win32cr::Devices::AllJoyn::Alljoyn_msgarg*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_variant_array", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Win32cr::Devices::AllJoyn::Alljoyn_msgarg*, Win32cr::Devices::AllJoyn::QStatus)).call(arg, signature, length, av)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetArrayNumberofelements(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_array_numberofelements", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetArrayElement(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, index : LibC::UIntPtrT, element : Win32cr::Devices::AllJoyn::Alljoyn_msgarg*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_array_element", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::Alljoyn_msgarg*, Nil)).call(arg, index, element)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetArrayElementsignature(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, index : LibC::UIntPtrT) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_get_array_elementsignature", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Foundation::PSTR)).call(arg, index)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetkey(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_getkey", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetvalue(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_getvalue", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetdictentry(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, key : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, value : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_setdictentry", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(arg, key, value)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargSetstruct(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, struct_members : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, num_members : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_setstruct", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(arg, struct_members, num_members)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetnummembers(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_getnummembers", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMsgargGetmember(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, index : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_msgarg_getmember", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call(arg, index)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataCreateEmpty : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_create_empty", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataCreate(defaultLanguage : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_create", Proc(Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_aboutdata)).call(defaultLanguage)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataCreateFull(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_create_full", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_aboutdata)).call(arg, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataDestroy(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Nil)).call(data)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataCreatefromxml(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, aboutDataXml : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_createfromxml", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, aboutDataXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataIsvalid(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, language : Win32cr::Foundation::PSTR) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_isvalid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, UInt8)).call(data, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataCreatefrommsgarg(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_createfrommsgarg", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, arg, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetappid(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, appId : UInt8*, num : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setappid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, UInt8*, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(data, appId, num)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetappidFromstring(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, appId : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setappid_fromstring", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, appId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetappid(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, appId : UInt8**, num : LibC::UIntPtrT*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getappid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, UInt8**, LibC::UIntPtrT*, Win32cr::Devices::AllJoyn::QStatus)).call(data, appId, num)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetdefaultlanguage(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, defaultLanguage : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setdefaultlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, defaultLanguage)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetdefaultlanguage(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, defaultLanguage : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getdefaultlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(data, defaultLanguage)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetdevicename(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, deviceName : Win32cr::Foundation::PSTR, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setdevicename", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, deviceName, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetdevicename(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, deviceName : Int8**, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getdevicename", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, deviceName, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetdeviceid(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, deviceId : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setdeviceid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, deviceId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetdeviceid(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, deviceId : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getdeviceid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(data, deviceId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetappname(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, appName : Win32cr::Foundation::PSTR, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setappname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, appName, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetappname(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, appName : Int8**, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getappname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, appName, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetmanufacturer(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, manufacturer : Win32cr::Foundation::PSTR, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setmanufacturer", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, manufacturer, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetmanufacturer(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, manufacturer : Int8**, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getmanufacturer", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, manufacturer, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetmodelnumber(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, modelNumber : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setmodelnumber", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, modelNumber)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetmodelnumber(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, modelNumber : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getmodelnumber", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(data, modelNumber)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetsupportedlanguage(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setsupportedlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetsupportedlanguages(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, languageTags : Int8**, num : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getsupportedlanguages", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, LibC::UIntPtrT, LibC::UIntPtrT)).call(data, languageTags, num)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetdescription(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, description : Win32cr::Foundation::PSTR, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setdescription", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, description, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetdescription(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, description : Int8**, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getdescription", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, description, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetdateofmanufacture(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, dateOfManufacture : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setdateofmanufacture", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, dateOfManufacture)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetdateofmanufacture(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, dateOfManufacture : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getdateofmanufacture", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(data, dateOfManufacture)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetsoftwareversion(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, softwareVersion : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setsoftwareversion", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, softwareVersion)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetsoftwareversion(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, softwareVersion : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getsoftwareversion", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(data, softwareVersion)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetajsoftwareversion(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, ajSoftwareVersion : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getajsoftwareversion", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(data, ajSoftwareVersion)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSethardwareversion(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, hardwareVersion : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_sethardwareversion", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, hardwareVersion)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGethardwareversion(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, hardwareVersion : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_gethardwareversion", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(data, hardwareVersion)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetsupporturl(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, supportUrl : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setsupporturl", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, supportUrl)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetsupporturl(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, supportUrl : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getsupporturl", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(data, supportUrl)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataSetfield(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, name : Win32cr::Foundation::PSTR, value : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_setfield", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, name, value, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetfield(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, name : Win32cr::Foundation::PSTR, value : Win32cr::Devices::AllJoyn::Alljoyn_msgarg*, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getfield", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg*, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, name, value, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetfields(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, fields : Int8**, num_fields : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getfields", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Int8**, LibC::UIntPtrT, LibC::UIntPtrT)).call(data, fields, num_fields)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetaboutdata(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, msgArg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, language : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getaboutdata", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(data, msgArg, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetannouncedaboutdata(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, msgArg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getannouncedaboutdata", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(data, msgArg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataIsfieldrequired(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, fieldName : Win32cr::Foundation::PSTR) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_isfieldrequired", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, UInt8)).call(data, fieldName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataIsfieldannounced(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, fieldName : Win32cr::Foundation::PSTR) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_isfieldannounced", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, UInt8)).call(data, fieldName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataIsfieldlocalized(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, fieldName : Win32cr::Foundation::PSTR) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_isfieldlocalized", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, UInt8)).call(data, fieldName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdataGetfieldsignature(data : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, fieldName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdata_getfieldsignature", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR)).call(data, fieldName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonCreate : Win32cr::Devices::AllJoyn::Alljoyn_abouticon
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticon_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticon)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonDestroy(icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticon_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticon, Nil)).call(icon)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonGetcontent(icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon, data : UInt8**, size : LibC::UIntPtrT*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticon_getcontent", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticon, UInt8**, LibC::UIntPtrT*, Nil)).call(icon, data, size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonSetcontent(icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon, type__ : Win32cr::Foundation::PSTR, data : UInt8*, csize : LibC::UIntPtrT, ownsData : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticon_setcontent", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticon, Win32cr::Foundation::PSTR, UInt8*, LibC::UIntPtrT, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(icon, type__, data, csize, ownsData)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonGeturl(icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon, type__ : Int8**, url : Int8**) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticon_geturl", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticon, Int8**, Int8**, Nil)).call(icon, type__, url)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonSeturl(icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon, type__ : Win32cr::Foundation::PSTR, url : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticon_seturl", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticon, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(icon, type__, url)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonClear(icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticon_clear", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticon, Nil)).call(icon)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonSetcontentFrommsgarg(icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon, arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticon_setcontent_frommsgarg", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticon, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(icon, arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetdefaultclaimcapabilities : UInt16
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getdefaultclaimcapabilities", Proc(UInt16)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetapplicationstate(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, state : Win32cr::Devices::AllJoyn::Alljoyn_applicationstate*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getapplicationstate", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::Alljoyn_applicationstate*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, state)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorSetapplicationstate(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, state : Win32cr::Devices::AllJoyn::Alljoyn_applicationstate) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_setapplicationstate", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::Alljoyn_applicationstate, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, state)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetpublickey(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, publicKey : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getpublickey", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, publicKey)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorPublickeyDestroy(publicKey : Int8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_publickey_destroy", Proc(Int8*, Nil)).call(publicKey)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetmanifesttemplate(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, manifestTemplateXml : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getmanifesttemplate", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, manifestTemplateXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorManifesttemplateDestroy(manifestTemplateXml : Int8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_manifesttemplate_destroy", Proc(Int8*, Nil)).call(manifestTemplateXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorSetmanifesttemplatefromxml(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, manifestTemplateXml : Int8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_setmanifesttemplatefromxml", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, manifestTemplateXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetclaimcapabilities(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, claimCapabilities : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getclaimcapabilities", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, claimCapabilities)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorSetclaimcapabilities(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, claimCapabilities : UInt16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_setclaimcapabilities", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, UInt16, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, claimCapabilities)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetclaimcapabilitiesadditionalinfo(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, additionalInfo : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getclaimcapabilitiesadditionalinfo", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, additionalInfo)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorSetclaimcapabilitiesadditionalinfo(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, additionalInfo : UInt16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_setclaimcapabilitiesadditionalinfo", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, UInt16, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, additionalInfo)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorReset(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_reset", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::QStatus)).call(configurator)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorClaim(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, caKey : Int8*, identityCertificateChain : Int8*, groupId : UInt8*, groupSize : LibC::UIntPtrT, groupAuthority : Int8*, manifestsXmls : Int8**, manifestsCount : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_claim", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8*, Int8*, UInt8*, LibC::UIntPtrT, Int8*, Int8**, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, caKey, identityCertificateChain, groupId, groupSize, groupAuthority, manifestsXmls, manifestsCount)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorUpdateidentity(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, identityCertificateChain : Int8*, manifestsXmls : Int8**, manifestsCount : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_updateidentity", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8*, Int8**, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, identityCertificateChain, manifestsXmls, manifestsCount)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetidentity(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, identityCertificateChain : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getidentity", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, identityCertificateChain)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorCertificatechainDestroy(certificateChain : Int8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_certificatechain_destroy", Proc(Int8*, Nil)).call(certificateChain)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetmanifests(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, manifestArray : Win32cr::Devices::AllJoyn::Alljoyn_manifestarray*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getmanifests", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::Alljoyn_manifestarray*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, manifestArray)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorManifestarrayCleanup(manifestArray : Win32cr::Devices::AllJoyn::Alljoyn_manifestarray*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_manifestarray_cleanup", Proc(Win32cr::Devices::AllJoyn::Alljoyn_manifestarray*, Nil)).call(manifestArray)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorInstallmanifests(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, manifestsXmls : Int8**, manifestsCount : LibC::UIntPtrT, append : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_installmanifests", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8**, LibC::UIntPtrT, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, manifestsXmls, manifestsCount, append)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetidentitycertificateid(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, certificateId : Win32cr::Devices::AllJoyn::Alljoyn_certificateid*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getidentitycertificateid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::Alljoyn_certificateid*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, certificateId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorCertificateidCleanup(certificateId : Win32cr::Devices::AllJoyn::Alljoyn_certificateid*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_certificateid_cleanup", Proc(Win32cr::Devices::AllJoyn::Alljoyn_certificateid*, Nil)).call(certificateId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorUpdatepolicy(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, policyXml : Int8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_updatepolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, policyXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetpolicy(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, policyXml : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getpolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, policyXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetdefaultpolicy(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, policyXml : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getdefaultpolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, policyXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorPolicyDestroy(policyXml : Int8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_policy_destroy", Proc(Int8*, Nil)).call(policyXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorResetpolicy(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_resetpolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::QStatus)).call(configurator)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorGetmembershipsummaries(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, certificateIds : Win32cr::Devices::AllJoyn::Alljoyn_certificateidarray*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_getmembershipsummaries", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::Alljoyn_certificateidarray*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, certificateIds)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorCertificateidarrayCleanup(certificateIdArray : Win32cr::Devices::AllJoyn::Alljoyn_certificateidarray*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_certificateidarray_cleanup", Proc(Win32cr::Devices::AllJoyn::Alljoyn_certificateidarray*, Nil)).call(certificateIdArray)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorInstallmembership(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, membershipCertificateChain : Int8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_installmembership", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Int8*, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, membershipCertificateChain)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorRemovemembership(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, serial : UInt8*, serialLen : LibC::UIntPtrT, issuerPublicKey : Int8*, issuerAki : UInt8*, issuerAkiLen : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_removemembership", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, UInt8*, LibC::UIntPtrT, Int8*, UInt8*, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(configurator, serial, serialLen, issuerPublicKey, issuerAki, issuerAkiLen)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorStartmanagement(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_startmanagement", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::QStatus)).call(configurator)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfiguratorEndmanagement(configurator : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurator_endmanagement", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator, Win32cr::Devices::AllJoyn::QStatus)).call(configurator)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynApplicationstatelistenerCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_applicationstatelistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynApplicationstatelistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_applicationstatelistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynKeystorelistenerCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_keystorelistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynKeystorelistenerWithSynchronizationCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_with_synchronization_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_keystorelistener_with_synchronization_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener_with_synchronization_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynKeystorelistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_keystorelistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynKeystorelistenerPutkeys(listener : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, keyStore : Win32cr::Devices::AllJoyn::Alljoyn_keystore, source : Win32cr::Foundation::PSTR, password : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_keystorelistener_putkeys", Proc(Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, Win32cr::Devices::AllJoyn::Alljoyn_keystore, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(listener, keyStore, source, password)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynKeystorelistenerGetkeys(listener : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, keyStore : Win32cr::Devices::AllJoyn::Alljoyn_keystore, sink : Win32cr::Foundation::PSTR, sink_sz : LibC::UIntPtrT*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_keystorelistener_getkeys", Proc(Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, Win32cr::Devices::AllJoyn::Alljoyn_keystore, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Win32cr::Devices::AllJoyn::QStatus)).call(listener, keyStore, sink, sink_sz)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsCreate(traffic : UInt8, isMultipoint : Int32, proximity : UInt8, transports : UInt16) : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_create", Proc(UInt8, Int32, UInt8, UInt16, Win32cr::Devices::AllJoyn::Alljoyn_sessionopts)).call(traffic, isMultipoint, proximity, transports)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsDestroy(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Nil)).call(opts)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsGetTraffic(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_get_traffic", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, UInt8)).call(opts)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsSetTraffic(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, traffic : UInt8) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_set_traffic", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, UInt8, Nil)).call(opts, traffic)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsGetMultipoint(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_get_multipoint", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Int32)).call(opts)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsSetMultipoint(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, isMultipoint : Int32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_set_multipoint", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Int32, Nil)).call(opts, isMultipoint)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsGetProximity(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_get_proximity", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, UInt8)).call(opts)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsSetProximity(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, proximity : UInt8) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_set_proximity", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, UInt8, Nil)).call(opts, proximity)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsGetTransports(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts) : UInt16
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_get_transports", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, UInt16)).call(opts)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsSetTransports(opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, transports : UInt16) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_set_transports", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, UInt16, Nil)).call(opts, transports)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsIscompatible(one : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, other : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_iscompatible", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Int32)).call(one, other)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionoptsCmp(one : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, other : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionopts_cmp", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Int32)).call(one, other)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::Alljoyn_message
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_message)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageDestroy(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Nil)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageIsbroadcastsignal(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_isbroadcastsignal", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Int32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageIsglobalbroadcast(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_isglobalbroadcast", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Int32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageIssessionless(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_issessionless", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Int32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetflags(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getflags", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, UInt8)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageIsexpired(msg : Win32cr::Devices::AllJoyn::Alljoyn_message, tillExpireMS : UInt32*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_isexpired", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, UInt32*, Int32)).call(msg, tillExpireMS)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageIsunreliable(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_isunreliable", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Int32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageIsencrypted(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_isencrypted", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Int32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetauthmechanism(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getauthmechanism", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGettype(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Devices::AllJoyn::Alljoyn_messagetype
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_gettype", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Devices::AllJoyn::Alljoyn_messagetype)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetargs(msg : Win32cr::Devices::AllJoyn::Alljoyn_message, numArgs : LibC::UIntPtrT*, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getargs", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, LibC::UIntPtrT*, Win32cr::Devices::AllJoyn::Alljoyn_msgarg*, Nil)).call(msg, numArgs, args)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetarg(msg : Win32cr::Devices::AllJoyn::Alljoyn_message, argN : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::Alljoyn_msgarg
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getarg", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::Alljoyn_msgarg)).call(msg, argN)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageParseargs(msg : Win32cr::Devices::AllJoyn::Alljoyn_message, signature : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_parseargs", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(msg, signature)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetcallserial(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getcallserial", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, UInt32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetsignature(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getsignature", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetobjectpath(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getobjectpath", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetinterface(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetmembername(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getmembername", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetreplyserial(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getreplyserial", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, UInt32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetsender(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getsender", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetreceiveendpointname(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getreceiveendpointname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetdestination(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getdestination", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetcompressiontoken(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getcompressiontoken", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, UInt32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGetsessionid(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_getsessionid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, UInt32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGeterrorname(msg : Win32cr::Devices::AllJoyn::Alljoyn_message, errorMessage : Win32cr::Foundation::PSTR, errorMessage_size : LibC::UIntPtrT*) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_geterrorname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Win32cr::Foundation::PSTR)).call(msg, errorMessage, errorMessage_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageTostring(msg : Win32cr::Devices::AllJoyn::Alljoyn_message, str : Win32cr::Foundation::PSTR, buf : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_tostring", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT)).call(msg, str, buf)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageDescription(msg : Win32cr::Devices::AllJoyn::Alljoyn_message, str : Win32cr::Foundation::PSTR, buf : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_description", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT)).call(msg, str, buf)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageGettimestamp(msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_gettimestamp", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, UInt32)).call(msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageEql(one : Win32cr::Devices::AllJoyn::Alljoyn_message, other : Win32cr::Devices::AllJoyn::Alljoyn_message) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_eql", Proc(Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Devices::AllJoyn::Alljoyn_message, Int32)).call(one, other)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynMessageSetendianess(endian : Int8) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_message_setendianess", Proc(Int8, Nil)).call(endian)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAuthlistenerRequestcredentialsresponse(listener : Win32cr::Devices::AllJoyn::Alljoyn_authlistener, authContext : Void*, accept : Int32, credentials : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_authlistener_requestcredentialsresponse", Proc(Win32cr::Devices::AllJoyn::Alljoyn_authlistener, Void*, Int32, Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Devices::AllJoyn::QStatus)).call(listener, authContext, accept, credentials)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAuthlistenerVerifycredentialsresponse(listener : Win32cr::Devices::AllJoyn::Alljoyn_authlistener, authContext : Void*, accept : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_authlistener_verifycredentialsresponse", Proc(Win32cr::Devices::AllJoyn::Alljoyn_authlistener, Void*, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(listener, authContext, accept)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAuthlistenerCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_authlistener_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_authlistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_authlistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_authlistener_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_authlistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAuthlistenerasyncCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_authlistenerasync_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_authlistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_authlistenerasync_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_authlistenerasync_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_authlistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAuthlistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_authlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_authlistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_authlistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAuthlistenerasyncDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_authlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_authlistenerasync_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_authlistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAuthlistenerSetsharedsecret(listener : Win32cr::Devices::AllJoyn::Alljoyn_authlistener, sharedSecret : UInt8*, sharedSecretSize : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_authlistener_setsharedsecret", Proc(Win32cr::Devices::AllJoyn::Alljoyn_authlistener, UInt8*, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(listener, sharedSecret, sharedSecretSize)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsCreate : Win32cr::Devices::AllJoyn::Alljoyn_credentials
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsDestroy(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Nil)).call(cred)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsIsset(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials, creds : UInt16) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_isset", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, UInt16, Int32)).call(cred, creds)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsSetpassword(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials, pwd : Win32cr::Foundation::PSTR) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_setpassword", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR, Nil)).call(cred, pwd)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsSetusername(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials, userName : Win32cr::Foundation::PSTR) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_setusername", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR, Nil)).call(cred, userName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsSetcertchain(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials, certChain : Win32cr::Foundation::PSTR) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_setcertchain", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR, Nil)).call(cred, certChain)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsSetprivatekey(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials, pk : Win32cr::Foundation::PSTR) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_setprivatekey", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR, Nil)).call(cred, pk)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsSetlogonentry(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials, logonEntry : Win32cr::Foundation::PSTR) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_setlogonentry", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR, Nil)).call(cred, logonEntry)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsSetexpiration(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials, expiration : UInt32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_setexpiration", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, UInt32, Nil)).call(cred, expiration)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsGetpassword(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_getpassword", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR)).call(cred)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsGetusername(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_getusername", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR)).call(cred)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsGetcertchain(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_getcertchain", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR)).call(cred)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsGetprivateKey(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_getprivateKey", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR)).call(cred)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsGetlogonentry(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_getlogonentry", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Win32cr::Foundation::PSTR)).call(cred)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsGetexpiration(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_getexpiration", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, UInt32)).call(cred)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynCredentialsClear(cred : Win32cr::Devices::AllJoyn::Alljoyn_credentials) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_credentials_clear", Proc(Win32cr::Devices::AllJoyn::Alljoyn_credentials, Nil)).call(cred)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBuslistenerCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_buslistener_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_buslistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_buslistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_buslistener_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_buslistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBuslistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_buslistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_buslistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_buslistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionMemberGetannotationscount(member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_member_getannotationscount", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, LibC::UIntPtrT)).call(member)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionMemberGetannotationatindex(member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, index : LibC::UIntPtrT, name : Win32cr::Foundation::PSTR, name_size : LibC::UIntPtrT*, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_member_getannotationatindex", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Nil)).call(member, index, name, name_size, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionMemberGetannotation(member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_member_getannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Int32)).call(member, name, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionMemberGetargannotationscount(member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, argName : Win32cr::Foundation::PSTR) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_member_getargannotationscount", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Foundation::PSTR, LibC::UIntPtrT)).call(member, argName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionMemberGetargannotationatindex(member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, argName : Win32cr::Foundation::PSTR, index : LibC::UIntPtrT, name : Win32cr::Foundation::PSTR, name_size : LibC::UIntPtrT*, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_member_getargannotationatindex", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Foundation::PSTR, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Nil)).call(member, argName, index, name, name_size, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionMemberGetargannotation(member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, argName : Win32cr::Foundation::PSTR, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_member_getargannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Int32)).call(member, argName, name, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionPropertyGetannotationscount(property : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_property_getannotationscount", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property, LibC::UIntPtrT)).call(property)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionPropertyGetannotationatindex(property : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property, index : LibC::UIntPtrT, name : Win32cr::Foundation::PSTR, name_size : LibC::UIntPtrT*, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_property_getannotationatindex", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Nil)).call(property, index, name, name_size, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionPropertyGetannotation(property : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_property_getannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Int32)).call(property, name, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionActivate(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_activate", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Nil)).call(iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionAddannotation(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_addannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, name, value)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetannotation(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Int32)).call(iface, name, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetannotationscount(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getannotationscount", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, LibC::UIntPtrT)).call(iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetannotationatindex(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, index : LibC::UIntPtrT, name : Win32cr::Foundation::PSTR, name_size : LibC::UIntPtrT*, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getannotationatindex", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Nil)).call(iface, index, name, name_size, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetmember(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getmember", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*, Int32)).call(iface, name, member)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionAddmember(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, type__ : Win32cr::Devices::AllJoyn::Alljoyn_messagetype, name : Win32cr::Foundation::PSTR, inputSig : Win32cr::Foundation::PSTR, outSig : Win32cr::Foundation::PSTR, argNames : Win32cr::Foundation::PSTR, annotation__ : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_addmember", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::Alljoyn_messagetype, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(iface, type__, name, inputSig, outSig, argNames, annotation__)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionAddmemberannotation(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_addmemberannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, member, name, value)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetmemberannotation(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getmemberannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Int32)).call(iface, member, name, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetmembers(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, members : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*, numMembers : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getmembers", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*, LibC::UIntPtrT, LibC::UIntPtrT)).call(iface, members, numMembers)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionHasmember(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, inSig : Win32cr::Foundation::PSTR, outSig : Win32cr::Foundation::PSTR) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_hasmember", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Int32)).call(iface, name, inSig, outSig)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionAddmethod(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, inputSig : Win32cr::Foundation::PSTR, outSig : Win32cr::Foundation::PSTR, argNames : Win32cr::Foundation::PSTR, annotation__ : UInt8, accessPerms : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_addmethod", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt8, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, name, inputSig, outSig, argNames, annotation__, accessPerms)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetmethod(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getmethod", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*, Int32)).call(iface, name, member)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionAddsignal(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, sig : Win32cr::Foundation::PSTR, argNames : Win32cr::Foundation::PSTR, annotation__ : UInt8, accessPerms : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_addsignal", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt8, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, name, sig, argNames, annotation__, accessPerms)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetsignal(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getsignal", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member*, Int32)).call(iface, name, member)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetproperty(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, property : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getproperty", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property*, Int32)).call(iface, name, property)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetproperties(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, props : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property*, numProps : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getproperties", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property*, LibC::UIntPtrT, LibC::UIntPtrT)).call(iface, props, numProps)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionAddproperty(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, signature : Win32cr::Foundation::PSTR, access : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_addproperty", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(iface, name, signature, access)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionAddpropertyannotation(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, property : Win32cr::Foundation::PSTR, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_addpropertyannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, property, name, value)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetpropertyannotation(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, property : Win32cr::Foundation::PSTR, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR, str_size : LibC::UIntPtrT*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getpropertyannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Int32)).call(iface, property, name, value, str_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionHasproperty(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_hasproperty", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Int32)).call(iface, name)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionHasproperties(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_hasproperties", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Int32)).call(iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetname(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR)).call(iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionIntrospect(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, str : Win32cr::Foundation::PSTR, buf : LibC::UIntPtrT, indent : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_introspect", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT, LibC::UIntPtrT)).call(iface, str, buf, indent)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionIssecure(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_issecure", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Int32)).call(iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetsecuritypolicy(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_securitypolicy
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getsecuritypolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_securitypolicy)).call(iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetdescriptionlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, language : Win32cr::Foundation::PSTR) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setdescriptionlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Nil)).call(iface, language)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetdescriptionlanguages(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, languages : Int8**, size : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getdescriptionlanguages", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Int8**, LibC::UIntPtrT, LibC::UIntPtrT)).call(iface, languages, size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetdescriptionlanguages2(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, languages : Win32cr::Foundation::PSTR, languagesSize : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getdescriptionlanguages2", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT)).call(iface, languages, languagesSize)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetdescription(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, description : Win32cr::Foundation::PSTR) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setdescription", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Nil)).call(iface, description)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetdescriptionforlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, description : Win32cr::Foundation::PSTR, languageTag : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setdescriptionforlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, description, languageTag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetdescriptionforlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, description : Win32cr::Foundation::PSTR, maxLanguageLength : LibC::UIntPtrT, languageTag : Win32cr::Foundation::PSTR) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getdescriptionforlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT)).call(iface, description, maxLanguageLength, languageTag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetmemberdescription(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setmemberdescription", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, member, description)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetmemberdescriptionforlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR, languageTag : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setmemberdescriptionforlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, member, description, languageTag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetmemberdescriptionforlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR, maxLanguageLength : LibC::UIntPtrT, languageTag : Win32cr::Foundation::PSTR) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getmemberdescriptionforlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT)).call(iface, member, description, maxLanguageLength, languageTag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetargdescription(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, argName : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setargdescription", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, member, argName, description)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetargdescriptionforlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, arg : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR, languageTag : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setargdescriptionforlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, member, arg, description, languageTag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetargdescriptionforlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, arg : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR, maxLanguageLength : LibC::UIntPtrT, languageTag : Win32cr::Foundation::PSTR) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getargdescriptionforlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT)).call(iface, member, arg, description, maxLanguageLength, languageTag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetpropertydescription(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setpropertydescription", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, name, description)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetpropertydescriptionforlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, name : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR, languageTag : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setpropertydescriptionforlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, name, description, languageTag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetpropertydescriptionforlanguage(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, property : Win32cr::Foundation::PSTR, description : Win32cr::Foundation::PSTR, maxLanguageLength : LibC::UIntPtrT, languageTag : Win32cr::Foundation::PSTR) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getpropertydescriptionforlanguage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT, Win32cr::Foundation::PSTR, LibC::UIntPtrT)).call(iface, property, description, maxLanguageLength, languageTag)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionSetdescriptiontranslationcallback(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, translationCallback : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_translation_callback_ptr) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_setdescriptiontranslationcallback", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Void*, Nil)).call(iface, Win32cr::LibCBridge.arg(translationCallback, ::Pointer(Void)))
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetdescriptiontranslationcallback(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_translation_callback_ptr
    {% if !flag?(:docs) %}
    Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_translation_callback_ptr.new(Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getdescriptiontranslationcallback", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Void*)).call(iface), ::Pointer(Void).null)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionHasdescription(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_hasdescription", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Int32)).call(iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionAddargannotation(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, argName : Win32cr::Foundation::PSTR, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_addargannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(iface, member, argName, name, value)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionGetmemberargannotation(iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, member : Win32cr::Foundation::PSTR, argName : Win32cr::Foundation::PSTR, name : Win32cr::Foundation::PSTR, value : Win32cr::Foundation::PSTR, value_size : LibC::UIntPtrT*) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_getmemberargannotation", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Int32)).call(iface, member, argName, name, value, value_size)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionEql(one : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, other : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_eql", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Int32)).call(one, other)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionMemberEql(one : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, other : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_member_eql", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Int32)).call(one, other)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInterfacedescriptionPropertyEql(one : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property, other : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_interfacedescription_property_eql", Proc(Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_property, Int32)).call(one, other)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectCreate(path : Win32cr::Foundation::PSTR, isPlaceholder : Int32, callbacks_in : Win32cr::Devices::AllJoyn::Alljoyn_busobject_callbacks*, context_in : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_busobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_create", Proc(Win32cr::Foundation::PSTR, Int32, Win32cr::Devices::AllJoyn::Alljoyn_busobject_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_busobject)).call(path, isPlaceholder, callbacks_in, context_in)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectDestroy(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Nil)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectGetpath(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_getpath", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Foundation::PSTR)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectEmitpropertychanged(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, ifcName : Win32cr::Foundation::PSTR, propName : Win32cr::Foundation::PSTR, val : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, id : UInt32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_emitpropertychanged", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, UInt32, Nil)).call(bus, ifcName, propName, val, id)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectEmitpropertieschanged(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, ifcName : Win32cr::Foundation::PSTR, propNames : Int8**, numProps : LibC::UIntPtrT, id : UInt32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_emitpropertieschanged", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Foundation::PSTR, Int8**, LibC::UIntPtrT, UInt32, Nil)).call(bus, ifcName, propNames, numProps, id)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectGetname(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, buffer : Win32cr::Foundation::PSTR, bufferSz : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_getname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Foundation::PSTR, LibC::UIntPtrT, LibC::UIntPtrT)).call(bus, buffer, bufferSz)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectAddinterface(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_addinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::QStatus)).call(bus, iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectAddmethodhandler(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, handler : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_methodhandler_ptr, context : Void*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_addmethodhandler", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Void*, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(bus, member, Win32cr::LibCBridge.arg(handler, ::Pointer(Void)), context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectAddmethodhandlers(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, entries : Win32cr::Devices::AllJoyn::Alljoyn_busobject_methodentry*, numEntries : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_addmethodhandlers", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_busobject_methodentry*, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(bus, entries, numEntries)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectMethodreplyArgs(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, msg : Win32cr::Devices::AllJoyn::Alljoyn_message, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_methodreply_args", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(bus, msg, args, numArgs)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectMethodreplyErr(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, msg : Win32cr::Devices::AllJoyn::Alljoyn_message, error : Win32cr::Foundation::PSTR, errorMessage : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_methodreply_err", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, msg, error, errorMessage)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectMethodreplyStatus(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, msg : Win32cr::Devices::AllJoyn::Alljoyn_message, status : Win32cr::Devices::AllJoyn::QStatus) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_methodreply_status", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Devices::AllJoyn::QStatus, Win32cr::Devices::AllJoyn::QStatus)).call(bus, msg, status)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectGetbusattachment(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject) : Win32cr::Devices::AllJoyn::Alljoyn_busattachment
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_getbusattachment", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_busattachment)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectSignal(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, destination : Win32cr::Foundation::PSTR, sessionId : UInt32, signal : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, timeToLive : UInt16, flags : UInt8, msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_signal", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, UInt16, UInt8, Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Devices::AllJoyn::QStatus)).call(bus, destination, sessionId, signal, args, numArgs, timeToLive, flags, msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectCancelsessionlessmessageSerial(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, serialNumber : UInt32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_cancelsessionlessmessage_serial", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, UInt32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, serialNumber)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectCancelsessionlessmessage(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, msg : Win32cr::Devices::AllJoyn::Alljoyn_message) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_cancelsessionlessmessage", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_message, Win32cr::Devices::AllJoyn::QStatus)).call(bus, msg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectIssecure(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_issecure", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Int32)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectGetannouncedinterfacenames(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, interfaces : Int8**, numInterfaces : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_getannouncedinterfacenames", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Int8**, LibC::UIntPtrT, LibC::UIntPtrT)).call(bus, interfaces, numInterfaces)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectSetannounceflag(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, isAnnounced : Win32cr::Devices::AllJoyn::Alljoyn_about_announceflag) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_setannounceflag", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::Alljoyn_about_announceflag, Win32cr::Devices::AllJoyn::QStatus)).call(bus, iface, isAnnounced)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusobjectAddinterfaceAnnounced(bus : Win32cr::Devices::AllJoyn::Alljoyn_busobject, iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busobject_addinterface_announced", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::QStatus)).call(bus, iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, service : Win32cr::Foundation::PSTR, path : Win32cr::Foundation::PSTR, sessionId : UInt32) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject)).call(bus, service, path, sessionId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectCreateSecure(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, service : Win32cr::Foundation::PSTR, path : Win32cr::Foundation::PSTR, sessionId : UInt32) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_create_secure", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject)).call(bus, service, path, sessionId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectDestroy(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Nil)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectAddinterface(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_addinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectAddinterfaceByName(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, name : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_addinterface_by_name", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, name)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetchildren(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, children : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject*, numChildren : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getchildren", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject*, LibC::UIntPtrT, LibC::UIntPtrT)).call(proxyObj, children, numChildren)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetchild(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, path : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getchild", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject)).call(proxyObj, path)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectAddchild(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, child : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_addchild", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, child)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectRemovechild(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, path : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_removechild", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, path)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectIntrospectremoteobject(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_introspectremoteobject", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectIntrospectremoteobjectasync(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, callback : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_listener_introspectcb_ptr, context : Void*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_introspectremoteobjectasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Void*, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, Win32cr::LibCBridge.arg(callback, ::Pointer(Void)), context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetproperty(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR, property : Win32cr::Foundation::PSTR, value : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getproperty", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface, property, value)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetpropertyasync(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR, property : Win32cr::Foundation::PSTR, callback : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_listener_getpropertycb_ptr, timeout : UInt32, context : Void*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getpropertyasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Void*, UInt32, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface, property, Win32cr::LibCBridge.arg(callback, ::Pointer(Void)), timeout, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetallproperties(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR, values : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getallproperties", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface, values)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetallpropertiesasync(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR, callback : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_listener_getallpropertiescb_ptr, timeout : UInt32, context : Void*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getallpropertiesasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Void*, UInt32, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface, Win32cr::LibCBridge.arg(callback, ::Pointer(Void)), timeout, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectSetproperty(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR, property : Win32cr::Foundation::PSTR, value : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_setproperty", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface, property, value)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectRegisterpropertieschangedlistener(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR, properties : Int8**, numProperties : LibC::UIntPtrT, callback : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_listener_propertieschanged_ptr, context : Void*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_registerpropertieschangedlistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Int8**, LibC::UIntPtrT, Void*, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface, properties, numProperties, Win32cr::LibCBridge.arg(callback, ::Pointer(Void)), context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectUnregisterpropertieschangedlistener(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR, callback : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_listener_propertieschanged_ptr) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_unregisterpropertieschangedlistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface, Win32cr::LibCBridge.arg(callback, ::Pointer(Void)))
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectSetpropertyasync(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR, property : Win32cr::Foundation::PSTR, value : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, callback : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_listener_setpropertycb_ptr, timeout : UInt32, context : Void*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_setpropertyasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Void*, UInt32, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, iface, property, value, Win32cr::LibCBridge.arg(callback, ::Pointer(Void)), timeout, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectMethodcall(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, ifaceName : Win32cr::Foundation::PSTR, methodName : Win32cr::Foundation::PSTR, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, replyMsg : Win32cr::Devices::AllJoyn::Alljoyn_message, timeout : UInt32, flags : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_methodcall", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::Alljoyn_message, UInt32, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, ifaceName, methodName, args, numArgs, replyMsg, timeout, flags)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectMethodcallMember(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, method : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, replyMsg : Win32cr::Devices::AllJoyn::Alljoyn_message, timeout : UInt32, flags : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_methodcall_member", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::Alljoyn_message, UInt32, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, method, args, numArgs, replyMsg, timeout, flags)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectMethodcallNoreply(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, ifaceName : Win32cr::Foundation::PSTR, methodName : Win32cr::Foundation::PSTR, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, flags : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_methodcall_noreply", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, ifaceName, methodName, args, numArgs, flags)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectMethodcallMemberNoreply(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, method : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, flags : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_methodcall_member_noreply", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, method, args, numArgs, flags)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectMethodcallasync(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, ifaceName : Win32cr::Foundation::PSTR, methodName : Win32cr::Foundation::PSTR, replyFunc : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_replyhandler_ptr, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, context : Void*, timeout : UInt32, flags : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_methodcallasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Void*, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Void*, UInt32, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, ifaceName, methodName, Win32cr::LibCBridge.arg(replyFunc, ::Pointer(Void)), args, numArgs, context, timeout, flags)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectMethodcallasyncMember(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, method : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, replyFunc : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_replyhandler_ptr, args : Win32cr::Devices::AllJoyn::Alljoyn_msgarg, numArgs : LibC::UIntPtrT, context : Void*, timeout : UInt32, flags : UInt8) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_methodcallasync_member", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Void*, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, LibC::UIntPtrT, Void*, UInt32, UInt8, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, method, Win32cr::LibCBridge.arg(replyFunc, ::Pointer(Void)), args, numArgs, context, timeout, flags)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectParsexml(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, xml : Win32cr::Foundation::PSTR, identifier : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_parsexml", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, xml, identifier)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectSecureconnection(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, forceAuth : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_secureconnection", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, forceAuth)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectSecureconnectionasync(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, forceAuth : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_secureconnectionasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(proxyObj, forceAuth)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetinterface(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription)).call(proxyObj, iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetinterfaces(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, ifaces : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription*, numIfaces : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getinterfaces", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription*, LibC::UIntPtrT, LibC::UIntPtrT)).call(proxyObj, ifaces, numIfaces)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetpath(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getpath", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetservicename(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getservicename", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetuniquename(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getuniquename", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectGetsessionid(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_getsessionid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, UInt32)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectImplementsinterface(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, iface : Win32cr::Foundation::PSTR) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_implementsinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Foundation::PSTR, Int32)).call(proxyObj, iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectCopy(source : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_copy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject)).call(source)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectIsvalid(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_isvalid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Int32)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectIssecure(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_issecure", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Int32)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectEnablepropertycaching(proxyObj : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_enablepropertycaching", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Nil)).call(proxyObj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfigurationlistenerCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurationlistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPermissionconfigurationlistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_permissionconfigurationlistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionlistenerCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionlistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionlistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionlistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionportlistenerCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionportlistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSessionportlistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_sessionportlistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutlistenerCreate(callback : Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener_callback*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutlistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener_callback*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener)).call(callback, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutlistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutlistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCreate(applicationName : Win32cr::Foundation::PSTR, allowRemoteMessages : Int32) : Win32cr::Devices::AllJoyn::Alljoyn_busattachment
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_create", Proc(Win32cr::Foundation::PSTR, Int32, Win32cr::Devices::AllJoyn::Alljoyn_busattachment)).call(applicationName, allowRemoteMessages)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCreateConcurrency(applicationName : Win32cr::Foundation::PSTR, allowRemoteMessages : Int32, concurrency : UInt32) : Win32cr::Devices::AllJoyn::Alljoyn_busattachment
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_create_concurrency", Proc(Win32cr::Foundation::PSTR, Int32, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_busattachment)).call(applicationName, allowRemoteMessages, concurrency)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentDestroy(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Nil)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentStart(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_start", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::QStatus)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentStop(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_stop", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::QStatus)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentJoin(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_join", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::QStatus)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetconcurrency(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getconcurrency", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, UInt32)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetconnectspec(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getconnectspec", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentEnableconcurrentcallbacks(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_enableconcurrentcallbacks", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Nil)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCreateinterface(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_createinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription*, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCreateinterfaceSecure(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription*, secPolicy : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_securitypolicy) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_createinterface_secure", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription*, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_securitypolicy, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, iface, secPolicy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentConnect(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, connectSpec : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_connect", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, connectSpec)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRegisterbuslistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, listener : Win32cr::Devices::AllJoyn::Alljoyn_buslistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_registerbuslistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_buslistener, Nil)).call(bus, listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnregisterbuslistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, listener : Win32cr::Devices::AllJoyn::Alljoyn_buslistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unregisterbuslistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_buslistener, Nil)).call(bus, listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentFindadvertisedname(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, namePrefix : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_findadvertisedname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, namePrefix)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentFindadvertisednamebytransport(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, namePrefix : Win32cr::Foundation::PSTR, transports : UInt16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_findadvertisednamebytransport", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt16, Win32cr::Devices::AllJoyn::QStatus)).call(bus, namePrefix, transports)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCancelfindadvertisedname(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, namePrefix : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_cancelfindadvertisedname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, namePrefix)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCancelfindadvertisednamebytransport(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, namePrefix : Win32cr::Foundation::PSTR, transports : UInt16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_cancelfindadvertisednamebytransport", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt16, Win32cr::Devices::AllJoyn::QStatus)).call(bus, namePrefix, transports)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentAdvertisename(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, transports : UInt16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_advertisename", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt16, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, transports)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCanceladvertisename(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, transports : UInt16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_canceladvertisename", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt16, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, transports)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetinterface(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription)).call(bus, name)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentJoinsession(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionHost : Win32cr::Foundation::PSTR, sessionPort : UInt16, listener : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener, sessionId : UInt32*, opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_joinsession", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt16, Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener, UInt32*, Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionHost, sessionPort, listener, sessionId, opts)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentJoinsessionasync(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionHost : Win32cr::Foundation::PSTR, sessionPort : UInt16, listener : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener, opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, callback : Win32cr::Devices::AllJoyn::Alljoyn_busattachment_joinsessioncb_ptr, context : Void*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_joinsessionasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt16, Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener, Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Void*, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionHost, sessionPort, listener, opts, Win32cr::LibCBridge.arg(callback, ::Pointer(Void)), context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRegisterbusobject(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, obj : Win32cr::Devices::AllJoyn::Alljoyn_busobject) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_registerbusobject", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::QStatus)).call(bus, obj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRegisterbusobjectSecure(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, obj : Win32cr::Devices::AllJoyn::Alljoyn_busobject) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_registerbusobject_secure", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_busobject, Win32cr::Devices::AllJoyn::QStatus)).call(bus, obj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnregisterbusobject(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, object : Win32cr::Devices::AllJoyn::Alljoyn_busobject) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unregisterbusobject", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_busobject, Nil)).call(bus, object)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRequestname(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, requestedName : Win32cr::Foundation::PSTR, flags : UInt32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_requestname", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, requestedName, flags)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentReleasename(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_releasename", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentBindsessionport(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionPort : UInt16*, opts : Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, listener : Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_bindsessionport", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, UInt16*, Win32cr::Devices::AllJoyn::Alljoyn_sessionopts, Win32cr::Devices::AllJoyn::Alljoyn_sessionportlistener, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionPort, opts, listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnbindsessionport(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionPort : UInt16) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unbindsessionport", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, UInt16, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionPort)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentEnablepeersecurity(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, authMechanisms : Win32cr::Foundation::PSTR, listener : Win32cr::Devices::AllJoyn::Alljoyn_authlistener, keyStoreFileName : Win32cr::Foundation::PSTR, isShared : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_enablepeersecurity", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_authlistener, Win32cr::Foundation::PSTR, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, authMechanisms, listener, keyStoreFileName, isShared)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentEnablepeersecuritywithpermissionconfigurationlistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, authMechanisms : Win32cr::Foundation::PSTR, authListener : Win32cr::Devices::AllJoyn::Alljoyn_authlistener, keyStoreFileName : Win32cr::Foundation::PSTR, isShared : Int32, permissionConfigurationListener : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_enablepeersecuritywithpermissionconfigurationlistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_authlistener, Win32cr::Foundation::PSTR, Int32, Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurationlistener, Win32cr::Devices::AllJoyn::QStatus)).call(bus, authMechanisms, authListener, keyStoreFileName, isShared, permissionConfigurationListener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentIspeersecurityenabled(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_ispeersecurityenabled", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Int32)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCreateinterfacesfromxml(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, xml : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_createinterfacesfromxml", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, xml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetinterfaces(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, ifaces : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription*, numIfaces : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getinterfaces", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription*, LibC::UIntPtrT, LibC::UIntPtrT)).call(bus, ifaces, numIfaces)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentDeleteinterface(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, iface : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_deleteinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription, Win32cr::Devices::AllJoyn::QStatus)).call(bus, iface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentIsstarted(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_isstarted", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Int32)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentIsstopping(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_isstopping", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Int32)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentIsconnected(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_isconnected", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Int32)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentDisconnect(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, unused : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_disconnect", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, unused)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetdbusproxyobj(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getdbusproxyobj", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetalljoynproxyobj(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getalljoynproxyobj", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetalljoyndebugobj(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getalljoyndebugobj", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetuniquename(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getuniquename", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetglobalguidstring(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getglobalguidstring", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRegistersignalhandler(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, signal_handler : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_signalhandler_ptr, member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, srcPath : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_registersignalhandler", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Void*, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, Win32cr::LibCBridge.arg(signal_handler, ::Pointer(Void)), member, srcPath)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRegistersignalhandlerwithrule(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, signal_handler : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_signalhandler_ptr, member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, matchRule : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_registersignalhandlerwithrule", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Void*, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, Win32cr::LibCBridge.arg(signal_handler, ::Pointer(Void)), member, matchRule)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnregistersignalhandler(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, signal_handler : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_signalhandler_ptr, member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, srcPath : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unregistersignalhandler", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Void*, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, Win32cr::LibCBridge.arg(signal_handler, ::Pointer(Void)), member, srcPath)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnregistersignalhandlerwithrule(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, signal_handler : Win32cr::Devices::AllJoyn::Alljoyn_messagereceiver_signalhandler_ptr, member : Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, matchRule : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unregistersignalhandlerwithrule", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Void*, Win32cr::Devices::AllJoyn::Alljoyn_interfacedescription_member, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, Win32cr::LibCBridge.arg(signal_handler, ::Pointer(Void)), member, matchRule)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnregisterallhandlers(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unregisterallhandlers", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::QStatus)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRegisterkeystorelistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, listener : Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_registerkeystorelistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_keystorelistener, Win32cr::Devices::AllJoyn::QStatus)).call(bus, listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentReloadkeystore(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_reloadkeystore", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::QStatus)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentClearkeystore(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_clearkeystore", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Nil)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentClearkeys(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, guid : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_clearkeys", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, guid)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentSetkeyexpiration(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, guid : Win32cr::Foundation::PSTR, timeout : UInt32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_setkeyexpiration", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, guid, timeout)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetkeyexpiration(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, guid : Win32cr::Foundation::PSTR, timeout : UInt32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getkeyexpiration", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt32*, Win32cr::Devices::AllJoyn::QStatus)).call(bus, guid, timeout)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentAddlogonentry(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, authMechanism : Win32cr::Foundation::PSTR, userName : Win32cr::Foundation::PSTR, password : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_addlogonentry", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, authMechanism, userName, password)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentAddmatch(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, rule : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_addmatch", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, rule)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRemovematch(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, rule : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_removematch", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, rule)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentSetsessionlistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionId : UInt32, listener : Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_setsessionlistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_sessionlistener, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionId, listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentLeavesession(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionId : UInt32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_leavesession", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, UInt32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentSecureconnection(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, forceAuth : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_secureconnection", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, forceAuth)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentSecureconnectionasync(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, forceAuth : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_secureconnectionasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, forceAuth)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRemovesessionmember(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionId : UInt32, memberName : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_removesessionmember", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, UInt32, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionId, memberName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentSetlinktimeout(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionid : UInt32, linkTimeout : UInt32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_setlinktimeout", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, UInt32, UInt32*, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionid, linkTimeout)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentSetlinktimeoutasync(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, sessionid : UInt32, linkTimeout : UInt32, callback : Win32cr::Devices::AllJoyn::Alljoyn_busattachment_setlinktimeoutcb_ptr, context : Void*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_setlinktimeoutasync", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, UInt32, UInt32, Void*, Void*, Win32cr::Devices::AllJoyn::QStatus)).call(bus, sessionid, linkTimeout, Win32cr::LibCBridge.arg(callback, ::Pointer(Void)), context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentNamehasowner(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, hasOwner : Int32*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_namehasowner", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Int32*, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, hasOwner)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetpeerguid(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, guid : Win32cr::Foundation::PSTR, guidSz : LibC::UIntPtrT*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getpeerguid", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::UIntPtrT*, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, guid, guidSz)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentSetdaemondebug(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, module__ : Win32cr::Foundation::PSTR, level : UInt32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_setdaemondebug", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, module__, level)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGettimestamp : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_gettimestamp", Proc(UInt32)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentPing(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, name : Win32cr::Foundation::PSTR, timeout : UInt32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_ping", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::QStatus)).call(bus, name, timeout)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRegisteraboutlistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, aboutListener : Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_registeraboutlistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener, Nil)).call(bus, aboutListener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnregisteraboutlistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, aboutListener : Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unregisteraboutlistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_aboutlistener, Nil)).call(bus, aboutListener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnregisterallaboutlisteners(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unregisterallaboutlisteners", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Nil)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentWhoimplementsInterfaces(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, implementsInterfaces : Int8**, numberInterfaces : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_whoimplements_interfaces", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Int8**, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(bus, implementsInterfaces, numberInterfaces)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentWhoimplementsInterface(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, implementsInterface : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_whoimplements_interface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, implementsInterface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCancelwhoimplementsInterfaces(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, implementsInterfaces : Int8**, numberInterfaces : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_cancelwhoimplements_interfaces", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Int8**, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(bus, implementsInterfaces, numberInterfaces)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentCancelwhoimplementsInterface(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, implementsInterface : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_cancelwhoimplements_interface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(bus, implementsInterface)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentGetpermissionconfigurator(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_getpermissionconfigurator", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_permissionconfigurator)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentRegisterapplicationstatelistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, listener : Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_registerapplicationstatelistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener, Win32cr::Devices::AllJoyn::QStatus)).call(bus, listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentUnregisterapplicationstatelistener(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, listener : Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_unregisterapplicationstatelistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_applicationstatelistener, Win32cr::Devices::AllJoyn::QStatus)).call(bus, listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynBusattachmentDeletedefaultkeystore(applicationName : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_busattachment_deletedefaultkeystore", Proc(Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(applicationName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonobjCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon) : Win32cr::Devices::AllJoyn::Alljoyn_abouticonobj
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticonobj_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_abouticon, Win32cr::Devices::AllJoyn::Alljoyn_abouticonobj)).call(bus, icon)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonobjDestroy(icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticonobj) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticonobj_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticonobj, Nil)).call(icon)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonproxyCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, busName : Win32cr::Foundation::PSTR, sessionId : UInt32) : Win32cr::Devices::AllJoyn::Alljoyn_abouticonproxy
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticonproxy_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_abouticonproxy)).call(bus, busName, sessionId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonproxyDestroy(proxy : Win32cr::Devices::AllJoyn::Alljoyn_abouticonproxy) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticonproxy_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticonproxy, Nil)).call(proxy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonproxyGeticon(proxy : Win32cr::Devices::AllJoyn::Alljoyn_abouticonproxy, icon : Win32cr::Devices::AllJoyn::Alljoyn_abouticon) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticonproxy_geticon", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticonproxy, Win32cr::Devices::AllJoyn::Alljoyn_abouticon, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, icon)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAbouticonproxyGetversion(proxy : Win32cr::Devices::AllJoyn::Alljoyn_abouticonproxy, version : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_abouticonproxy_getversion", Proc(Win32cr::Devices::AllJoyn::Alljoyn_abouticonproxy, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, version)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdatalistenerCreate(callbacks : Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener_callbacks*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdatalistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener_callbacks*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener)).call(callbacks, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutdatalistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutdatalistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, isAnnounced : Win32cr::Devices::AllJoyn::Alljoyn_about_announceflag) : Win32cr::Devices::AllJoyn::Alljoyn_aboutobj
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobj_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_about_announceflag, Win32cr::Devices::AllJoyn::Alljoyn_aboutobj)).call(bus, isAnnounced)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjDestroy(obj : Win32cr::Devices::AllJoyn::Alljoyn_aboutobj) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobj_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobj, Nil)).call(obj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjAnnounce(obj : Win32cr::Devices::AllJoyn::Alljoyn_aboutobj, sessionPort : UInt16, aboutData : Win32cr::Devices::AllJoyn::Alljoyn_aboutdata) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobj_announce", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobj, UInt16, Win32cr::Devices::AllJoyn::Alljoyn_aboutdata, Win32cr::Devices::AllJoyn::QStatus)).call(obj, sessionPort, aboutData)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjAnnounceUsingDatalistener(obj : Win32cr::Devices::AllJoyn::Alljoyn_aboutobj, sessionPort : UInt16, aboutListener : Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobj_announce_using_datalistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobj, UInt16, Win32cr::Devices::AllJoyn::Alljoyn_aboutdatalistener, Win32cr::Devices::AllJoyn::QStatus)).call(obj, sessionPort, aboutListener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjUnannounce(obj : Win32cr::Devices::AllJoyn::Alljoyn_aboutobj) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobj_unannounce", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobj, Win32cr::Devices::AllJoyn::QStatus)).call(obj)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionCreate : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionCreateFull(arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_create_full", Proc(Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription)).call(arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionCreatefrommsgarg(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, arg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_createfrommsgarg", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(description, arg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionDestroy(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Nil)).call(description)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionGetpaths(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, paths : Int8**, numPaths : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_getpaths", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Int8**, LibC::UIntPtrT, LibC::UIntPtrT)).call(description, paths, numPaths)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionGetinterfaces(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, path : Win32cr::Foundation::PSTR, interfaces : Int8**, numInterfaces : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_getinterfaces", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Win32cr::Foundation::PSTR, Int8**, LibC::UIntPtrT, LibC::UIntPtrT)).call(description, path, interfaces, numInterfaces)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionGetinterfacepaths(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, interfaceName : Win32cr::Foundation::PSTR, paths : Int8**, numPaths : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_getinterfacepaths", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Win32cr::Foundation::PSTR, Int8**, LibC::UIntPtrT, LibC::UIntPtrT)).call(description, interfaceName, paths, numPaths)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionClear(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_clear", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Nil)).call(description)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionHaspath(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, path : Win32cr::Foundation::PSTR) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_haspath", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Win32cr::Foundation::PSTR, UInt8)).call(description, path)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionHasinterface(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, interfaceName : Win32cr::Foundation::PSTR) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_hasinterface", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Win32cr::Foundation::PSTR, UInt8)).call(description, interfaceName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionHasinterfaceatpath(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, path : Win32cr::Foundation::PSTR, interfaceName : Win32cr::Foundation::PSTR) : UInt8
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_hasinterfaceatpath", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt8)).call(description, path, interfaceName)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutobjectdescriptionGetmsgarg(description : Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, msgArg : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutobjectdescription_getmsgarg", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutobjectdescription, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(description, msgArg)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutproxyCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, busName : Win32cr::Foundation::PSTR, sessionId : UInt32) : Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutproxy_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy)).call(bus, busName, sessionId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutproxyDestroy(proxy : Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutproxy_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy, Nil)).call(proxy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutproxyGetobjectdescription(proxy : Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy, objectDesc : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutproxy_getobjectdescription", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, objectDesc)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutproxyGetaboutdata(proxy : Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy, language : Win32cr::Foundation::PSTR, data : Win32cr::Devices::AllJoyn::Alljoyn_msgarg) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutproxy_getaboutdata", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_msgarg, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, language, data)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAboutproxyGetversion(proxy : Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy, version : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_aboutproxy_getversion", Proc(Win32cr::Devices::AllJoyn::Alljoyn_aboutproxy, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, version)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPinglistenerCreate(callback : Win32cr::Devices::AllJoyn::Alljoyn_pinglistener_callback*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_pinglistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_pinglistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_pinglistener_callback*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_pinglistener)).call(callback, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPinglistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_pinglistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_pinglistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_pinglistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment) : Win32cr::Devices::AllJoyn::Alljoyn_autopinger
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Win32cr::Devices::AllJoyn::Alljoyn_autopinger)).call(bus)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerDestroy(autopinger : Win32cr::Devices::AllJoyn::Alljoyn_autopinger) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_autopinger, Nil)).call(autopinger)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerPause(autopinger : Win32cr::Devices::AllJoyn::Alljoyn_autopinger) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_pause", Proc(Win32cr::Devices::AllJoyn::Alljoyn_autopinger, Nil)).call(autopinger)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerResume(autopinger : Win32cr::Devices::AllJoyn::Alljoyn_autopinger) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_resume", Proc(Win32cr::Devices::AllJoyn::Alljoyn_autopinger, Nil)).call(autopinger)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerAddpinggroup(autopinger : Win32cr::Devices::AllJoyn::Alljoyn_autopinger, group : Win32cr::Foundation::PSTR, listener : Win32cr::Devices::AllJoyn::Alljoyn_pinglistener, pinginterval : UInt32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_addpinggroup", Proc(Win32cr::Devices::AllJoyn::Alljoyn_autopinger, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_pinglistener, UInt32, Nil)).call(autopinger, group, listener, pinginterval)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerRemovepinggroup(autopinger : Win32cr::Devices::AllJoyn::Alljoyn_autopinger, group : Win32cr::Foundation::PSTR) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_removepinggroup", Proc(Win32cr::Devices::AllJoyn::Alljoyn_autopinger, Win32cr::Foundation::PSTR, Nil)).call(autopinger, group)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerSetpinginterval(autopinger : Win32cr::Devices::AllJoyn::Alljoyn_autopinger, group : Win32cr::Foundation::PSTR, pinginterval : UInt32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_setpinginterval", Proc(Win32cr::Devices::AllJoyn::Alljoyn_autopinger, Win32cr::Foundation::PSTR, UInt32, Win32cr::Devices::AllJoyn::QStatus)).call(autopinger, group, pinginterval)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerAdddestination(autopinger : Win32cr::Devices::AllJoyn::Alljoyn_autopinger, group : Win32cr::Foundation::PSTR, destination : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_adddestination", Proc(Win32cr::Devices::AllJoyn::Alljoyn_autopinger, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(autopinger, group, destination)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynAutopingerRemovedestination(autopinger : Win32cr::Devices::AllJoyn::Alljoyn_autopinger, group : Win32cr::Foundation::PSTR, destination : Win32cr::Foundation::PSTR, removeall : Int32) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_autopinger_removedestination", Proc(Win32cr::Devices::AllJoyn::Alljoyn_autopinger, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Int32, Win32cr::Devices::AllJoyn::QStatus)).call(autopinger, group, destination, removeall)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynGetversion : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_getversion", Proc(Win32cr::Foundation::PSTR)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynGetbuildinfo : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_getbuildinfo", Proc(Win32cr::Foundation::PSTR)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynGetnumericversion : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_getnumericversion", Proc(UInt32)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynInit : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_init", Proc(Win32cr::Devices::AllJoyn::QStatus)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynShutdown : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_shutdown", Proc(Win32cr::Devices::AllJoyn::QStatus)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynRouterinit : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_routerinit", Proc(Win32cr::Devices::AllJoyn::QStatus)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynRouterinitwithconfig(configXml : Int8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_routerinitwithconfig", Proc(Int8*, Win32cr::Devices::AllJoyn::QStatus)).call(configXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynRoutershutdown : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_routershutdown", Proc(Win32cr::Devices::AllJoyn::QStatus)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectRefCreate(proxy : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_ref_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref)).call(proxy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectRefGet(ref : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_ref_get", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject)).call(ref)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectRefIncref(ref : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_ref_incref", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref, Nil)).call(ref)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynProxybusobjectRefDecref(ref : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_proxybusobject_ref_decref", Proc(Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref, Nil)).call(ref)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverlistenerCreate(callback : Win32cr::Devices::AllJoyn::Alljoyn_observerlistener_callback*, context : Void*) : Win32cr::Devices::AllJoyn::Alljoyn_observerlistener
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observerlistener_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observerlistener_callback*, Void*, Win32cr::Devices::AllJoyn::Alljoyn_observerlistener)).call(callback, context)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverlistenerDestroy(listener : Win32cr::Devices::AllJoyn::Alljoyn_observerlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observerlistener_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observerlistener, Nil)).call(listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, mandatoryInterfaces : Int8**, numMandatoryInterfaces : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::Alljoyn_observer
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observer_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Int8**, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::Alljoyn_observer)).call(bus, mandatoryInterfaces, numMandatoryInterfaces)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverDestroy(observer : Win32cr::Devices::AllJoyn::Alljoyn_observer) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observer_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observer, Nil)).call(observer)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverRegisterlistener(observer : Win32cr::Devices::AllJoyn::Alljoyn_observer, listener : Win32cr::Devices::AllJoyn::Alljoyn_observerlistener, triggerOnExisting : Int32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observer_registerlistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observer, Win32cr::Devices::AllJoyn::Alljoyn_observerlistener, Int32, Nil)).call(observer, listener, triggerOnExisting)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverUnregisterlistener(observer : Win32cr::Devices::AllJoyn::Alljoyn_observer, listener : Win32cr::Devices::AllJoyn::Alljoyn_observerlistener) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observer_unregisterlistener", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observer, Win32cr::Devices::AllJoyn::Alljoyn_observerlistener, Nil)).call(observer, listener)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverUnregisteralllisteners(observer : Win32cr::Devices::AllJoyn::Alljoyn_observer) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observer_unregisteralllisteners", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observer, Nil)).call(observer)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverGet(observer : Win32cr::Devices::AllJoyn::Alljoyn_observer, uniqueBusName : Win32cr::Foundation::PSTR, objectPath : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observer_get", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observer, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref)).call(observer, uniqueBusName, objectPath)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverGetfirst(observer : Win32cr::Devices::AllJoyn::Alljoyn_observer) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observer_getfirst", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observer, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref)).call(observer)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynObserverGetnext(observer : Win32cr::Devices::AllJoyn::Alljoyn_observer, proxyref : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref) : Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_observer_getnext", Proc(Win32cr::Devices::AllJoyn::Alljoyn_observer, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref, Win32cr::Devices::AllJoyn::Alljoyn_proxybusobject_ref)).call(observer, proxyref)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynPasswordmanagerSetcredentials(authMechanism : Win32cr::Foundation::PSTR, password : Win32cr::Foundation::PSTR) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_passwordmanager_setcredentials", Proc(Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, Win32cr::Devices::AllJoyn::QStatus)).call(authMechanism, password)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyGetpermissionmanagementsessionport : UInt16
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_getpermissionmanagementsessionport", Proc(UInt16)).call()
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyCreate(bus : Win32cr::Devices::AllJoyn::Alljoyn_busattachment, appBusName : Int8*, sessionId : UInt32) : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_create", Proc(Win32cr::Devices::AllJoyn::Alljoyn_busattachment, Int8*, UInt32, Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy)).call(bus, appBusName, sessionId)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyDestroy(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_destroy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Nil)).call(proxy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyClaim(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, caKey : Int8*, identityCertificateChain : Int8*, groupId : UInt8*, groupSize : LibC::UIntPtrT, groupAuthority : Int8*, manifestsXmls : Int8**, manifestsCount : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_claim", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Int8*, Int8*, UInt8*, LibC::UIntPtrT, Int8*, Int8**, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, caKey, identityCertificateChain, groupId, groupSize, groupAuthority, manifestsXmls, manifestsCount)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyGetmanifesttemplate(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, manifestTemplateXml : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_getmanifesttemplate", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, manifestTemplateXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyManifesttemplateDestroy(manifestTemplateXml : Int8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_manifesttemplate_destroy", Proc(Int8*, Nil)).call(manifestTemplateXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyGetapplicationstate(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, applicationState : Win32cr::Devices::AllJoyn::Alljoyn_applicationstate*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_getapplicationstate", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Win32cr::Devices::AllJoyn::Alljoyn_applicationstate*, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, applicationState)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyGetclaimcapabilities(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, capabilities : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_getclaimcapabilities", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, capabilities)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyGetclaimcapabilitiesadditionalinfo(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, additionalInfo : UInt16*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_getclaimcapabilitiesadditionalinfo", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, UInt16*, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, additionalInfo)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyGetpolicy(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, policyXml : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_getpolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, policyXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyGetdefaultpolicy(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, policyXml : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_getdefaultpolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, policyXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyPolicyDestroy(policyXml : Int8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_policy_destroy", Proc(Int8*, Nil)).call(policyXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyUpdatepolicy(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, policyXml : Int8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_updatepolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Int8*, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, policyXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyUpdateidentity(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, identityCertificateChain : Int8*, manifestsXmls : Int8**, manifestsCount : LibC::UIntPtrT) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_updateidentity", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Int8*, Int8**, LibC::UIntPtrT, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, identityCertificateChain, manifestsXmls, manifestsCount)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyInstallmembership(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, membershipCertificateChain : Int8*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_installmembership", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Int8*, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, membershipCertificateChain)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyReset(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_reset", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Win32cr::Devices::AllJoyn::QStatus)).call(proxy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyResetpolicy(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_resetpolicy", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Win32cr::Devices::AllJoyn::QStatus)).call(proxy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyStartmanagement(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_startmanagement", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Win32cr::Devices::AllJoyn::QStatus)).call(proxy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyEndmanagement(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_endmanagement", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Win32cr::Devices::AllJoyn::QStatus)).call(proxy)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyGeteccpublickey(proxy : Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, eccPublicKey : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_geteccpublickey", Proc(Win32cr::Devices::AllJoyn::Alljoyn_securityapplicationproxy, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(proxy, eccPublicKey)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyEccpublickeyDestroy(eccPublicKey : Int8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_eccpublickey_destroy", Proc(Int8*, Nil)).call(eccPublicKey)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxySignmanifest(unsignedManifestXml : Int8*, identityCertificatePem : Int8*, signingPrivateKeyPem : Int8*, signedManifestXml : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_signmanifest", Proc(Int8*, Int8*, Int8*, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(unsignedManifestXml, identityCertificatePem, signingPrivateKeyPem, signedManifestXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyManifestDestroy(signedManifestXml : Int8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_manifest_destroy", Proc(Int8*, Nil)).call(signedManifestXml)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyComputemanifestdigest(unsignedManifestXml : Int8*, identityCertificatePem : Int8*, digest : UInt8**, digestSize : LibC::UIntPtrT*) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_computemanifestdigest", Proc(Int8*, Int8*, UInt8**, LibC::UIntPtrT*, Win32cr::Devices::AllJoyn::QStatus)).call(unsignedManifestXml, identityCertificatePem, digest, digestSize)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxyDigestDestroy(digest : UInt8*) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_digest_destroy", Proc(UInt8*, Nil)).call(digest)
    {% end %}
  end

  # Loaded from `msajapi.dll` at runtime: there is no import library for it.
  def alljoynSecurityapplicationproxySetmanifestsignature(unsignedManifestXml : Int8*, identityCertificatePem : Int8*, signature : UInt8*, signatureSize : LibC::UIntPtrT, signedManifestXml : Int8**) : Win32cr::Devices::AllJoyn::QStatus
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.proc("msajapi.dll", "alljoyn_securityapplicationproxy_setmanifestsignature", Proc(Int8*, Int8*, UInt8*, LibC::UIntPtrT, Int8**, Win32cr::Devices::AllJoyn::QStatus)).call(unsignedManifestXml, identityCertificatePem, signature, signatureSize, signedManifestXml)
    {% end %}
  end

  {% if !flag?(:docs) %}
  lib C
    # AllJoynConnectToBus is loaded from msajapi.dll at runtime; there is no import library.

    # AllJoynCloseBusHandle is loaded from msajapi.dll at runtime; there is no import library.

    # AllJoynSendToBus is loaded from msajapi.dll at runtime; there is no import library.

    # AllJoynReceiveFromBus is loaded from msajapi.dll at runtime; there is no import library.

    # AllJoynEventSelect is loaded from msajapi.dll at runtime; there is no import library.

    # AllJoynEnumEvents is loaded from msajapi.dll at runtime; there is no import library.

    # AllJoynCreateBus is loaded from msajapi.dll at runtime; there is no import library.

    # AllJoynAcceptBusConnection is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_unity_deferred_callbacks_process is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_unity_set_deferred_callback_mainthread_only is loaded from msajapi.dll at runtime; there is no import library.

    # QCC_StatusText is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_create_and_set is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_array_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_array_element is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_copy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_clone is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_equal is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_array_set is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_array_get is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_tostring is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_array_tostring is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_signature is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_array_signature is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_hassignature is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_getdictelement is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_gettype is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_clear is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_stabilize is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_array_set_offset is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_and_stabilize is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_uint8 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_bool is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_int16 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_uint16 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_int32 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_uint32 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_int64 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_uint64 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_double is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_string is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_objectpath is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_signature is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_uint8 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_bool is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_int16 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_uint16 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_int32 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_uint32 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_int64 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_uint64 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_double is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_string is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_objectpath is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_signature is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_variant is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_uint8_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_bool_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_int16_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_uint16_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_int32_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_uint32_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_int64_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_uint64_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_double_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_string_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_objectpath_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_set_signature_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_uint8_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_bool_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_int16_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_uint16_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_int32_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_uint32_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_int64_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_uint64_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_double_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_variant_array is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_array_numberofelements is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_array_element is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_get_array_elementsignature is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_getkey is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_getvalue is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_setdictentry is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_setstruct is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_getnummembers is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_msgarg_getmember is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_create_empty is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_create_full is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_createfromxml is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_isvalid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_createfrommsgarg is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setappid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setappid_fromstring is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getappid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setdefaultlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getdefaultlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setdevicename is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getdevicename is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setdeviceid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getdeviceid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setappname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getappname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setmanufacturer is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getmanufacturer is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setmodelnumber is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getmodelnumber is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setsupportedlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getsupportedlanguages is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setdescription is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getdescription is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setdateofmanufacture is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getdateofmanufacture is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setsoftwareversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getsoftwareversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getajsoftwareversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_sethardwareversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_gethardwareversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setsupporturl is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getsupporturl is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_setfield is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getfield is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getfields is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getaboutdata is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getannouncedaboutdata is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_isfieldrequired is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_isfieldannounced is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_isfieldlocalized is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdata_getfieldsignature is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticon_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticon_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticon_getcontent is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticon_setcontent is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticon_geturl is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticon_seturl is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticon_clear is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticon_setcontent_frommsgarg is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getdefaultclaimcapabilities is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getapplicationstate is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_setapplicationstate is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getpublickey is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_publickey_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getmanifesttemplate is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_manifesttemplate_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_setmanifesttemplatefromxml is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getclaimcapabilities is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_setclaimcapabilities is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getclaimcapabilitiesadditionalinfo is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_setclaimcapabilitiesadditionalinfo is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_reset is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_claim is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_updateidentity is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getidentity is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_certificatechain_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getmanifests is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_manifestarray_cleanup is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_installmanifests is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getidentitycertificateid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_certificateid_cleanup is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_updatepolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getpolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getdefaultpolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_policy_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_resetpolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_getmembershipsummaries is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_certificateidarray_cleanup is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_installmembership is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_removemembership is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_startmanagement is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurator_endmanagement is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_applicationstatelistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_applicationstatelistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_keystorelistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_keystorelistener_with_synchronization_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_keystorelistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_keystorelistener_putkeys is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_keystorelistener_getkeys is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_get_traffic is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_set_traffic is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_get_multipoint is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_set_multipoint is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_get_proximity is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_set_proximity is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_get_transports is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_set_transports is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_iscompatible is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionopts_cmp is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_isbroadcastsignal is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_isglobalbroadcast is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_issessionless is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getflags is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_isexpired is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_isunreliable is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_isencrypted is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getauthmechanism is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_gettype is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getargs is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getarg is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_parseargs is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getcallserial is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getsignature is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getobjectpath is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getmembername is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getreplyserial is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getsender is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getreceiveendpointname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getdestination is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getcompressiontoken is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_getsessionid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_geterrorname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_tostring is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_description is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_gettimestamp is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_eql is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_message_setendianess is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_authlistener_requestcredentialsresponse is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_authlistener_verifycredentialsresponse is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_authlistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_authlistenerasync_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_authlistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_authlistenerasync_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_authlistener_setsharedsecret is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_isset is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_setpassword is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_setusername is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_setcertchain is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_setprivatekey is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_setlogonentry is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_setexpiration is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_getpassword is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_getusername is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_getcertchain is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_getprivateKey is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_getlogonentry is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_getexpiration is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_credentials_clear is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_buslistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_buslistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_member_getannotationscount is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_member_getannotationatindex is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_member_getannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_member_getargannotationscount is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_member_getargannotationatindex is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_member_getargannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_property_getannotationscount is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_property_getannotationatindex is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_property_getannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_activate is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_addannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getannotationscount is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getannotationatindex is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getmember is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_addmember is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_addmemberannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getmemberannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getmembers is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_hasmember is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_addmethod is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getmethod is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_addsignal is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getsignal is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getproperty is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getproperties is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_addproperty is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_addpropertyannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getpropertyannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_hasproperty is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_hasproperties is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_introspect is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_issecure is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getsecuritypolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setdescriptionlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getdescriptionlanguages is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getdescriptionlanguages2 is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setdescription is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setdescriptionforlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getdescriptionforlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setmemberdescription is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setmemberdescriptionforlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getmemberdescriptionforlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setargdescription is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setargdescriptionforlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getargdescriptionforlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setpropertydescription is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setpropertydescriptionforlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getpropertydescriptionforlanguage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_setdescriptiontranslationcallback is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getdescriptiontranslationcallback is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_hasdescription is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_addargannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_getmemberargannotation is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_eql is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_member_eql is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_interfacedescription_property_eql is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_getpath is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_emitpropertychanged is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_emitpropertieschanged is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_getname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_addinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_addmethodhandler is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_addmethodhandlers is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_methodreply_args is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_methodreply_err is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_methodreply_status is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_getbusattachment is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_signal is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_cancelsessionlessmessage_serial is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_cancelsessionlessmessage is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_issecure is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_getannouncedinterfacenames is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_setannounceflag is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busobject_addinterface_announced is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_create_secure is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_addinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_addinterface_by_name is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getchildren is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getchild is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_addchild is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_removechild is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_introspectremoteobject is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_introspectremoteobjectasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getproperty is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getpropertyasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getallproperties is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getallpropertiesasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_setproperty is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_registerpropertieschangedlistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_unregisterpropertieschangedlistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_setpropertyasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_methodcall is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_methodcall_member is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_methodcall_noreply is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_methodcall_member_noreply is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_methodcallasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_methodcallasync_member is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_parsexml is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_secureconnection is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_secureconnectionasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getinterfaces is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getpath is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getservicename is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getuniquename is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_getsessionid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_implementsinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_copy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_isvalid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_issecure is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_enablepropertycaching is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurationlistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_permissionconfigurationlistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionlistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionlistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionportlistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_sessionportlistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutlistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutlistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_create_concurrency is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_start is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_stop is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_join is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getconcurrency is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getconnectspec is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_enableconcurrentcallbacks is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_createinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_createinterface_secure is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_connect is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_registerbuslistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unregisterbuslistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_findadvertisedname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_findadvertisednamebytransport is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_cancelfindadvertisedname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_cancelfindadvertisednamebytransport is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_advertisename is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_canceladvertisename is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_joinsession is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_joinsessionasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_registerbusobject is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_registerbusobject_secure is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unregisterbusobject is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_requestname is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_releasename is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_bindsessionport is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unbindsessionport is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_enablepeersecurity is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_enablepeersecuritywithpermissionconfigurationlistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_ispeersecurityenabled is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_createinterfacesfromxml is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getinterfaces is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_deleteinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_isstarted is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_isstopping is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_isconnected is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_disconnect is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getdbusproxyobj is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getalljoynproxyobj is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getalljoyndebugobj is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getuniquename is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getglobalguidstring is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_registersignalhandler is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_registersignalhandlerwithrule is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unregistersignalhandler is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unregistersignalhandlerwithrule is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unregisterallhandlers is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_registerkeystorelistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_reloadkeystore is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_clearkeystore is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_clearkeys is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_setkeyexpiration is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getkeyexpiration is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_addlogonentry is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_addmatch is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_removematch is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_setsessionlistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_leavesession is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_secureconnection is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_secureconnectionasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_removesessionmember is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_setlinktimeout is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_setlinktimeoutasync is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_namehasowner is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getpeerguid is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_setdaemondebug is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_gettimestamp is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_ping is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_registeraboutlistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unregisteraboutlistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unregisterallaboutlisteners is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_whoimplements_interfaces is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_whoimplements_interface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_cancelwhoimplements_interfaces is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_cancelwhoimplements_interface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_getpermissionconfigurator is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_registerapplicationstatelistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_unregisterapplicationstatelistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_busattachment_deletedefaultkeystore is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticonobj_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticonobj_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticonproxy_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticonproxy_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticonproxy_geticon is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_abouticonproxy_getversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdatalistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutdatalistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobj_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobj_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobj_announce is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobj_announce_using_datalistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobj_unannounce is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_create_full is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_createfrommsgarg is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_getpaths is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_getinterfaces is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_getinterfacepaths is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_clear is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_haspath is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_hasinterface is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_hasinterfaceatpath is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutobjectdescription_getmsgarg is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutproxy_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutproxy_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutproxy_getobjectdescription is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutproxy_getaboutdata is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_aboutproxy_getversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_pinglistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_pinglistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_pause is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_resume is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_addpinggroup is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_removepinggroup is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_setpinginterval is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_adddestination is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_autopinger_removedestination is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_getversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_getbuildinfo is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_getnumericversion is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_init is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_shutdown is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_routerinit is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_routerinitwithconfig is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_routershutdown is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_ref_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_ref_get is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_ref_incref is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_proxybusobject_ref_decref is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observerlistener_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observerlistener_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observer_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observer_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observer_registerlistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observer_unregisterlistener is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observer_unregisteralllisteners is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observer_get is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observer_getfirst is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_observer_getnext is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_passwordmanager_setcredentials is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_getpermissionmanagementsessionport is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_create is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_claim is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_getmanifesttemplate is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_manifesttemplate_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_getapplicationstate is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_getclaimcapabilities is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_getclaimcapabilitiesadditionalinfo is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_getpolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_getdefaultpolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_policy_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_updatepolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_updateidentity is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_installmembership is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_reset is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_resetpolicy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_startmanagement is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_endmanagement is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_geteccpublickey is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_eccpublickey_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_signmanifest is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_manifest_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_computemanifestdigest is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_digest_destroy is loaded from msajapi.dll at runtime; there is no import library.

    # alljoyn_securityapplicationproxy_setmanifestsignature is loaded from msajapi.dll at runtime; there is no import library.

  end
  {% end %}
end