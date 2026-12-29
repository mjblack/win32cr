require "./controls.cr"
require "./../foundation.cr"
require "./windows_and_messaging.cr"
require "./../graphics/gdi.cr"
require "./../libc_bridge.cr"

module Win32cr::UI::HiDpi
  extend self
  alias DPI_AWARENESS_CONTEXT = Void*
  DPI_AWARENESS_CONTEXT_UNAWARE = Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT.new(0xffffffffffffffff_u64)
  DPI_AWARENESS_CONTEXT_SYSTEM_AWARE = Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT.new(0xfffffffffffffffe_u64)
  DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE = Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT.new(0xfffffffffffffffd_u64)
  DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2 = Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT.new(0xfffffffffffffffc_u64)
  DPI_AWARENESS_CONTEXT_UNAWARE_GDISCALED = Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT.new(0xfffffffffffffffb_u64)

  enum DPI_AWARENESS
    DPI_AWARENESS_INVALID = -1_i32
    DPI_AWARENESS_UNAWARE = 0_i32
    DPI_AWARENESS_SYSTEM_AWARE = 1_i32
    DPI_AWARENESS_PER_MONITOR_AWARE = 2_i32
  end
  enum DPI_HOSTING_BEHAVIOR
    DPI_HOSTING_BEHAVIOR_INVALID = -1_i32
    DPI_HOSTING_BEHAVIOR_DEFAULT = 0_i32
    DPI_HOSTING_BEHAVIOR_MIXED = 1_i32
  end
  @[Flags]
  enum DIALOG_CONTROL_DPI_CHANGE_BEHAVIORS
    DCDC_DEFAULT = 0_i32
    DCDC_DISABLE_FONT_UPDATE = 1_i32
    DCDC_DISABLE_RELAYOUT = 2_i32
  end
  @[Flags]
  enum DIALOG_DPI_CHANGE_BEHAVIORS
    DDC_DEFAULT = 0_i32
    DDC_DISABLE_ALL = 1_i32
    DDC_DISABLE_RESIZE = 2_i32
    DDC_DISABLE_CONTROL_RELAYOUT = 4_i32
  end
  enum PROCESS_DPI_AWARENESS
    PROCESS_DPI_UNAWARE = 0_i32
    PROCESS_SYSTEM_DPI_AWARE = 1_i32
    PROCESS_PER_MONITOR_DPI_AWARE = 2_i32
  end
  enum MONITOR_DPI_TYPE
    MDT_EFFECTIVE_DPI = 0_i32
    MDT_ANGULAR_DPI = 1_i32
    MDT_RAW_DPI = 2_i32
    MDT_DEFAULT = 0_i32
  end

  def openThemeDataForDpi(hwnd : Win32cr::Foundation::HWND, pszClassList : Win32cr::Foundation::PWSTR, dpi : UInt32) : Win32cr::UI::Controls::HTHEME
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenThemeDataForDpi(hwnd, pszClassList, dpi), "uxtheme.dll"
    {% end %}
  end

  def setDialogControlDpiChangeBehavior(hWnd : Win32cr::Foundation::HWND, mask : Win32cr::UI::HiDpi::DIALOG_CONTROL_DPI_CHANGE_BEHAVIORS, values : Win32cr::UI::HiDpi::DIALOG_CONTROL_DPI_CHANGE_BEHAVIORS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetDialogControlDpiChangeBehavior(hWnd, mask, values), "user32.dll"
    {% end %}
  end

  def getDialogControlDpiChangeBehavior(hWnd : Win32cr::Foundation::HWND) : Win32cr::UI::HiDpi::DIALOG_CONTROL_DPI_CHANGE_BEHAVIORS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDialogControlDpiChangeBehavior(hWnd), "user32.dll"
    {% end %}
  end

  def setDialogDpiChangeBehavior(hDlg : Win32cr::Foundation::HWND, mask : Win32cr::UI::HiDpi::DIALOG_DPI_CHANGE_BEHAVIORS, values : Win32cr::UI::HiDpi::DIALOG_DPI_CHANGE_BEHAVIORS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetDialogDpiChangeBehavior(hDlg, mask, values), "user32.dll"
    {% end %}
  end

  def getDialogDpiChangeBehavior(hDlg : Win32cr::Foundation::HWND) : Win32cr::UI::HiDpi::DIALOG_DPI_CHANGE_BEHAVIORS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDialogDpiChangeBehavior(hDlg), "user32.dll"
    {% end %}
  end

  def getSystemMetricsForDpi(nIndex : Win32cr::UI::WindowsAndMessaging::SYSTEM_METRICS_INDEX, dpi : UInt32) : Int32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemMetricsForDpi(nIndex, dpi), "user32.dll"
    {% end %}
  end

  def adjustWindowRectExForDpi(lpRect : Win32cr::Foundation::RECT*, dwStyle : Win32cr::UI::WindowsAndMessaging::WINDOW_STYLE, bMenu : Win32cr::Foundation::BOOL, dwExStyle : Win32cr::UI::WindowsAndMessaging::WINDOW_EX_STYLE, dpi : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AdjustWindowRectExForDpi(lpRect, dwStyle, bMenu, dwExStyle, dpi), "user32.dll"
    {% end %}
  end

  def logicalToPhysicalPointForPerMonitorDPI(hWnd : Win32cr::Foundation::HWND, lpPoint : Win32cr::Foundation::POINT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LogicalToPhysicalPointForPerMonitorDPI(hWnd, lpPoint), "user32.dll"
    {% end %}
  end

  def physicalToLogicalPointForPerMonitorDPI(hWnd : Win32cr::Foundation::HWND, lpPoint : Win32cr::Foundation::POINT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PhysicalToLogicalPointForPerMonitorDPI(hWnd, lpPoint), "user32.dll"
    {% end %}
  end

  def systemParametersInfoForDpi(uiAction : UInt32, uiParam : UInt32, pvParam : Void*, fWinIni : UInt32, dpi : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SystemParametersInfoForDpi(uiAction, uiParam, pvParam, fWinIni, dpi), "user32.dll"
    {% end %}
  end

  def setThreadDpiAwarenessContext(dpiContext : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetThreadDpiAwarenessContext(dpiContext), "user32.dll"
    {% end %}
  end

  def getThreadDpiAwarenessContext : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetThreadDpiAwarenessContext, "user32.dll"
    {% end %}
  end

  def getWindowDpiAwarenessContext(hwnd : Win32cr::Foundation::HWND) : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetWindowDpiAwarenessContext(hwnd), "user32.dll"
    {% end %}
  end

  def getAwarenessFromDpiAwarenessContext(value : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::UI::HiDpi::DPI_AWARENESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetAwarenessFromDpiAwarenessContext(value), "user32.dll"
    {% end %}
  end

  def getDpiFromDpiAwarenessContext(value : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDpiFromDpiAwarenessContext(value), "user32.dll"
    {% end %}
  end

  def areDpiAwarenessContextsEqual(dpiContextA : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT, dpiContextB : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AreDpiAwarenessContextsEqual(dpiContextA, dpiContextB), "user32.dll"
    {% end %}
  end

  def isValidDpiAwarenessContext(value : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsValidDpiAwarenessContext(value), "user32.dll"
    {% end %}
  end

  def getDpiForWindow(hwnd : Win32cr::Foundation::HWND) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDpiForWindow(hwnd), "user32.dll"
    {% end %}
  end

  def getDpiForSystem : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDpiForSystem, "user32.dll"
    {% end %}
  end

  def getSystemDpiForProcess(hProcess : Win32cr::Foundation::HANDLE) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemDpiForProcess(hProcess), "user32.dll"
    {% end %}
  end

  def enableNonClientDpiScaling(hwnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnableNonClientDpiScaling(hwnd), "user32.dll"
    {% end %}
  end

  def setProcessDpiAwarenessContext(value : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetProcessDpiAwarenessContext(value), "user32.dll"
    {% end %}
  end

  def getDpiAwarenessContextForProcess(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDpiAwarenessContextForProcess(hProcess), "user32.dll"
    {% end %}
  end

  def setThreadDpiHostingBehavior(value : Win32cr::UI::HiDpi::DPI_HOSTING_BEHAVIOR) : Win32cr::UI::HiDpi::DPI_HOSTING_BEHAVIOR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetThreadDpiHostingBehavior(value), "user32.dll"
    {% end %}
  end

  def getThreadDpiHostingBehavior : Win32cr::UI::HiDpi::DPI_HOSTING_BEHAVIOR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetThreadDpiHostingBehavior, "user32.dll"
    {% end %}
  end

  def getWindowDpiHostingBehavior(hwnd : Win32cr::Foundation::HWND) : Win32cr::UI::HiDpi::DPI_HOSTING_BEHAVIOR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetWindowDpiHostingBehavior(hwnd), "user32.dll"
    {% end %}
  end

  def setProcessDpiAwareness(value : Win32cr::UI::HiDpi::PROCESS_DPI_AWARENESS) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetProcessDpiAwareness(value), "api-ms-win-shcore-scaling-l1-1-1.dll"
    {% end %}
  end

  def getProcessDpiAwareness(hprocess : Win32cr::Foundation::HANDLE, value : Win32cr::UI::HiDpi::PROCESS_DPI_AWARENESS*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessDpiAwareness(hprocess, value), "api-ms-win-shcore-scaling-l1-1-1.dll"
    {% end %}
  end

  def getDpiForMonitor(hmonitor : Win32cr::Graphics::Gdi::HMONITOR, dpiType : Win32cr::UI::HiDpi::MONITOR_DPI_TYPE, dpiX : UInt32*, dpiY : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDpiForMonitor(hmonitor, dpiType, dpiX, dpiY), "api-ms-win-shcore-scaling-l1-1-1.dll"
    {% end %}
  end

  @[Link("uxtheme")]
  @[Link("user32")]
  @[Link("shcore")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun OpenThemeDataForDpi(hwnd : Win32cr::Foundation::HWND, pszClassList : Win32cr::Foundation::PWSTR, dpi : UInt32) : Win32cr::UI::Controls::HTHEME

    # :nodoc:
    fun SetDialogControlDpiChangeBehavior(hWnd : Win32cr::Foundation::HWND, mask : Win32cr::UI::HiDpi::DIALOG_CONTROL_DPI_CHANGE_BEHAVIORS, values : Win32cr::UI::HiDpi::DIALOG_CONTROL_DPI_CHANGE_BEHAVIORS) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetDialogControlDpiChangeBehavior(hWnd : Win32cr::Foundation::HWND) : Win32cr::UI::HiDpi::DIALOG_CONTROL_DPI_CHANGE_BEHAVIORS

    # :nodoc:
    fun SetDialogDpiChangeBehavior(hDlg : Win32cr::Foundation::HWND, mask : Win32cr::UI::HiDpi::DIALOG_DPI_CHANGE_BEHAVIORS, values : Win32cr::UI::HiDpi::DIALOG_DPI_CHANGE_BEHAVIORS) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetDialogDpiChangeBehavior(hDlg : Win32cr::Foundation::HWND) : Win32cr::UI::HiDpi::DIALOG_DPI_CHANGE_BEHAVIORS

    # :nodoc:
    fun GetSystemMetricsForDpi(nIndex : Win32cr::UI::WindowsAndMessaging::SYSTEM_METRICS_INDEX, dpi : UInt32) : Int32

    # :nodoc:
    fun AdjustWindowRectExForDpi(lpRect : Win32cr::Foundation::RECT*, dwStyle : Win32cr::UI::WindowsAndMessaging::WINDOW_STYLE, bMenu : Win32cr::Foundation::BOOL, dwExStyle : Win32cr::UI::WindowsAndMessaging::WINDOW_EX_STYLE, dpi : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun LogicalToPhysicalPointForPerMonitorDPI(hWnd : Win32cr::Foundation::HWND, lpPoint : Win32cr::Foundation::POINT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun PhysicalToLogicalPointForPerMonitorDPI(hWnd : Win32cr::Foundation::HWND, lpPoint : Win32cr::Foundation::POINT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SystemParametersInfoForDpi(uiAction : UInt32, uiParam : UInt32, pvParam : Void*, fWinIni : UInt32, dpi : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetThreadDpiAwarenessContext(dpiContext : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT

    # :nodoc:
    fun GetThreadDpiAwarenessContext : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT

    # :nodoc:
    fun GetWindowDpiAwarenessContext(hwnd : Win32cr::Foundation::HWND) : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT

    # :nodoc:
    fun GetAwarenessFromDpiAwarenessContext(value : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::UI::HiDpi::DPI_AWARENESS

    # :nodoc:
    fun GetDpiFromDpiAwarenessContext(value : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : UInt32

    # :nodoc:
    fun AreDpiAwarenessContextsEqual(dpiContextA : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT, dpiContextB : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsValidDpiAwarenessContext(value : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetDpiForWindow(hwnd : Win32cr::Foundation::HWND) : UInt32

    # :nodoc:
    fun GetDpiForSystem : UInt32

    # :nodoc:
    fun GetSystemDpiForProcess(hProcess : Win32cr::Foundation::HANDLE) : UInt32

    # :nodoc:
    fun EnableNonClientDpiScaling(hwnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetProcessDpiAwarenessContext(value : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetDpiAwarenessContextForProcess(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::UI::HiDpi::DPI_AWARENESS_CONTEXT

    # :nodoc:
    fun SetThreadDpiHostingBehavior(value : Win32cr::UI::HiDpi::DPI_HOSTING_BEHAVIOR) : Win32cr::UI::HiDpi::DPI_HOSTING_BEHAVIOR

    # :nodoc:
    fun GetThreadDpiHostingBehavior : Win32cr::UI::HiDpi::DPI_HOSTING_BEHAVIOR

    # :nodoc:
    fun GetWindowDpiHostingBehavior(hwnd : Win32cr::Foundation::HWND) : Win32cr::UI::HiDpi::DPI_HOSTING_BEHAVIOR

    # :nodoc:
    fun SetProcessDpiAwareness(value : Win32cr::UI::HiDpi::PROCESS_DPI_AWARENESS) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun GetProcessDpiAwareness(hprocess : Win32cr::Foundation::HANDLE, value : Win32cr::UI::HiDpi::PROCESS_DPI_AWARENESS*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun GetDpiForMonitor(hmonitor : Win32cr::Graphics::Gdi::HMONITOR, dpiType : Win32cr::UI::HiDpi::MONITOR_DPI_TYPE, dpiX : UInt32*, dpiY : UInt32*) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end