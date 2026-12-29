require "./../foundation.cr"
require "./../libc_bridge.cr"

module Win32cr::System::SetupAndMigration
  extend self
  alias OOBE_COMPLETED_CALLBACK = Proc(Void*, Nil)



  def oOBEComplete(isOOBEComplete : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OOBEComplete(isOOBEComplete), "kernel32.dll"
    {% end %}
  end

  def registerWaitUntilOOBECompleted(oobe_completed_callback : Win32cr::System::SetupAndMigration::OOBE_COMPLETED_CALLBACK, callback_context : Void*, wait_handle : Void**) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RegisterWaitUntilOOBECompleted(oobe_completed_callback, callback_context, wait_handle), "kernel32.dll"
    {% end %}
  end

  def unregisterWaitUntilOOBECompleted(wait_handle : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UnregisterWaitUntilOOBECompleted(wait_handle), "kernel32.dll"
    {% end %}
  end

  @[Link("kernel32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun OOBEComplete(isOOBEComplete : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun RegisterWaitUntilOOBECompleted(oobe_completed_callback : Win32cr::System::SetupAndMigration::OOBE_COMPLETED_CALLBACK, callback_context : Void*, wait_handle : Void**) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun UnregisterWaitUntilOOBECompleted(wait_handle : Void*) : Win32cr::Foundation::BOOL

  end
  {% end %}
end