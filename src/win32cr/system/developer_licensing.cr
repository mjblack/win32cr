require "./../foundation.cr"
require "./../libc_bridge.cr"

module Win32cr::System::DeveloperLicensing
  extend self


  def checkDeveloperLicense(pExpiration : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CheckDeveloperLicense(pExpiration), "wsclient.dll"
    {% end %}
  end

  def acquireDeveloperLicense(hwndParent : Win32cr::Foundation::HWND, pExpiration : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AcquireDeveloperLicense(hwndParent, pExpiration), "wsclient.dll"
    {% end %}
  end

  def removeDeveloperLicense(hwndParent : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RemoveDeveloperLicense(hwndParent), "wsclient.dll"
    {% end %}
  end

  @[Link("wsclient")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun CheckDeveloperLicense(pExpiration : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun AcquireDeveloperLicense(hwndParent : Win32cr::Foundation::HWND, pExpiration : Win32cr::Foundation::FILETIME*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun RemoveDeveloperLicense(hwndParent : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end