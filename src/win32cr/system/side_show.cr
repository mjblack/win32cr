require "./../foundation.cr"
require "./com.cr"
require "./../ui/windows_and_messaging.cr"
require "./com/structured_storage.cr"

module Win32cr::System::SideShow
  extend self
  SIDESHOW_ENDPOINT_SIMPLE_CONTENT_FORMAT = LibC::GUID.new(0xa9a5353f_u32, 0x2d4b_u16, 0x47ce_u16, StaticArray[0x93_u8, 0xee_u8, 0x75_u8, 0x9f_u8, 0x3a_u8, 0x7d_u8, 0xda_u8, 0x4f_u8])
  SIDESHOW_ENDPOINT_ICAL = LibC::GUID.new(0x4dff36b5_u32, 0x9dde_u16, 0x4f76_u16, StaticArray[0x9a_u8, 0x2a_u8, 0x96_u8, 0x43_u8, 0x50_u8, 0x47_u8, 0x6_u8, 0x3d_u8])
  SIDESHOW_CAPABILITY_DEVICE_PROPERTIES = LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8])
  SIDESHOW_CAPABILITY_DEVICE_ID = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 1_u32)
  SIDESHOW_CAPABILITY_SCREEN_TYPE = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 2_u32)
  SIDESHOW_CAPABILITY_SCREEN_WIDTH = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 3_u32)
  SIDESHOW_CAPABILITY_SCREEN_HEIGHT = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 4_u32)
  SIDESHOW_CAPABILITY_COLOR_DEPTH = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 5_u32)
  SIDESHOW_CAPABILITY_COLOR_TYPE = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 6_u32)
  SIDESHOW_CAPABILITY_DATA_CACHE = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 7_u32)
  SIDESHOW_CAPABILITY_SUPPORTED_LANGUAGES = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 8_u32)
  SIDESHOW_CAPABILITY_CURRENT_LANGUAGE = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 9_u32)
  SIDESHOW_CAPABILITY_SUPPORTED_THEMES = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 10_u32)
  SIDESHOW_CAPABILITY_SUPPORTED_IMAGE_FORMATS = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 14_u32)
  SIDESHOW_CAPABILITY_CLIENT_AREA_WIDTH = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 15_u32)
  SIDESHOW_CAPABILITY_CLIENT_AREA_HEIGHT = Win32cr::Foundation::PROPERTYKEY.new(LibC::GUID.new(0x8abc88a8_u32, 0x857b_u16, 0x4ad7_u16, StaticArray[0xa3_u8, 0x5a_u8, 0xb5_u8, 0x94_u8, 0x2f_u8, 0x49_u8, 0x2b_u8, 0x99_u8]), 16_u32)
  GUID_DEVINTERFACE_SIDESHOW = LibC::GUID.new(0x152e5811_u32, 0xfeb9_u16, 0x4b00_u16, StaticArray[0x90_u8, 0xf4_u8, 0xd3_u8, 0x29_u8, 0x47_u8, 0xae_u8, 0x16_u8, 0x81_u8])
  SIDESHOW_CONTENT_MISSING_EVENT = LibC::GUID.new(0x5007fba8_u32, 0xd313_u16, 0x439f_u16, StaticArray[0xbe_u8, 0xa2_u8, 0xa5_u8, 0x2_u8, 0x1_u8, 0xd3_u8, 0xe9_u8, 0xa8_u8])
  SIDESHOW_APPLICATION_EVENT = LibC::GUID.new(0x4cb572fa_u32, 0x1d3b_u16, 0x49b3_u16, StaticArray[0xa1_u8, 0x7a_u8, 0x2e_u8, 0x6b_u8, 0xff_u8, 0x5_u8, 0x28_u8, 0x54_u8])
  SIDESHOW_USER_CHANGE_REQUEST_EVENT = LibC::GUID.new(0x5009673c_u32, 0x3f7d_u16, 0x4c7e_u16, StaticArray[0x99_u8, 0x71_u8, 0xea_u8, 0xa2_u8, 0xe9_u8, 0x1f_u8, 0x15_u8, 0x75_u8])
  SIDESHOW_NEW_EVENT_DATA_AVAILABLE = LibC::GUID.new(0x57813854_u32, 0x2fc1_u16, 0x411c_u16, StaticArray[0xa5_u8, 0x9f_u8, 0xf2_u8, 0x49_u8, 0x27_u8, 0x60_u8, 0x88_u8, 0x4_u8])
  CONTENT_ID_GLANCE = 0_u32
  SIDESHOW_EVENTID_APPLICATION_ENTER = 4294901760_u32
  SIDESHOW_EVENTID_APPLICATION_EXIT = 4294901761_u32
  CONTENT_ID_HOME = 1_u32
  VERSION_1_WINDOWS_7 = 0_u32

  CLSID_SideShowSession = LibC::GUID.new(0xe20543b9_u32, 0xf785_u16, 0x4ea2_u16, StaticArray[0x98_u8, 0x1e_u8, 0xc4_u8, 0xff_u8, 0xa7_u8, 0x6b_u8, 0xbc_u8, 0x7c_u8])

  CLSID_SideShowNotification = LibC::GUID.new(0xce3e86f_u32, 0xd5cd_u16, 0x4525_u16, StaticArray[0xa7_u8, 0x66_u8, 0x1a_u8, 0xba_u8, 0xb1_u8, 0xa7_u8, 0x52_u8, 0xf5_u8])

  CLSID_SideShowKeyCollection = LibC::GUID.new(0xdfbbdbf8_u32, 0x18de_u16, 0x49b8_u16, StaticArray[0x83_u8, 0xdc_u8, 0xeb_u8, 0xc7_u8, 0x27_u8, 0xc6_u8, 0x2d_u8, 0x94_u8])

  CLSID_SideShowPropVariantCollection = LibC::GUID.new(0xe640f415_u32, 0x539e_u16, 0x4923_u16, StaticArray[0x96_u8, 0xcd_u8, 0x5f_u8, 0x9_u8, 0x3b_u8, 0xc2_u8, 0x50_u8, 0xcd_u8])

  enum SIDESHOW_SCREEN_TYPE
    SIDESHOW_SCREEN_TYPE_BITMAP = 0_i32
    SIDESHOW_SCREEN_TYPE_TEXT = 1_i32
  end
  enum SIDESHOW_COLOR_TYPE
    SIDESHOW_COLOR_TYPE_COLOR = 0_i32
    SIDESHOW_COLOR_TYPE_GREYSCALE = 1_i32
    SIDESHOW_COLOR_TYPE_BLACK_AND_WHITE = 2_i32
  end
  enum SCF_EVENT_IDS
    SCF_EVENT_NAVIGATION = 1_i32
    SCF_EVENT_MENUACTION = 2_i32
    SCF_EVENT_CONTEXTMENU = 3_i32
  end
  enum SCF_BUTTON_IDS
    SCF_BUTTON_MENU = 1_i32
    SCF_BUTTON_SELECT = 2_i32
    SCF_BUTTON_UP = 3_i32
    SCF_BUTTON_DOWN = 4_i32
    SCF_BUTTON_LEFT = 5_i32
    SCF_BUTTON_RIGHT = 6_i32
    SCF_BUTTON_PLAY = 7_i32
    SCF_BUTTON_PAUSE = 8_i32
    SCF_BUTTON_FASTFORWARD = 9_i32
    SCF_BUTTON_REWIND = 10_i32
    SCF_BUTTON_STOP = 11_i32
    SCF_BUTTON_BACK = 65280_i32
  end

  @[Extern]
  struct SCF_EVENT_HEADER
    property previous_page : UInt32
    property target_page : UInt32
    def initialize(@previous_page : UInt32, @target_page : UInt32)
    end
  end

  @[Extern]
  struct SCF_NAVIGATION_EVENT
    property previous_page : UInt32
    property target_page : UInt32
    property button : UInt32
    def initialize(@previous_page : UInt32, @target_page : UInt32, @button : UInt32)
    end
  end

  @[Extern]
  struct SCF_MENUACTION_EVENT
    property previous_page : UInt32
    property target_page : UInt32
    property button : UInt32
    property item_id : UInt32
    def initialize(@previous_page : UInt32, @target_page : UInt32, @button : UInt32, @item_id : UInt32)
    end
  end

  @[Extern]
  struct SCF_CONTEXTMENU_EVENT
    property previous_page : UInt32
    property target_page : UInt32
    property previous_item_id : UInt32
    property menu_page : UInt32
    property menu_item_id : UInt32
    def initialize(@previous_page : UInt32, @target_page : UInt32, @previous_item_id : UInt32, @menu_page : UInt32, @menu_item_id : UInt32)
    end
  end

  @[Extern]
  @[Packed]
  struct CONTENT_MISSING_EVENT_DATA
    property cbContentMissingEventData : UInt32
    property application_id : LibC::GUID
    property endpoint_id : LibC::GUID
    property content_id : UInt32
    def initialize(@cbContentMissingEventData : UInt32, @application_id : LibC::GUID, @endpoint_id : LibC::GUID, @content_id : UInt32)
    end
  end

  @[Extern]
  @[Packed]
  struct APPLICATION_EVENT_DATA
    property cbApplicationEventData : UInt32
    property application_id : LibC::GUID
    property endpoint_id : LibC::GUID
    property dwEventId : UInt32
    property cbEventData : UInt32
    property bEventData : UInt8[1]
    def initialize(@cbApplicationEventData : UInt32, @application_id : LibC::GUID, @endpoint_id : LibC::GUID, @dwEventId : UInt32, @cbEventData : UInt32, @bEventData : UInt8[1])
    end
  end

  @[Extern]
  @[Packed]
  struct DEVICE_USER_CHANGE_EVENT_DATA
    property cbDeviceUserChangeEventData : UInt32
    property wszUser : UInt16
    def initialize(@cbDeviceUserChangeEventData : UInt32, @wszUser : UInt16)
    end
  end

  @[Extern]
  @[Packed]
  struct NEW_EVENT_DATA_AVAILABLE
    property cbNewEventDataAvailable : UInt32
    property dwVersion : UInt32
    def initialize(@cbNewEventDataAvailable : UInt32, @dwVersion : UInt32)
    end
  end

  @[Extern]
  @[Packed]
  struct EVENT_DATA_HEADER
    property cbEventDataHeader : UInt32
    property guidEventType : LibC::GUID
    property dwVersion : UInt32
    property cbEventDataSid : UInt32
    def initialize(@cbEventDataHeader : UInt32, @guidEventType : LibC::GUID, @dwVersion : UInt32, @cbEventDataSid : UInt32)
    end
  end

  @[Extern]
  struct ISideShowSessionVtable
    getter query_interface : Proc(ISideShowSession*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowSession*, UInt32)
    getter release : Proc(ISideShowSession*, UInt32)
    getter register_content : Proc(ISideShowSession*, LibC::GUID*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter register_notifications : Proc(ISideShowSession*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register_content, @register_notifications)
    end
  end

  @[Extern]
  struct ISideShowSession
    GUID = LibC::GUID.new(0xe22331ee_u32, 0x9e7d_u16, 0x4922_u16, StaticArray[0x9f_u8, 0xc2_u8, 0xab_u8, 0x7a_u8, 0xa4_u8, 0x1c_u8, 0xe4_u8, 0x91_u8])
    getter lpVtbl : ISideShowSessionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowSession*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowSession*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowSession*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register_content(this : ISideShowSession*, in_applicationId : LibC::GUID*, in_endpointId : LibC::GUID*, out_ppIContent : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_content.call(this, in_applicationId, in_endpointId, out_ppIContent)
    end
    def register_notifications(this : ISideShowSession*, in_applicationId : LibC::GUID*, out_ppINotification : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_notifications.call(this, in_applicationId, out_ppINotification)
    end

  end

  @[Extern]
  struct ISideShowNotificationManagerVtable
    getter query_interface : Proc(ISideShowNotificationManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowNotificationManager*, UInt32)
    getter release : Proc(ISideShowNotificationManager*, UInt32)
    getter show : Proc(ISideShowNotificationManager*, Void*, Win32cr::Foundation::HRESULT)
    getter revoke : Proc(ISideShowNotificationManager*, UInt32, Win32cr::Foundation::HRESULT)
    getter revoke_all : Proc(ISideShowNotificationManager*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @show, @revoke, @revoke_all)
    end
  end

  @[Extern]
  struct ISideShowNotificationManager
    GUID = LibC::GUID.new(0x63cea909_u32, 0xf2b9_u16, 0x4302_u16, StaticArray[0xb5_u8, 0xe1_u8, 0xc6_u8, 0x8e_u8, 0x6d_u8, 0x9a_u8, 0xb8_u8, 0x33_u8])
    getter lpVtbl : ISideShowNotificationManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowNotificationManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowNotificationManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowNotificationManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def show(this : ISideShowNotificationManager*, in_pINotification : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.show.call(this, in_pINotification)
    end
    def revoke(this : ISideShowNotificationManager*, in_notificationId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revoke.call(this, in_notificationId)
    end
    def revoke_all(this : ISideShowNotificationManager*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.revoke_all.call(this)
    end

  end

  @[Extern]
  struct ISideShowNotificationVtable
    getter query_interface : Proc(ISideShowNotification*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowNotification*, UInt32)
    getter release : Proc(ISideShowNotification*, UInt32)
    getter get_NotificationId : Proc(ISideShowNotification*, UInt32*, Win32cr::Foundation::HRESULT)
    getter put_NotificationId : Proc(ISideShowNotification*, UInt32, Win32cr::Foundation::HRESULT)
    getter get_Title : Proc(ISideShowNotification*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter put_Title : Proc(ISideShowNotification*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_Message : Proc(ISideShowNotification*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter put_Message : Proc(ISideShowNotification*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter get_Image : Proc(ISideShowNotification*, Win32cr::UI::WindowsAndMessaging::HICON*, Win32cr::Foundation::HRESULT)
    getter put_Image : Proc(ISideShowNotification*, Win32cr::UI::WindowsAndMessaging::HICON, Win32cr::Foundation::HRESULT)
    getter get_ExpirationTime : Proc(ISideShowNotification*, Win32cr::Foundation::SYSTEMTIME*, Win32cr::Foundation::HRESULT)
    getter put_ExpirationTime : Proc(ISideShowNotification*, Win32cr::Foundation::SYSTEMTIME*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_NotificationId, @put_NotificationId, @get_Title, @put_Title, @get_Message, @put_Message, @get_Image, @put_Image, @get_ExpirationTime, @put_ExpirationTime)
    end
  end

  @[Extern]
  struct ISideShowNotification
    GUID = LibC::GUID.new(0x3c93300_u32, 0x8ab2_u16, 0x41c5_u16, StaticArray[0x9b_u8, 0x79_u8, 0x46_u8, 0x12_u8, 0x7a_u8, 0x30_u8, 0xe1_u8, 0x48_u8])
    getter lpVtbl : ISideShowNotificationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowNotification*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowNotification*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowNotification*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_NotificationId(this : ISideShowNotification*, out_pNotificationId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NotificationId.call(this, out_pNotificationId)
    end
    def put_NotificationId(this : ISideShowNotification*, in_notificationId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_NotificationId.call(this, in_notificationId)
    end
    def get_Title(this : ISideShowNotification*, out_ppwszTitle : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Title.call(this, out_ppwszTitle)
    end
    def put_Title(this : ISideShowNotification*, in_pwszTitle : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Title.call(this, in_pwszTitle)
    end
    def get_Message(this : ISideShowNotification*, out_ppwszMessage : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Message.call(this, out_ppwszMessage)
    end
    def put_Message(this : ISideShowNotification*, in_pwszMessage : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Message.call(this, in_pwszMessage)
    end
    def get_Image(this : ISideShowNotification*, out_phIcon : Win32cr::UI::WindowsAndMessaging::HICON*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Image.call(this, out_phIcon)
    end
    def put_Image(this : ISideShowNotification*, in_hIcon : Win32cr::UI::WindowsAndMessaging::HICON) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Image.call(this, in_hIcon)
    end
    def get_ExpirationTime(this : ISideShowNotification*, out_pTime : Win32cr::Foundation::SYSTEMTIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ExpirationTime.call(this, out_pTime)
    end
    def put_ExpirationTime(this : ISideShowNotification*, in_pTime : Win32cr::Foundation::SYSTEMTIME*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_ExpirationTime.call(this, in_pTime)
    end

  end

  @[Extern]
  struct ISideShowContentManagerVtable
    getter query_interface : Proc(ISideShowContentManager*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowContentManager*, UInt32)
    getter release : Proc(ISideShowContentManager*, UInt32)
    getter add : Proc(ISideShowContentManager*, Void*, Win32cr::Foundation::HRESULT)
    getter remove : Proc(ISideShowContentManager*, UInt32, Win32cr::Foundation::HRESULT)
    getter remove_all : Proc(ISideShowContentManager*, Win32cr::Foundation::HRESULT)
    getter set_event_sink : Proc(ISideShowContentManager*, Void*, Win32cr::Foundation::HRESULT)
    getter get_device_capabilities : Proc(ISideShowContentManager*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add, @remove, @remove_all, @set_event_sink, @get_device_capabilities)
    end
  end

  @[Extern]
  struct ISideShowContentManager
    GUID = LibC::GUID.new(0xa5d5b66b_u32, 0xeef9_u16, 0x41db_u16, StaticArray[0x8d_u8, 0x7e_u8, 0xe1_u8, 0x7c_u8, 0x33_u8, 0xab_u8, 0x10_u8, 0xb0_u8])
    getter lpVtbl : ISideShowContentManagerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowContentManager*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowContentManager*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowContentManager*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add(this : ISideShowContentManager*, in_pIContent : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add.call(this, in_pIContent)
    end
    def remove(this : ISideShowContentManager*, in_contentId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove.call(this, in_contentId)
    end
    def remove_all(this : ISideShowContentManager*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_all.call(this)
    end
    def set_event_sink(this : ISideShowContentManager*, in_pIEvents : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_event_sink.call(this, in_pIEvents)
    end
    def get_device_capabilities(this : ISideShowContentManager*, out_ppCollection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_device_capabilities.call(this, out_ppCollection)
    end

  end

  @[Extern]
  struct ISideShowContentVtable
    getter query_interface : Proc(ISideShowContent*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowContent*, UInt32)
    getter release : Proc(ISideShowContent*, UInt32)
    getter get_content : Proc(ISideShowContent*, Void*, UInt32*, UInt8**, Win32cr::Foundation::HRESULT)
    getter get_ContentId : Proc(ISideShowContent*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_DifferentiateContent : Proc(ISideShowContent*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_content, @get_ContentId, @get_DifferentiateContent)
    end
  end

  @[Extern]
  struct ISideShowContent
    GUID = LibC::GUID.new(0xc18552ed_u32, 0x74ff_u16, 0x4fec_u16, StaticArray[0xbe_u8, 0x7_u8, 0x4c_u8, 0xfe_u8, 0xd2_u8, 0x9d_u8, 0x48_u8, 0x87_u8])
    getter lpVtbl : ISideShowContentVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowContent*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowContent*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowContent*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_content(this : ISideShowContent*, in_pICapabilities : Void*, out_pdwSize : UInt32*, out_ppbData : UInt8**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_content.call(this, in_pICapabilities, out_pdwSize, out_ppbData)
    end
    def get_ContentId(this : ISideShowContent*, out_pcontentId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ContentId.call(this, out_pcontentId)
    end
    def get_DifferentiateContent(this : ISideShowContent*, out_pfDifferentiateContent : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DifferentiateContent.call(this, out_pfDifferentiateContent)
    end

  end

  @[Extern]
  struct ISideShowEventsVtable
    getter query_interface : Proc(ISideShowEvents*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowEvents*, UInt32)
    getter release : Proc(ISideShowEvents*, UInt32)
    getter content_missing : Proc(ISideShowEvents*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter application_event : Proc(ISideShowEvents*, Void*, UInt32, UInt32, UInt8*, Win32cr::Foundation::HRESULT)
    getter device_added : Proc(ISideShowEvents*, Void*, Win32cr::Foundation::HRESULT)
    getter device_removed : Proc(ISideShowEvents*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @content_missing, @application_event, @device_added, @device_removed)
    end
  end

  @[Extern]
  struct ISideShowEvents
    GUID = LibC::GUID.new(0x61feca4c_u32, 0xdeb4_u16, 0x4a7e_u16, StaticArray[0x8d_u8, 0x75_u8, 0x51_u8, 0xf1_u8, 0x13_u8, 0x2d_u8, 0x61_u8, 0x5b_u8])
    getter lpVtbl : ISideShowEventsVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowEvents*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowEvents*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowEvents*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def content_missing(this : ISideShowEvents*, in_contentId : UInt32, out_ppIContent : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.content_missing.call(this, in_contentId, out_ppIContent)
    end
    def application_event(this : ISideShowEvents*, in_pICapabilities : Void*, in_dwEventId : UInt32, in_dwEventSize : UInt32, in_pbEventData : UInt8*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.application_event.call(this, in_pICapabilities, in_dwEventId, in_dwEventSize, in_pbEventData)
    end
    def device_added(this : ISideShowEvents*, in_pIDevice : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.device_added.call(this, in_pIDevice)
    end
    def device_removed(this : ISideShowEvents*, in_pIDevice : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.device_removed.call(this, in_pIDevice)
    end

  end

  @[Extern]
  struct ISideShowCapabilitiesVtable
    getter query_interface : Proc(ISideShowCapabilities*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowCapabilities*, UInt32)
    getter release : Proc(ISideShowCapabilities*, UInt32)
    getter get_capability : Proc(ISideShowCapabilities*, Win32cr::Foundation::PROPERTYKEY*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_capability)
    end
  end

  @[Extern]
  struct ISideShowCapabilities
    GUID = LibC::GUID.new(0x535e1379_u32, 0xc09e_u16, 0x4a54_u16, StaticArray[0xa5_u8, 0x11_u8, 0x59_u8, 0x7b_u8, 0xab_u8, 0x3a_u8, 0x72_u8, 0xb8_u8])
    getter lpVtbl : ISideShowCapabilitiesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowCapabilities*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowCapabilities*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowCapabilities*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_capability(this : ISideShowCapabilities*, in_keyCapability : Win32cr::Foundation::PROPERTYKEY*, inout_pValue : Win32cr::System::Com::StructuredStorage::PROPVARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capability.call(this, in_keyCapability, inout_pValue)
    end

  end

  @[Extern]
  struct ISideShowCapabilitiesCollectionVtable
    getter query_interface : Proc(ISideShowCapabilitiesCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowCapabilitiesCollection*, UInt32)
    getter release : Proc(ISideShowCapabilitiesCollection*, UInt32)
    getter get_count : Proc(ISideShowCapabilitiesCollection*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_at : Proc(ISideShowCapabilitiesCollection*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_count, @get_at)
    end
  end

  @[Extern]
  struct ISideShowCapabilitiesCollection
    GUID = LibC::GUID.new(0x50305597_u32, 0x5e0d_u16, 0x4ff7_u16, StaticArray[0xb3_u8, 0xaf_u8, 0x33_u8, 0xd0_u8, 0xd9_u8, 0xbd_u8, 0x52_u8, 0xdd_u8])
    getter lpVtbl : ISideShowCapabilitiesCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowCapabilitiesCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowCapabilitiesCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowCapabilitiesCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_count(this : ISideShowCapabilitiesCollection*, out_pdwCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, out_pdwCount)
    end
    def get_at(this : ISideShowCapabilitiesCollection*, in_dwIndex : UInt32, out_ppCapabilities : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_at.call(this, in_dwIndex, out_ppCapabilities)
    end

  end

  @[Extern]
  struct ISideShowBulkCapabilitiesVtable
    getter query_interface : Proc(ISideShowBulkCapabilities*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowBulkCapabilities*, UInt32)
    getter release : Proc(ISideShowBulkCapabilities*, UInt32)
    getter get_capability : Proc(ISideShowBulkCapabilities*, Win32cr::Foundation::PROPERTYKEY*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, Win32cr::Foundation::HRESULT)
    getter get_capabilities : Proc(ISideShowBulkCapabilities*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_capability, @get_capabilities)
    end
  end

  @[Extern]
  struct ISideShowBulkCapabilities
    GUID = LibC::GUID.new(0x3a2b7fbc_u32, 0x3ad5_u16, 0x48bd_u16, StaticArray[0xbb_u8, 0xf1_u8, 0xe_u8, 0x6c_u8, 0xfb_u8, 0xd1_u8, 0x8_u8, 0x7_u8])
    getter lpVtbl : ISideShowBulkCapabilitiesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowBulkCapabilities*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowBulkCapabilities*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowBulkCapabilities*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_capability(this : ISideShowBulkCapabilities*, in_keyCapability : Win32cr::Foundation::PROPERTYKEY*, inout_pValue : Win32cr::System::Com::StructuredStorage::PROPVARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capability.call(this, in_keyCapability, inout_pValue)
    end
    def get_capabilities(this : ISideShowBulkCapabilities*, in_keyCollection : Void*, inout_pValues : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_capabilities.call(this, in_keyCollection, inout_pValues)
    end

  end

  @[Extern]
  struct ISideShowKeyCollectionVtable
    getter query_interface : Proc(ISideShowKeyCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowKeyCollection*, UInt32)
    getter release : Proc(ISideShowKeyCollection*, UInt32)
    getter add : Proc(ISideShowKeyCollection*, Win32cr::Foundation::PROPERTYKEY*, Win32cr::Foundation::HRESULT)
    getter clear : Proc(ISideShowKeyCollection*, Win32cr::Foundation::HRESULT)
    getter get_at : Proc(ISideShowKeyCollection*, UInt32, Win32cr::Foundation::PROPERTYKEY*, Win32cr::Foundation::HRESULT)
    getter get_count : Proc(ISideShowKeyCollection*, UInt32*, Win32cr::Foundation::HRESULT)
    getter remove_at : Proc(ISideShowKeyCollection*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add, @clear, @get_at, @get_count, @remove_at)
    end
  end

  @[Extern]
  struct ISideShowKeyCollection
    GUID = LibC::GUID.new(0x45473bc_u32, 0xa37b_u16, 0x4957_u16, StaticArray[0xb1_u8, 0x44_u8, 0x68_u8, 0x10_u8, 0x54_u8, 0x11_u8, 0xed_u8, 0x8e_u8])
    getter lpVtbl : ISideShowKeyCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowKeyCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowKeyCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowKeyCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add(this : ISideShowKeyCollection*, key : Win32cr::Foundation::PROPERTYKEY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add.call(this, key)
    end
    def clear(this : ISideShowKeyCollection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear.call(this)
    end
    def get_at(this : ISideShowKeyCollection*, dwIndex : UInt32, pKey : Win32cr::Foundation::PROPERTYKEY*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_at.call(this, dwIndex, pKey)
    end
    def get_count(this : ISideShowKeyCollection*, pcElems : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pcElems)
    end
    def remove_at(this : ISideShowKeyCollection*, dwIndex : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_at.call(this, dwIndex)
    end

  end

  @[Extern]
  struct ISideShowPropVariantCollectionVtable
    getter query_interface : Proc(ISideShowPropVariantCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISideShowPropVariantCollection*, UInt32)
    getter release : Proc(ISideShowPropVariantCollection*, UInt32)
    getter add : Proc(ISideShowPropVariantCollection*, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, Win32cr::Foundation::HRESULT)
    getter clear : Proc(ISideShowPropVariantCollection*, Win32cr::Foundation::HRESULT)
    getter get_at : Proc(ISideShowPropVariantCollection*, UInt32, Win32cr::System::Com::StructuredStorage::PROPVARIANT*, Win32cr::Foundation::HRESULT)
    getter get_count : Proc(ISideShowPropVariantCollection*, UInt32*, Win32cr::Foundation::HRESULT)
    getter remove_at : Proc(ISideShowPropVariantCollection*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add, @clear, @get_at, @get_count, @remove_at)
    end
  end

  @[Extern]
  struct ISideShowPropVariantCollection
    GUID = LibC::GUID.new(0x2ea7a549_u32, 0x7bff_u16, 0x4aae_u16, StaticArray[0xba_u8, 0xb0_u8, 0x22_u8, 0xd4_u8, 0x31_u8, 0x11_u8, 0xde_u8, 0x49_u8])
    getter lpVtbl : ISideShowPropVariantCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISideShowPropVariantCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISideShowPropVariantCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISideShowPropVariantCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add(this : ISideShowPropVariantCollection*, pValue : Win32cr::System::Com::StructuredStorage::PROPVARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add.call(this, pValue)
    end
    def clear(this : ISideShowPropVariantCollection*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear.call(this)
    end
    def get_at(this : ISideShowPropVariantCollection*, dwIndex : UInt32, pValue : Win32cr::System::Com::StructuredStorage::PROPVARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_at.call(this, dwIndex, pValue)
    end
    def get_count(this : ISideShowPropVariantCollection*, pcElems : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_count.call(this, pcElems)
    end
    def remove_at(this : ISideShowPropVariantCollection*, dwIndex : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_at.call(this, dwIndex)
    end

  end

end