require "./../windows_and_messaging.cr"
require "./../../foundation.cr"
require "./../../graphics/gdi.cr"
require "./../../libc_bridge.cr"

module Win32cr::UI::Input::Pointer
  extend self
  alias HSYNTHETICPOINTERDEVICE = Void*

  @[Flags]
  enum POINTER_FLAGS : UInt32
    POINTER_FLAG_NONE = 0_u32
    POINTER_FLAG_NEW = 1_u32
    POINTER_FLAG_INRANGE = 2_u32
    POINTER_FLAG_INCONTACT = 4_u32
    POINTER_FLAG_FIRSTBUTTON = 16_u32
    POINTER_FLAG_SECONDBUTTON = 32_u32
    POINTER_FLAG_THIRDBUTTON = 64_u32
    POINTER_FLAG_FOURTHBUTTON = 128_u32
    POINTER_FLAG_FIFTHBUTTON = 256_u32
    POINTER_FLAG_PRIMARY = 8192_u32
    POINTER_FLAG_CONFIDENCE = 16384_u32
    POINTER_FLAG_CANCELED = 32768_u32
    POINTER_FLAG_DOWN = 65536_u32
    POINTER_FLAG_UPDATE = 131072_u32
    POINTER_FLAG_UP = 262144_u32
    POINTER_FLAG_WHEEL = 524288_u32
    POINTER_FLAG_HWHEEL = 1048576_u32
    POINTER_FLAG_CAPTURECHANGED = 2097152_u32
    POINTER_FLAG_HASTRANSFORM = 4194304_u32
  end
  enum TOUCH_FEEDBACK_MODE : UInt32
    TOUCH_FEEDBACK_DEFAULT = 1_u32
    TOUCH_FEEDBACK_INDIRECT = 2_u32
    TOUCH_FEEDBACK_NONE = 3_u32
  end
  enum POINTER_BUTTON_CHANGE_TYPE
    POINTER_CHANGE_NONE = 0_i32
    POINTER_CHANGE_FIRSTBUTTON_DOWN = 1_i32
    POINTER_CHANGE_FIRSTBUTTON_UP = 2_i32
    POINTER_CHANGE_SECONDBUTTON_DOWN = 3_i32
    POINTER_CHANGE_SECONDBUTTON_UP = 4_i32
    POINTER_CHANGE_THIRDBUTTON_DOWN = 5_i32
    POINTER_CHANGE_THIRDBUTTON_UP = 6_i32
    POINTER_CHANGE_FOURTHBUTTON_DOWN = 7_i32
    POINTER_CHANGE_FOURTHBUTTON_UP = 8_i32
    POINTER_CHANGE_FIFTHBUTTON_DOWN = 9_i32
    POINTER_CHANGE_FIFTHBUTTON_UP = 10_i32
  end
  enum POINTER_FEEDBACK_MODE
    POINTER_FEEDBACK_DEFAULT = 1_i32
    POINTER_FEEDBACK_INDIRECT = 2_i32
    POINTER_FEEDBACK_NONE = 3_i32
  end
  enum TOUCHPAD_ACTION
    TA_3FINGER_TAP = 0_i32
    TA_3FINGER_PRESS = 1_i32
    TA_3FINGER_RELEASE = 2_i32
    TA_4FINGER_TAP = 3_i32
    TA_4FINGER_PRESS = 4_i32
    TA_4FINGER_RELEASE = 5_i32
    TA_5FINGER_TAP = 6_i32
    TA_5FINGER_PRESS = 7_i32
    TA_5FINGER_RELEASE = 8_i32
    TA_INERTIA_STOP = 9_i32
    TA_INERTIA_END = 10_i32
  end
  enum POINTER_DEVICE_TYPE
    POINTER_DEVICE_TYPE_INTEGRATED_PEN = 1_i32
    POINTER_DEVICE_TYPE_EXTERNAL_PEN = 2_i32
    POINTER_DEVICE_TYPE_TOUCH = 3_i32
    POINTER_DEVICE_TYPE_TOUCH_PAD = 4_i32
    POINTER_DEVICE_TYPE_MAX = -1_i32
  end
  enum POINTER_DEVICE_CURSOR_TYPE
    POINTER_DEVICE_CURSOR_TYPE_UNKNOWN = 0_i32
    POINTER_DEVICE_CURSOR_TYPE_TIP = 1_i32
    POINTER_DEVICE_CURSOR_TYPE_ERASER = 2_i32
    POINTER_DEVICE_CURSOR_TYPE_MAX = -1_i32
  end

  @[Extern]
  struct POINTER_INFO
    property pointerType : Win32cr::UI::WindowsAndMessaging::POINTER_INPUT_TYPE
    property pointerId : UInt32
    property frameId : UInt32
    property pointerFlags : Win32cr::UI::Input::Pointer::POINTER_FLAGS
    property sourceDevice : Win32cr::Foundation::HANDLE
    property hwndTarget : Win32cr::Foundation::HWND
    property ptPixelLocation : Win32cr::Foundation::POINT
    property ptHimetricLocation : Win32cr::Foundation::POINT
    property ptPixelLocationRaw : Win32cr::Foundation::POINT
    property ptHimetricLocationRaw : Win32cr::Foundation::POINT
    property dwTime : UInt32
    property historyCount : UInt32
    property input_data : Int32
    property dwKeyStates : UInt32
    property performance_count : UInt64
    property button_change_type : Win32cr::UI::Input::Pointer::POINTER_BUTTON_CHANGE_TYPE
    def initialize(@pointerType : Win32cr::UI::WindowsAndMessaging::POINTER_INPUT_TYPE, @pointerId : UInt32, @frameId : UInt32, @pointerFlags : Win32cr::UI::Input::Pointer::POINTER_FLAGS, @sourceDevice : Win32cr::Foundation::HANDLE, @hwndTarget : Win32cr::Foundation::HWND, @ptPixelLocation : Win32cr::Foundation::POINT, @ptHimetricLocation : Win32cr::Foundation::POINT, @ptPixelLocationRaw : Win32cr::Foundation::POINT, @ptHimetricLocationRaw : Win32cr::Foundation::POINT, @dwTime : UInt32, @historyCount : UInt32, @input_data : Int32, @dwKeyStates : UInt32, @performance_count : UInt64, @button_change_type : Win32cr::UI::Input::Pointer::POINTER_BUTTON_CHANGE_TYPE)
    end
  end

  @[Extern]
  struct POINTER_TOUCH_INFO
    property pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO
    property touchFlags : UInt32
    property touchMask : UInt32
    property rcContact : Win32cr::Foundation::RECT
    property rcContactRaw : Win32cr::Foundation::RECT
    property orientation : UInt32
    property pressure : UInt32
    def initialize(@pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO, @touchFlags : UInt32, @touchMask : UInt32, @rcContact : Win32cr::Foundation::RECT, @rcContactRaw : Win32cr::Foundation::RECT, @orientation : UInt32, @pressure : UInt32)
    end
  end

  @[Extern]
  struct POINTER_PEN_INFO
    property pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO
    property penFlags : UInt32
    property penMask : UInt32
    property pressure : UInt32
    property rotation : UInt32
    property tiltX : Int32
    property tiltY : Int32
    def initialize(@pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO, @penFlags : UInt32, @penMask : UInt32, @pressure : UInt32, @rotation : UInt32, @tiltX : Int32, @tiltY : Int32)
    end
  end

  @[Extern]
  struct POINTER_TYPE_INFO
    property type__ : Win32cr::UI::WindowsAndMessaging::POINTER_INPUT_TYPE
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO
    property touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO
    property penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO
    def initialize(@pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO, @touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO, @penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO)
    end
    end

    def initialize(@type__ : Win32cr::UI::WindowsAndMessaging::POINTER_INPUT_TYPE, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct INPUT_INJECTION_VALUE
    property page : UInt16
    property usage : UInt16
    property value : Int32
    property index : UInt16
    def initialize(@page : UInt16, @usage : UInt16, @value : Int32, @index : UInt16)
    end
  end

  @[Extern]
  struct INPUT_TRANSFORM
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property anonymous : Anonymous_e__Struct_
    property m : Float32[16]

      # Nested Type Anonymous_e__Struct_
      @[Extern]
      struct Anonymous_e__Struct_
    property _11 : Float32
    property _12 : Float32
    property _13 : Float32
    property _14 : Float32
    property _21 : Float32
    property _22 : Float32
    property _23 : Float32
    property _24 : Float32
    property _31 : Float32
    property _32 : Float32
    property _33 : Float32
    property _34 : Float32
    property _41 : Float32
    property _42 : Float32
    property _43 : Float32
    property _44 : Float32
    def initialize(@_11 : Float32, @_12 : Float32, @_13 : Float32, @_14 : Float32, @_21 : Float32, @_22 : Float32, @_23 : Float32, @_24 : Float32, @_31 : Float32, @_32 : Float32, @_33 : Float32, @_34 : Float32, @_41 : Float32, @_42 : Float32, @_43 : Float32, @_44 : Float32)
    end
      end

    def initialize(@anonymous : Anonymous_e__Struct_, @m : Float32[16])
    end
    end

    def initialize(@anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct POINTER_DEVICE_INFO
    property displayOrientation : UInt32
    property device : Win32cr::Foundation::HANDLE
    property pointerDeviceType : Win32cr::UI::Input::Pointer::POINTER_DEVICE_TYPE
    property monitor : Win32cr::Graphics::Gdi::HMONITOR
    property startingCursorId : UInt32
    property maxActiveContacts : UInt16
    property productString : UInt16[520]
    def initialize(@displayOrientation : UInt32, @device : Win32cr::Foundation::HANDLE, @pointerDeviceType : Win32cr::UI::Input::Pointer::POINTER_DEVICE_TYPE, @monitor : Win32cr::Graphics::Gdi::HMONITOR, @startingCursorId : UInt32, @maxActiveContacts : UInt16, @productString : UInt16[520])
    end
  end

  @[Extern]
  struct POINTER_DEVICE_PROPERTY
    property logicalMin : Int32
    property logicalMax : Int32
    property physicalMin : Int32
    property physicalMax : Int32
    property unit : UInt32
    property unitExponent : UInt32
    property usagePageId : UInt16
    property usageId : UInt16
    def initialize(@logicalMin : Int32, @logicalMax : Int32, @physicalMin : Int32, @physicalMax : Int32, @unit : UInt32, @unitExponent : UInt32, @usagePageId : UInt16, @usageId : UInt16)
    end
  end

  @[Extern]
  struct POINTER_DEVICE_CURSOR_INFO
    property cursorId : UInt32
    property cursor : Win32cr::UI::Input::Pointer::POINTER_DEVICE_CURSOR_TYPE
    def initialize(@cursorId : UInt32, @cursor : Win32cr::UI::Input::Pointer::POINTER_DEVICE_CURSOR_TYPE)
    end
  end

  def getUnpredictedMessagePos : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetUnpredictedMessagePos, "user32.dll"
    {% end %}
  end

  def initializeTouchInjection(maxCount : UInt32, dwMode : Win32cr::UI::Input::Pointer::TOUCH_FEEDBACK_MODE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.InitializeTouchInjection(maxCount, dwMode), "user32.dll"
    {% end %}
  end

  def injectTouchInput(count : UInt32, contacts : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.InjectTouchInput(count, contacts), "user32.dll"
    {% end %}
  end

  def getPointerType(pointerId : UInt32, pointerType : Win32cr::UI::WindowsAndMessaging::POINTER_INPUT_TYPE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerType(pointerId, pointerType), "user32.dll"
    {% end %}
  end

  def getPointerCursorId(pointerId : UInt32, cursorId : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerCursorId(pointerId, cursorId), "user32.dll"
    {% end %}
  end

  def getPointerInfo(pointerId : UInt32, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerInfo(pointerId, pointerInfo), "user32.dll"
    {% end %}
  end

  def getPointerInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerInfoHistory(pointerId, entriesCount, pointerInfo), "user32.dll"
    {% end %}
  end

  def getPointerFrameInfo(pointerId : UInt32, pointerCount : UInt32*, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerFrameInfo(pointerId, pointerCount, pointerInfo), "user32.dll"
    {% end %}
  end

  def getPointerFrameInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerCount : UInt32*, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerFrameInfoHistory(pointerId, entriesCount, pointerCount, pointerInfo), "user32.dll"
    {% end %}
  end

  def getPointerTouchInfo(pointerId : UInt32, touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerTouchInfo(pointerId, touchInfo), "user32.dll"
    {% end %}
  end

  def getPointerTouchInfoHistory(pointerId : UInt32, entriesCount : UInt32*, touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerTouchInfoHistory(pointerId, entriesCount, touchInfo), "user32.dll"
    {% end %}
  end

  def getPointerFrameTouchInfo(pointerId : UInt32, pointerCount : UInt32*, touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerFrameTouchInfo(pointerId, pointerCount, touchInfo), "user32.dll"
    {% end %}
  end

  def getPointerFrameTouchInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerCount : UInt32*, touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerFrameTouchInfoHistory(pointerId, entriesCount, pointerCount, touchInfo), "user32.dll"
    {% end %}
  end

  def getPointerPenInfo(pointerId : UInt32, penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerPenInfo(pointerId, penInfo), "user32.dll"
    {% end %}
  end

  def getPointerPenInfoHistory(pointerId : UInt32, entriesCount : UInt32*, penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerPenInfoHistory(pointerId, entriesCount, penInfo), "user32.dll"
    {% end %}
  end

  def getPointerFramePenInfo(pointerId : UInt32, pointerCount : UInt32*, penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerFramePenInfo(pointerId, pointerCount, penInfo), "user32.dll"
    {% end %}
  end

  def getPointerFramePenInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerCount : UInt32*, penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerFramePenInfoHistory(pointerId, entriesCount, pointerCount, penInfo), "user32.dll"
    {% end %}
  end

  def getPointerTouchpadInfo(pointerId : UInt32, touchpadInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerTouchpadInfo(pointerId, touchpadInfo), "user32.dll"
    {% end %}
  end

  def getPointerTouchpadInfoHistory(pointerId : UInt32, entriesCount : UInt32*, touchpadInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerTouchpadInfoHistory(pointerId, entriesCount, touchpadInfo), "user32.dll"
    {% end %}
  end

  def getPointerFrameTouchpadInfo(pointerId : UInt32, pointerCount : UInt32*, touchpadInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerFrameTouchpadInfo(pointerId, pointerCount, touchpadInfo), "user32.dll"
    {% end %}
  end

  def getPointerFrameTouchpadInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerCount : UInt32*, touchpadInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerFrameTouchpadInfoHistory(pointerId, entriesCount, pointerCount, touchpadInfo), "user32.dll"
    {% end %}
  end

  def skipPointerFrameMessages(pointerId : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SkipPointerFrameMessages(pointerId), "user32.dll"
    {% end %}
  end

  def injectSyntheticPointerInput(device : Win32cr::UI::Input::Pointer::HSYNTHETICPOINTERDEVICE, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_TYPE_INFO*, count : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.InjectSyntheticPointerInput(device, pointerInfo, count), "user32.dll"
    {% end %}
  end

  def destroySyntheticPointerDevice(device : Win32cr::UI::Input::Pointer::HSYNTHETICPOINTERDEVICE) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DestroySyntheticPointerDevice(device), "user32.dll"
    {% end %}
  end

  def injectTouchpadAction(hDevice : Win32cr::UI::Input::Pointer::HSYNTHETICPOINTERDEVICE, action : Win32cr::UI::Input::Pointer::TOUCHPAD_ACTION) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.InjectTouchpadAction(hDevice, action), "user32.dll"
    {% end %}
  end

  def enableMouseInPointer(fEnable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnableMouseInPointer(fEnable), "user32.dll"
    {% end %}
  end

  def isMouseInPointerEnabled : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsMouseInPointerEnabled, "user32.dll"
    {% end %}
  end

  def getPointerInputTransform(pointerId : UInt32, historyCount : UInt32, inputTransform : Win32cr::UI::Input::Pointer::INPUT_TRANSFORM*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerInputTransform(pointerId, historyCount, inputTransform), "user32.dll"
    {% end %}
  end

  def getPointerDevices(deviceCount : UInt32*, pointerDevices : Win32cr::UI::Input::Pointer::POINTER_DEVICE_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerDevices(deviceCount, pointerDevices), "user32.dll"
    {% end %}
  end

  def getPointerDevice(device : Win32cr::Foundation::HANDLE, pointerDevice : Win32cr::UI::Input::Pointer::POINTER_DEVICE_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerDevice(device, pointerDevice), "user32.dll"
    {% end %}
  end

  def getPointerDeviceProperties(device : Win32cr::Foundation::HANDLE, propertyCount : UInt32*, pointerProperties : Win32cr::UI::Input::Pointer::POINTER_DEVICE_PROPERTY*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerDeviceProperties(device, propertyCount, pointerProperties), "user32.dll"
    {% end %}
  end

  def getPointerDeviceRects(device : Win32cr::Foundation::HANDLE, pointerDeviceRect : Win32cr::Foundation::RECT*, displayRect : Win32cr::Foundation::RECT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerDeviceRects(device, pointerDeviceRect, displayRect), "user32.dll"
    {% end %}
  end

  def getPointerDeviceCursors(device : Win32cr::Foundation::HANDLE, cursorCount : UInt32*, deviceCursors : Win32cr::UI::Input::Pointer::POINTER_DEVICE_CURSOR_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPointerDeviceCursors(device, cursorCount, deviceCursors), "user32.dll"
    {% end %}
  end

  def getRawPointerDeviceData(pointerId : UInt32, historyCount : UInt32, propertiesCount : UInt32, pProperties : Win32cr::UI::Input::Pointer::POINTER_DEVICE_PROPERTY*, pValues : Int32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetRawPointerDeviceData(pointerId, historyCount, propertiesCount, pProperties, pValues), "user32.dll"
    {% end %}
  end

  @[Link("user32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun GetUnpredictedMessagePos : UInt32

    # :nodoc:
    fun InitializeTouchInjection(maxCount : UInt32, dwMode : Win32cr::UI::Input::Pointer::TOUCH_FEEDBACK_MODE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun InjectTouchInput(count : UInt32, contacts : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerType(pointerId : UInt32, pointerType : Win32cr::UI::WindowsAndMessaging::POINTER_INPUT_TYPE*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerCursorId(pointerId : UInt32, cursorId : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerInfo(pointerId : UInt32, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerFrameInfo(pointerId : UInt32, pointerCount : UInt32*, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerFrameInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerCount : UInt32*, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerTouchInfo(pointerId : UInt32, touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerTouchInfoHistory(pointerId : UInt32, entriesCount : UInt32*, touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerFrameTouchInfo(pointerId : UInt32, pointerCount : UInt32*, touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerFrameTouchInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerCount : UInt32*, touchInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerPenInfo(pointerId : UInt32, penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerPenInfoHistory(pointerId : UInt32, entriesCount : UInt32*, penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerFramePenInfo(pointerId : UInt32, pointerCount : UInt32*, penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerFramePenInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerCount : UInt32*, penInfo : Win32cr::UI::Input::Pointer::POINTER_PEN_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerTouchpadInfo(pointerId : UInt32, touchpadInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerTouchpadInfoHistory(pointerId : UInt32, entriesCount : UInt32*, touchpadInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerFrameTouchpadInfo(pointerId : UInt32, pointerCount : UInt32*, touchpadInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerFrameTouchpadInfoHistory(pointerId : UInt32, entriesCount : UInt32*, pointerCount : UInt32*, touchpadInfo : Win32cr::UI::Input::Pointer::POINTER_TOUCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SkipPointerFrameMessages(pointerId : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun InjectSyntheticPointerInput(device : Win32cr::UI::Input::Pointer::HSYNTHETICPOINTERDEVICE, pointerInfo : Win32cr::UI::Input::Pointer::POINTER_TYPE_INFO*, count : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun DestroySyntheticPointerDevice(device : Win32cr::UI::Input::Pointer::HSYNTHETICPOINTERDEVICE) : Void

    # :nodoc:
    fun InjectTouchpadAction(hDevice : Win32cr::UI::Input::Pointer::HSYNTHETICPOINTERDEVICE, action : Win32cr::UI::Input::Pointer::TOUCHPAD_ACTION) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnableMouseInPointer(fEnable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsMouseInPointerEnabled : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerInputTransform(pointerId : UInt32, historyCount : UInt32, inputTransform : Win32cr::UI::Input::Pointer::INPUT_TRANSFORM*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerDevices(deviceCount : UInt32*, pointerDevices : Win32cr::UI::Input::Pointer::POINTER_DEVICE_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerDevice(device : Win32cr::Foundation::HANDLE, pointerDevice : Win32cr::UI::Input::Pointer::POINTER_DEVICE_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerDeviceProperties(device : Win32cr::Foundation::HANDLE, propertyCount : UInt32*, pointerProperties : Win32cr::UI::Input::Pointer::POINTER_DEVICE_PROPERTY*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerDeviceRects(device : Win32cr::Foundation::HANDLE, pointerDeviceRect : Win32cr::Foundation::RECT*, displayRect : Win32cr::Foundation::RECT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPointerDeviceCursors(device : Win32cr::Foundation::HANDLE, cursorCount : UInt32*, deviceCursors : Win32cr::UI::Input::Pointer::POINTER_DEVICE_CURSOR_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetRawPointerDeviceData(pointerId : UInt32, historyCount : UInt32, propertiesCount : UInt32, pProperties : Win32cr::UI::Input::Pointer::POINTER_DEVICE_PROPERTY*, pValues : Int32*) : Win32cr::Foundation::BOOL

  end
  {% end %}
end