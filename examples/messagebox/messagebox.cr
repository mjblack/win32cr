require "../../src/win32cr"
require "../../src/win32cr/ui/windows_and_messaging"

Win32cr::UI::WindowsAndMessaging.messageBoxW(Pointer(Void).null, "Message Box Body".to_utf16.to_unsafe, "Title".to_utf16.to_unsafe, Win32cr::UI::WindowsAndMessaging::MESSAGEBOX_STYLE::MB_OK)