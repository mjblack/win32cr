# Conversions between the types this library declares and the types Crystal's
# standard library uses for the same Win32 functions.
#
# Functions that `lib LibC` already declares cannot be declared again with
# different types, so their wrappers forward to LibC. The two sides spell
# the same C types differently (`Win32cr::Foundation::FILETIME*`
# vs `LibC::FILETIME*`, a Flags enum vs `DWORD`, `HKEY` vs the opaque
# `LibC::HKEY`), and these helpers reconcile them. Every conversion is a
# reinterpretation of a layout-identical value; nothing is validated.
module Win32cr::LibCBridge
  extend self

  @@procs = {} of {String, String} => Void*

  # Resolves `name` exported by `dll` (loading the DLL on first use) as a
  # `Proc` of type `T`. Used for functions that cannot be declared as a `fun`:
  # there is no import library for the DLL, or another DLL exports the same C
  # name. Only looks in the program's directory and System32, not in the current
  # directory or PATH.
  def proc(dll : String, name : String, type : T.class) : T forall T
    address = @@procs[{dll, name}] ||= begin
      handle = LibC.LoadLibraryExW(dll.to_utf16, nil, 0x1000) # LOAD_LIBRARY_SEARCH_DEFAULT_DIRS
      raise RuntimeError.from_winerror("LoadLibraryExW(#{dll})") if handle.null?
      symbol = LibC.GetProcAddress(handle, name)
      raise RuntimeError.from_winerror("GetProcAddress(#{dll}, #{name})") if symbol.null?
      symbol.as(Void*)
    end
    T.new(address, Pointer(Void).null)
  end

  # Converts a wrapper argument to the type LibC's declaration expects.
  # Integers and enums are left to the implicit conversions Crystal applies
  # to lib calls; everything else is cast.
  @[AlwaysInline]
  def arg(value : V, type : T.class) forall V, T
    {% if V == T %}
      value
    {% elsif T < Pointer %}
      {% if V < Pointer %}
        value.as(T)
      {% elsif V < Int %}
        T.new(value.to_u64!)
      {% elsif V < Proc %}
        # LibC declares some callbacks as `Void*` or as a pointer to the
        # Proc type; C expects the function's address either way.
        raise ArgumentError.new("passing a closure to C is not allowed") if value.closure?
        value.pointer.as(T)
      {% else %}
        value
      {% end %}
    {% elsif T < Int %}
      {% if V < Enum %}
        T.new!(value.value)
      {% elsif V < Int %}
        T.new!(value)
      {% elsif V < Pointer %}
        T.new!(value.address)
      {% else %}
        value
      {% end %}
    {% elsif T < Enum %}
      {% if V < Enum %}
        T.new(typeof(T.new(0).value).new!(value.value))
      {% elsif V < Int %}
        T.new(typeof(T.new(0).value).new!(value))
      {% else %}
        value
      {% end %}
    {% elsif T < Proc %}
      {% if V < Proc %}
        value.unsafe_as(T)
      {% else %}
        value
      {% end %}
    {% elsif T < Float || T < Bool || T == Nil %}
      value
    {% elsif V < Pointer %}
      # Opaque pointer typedefs such as `LibC::HKEY` (`type HKEY = Void*`).
      value.as(T)
    {% elsif V < Int || V < Float || V < Bool || V < Enum || V < Proc || V == Nil %}
      value
    {% else %}
      # Struct or union passed by value.
      value.unsafe_as(T)
    {% end %}
  end

  # Retypes a LibC function so that calling it returns a `T`. LibC declares a
  # few functions (`LocalFree`, `WSAConnect`) without their return value, and
  # they cannot be declared again with it.
  @[AlwaysInline]
  def returning(function : Proc(*A, R), type : T.class) forall A, R, T
    Proc(*A, T).new(function.pointer, Pointer(Void).null)
  end

  # Converts LibC's return value to the wrapper's declared type.
  @[AlwaysInline]
  def ret(value : V, type : T.class) : T forall V, T
    {% if V == T %}
      value
    {% elsif T < Enum %}
      {% if V < Enum %}
        T.new(typeof(T.new(0).value).new!(value.value))
      {% else %}
        T.new(typeof(T.new(0).value).new!(value))
      {% end %}
    {% elsif T < Int %}
      {% if V < Enum %}
        T.new!(value.value)
      {% elsif V < Int %}
        T.new!(value)
      {% elsif V < Pointer %}
        T.new!(value.address)
      {% elsif V == Bool %}
        T.new!(value ? 1 : 0)
      {% else %}
        value
      {% end %}
    {% elsif T < Pointer %}
      {% if V < Int %}
        T.new(value.to_u64!)
      {% else %}
        value.as(T)
      {% end %}
    {% elsif T < Proc %}
      value.unsafe_as(T)
    {% elsif T < Float || T < Bool || T == Nil %}
      value
    {% elsif V < Pointer %}
      value.as(T)
    {% else %}
      value.unsafe_as(T)
    {% end %}
  end
end
