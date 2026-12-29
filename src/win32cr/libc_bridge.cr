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

  # :nodoc:
  # The functions that the program loads, numbered. Filled by `call` while the
  # program is compiled.
  FUNCTIONS = {} of Nil => Nil

  # :nodoc:
  # Room for the generated functions and 1000 others. The addresses are not class
  # variables of the modules with the functions, because a program that includes
  # one of those at the top level could not use them.
  MAX_FUNCTIONS = 19360
  @@addresses = uninitialized StaticArray(Void*, MAX_FUNCTIONS)

  # Calls a C function from the method that wraps it. `function` is the call as it
  # would be for a `fun`:
  #
  # ```
  # def beep(freq : UInt32, duration : UInt32) : Int32
  #   LibCBridge.call C.Beep(freq, duration), "kernel32.dll"
  # end
  # ```
  #
  # The function is loaded from `dll` when it is first called, which raises a
  # `RuntimeError` if there is no such DLL or function. With `-Dwin32cr_link`
  # the `fun` is called instead, unless `link` is false because there is none.
  # `name` is what the DLL exports the function as, if that is not the same.
  #
  # The types are those of the method, which have to be written in full. Callbacks
  # are passed and returned as `Void*`: a `Proc` is one argument for C, but two for
  # another `Proc`.
  macro call(function, dll, name = nil, link = true)
    {% if link && flag?(:win32cr_link) %}
      {{ function }}
    {% else %}
      {% begin %}
        {%
          name = name || function.name.stringify
          functions = ::Win32cr::LibCBridge::FUNCTIONS
          key = "#{dll.id}!#{name.id}"
          functions[key] = functions.size unless functions[key]
          index = functions[key]
          raise "The program calls too many functions" if index >= ::Win32cr::LibCBridge::MAX_FUNCTIONS
          returns = @def.return_type
          returns_callback = returns.is_a?(Path) && returns.resolve < ::Proc
        %}
        %result = ::Proc(
          {% for arg in @def.args %}
            {% if arg.restriction.is_a?(Path) && arg.restriction.resolve < ::Proc %} ::Pointer(Void), {% else %} {{ arg.restriction }}, {% end %}
          {% end %}
          {% if returns_callback %} ::Pointer(Void) {% elsif returns.stringify == "Void" %} ::Nil {% else %} {{ returns }} {% end %}
        ).new(::Win32cr::LibCBridge.address({{ index }}, {{ dll }}, {{ name }}), ::Pointer(Void).null).call(
          {% for arg in @def.args %}
            {% if arg.restriction.is_a?(Path) && arg.restriction.resolve < ::Proc %} ::Win32cr::LibCBridge.arg({{ arg.internal_name }}, ::Pointer(Void)), {% else %} {{ arg.internal_name }}, {% end %}
          {% end %}
        )
        {% if returns_callback %} {{ returns }}.new(%result, ::Pointer(Void).null) {% else %} %result {% end %}
      {% end %}
    {% end %}
  end

  # :nodoc:
  # Address of the function with the given number; see `call`.
  @[AlwaysInline]
  def address(index : Int32, dll : String, name : String) : Void*
    address = (pointerof(@@addresses).as(Void**) + index).value
    address.null? ? load(index, dll, name) : address
  end

  # Threads that get here at the same time store the same address. The last error
  # stays as it was, because the program may not have looked at it yet.
  private def load(index : Int32, dll : String, name : String) : Void*
    error = LibC.GetLastError
    address = load(dll, name)
    Atomic.fence(:release)
    (pointerof(@@addresses).as(Void**) + index).value = address
    LibC.SetLastError(error)
    address
  end

  # Loads the function `name` of `dll`; `#660` is a function that the DLL exports
  # by number only. Only looks in the program's directory and System32, not in the
  # current directory or PATH.
  private def load(dll : String, name : String) : Void*
    handle = LibC.LoadLibraryExW(dll.to_utf16, nil, 0x1000) # LOAD_LIBRARY_SEARCH_DEFAULT_DIRS
    raise RuntimeError.from_winerror("LoadLibraryExW(#{dll})") if handle.null?
    symbol = LibC.GetProcAddress(handle, name.starts_with?('#') ? Pointer(UInt8).new(name.lchop('#').to_u64) : name.to_unsafe)
    raise RuntimeError.from_winerror("GetProcAddress(#{dll}, #{name})") if symbol.null?
    symbol.as(Void*)
  end

  @@procs = {} of {String, String} => Void*

  # The function `name` of `dll` as a `Proc` of type `T`. The generated code no
  # longer uses it, but `call`. It is for programs that load other functions, and
  # not for several threads at once.
  def proc(dll : String, name : String, type : T.class) : T forall T
    T.new(@@procs[{dll, name}] ||= load(dll, name), ::Pointer(Void).null)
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
