# Calls every function of calls.c in the way the bindings do, and directly, and
# prints the results that are wrong. See spec/calls_spec.cr.
require "../../src/win32cr/libc_bridge"

module Calls
  extend self

  class_getter checks = 0

  def check(name, called, linked, expected) : Nil
    @@checks += 1
    puts "#{name}: called #{called}, linked #{linked}, expected #{expected}" unless called == expected && linked == expected
  end

  # Structs of bytes: {size}
  {% for size in [1, 2, 3, 4, 5, 6, 7, 8, 9, 12, 15, 16, 17, 24, 32] %}
    @[Extern]
    struct Bytes{{ size }}
      property b = StaticArray(UInt8, {{ size }}).new { |i| (i + {{ size }}).to_u8! }
    end

    def returnBytes{{ size }}(a : Calls::Bytes{{ size }}, k : Int32, d : Float64, z : Calls::Bytes{{ size }}) : Calls::Bytes{{ size }}
      Win32cr::LibCBridge.call C.returnBytes{{ size }}(a, k, d, z), "calls.dll"
    end

    def passBytes{{ size }}(p : Int32, a : Calls::Bytes{{ size }}, f : Float32, b : Calls::Bytes{{ size }}, q : Int64, c : Calls::Bytes{{ size }}) : Int64
      Win32cr::LibCBridge.call C.passBytes{{ size }}(p, a, f, b, q, c), "calls.dll"
    end

    lib C
      fun returnBytes{{ size }}(a : Calls::Bytes{{ size }}, k : Int32, d : Float64, z : Calls::Bytes{{ size }}) : Calls::Bytes{{ size }}
      fun passBytes{{ size }}(p : Int32, a : Calls::Bytes{{ size }}, f : Float32, b : Calls::Bytes{{ size }}, q : Int64, c : Calls::Bytes{{ size }}) : Int64
    end

    def checkBytes{{ size }} : Nil
      value = Calls::Bytes{{ size }}.new
      expected = value.b.map { |byte| (byte.to_i * 4 + 7).to_u8! }
      check "returnBytes{{ size }}", returnBytes{{ size }}(value, 3, 7.5, value).b, C.returnBytes{{ size }}(value, 3, 7.5, value).b, expected
      sum = value.b.reduce(9_000_000_007_i64) { |result, byte| result &* 3 &+ 8 * byte.to_i }
      check "passBytes{{ size }}", passBytes{{ size }}(5, value, 2.5_f32, value, 9_000_000_000, value), C.passBytes{{ size }}(5, value, 2.5_f32, value, 9_000_000_000, value), sum
    end
  {% end %}

  # Structs of numbers.
  {% for struct_name, field in {Float1: {Float32, 1}, Float2: {Float32, 2}, Float3: {Float32, 3}, Float4: {Float32, 4}, Float5: {Float32, 5},
                                Double1: {Float64, 1}, Double2: {Float64, 2}, Double3: {Float64, 3}, Double4: {Float64, 4}} %}
    {% type = field[0]; size = field[1] %}
    @[Extern]
    struct {{ struct_name }}
      property v = StaticArray({{ type }}, {{ size }}).new { |i| {{ type }}.new(i + 1.25) }
    end

    def return{{ struct_name }}(a : Calls::{{ struct_name }}, k : {{ type }}, d : Int32, z : Calls::{{ struct_name }}) : Calls::{{ struct_name }}
      Win32cr::LibCBridge.call C.return{{ struct_name }}(a, k, d, z), "calls.dll"
    end

    def pass{{ struct_name }}(p : Int32, a : Calls::{{ struct_name }}, f : {{ type }}, b : Calls::{{ struct_name }}, q : Int64, c : Calls::{{ struct_name }}) : Float64
      Win32cr::LibCBridge.call C.pass{{ struct_name }}(p, a, f, b, q, c), "calls.dll"
    end

    lib C
      fun return{{ struct_name }}(a : Calls::{{ struct_name }}, k : {{ type }}, d : Int32, z : Calls::{{ struct_name }}) : Calls::{{ struct_name }}
      fun pass{{ struct_name }}(p : Int32, a : Calls::{{ struct_name }}, f : {{ type }}, b : Calls::{{ struct_name }}, q : Int64, c : Calls::{{ struct_name }}) : Float64
    end

    def check{{ struct_name }} : Nil
      value = Calls::{{ struct_name }}.new
      three = {{ type }}.new(3)
      half = {{ type }}.new(2.5)
      check "return{{ struct_name }}", return{{ struct_name }}(value, three, 7, value).v, C.return{{ struct_name }}(value, three, 7, value).v, value.v.map { |number| number * 4 + 7 }
      sum = value.v.reduce(1007.5) { |result, number| result * 3 + 8 * number }
      check "pass{{ struct_name }}", pass{{ struct_name }}(5, value, half, value, 1000, value), C.pass{{ struct_name }}(5, value, half, value, 1000, value), sum
    end
  {% end %}

  @[Extern]
  struct Mixed
    property d = 1.5
    property i = 4
  end

  alias Callback = Proc(Calls::Mixed, Int32, Float64, Calls::Mixed)

  def callBack(a : Int32, callback : Calls::Callback, value : Calls::Mixed, d : Float64) : Calls::Mixed
    Win32cr::LibCBridge.call C.callBack(a, callback, value, d), "calls.dll"
  end

  def multiply(a : Float32, b : Float32) : Float32
    Win32cr::LibCBridge.call C.multiply(a, b), "calls.dll"
  end

  def add(a : Float64, b : Float32, c : Int64, d : UInt8, e : Int16, f : Float64) : Float64
    Win32cr::LibCBridge.call C.add(a, b, c, d, e, f), "calls.dll"
  end

  def invert(a : UInt64) : UInt64
    Win32cr::LibCBridge.call C.invert(a), "calls.dll"
  end

  def toByte(a : Int32) : UInt8
    Win32cr::LibCBridge.call C.toByte(a), "calls.dll"
  end

  def toShort(a : Int32) : Int16
    Win32cr::LibCBridge.call C.toShort(a), "calls.dll"
  end

  def store(a : Int32) : Void
    Win32cr::LibCBridge.call C.store(a), "calls.dll"
  end

  def load : Int32
    Win32cr::LibCBridge.call C.load, "calls.dll"
  end

  # Linked in both modes, to compare with.
  @[Link("calls")]
  lib C
    fun callBack(a : Int32, callback : Calls::Callback, value : Calls::Mixed, d : Float64) : Calls::Mixed
    fun multiply(a : Float32, b : Float32) : Float32
    fun add(a : Float64, b : Float32, c : Int64, d : UInt8, e : Int16, f : Float64) : Float64
    fun invert(a : UInt64) : UInt64
    fun toByte(a : Int32) : UInt8
    fun toShort(a : Int32) : Int16
    fun store(a : Int32) : Void
    fun load : Int32
  end
end

{% for method in Calls.methods %}
  {% if method.name =~ /^check\w/ %}
    Calls.{{ method.name }}
  {% end %}
{% end %}

callback = Calls::Callback.new do |value, a, d|
  value.i += a
  value.d += d
  value
end
called = Calls.callBack(6, callback, Calls::Mixed.new, 0.125)
linked = Calls::C.callBack(6, callback, Calls::Mixed.new, 0.125)
Calls.check "callBack", {called.d, called.i}, {linked.d, linked.i}, {1.625, 10}
Calls.check "multiply", Calls.multiply(1.5, 2.5), Calls::C.multiply(1.5, 2.5), 3.75
Calls.check "add", Calls.add(1.5, 2.5, 9_000_000_000, 255, -7, 0.25), Calls::C.add(1.5, 2.5, 9_000_000_000, 255, -7, 0.25), 9_000_000_252.25
Calls.check "invert", Calls.invert(1), Calls::C.invert(1), UInt64::MAX - 1
Calls.check "toByte", Calls.toByte(511), Calls::C.toByte(511), 255
Calls.check "toShort", Calls.toShort(65535), Calls::C.toShort(65535), -1
nothing = Calls.store(42)
Calls.check "store", {nothing, Calls.load}, {nil, Calls::C.load}, {nil, 42}
puts "#{Calls.checks} checks"
