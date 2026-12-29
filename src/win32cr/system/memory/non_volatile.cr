require "./../../libc_bridge.cr"

module Win32cr::System::Memory::NonVolatile
  extend self


  @[Extern]
  struct NV_MEMORY_RANGE
    property base_address : Void*
    property length : LibC::UIntPtrT
    def initialize(@base_address : Void*, @length : LibC::UIntPtrT)
    end
  end

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def rtlGetNonVolatileToken(nv_buffer : Void*, size : LibC::UIntPtrT, nv_token : Void**) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlGetNonVolatileToken(nv_buffer, size, nv_token), "ntdll.dll"
    {% end %}
  end
{% end %}

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def rtlFreeNonVolatileToken(nv_token : Void*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlFreeNonVolatileToken(nv_token), "ntdll.dll"
    {% end %}
  end
{% end %}

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def rtlFlushNonVolatileMemory(nv_token : Void*, nv_buffer : Void*, size : LibC::UIntPtrT, flags : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlFlushNonVolatileMemory(nv_token, nv_buffer, size, flags), "ntdll.dll"
    {% end %}
  end
{% end %}

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def rtlDrainNonVolatileFlush(nv_token : Void*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlDrainNonVolatileFlush(nv_token), "ntdll.dll"
    {% end %}
  end
{% end %}

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def rtlWriteNonVolatileMemory(nv_token : Void*, nv_destination : Void*, source : Void*, size : LibC::UIntPtrT, flags : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlWriteNonVolatileMemory(nv_token, nv_destination, source, size, flags), "ntdll.dll"
    {% end %}
  end
{% end %}

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def rtlFillNonVolatileMemory(nv_token : Void*, nv_destination : Void*, size : LibC::UIntPtrT, value : UInt8, flags : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlFillNonVolatileMemory(nv_token, nv_destination, size, value, flags), "ntdll.dll"
    {% end %}
  end
{% end %}

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def rtlFlushNonVolatileMemoryRanges(nv_token : Void*, nv_ranges : Win32cr::System::Memory::NonVolatile::NV_MEMORY_RANGE*, num_ranges : LibC::UIntPtrT, flags : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlFlushNonVolatileMemoryRanges(nv_token, nv_ranges, num_ranges, flags), "ntdll.dll"
    {% end %}
  end
{% end %}

  @[Link("ntdll")]
  {% if !flag?(:docs) %}
  lib C
    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun RtlGetNonVolatileToken(nv_buffer : Void*, size : LibC::UIntPtrT, nv_token : Void**) : UInt32
    {% end %}

    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun RtlFreeNonVolatileToken(nv_token : Void*) : UInt32
    {% end %}

    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun RtlFlushNonVolatileMemory(nv_token : Void*, nv_buffer : Void*, size : LibC::UIntPtrT, flags : UInt32) : UInt32
    {% end %}

    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun RtlDrainNonVolatileFlush(nv_token : Void*) : UInt32
    {% end %}

    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun RtlWriteNonVolatileMemory(nv_token : Void*, nv_destination : Void*, source : Void*, size : LibC::UIntPtrT, flags : UInt32) : UInt32
    {% end %}

    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun RtlFillNonVolatileMemory(nv_token : Void*, nv_destination : Void*, size : LibC::UIntPtrT, value : UInt8, flags : UInt32) : UInt32
    {% end %}

    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun RtlFlushNonVolatileMemoryRanges(nv_token : Void*, nv_ranges : Win32cr::System::Memory::NonVolatile::NV_MEMORY_RANGE*, num_ranges : LibC::UIntPtrT, flags : UInt32) : UInt32
    {% end %}

  end
  {% end %}
end