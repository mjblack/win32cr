require "./../foundation.cr"
require "c/libloaderapi"
require "./../libc_bridge.cr"

module Win32cr::System::LibraryLoader
  extend self
  alias ENUMRESLANGPROCA = Proc(Win32cr::Foundation::HMODULE, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, UInt16, LibC::IntPtrT, Win32cr::Foundation::BOOL)

  alias ENUMRESLANGPROCW = Proc(Win32cr::Foundation::HMODULE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, UInt16, LibC::IntPtrT, Win32cr::Foundation::BOOL)

  alias ENUMRESNAMEPROCA = Proc(Win32cr::Foundation::HMODULE, Win32cr::Foundation::PSTR, Win32cr::Foundation::PSTR, LibC::IntPtrT, Win32cr::Foundation::BOOL)

  alias ENUMRESNAMEPROCW = Proc(Win32cr::Foundation::HMODULE, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, LibC::IntPtrT, Win32cr::Foundation::BOOL)

  alias ENUMRESTYPEPROCA = Proc(Win32cr::Foundation::HMODULE, Win32cr::Foundation::PSTR, LibC::IntPtrT, Win32cr::Foundation::BOOL)

  alias ENUMRESTYPEPROCW = Proc(Win32cr::Foundation::HMODULE, Win32cr::Foundation::PWSTR, LibC::IntPtrT, Win32cr::Foundation::BOOL)

  alias PGET_MODULE_HANDLE_EXA = Proc(UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HMODULE*, Win32cr::Foundation::BOOL)

  alias PGET_MODULE_HANDLE_EXW = Proc(UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HMODULE*, Win32cr::Foundation::BOOL)

  FIND_RESOURCE_DIRECTORY_TYPES = 256_u32
  FIND_RESOURCE_DIRECTORY_NAMES = 512_u32
  FIND_RESOURCE_DIRECTORY_LANGUAGES = 1024_u32
  RESOURCE_ENUM_LN = 1_u32
  RESOURCE_ENUM_MUI = 2_u32
  RESOURCE_ENUM_MUI_SYSTEM = 4_u32
  RESOURCE_ENUM_VALIDATE = 8_u32
  RESOURCE_ENUM_MODULE_EXACT = 16_u32
  SUPPORT_LANG_NUMBER = 32_u32
  GET_MODULE_HANDLE_EX_FLAG_PIN = 1_u32
  GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT = 2_u32
  GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS = 4_u32
  CURRENT_IMPORT_REDIRECTION_VERSION = 1_u32
  LOAD_LIBRARY_OS_INTEGRITY_CONTINUITY = 32768_u32

  @[Flags]
  enum LOAD_LIBRARY_FLAGS : UInt32
    DONT_RESOLVE_DLL_REFERENCES = 1_u32
    LOAD_LIBRARY_AS_DATAFILE = 2_u32
    LOAD_WITH_ALTERED_SEARCH_PATH = 8_u32
    LOAD_IGNORE_CODE_AUTHZ_LEVEL = 16_u32
    LOAD_LIBRARY_AS_IMAGE_RESOURCE = 32_u32
    LOAD_LIBRARY_AS_DATAFILE_EXCLUSIVE = 64_u32
    LOAD_LIBRARY_REQUIRE_SIGNED_TARGET = 128_u32
    LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR = 256_u32
    LOAD_LIBRARY_SEARCH_APPLICATION_DIR = 512_u32
    LOAD_LIBRARY_SEARCH_USER_DIRS = 1024_u32
    LOAD_LIBRARY_SEARCH_SYSTEM32 = 2048_u32
    LOAD_LIBRARY_SEARCH_DEFAULT_DIRS = 4096_u32
    LOAD_LIBRARY_SAFE_CURRENT_DIRS = 8192_u32
    LOAD_LIBRARY_SEARCH_SYSTEM32_NO_FORWARDER = 16384_u32
  end

  @[Extern]
  struct ENUMUILANG
    property num_of_enum_ui_lang : UInt32
    property size_of_enum_ui_buffer : UInt32
    property pEnumUIBuffer : UInt16*
    def initialize(@num_of_enum_ui_lang : UInt32, @size_of_enum_ui_buffer : UInt32, @pEnumUIBuffer : UInt16*)
    end
  end

  @[Extern]
  struct REDIRECTION_FUNCTION_DESCRIPTOR
    property dll_name : Win32cr::Foundation::PSTR
    property function_name : Win32cr::Foundation::PSTR
    property redirection_target : Void*
    def initialize(@dll_name : Win32cr::Foundation::PSTR, @function_name : Win32cr::Foundation::PSTR, @redirection_target : Void*)
    end
  end

  @[Extern]
  struct REDIRECTION_DESCRIPTOR
    property version : UInt32
    property function_count : UInt32
    property redirections : Win32cr::System::LibraryLoader::REDIRECTION_FUNCTION_DESCRIPTOR*
    def initialize(@version : UInt32, @function_count : UInt32, @redirections : Win32cr::System::LibraryLoader::REDIRECTION_FUNCTION_DESCRIPTOR*)
    end
  end

  def disableThreadLibraryCalls(hLibModule : Win32cr::Foundation::HMODULE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DisableThreadLibraryCalls(hLibModule), "kernel32.dll"
    {% end %}
  end

  def findResourceExW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpName : Win32cr::Foundation::PWSTR, wLanguage : UInt16) : Win32cr::Foundation::HRSRC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FindResourceExW(hModule, lpType, lpName, wLanguage), "kernel32.dll"
    {% end %}
  end

  def freeLibraryAndExitThread(hLibModule : Win32cr::Foundation::HMODULE, dwExitCode : UInt32) : Void
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FreeLibraryAndExitThread(hLibModule, dwExitCode), "kernel32.dll"
    {% end %}
  end

  def freeResource(hResData : Win32cr::Foundation::HGLOBAL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FreeResource(hResData), "kernel32.dll"
    {% end %}
  end

  def getModuleFileNameA(hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleFileNameA(hModule, lpFilename, nSize), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetModuleFileNameW`, which Crystal's standard library declares in `c/libloaderapi`.
  def getModuleFileNameW(hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.GetModuleFileNameW(Win32cr::LibCBridge.arg(hModule, ::LibC::HMODULE), Win32cr::LibCBridge.arg(lpFilename, ::LibC::LPWSTR), Win32cr::LibCBridge.arg(nSize, ::LibC::DWORD)), UInt32)
    {% end %}
  end

  def getModuleHandleA(lpModuleName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HMODULE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleHandleA(lpModuleName), "kernel32.dll"
    {% end %}
  end

  def getModuleHandleW(lpModuleName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HMODULE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleHandleW(lpModuleName), "kernel32.dll"
    {% end %}
  end

  def getModuleHandleExA(dwFlags : UInt32, lpModuleName : Win32cr::Foundation::PSTR, phModule : Win32cr::Foundation::HMODULE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleHandleExA(dwFlags, lpModuleName, phModule), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetModuleHandleExW`, which Crystal's standard library declares in `c/libloaderapi`.
  def getModuleHandleExW(dwFlags : UInt32, lpModuleName : Win32cr::Foundation::PWSTR, phModule : Win32cr::Foundation::HMODULE*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.GetModuleHandleExW(Win32cr::LibCBridge.arg(dwFlags, ::LibC::DWORD), Win32cr::LibCBridge.arg(lpModuleName, ::LibC::LPWSTR), Win32cr::LibCBridge.arg(phModule, Pointer(::LibC::HMODULE))), Win32cr::Foundation::BOOL)
    {% end %}
  end

  # Forwards to `LibC.GetProcAddress`, which Crystal's standard library declares in `c/libloaderapi`.
  def getProcAddress(hModule : Win32cr::Foundation::HMODULE, lpProcName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::FARPROC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.GetProcAddress(Win32cr::LibCBridge.arg(hModule, ::LibC::HMODULE), Win32cr::LibCBridge.arg(lpProcName, ::LibC::LPSTR)), Win32cr::Foundation::FARPROC)
    {% end %}
  end

  def loadLibraryExA(lpLibFileName : Win32cr::Foundation::PSTR, hFile : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::LibraryLoader::LOAD_LIBRARY_FLAGS) : Win32cr::Foundation::HMODULE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadLibraryExA(lpLibFileName, hFile, dwFlags), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.LoadLibraryExW`, which Crystal's standard library declares in `c/libloaderapi`.
  def loadLibraryExW(lpLibFileName : Win32cr::Foundation::PWSTR, hFile : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::LibraryLoader::LOAD_LIBRARY_FLAGS) : Win32cr::Foundation::HMODULE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.LoadLibraryExW(Win32cr::LibCBridge.arg(lpLibFileName, ::LibC::LPWSTR), Win32cr::LibCBridge.arg(hFile, ::LibC::HANDLE), Win32cr::LibCBridge.arg(dwFlags, ::LibC::DWORD)), Win32cr::Foundation::HMODULE)
    {% end %}
  end

  def loadResource(hModule : Win32cr::Foundation::HMODULE, hResInfo : Win32cr::Foundation::HRSRC) : Win32cr::Foundation::HGLOBAL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadResource(hModule, hResInfo), "kernel32.dll"
    {% end %}
  end

  def lockResource(hResData : Win32cr::Foundation::HGLOBAL) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LockResource(hResData), "kernel32.dll"
    {% end %}
  end

  def sizeofResource(hModule : Win32cr::Foundation::HMODULE, hResInfo : Win32cr::Foundation::HRSRC) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SizeofResource(hModule, hResInfo), "kernel32.dll"
    {% end %}
  end

  def addDllDirectory(new_directory : Win32cr::Foundation::PWSTR) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AddDllDirectory(new_directory), "kernel32.dll"
    {% end %}
  end

  def removeDllDirectory(cookie : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RemoveDllDirectory(cookie), "kernel32.dll"
    {% end %}
  end

  def setDefaultDllDirectories(directory_flags : Win32cr::System::LibraryLoader::LOAD_LIBRARY_FLAGS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetDefaultDllDirectories(directory_flags), "kernel32.dll"
    {% end %}
  end

  def enumResourceLanguagesExA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpName : Win32cr::Foundation::PSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESLANGPROCA, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceLanguagesExA(hModule, lpType, lpName, lpEnumFunc, lParam, dwFlags, lang_id), "kernel32.dll"
    {% end %}
  end

  def enumResourceLanguagesExW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpName : Win32cr::Foundation::PWSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESLANGPROCW, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceLanguagesExW(hModule, lpType, lpName, lpEnumFunc, lParam, dwFlags, lang_id), "kernel32.dll"
    {% end %}
  end

  def enumResourceNamesExA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESNAMEPROCA, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceNamesExA(hModule, lpType, lpEnumFunc, lParam, dwFlags, lang_id), "kernel32.dll"
    {% end %}
  end

  def enumResourceNamesExW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESNAMEPROCW, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceNamesExW(hModule, lpType, lpEnumFunc, lParam, dwFlags, lang_id), "kernel32.dll"
    {% end %}
  end

  def enumResourceTypesExA(hModule : Win32cr::Foundation::HMODULE, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESTYPEPROCA, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceTypesExA(hModule, lpEnumFunc, lParam, dwFlags, lang_id), "kernel32.dll"
    {% end %}
  end

  def enumResourceTypesExW(hModule : Win32cr::Foundation::HMODULE, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESTYPEPROCW, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceTypesExW(hModule, lpEnumFunc, lParam, dwFlags, lang_id), "kernel32.dll"
    {% end %}
  end

  def findResourceW(hModule : Win32cr::Foundation::HMODULE, lpName : Win32cr::Foundation::PWSTR, lpType : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRSRC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FindResourceW(hModule, lpName, lpType), "kernel32.dll"
    {% end %}
  end

  def loadLibraryA(lpLibFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HMODULE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadLibraryA(lpLibFileName), "kernel32.dll"
    {% end %}
  end

  def loadLibraryW(lpLibFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HMODULE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadLibraryW(lpLibFileName), "kernel32.dll"
    {% end %}
  end

  def enumResourceNamesW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESNAMEPROCW, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceNamesW(hModule, lpType, lpEnumFunc, lParam), "kernel32.dll"
    {% end %}
  end

  def enumResourceNamesA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESNAMEPROCA, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceNamesA(hModule, lpType, lpEnumFunc, lParam), "kernel32.dll"
    {% end %}
  end

  def loadPackagedLibrary(lpwLibFileName : Win32cr::Foundation::PWSTR, reserved : UInt32) : Win32cr::Foundation::HMODULE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadPackagedLibrary(lpwLibFileName, reserved), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-libraryloader-l2-1-0.dll` at runtime: there is no import library for it.
  def queryOptionalDelayLoadedAPI(hParentModule : Win32cr::Foundation::HMODULE, lpDllName : Win32cr::Foundation::PSTR, lpProcName : Win32cr::Foundation::PSTR, reserved : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryOptionalDelayLoadedAPI(hParentModule, lpDllName, lpProcName, reserved), "api-ms-win-core-libraryloader-l2-1-0.dll", link: false
    {% end %}
  end

  def loadModule(lpModuleName : Win32cr::Foundation::PSTR, lpParameterBlock : Void*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadModule(lpModuleName, lpParameterBlock), "kernel32.dll"
    {% end %}
  end

  def findResourceA(hModule : Win32cr::Foundation::HMODULE, lpName : Win32cr::Foundation::PSTR, lpType : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRSRC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FindResourceA(hModule, lpName, lpType), "kernel32.dll"
    {% end %}
  end

  def findResourceExA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpName : Win32cr::Foundation::PSTR, wLanguage : UInt16) : Win32cr::Foundation::HRSRC
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FindResourceExA(hModule, lpType, lpName, wLanguage), "kernel32.dll"
    {% end %}
  end

  def enumResourceTypesA(hModule : Win32cr::Foundation::HMODULE, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESTYPEPROCA, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceTypesA(hModule, lpEnumFunc, lParam), "kernel32.dll"
    {% end %}
  end

  def enumResourceTypesW(hModule : Win32cr::Foundation::HMODULE, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESTYPEPROCW, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceTypesW(hModule, lpEnumFunc, lParam), "kernel32.dll"
    {% end %}
  end

  def enumResourceLanguagesA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpName : Win32cr::Foundation::PSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESLANGPROCA, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceLanguagesA(hModule, lpType, lpName, lpEnumFunc, lParam), "kernel32.dll"
    {% end %}
  end

  def enumResourceLanguagesW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpName : Win32cr::Foundation::PWSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESLANGPROCW, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumResourceLanguagesW(hModule, lpType, lpName, lpEnumFunc, lParam), "kernel32.dll"
    {% end %}
  end

  def beginUpdateResourceA(pFileName : Win32cr::Foundation::PSTR, bDeleteExistingResources : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BeginUpdateResourceA(pFileName, bDeleteExistingResources), "kernel32.dll"
    {% end %}
  end

  def beginUpdateResourceW(pFileName : Win32cr::Foundation::PWSTR, bDeleteExistingResources : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.BeginUpdateResourceW(pFileName, bDeleteExistingResources), "kernel32.dll"
    {% end %}
  end

  def updateResourceA(hUpdate : Win32cr::Foundation::HANDLE, lpType : Win32cr::Foundation::PSTR, lpName : Win32cr::Foundation::PSTR, wLanguage : UInt16, lpData : Void*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UpdateResourceA(hUpdate, lpType, lpName, wLanguage, lpData, cb), "kernel32.dll"
    {% end %}
  end

  def updateResourceW(hUpdate : Win32cr::Foundation::HANDLE, lpType : Win32cr::Foundation::PWSTR, lpName : Win32cr::Foundation::PWSTR, wLanguage : UInt16, lpData : Void*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UpdateResourceW(hUpdate, lpType, lpName, wLanguage, lpData, cb), "kernel32.dll"
    {% end %}
  end

  def endUpdateResourceA(hUpdate : Win32cr::Foundation::HANDLE, fDiscard : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EndUpdateResourceA(hUpdate, fDiscard), "kernel32.dll"
    {% end %}
  end

  def endUpdateResourceW(hUpdate : Win32cr::Foundation::HANDLE, fDiscard : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EndUpdateResourceW(hUpdate, fDiscard), "kernel32.dll"
    {% end %}
  end

  def setDllDirectoryA(lpPathName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetDllDirectoryA(lpPathName), "kernel32.dll"
    {% end %}
  end

  def setDllDirectoryW(lpPathName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetDllDirectoryW(lpPathName), "kernel32.dll"
    {% end %}
  end

  def getDllDirectoryA(nBufferLength : UInt32, lpBuffer : Win32cr::Foundation::PSTR) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDllDirectoryA(nBufferLength, lpBuffer), "kernel32.dll"
    {% end %}
  end

  def getDllDirectoryW(nBufferLength : UInt32, lpBuffer : Win32cr::Foundation::PWSTR) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDllDirectoryW(nBufferLength, lpBuffer), "kernel32.dll"
    {% end %}
  end

  @[Link("kernel32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun DisableThreadLibraryCalls(hLibModule : Win32cr::Foundation::HMODULE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun FindResourceExW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpName : Win32cr::Foundation::PWSTR, wLanguage : UInt16) : Win32cr::Foundation::HRSRC

    # :nodoc:
    fun FreeLibraryAndExitThread(hLibModule : Win32cr::Foundation::HMODULE, dwExitCode : UInt32) : Void

    # :nodoc:
    fun FreeResource(hResData : Win32cr::Foundation::HGLOBAL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetModuleFileNameA(hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # Commented out due to being part of LibC (declared in c/libloaderapi)
    # :nodoc:
    #fun GetModuleFileNameW(hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetModuleHandleA(lpModuleName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HMODULE

    # :nodoc:
    fun GetModuleHandleW(lpModuleName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HMODULE

    # :nodoc:
    fun GetModuleHandleExA(dwFlags : UInt32, lpModuleName : Win32cr::Foundation::PSTR, phModule : Win32cr::Foundation::HMODULE*) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/libloaderapi)
    # :nodoc:
    #fun GetModuleHandleExW(dwFlags : UInt32, lpModuleName : Win32cr::Foundation::PWSTR, phModule : Win32cr::Foundation::HMODULE*) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/libloaderapi)
    # :nodoc:
    #fun GetProcAddress(hModule : Win32cr::Foundation::HMODULE, lpProcName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::FARPROC

    # :nodoc:
    fun LoadLibraryExA(lpLibFileName : Win32cr::Foundation::PSTR, hFile : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::LibraryLoader::LOAD_LIBRARY_FLAGS) : Win32cr::Foundation::HMODULE

    # Commented out due to being part of LibC (declared in c/libloaderapi)
    # :nodoc:
    #fun LoadLibraryExW(lpLibFileName : Win32cr::Foundation::PWSTR, hFile : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::LibraryLoader::LOAD_LIBRARY_FLAGS) : Win32cr::Foundation::HMODULE

    # :nodoc:
    fun LoadResource(hModule : Win32cr::Foundation::HMODULE, hResInfo : Win32cr::Foundation::HRSRC) : Win32cr::Foundation::HGLOBAL

    # :nodoc:
    fun LockResource(hResData : Win32cr::Foundation::HGLOBAL) : Void*

    # :nodoc:
    fun SizeofResource(hModule : Win32cr::Foundation::HMODULE, hResInfo : Win32cr::Foundation::HRSRC) : UInt32

    # :nodoc:
    fun AddDllDirectory(new_directory : Win32cr::Foundation::PWSTR) : Void*

    # :nodoc:
    fun RemoveDllDirectory(cookie : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetDefaultDllDirectories(directory_flags : Win32cr::System::LibraryLoader::LOAD_LIBRARY_FLAGS) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceLanguagesExA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpName : Win32cr::Foundation::PSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESLANGPROCA, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceLanguagesExW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpName : Win32cr::Foundation::PWSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESLANGPROCW, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceNamesExA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESNAMEPROCA, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceNamesExW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESNAMEPROCW, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceTypesExA(hModule : Win32cr::Foundation::HMODULE, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESTYPEPROCA, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceTypesExW(hModule : Win32cr::Foundation::HMODULE, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESTYPEPROCW, lParam : LibC::IntPtrT, dwFlags : UInt32, lang_id : UInt16) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun FindResourceW(hModule : Win32cr::Foundation::HMODULE, lpName : Win32cr::Foundation::PWSTR, lpType : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRSRC

    # :nodoc:
    fun LoadLibraryA(lpLibFileName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HMODULE

    # :nodoc:
    fun LoadLibraryW(lpLibFileName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HMODULE

    # :nodoc:
    fun EnumResourceNamesW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESNAMEPROCW, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceNamesA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESNAMEPROCA, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun LoadPackagedLibrary(lpwLibFileName : Win32cr::Foundation::PWSTR, reserved : UInt32) : Win32cr::Foundation::HMODULE

    # QueryOptionalDelayLoadedAPI is loaded from api-ms-win-core-libraryloader-l2-1-0.dll at runtime; there is no import library for it.

    # :nodoc:
    fun LoadModule(lpModuleName : Win32cr::Foundation::PSTR, lpParameterBlock : Void*) : UInt32

    # :nodoc:
    fun FindResourceA(hModule : Win32cr::Foundation::HMODULE, lpName : Win32cr::Foundation::PSTR, lpType : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRSRC

    # :nodoc:
    fun FindResourceExA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpName : Win32cr::Foundation::PSTR, wLanguage : UInt16) : Win32cr::Foundation::HRSRC

    # :nodoc:
    fun EnumResourceTypesA(hModule : Win32cr::Foundation::HMODULE, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESTYPEPROCA, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceTypesW(hModule : Win32cr::Foundation::HMODULE, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESTYPEPROCW, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceLanguagesA(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PSTR, lpName : Win32cr::Foundation::PSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESLANGPROCA, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumResourceLanguagesW(hModule : Win32cr::Foundation::HMODULE, lpType : Win32cr::Foundation::PWSTR, lpName : Win32cr::Foundation::PWSTR, lpEnumFunc : Win32cr::System::LibraryLoader::ENUMRESLANGPROCW, lParam : LibC::IntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun BeginUpdateResourceA(pFileName : Win32cr::Foundation::PSTR, bDeleteExistingResources : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun BeginUpdateResourceW(pFileName : Win32cr::Foundation::PWSTR, bDeleteExistingResources : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun UpdateResourceA(hUpdate : Win32cr::Foundation::HANDLE, lpType : Win32cr::Foundation::PSTR, lpName : Win32cr::Foundation::PSTR, wLanguage : UInt16, lpData : Void*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun UpdateResourceW(hUpdate : Win32cr::Foundation::HANDLE, lpType : Win32cr::Foundation::PWSTR, lpName : Win32cr::Foundation::PWSTR, wLanguage : UInt16, lpData : Void*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EndUpdateResourceA(hUpdate : Win32cr::Foundation::HANDLE, fDiscard : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EndUpdateResourceW(hUpdate : Win32cr::Foundation::HANDLE, fDiscard : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetDllDirectoryA(lpPathName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetDllDirectoryW(lpPathName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetDllDirectoryA(nBufferLength : UInt32, lpBuffer : Win32cr::Foundation::PSTR) : UInt32

    # :nodoc:
    fun GetDllDirectoryW(nBufferLength : UInt32, lpBuffer : Win32cr::Foundation::PWSTR) : UInt32

  end
  {% end %}
end