require "./../foundation.cr"
require "./../security.cr"
require "./authorization/ui.cr"
require "./../ui/controls.cr"
require "./../libc_bridge.cr"

module Win32cr::Security::DirectoryServices
  extend self
  alias PFNREADOBJECTSECURITY = Proc(Win32cr::Foundation::PWSTR, UInt32, Win32cr::Security::PSECURITY_DESCRIPTOR*, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)

  alias PFNWRITEOBJECTSECURITY = Proc(Win32cr::Foundation::PWSTR, UInt32, Win32cr::Security::PSECURITY_DESCRIPTOR, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)

  # Parameter 5 is a `Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY`, passed as its `pointer`.
  # Parameter 6 is a `Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY`, passed as its `pointer`.
  alias PFNDSCREATEISECINFO = Proc(Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Void**, Void*, Void*, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)

  # Parameter 8 is a `Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY`, passed as its `pointer`.
  # Parameter 9 is a `Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY`, passed as its `pointer`.
  alias PFNDSCREATEISECINFOEX = Proc(Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Void**, Void*, Void*, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)

  # Parameter 5 is a `Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY`, passed as its `pointer`.
  # Parameter 6 is a `Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY`, passed as its `pointer`.
  alias PFNDSCREATESECPAGE = Proc(Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::UI::Controls::HPROPSHEETPAGE*, Void*, Void*, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)

  # Parameter 6 is a `Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY`, passed as its `pointer`.
  # Parameter 7 is a `Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY`, passed as its `pointer`.
  alias PFNDSEDITSECURITY = Proc(Win32cr::Foundation::HWND, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::PWSTR, Void*, Void*, Win32cr::Foundation::LPARAM, Win32cr::Foundation::HRESULT)

  DSSI_READ_ONLY = 1_u32
  DSSI_NO_ACCESS_CHECK = 2_u32
  DSSI_NO_EDIT_SACL = 4_u32
  DSSI_NO_EDIT_OWNER = 8_u32
  DSSI_IS_ROOT = 16_u32
  DSSI_NO_FILTER = 32_u32
  DSSI_NO_READONLY_MESSAGE = 64_u32


  def dSCreateISecurityInfoObject(pwszObjectPath : Win32cr::Foundation::PWSTR, pwszObjectClass : Win32cr::Foundation::PWSTR, dwFlags : UInt32, ppSI : Void**, pfnReadSD : Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY, pfnWriteSD : Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY, lpContext : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DSCreateISecurityInfoObject(pwszObjectPath, pwszObjectClass, dwFlags, ppSI, pfnReadSD, pfnWriteSD, lpContext), "dssec.dll"
    {% end %}
  end

  def dSCreateISecurityInfoObjectEx(pwszObjectPath : Win32cr::Foundation::PWSTR, pwszObjectClass : Win32cr::Foundation::PWSTR, pwszServer : Win32cr::Foundation::PWSTR, pwszUserName : Win32cr::Foundation::PWSTR, pwszPassword : Win32cr::Foundation::PWSTR, dwFlags : UInt32, ppSI : Void**, pfnReadSD : Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY, pfnWriteSD : Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY, lpContext : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DSCreateISecurityInfoObjectEx(pwszObjectPath, pwszObjectClass, pwszServer, pwszUserName, pwszPassword, dwFlags, ppSI, pfnReadSD, pfnWriteSD, lpContext), "dssec.dll"
    {% end %}
  end

  def dSCreateSecurityPage(pwszObjectPath : Win32cr::Foundation::PWSTR, pwszObjectClass : Win32cr::Foundation::PWSTR, dwFlags : UInt32, phPage : Win32cr::UI::Controls::HPROPSHEETPAGE*, pfnReadSD : Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY, pfnWriteSD : Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY, lpContext : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DSCreateSecurityPage(pwszObjectPath, pwszObjectClass, dwFlags, phPage, pfnReadSD, pfnWriteSD, lpContext), "dssec.dll"
    {% end %}
  end

  def dSEditSecurity(hwndOwner : Win32cr::Foundation::HWND, pwszObjectPath : Win32cr::Foundation::PWSTR, pwszObjectClass : Win32cr::Foundation::PWSTR, dwFlags : UInt32, pwszCaption : Win32cr::Foundation::PWSTR, pfnReadSD : Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY, pfnWriteSD : Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY, lpContext : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DSEditSecurity(hwndOwner, pwszObjectPath, pwszObjectClass, dwFlags, pwszCaption, pfnReadSD, pfnWriteSD, lpContext), "dssec.dll"
    {% end %}
  end

  @[Link("dssec")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun DSCreateISecurityInfoObject(pwszObjectPath : Win32cr::Foundation::PWSTR, pwszObjectClass : Win32cr::Foundation::PWSTR, dwFlags : UInt32, ppSI : Void**, pfnReadSD : Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY, pfnWriteSD : Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY, lpContext : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DSCreateISecurityInfoObjectEx(pwszObjectPath : Win32cr::Foundation::PWSTR, pwszObjectClass : Win32cr::Foundation::PWSTR, pwszServer : Win32cr::Foundation::PWSTR, pwszUserName : Win32cr::Foundation::PWSTR, pwszPassword : Win32cr::Foundation::PWSTR, dwFlags : UInt32, ppSI : Void**, pfnReadSD : Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY, pfnWriteSD : Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY, lpContext : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DSCreateSecurityPage(pwszObjectPath : Win32cr::Foundation::PWSTR, pwszObjectClass : Win32cr::Foundation::PWSTR, dwFlags : UInt32, phPage : Win32cr::UI::Controls::HPROPSHEETPAGE*, pfnReadSD : Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY, pfnWriteSD : Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY, lpContext : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DSEditSecurity(hwndOwner : Win32cr::Foundation::HWND, pwszObjectPath : Win32cr::Foundation::PWSTR, pwszObjectClass : Win32cr::Foundation::PWSTR, dwFlags : UInt32, pwszCaption : Win32cr::Foundation::PWSTR, pfnReadSD : Win32cr::Security::DirectoryServices::PFNREADOBJECTSECURITY, pfnWriteSD : Win32cr::Security::DirectoryServices::PFNWRITEOBJECTSECURITY, lpContext : Win32cr::Foundation::LPARAM) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end