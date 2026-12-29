require "./../../foundation.cr"
require "./../../libc_bridge.cr"

module Win32cr::System::Diagnostics::Ceip
  extend self


  def ceipIsOptedIn : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CeipIsOptedIn, "kernel32.dll"
    {% end %}
  end

  @[Link("kernel32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun CeipIsOptedIn : Win32cr::Foundation::BOOL

  end
  {% end %}
end