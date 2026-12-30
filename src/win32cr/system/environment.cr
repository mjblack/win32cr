require "./../foundation.cr"
require "c/processenv"
require "./../libc_bridge.cr"

module Win32cr::System::Environment
  extend self
  {% if flag?(:x86_64) %}
  alias VBS_BASIC_ENCLAVE_BASIC_CALL_RETURN_FROM_EXCEPTION = Proc(Win32cr::System::Environment::VBS_BASIC_ENCLAVE_EXCEPTION_AMD64*, Int32)
  {% end %}

  {% if flag?(:x86_64) || flag?(:aarch64) %}
  alias VBS_BASIC_ENCLAVE_BASIC_CALL_TERMINATE_THREAD = Proc(Win32cr::System::Environment::VBS_BASIC_ENCLAVE_THREAD_DESCRIPTOR64*, Int32)
  {% end %}

  {% if flag?(:x86_64) || flag?(:aarch64) %}
  alias VBS_BASIC_ENCLAVE_BASIC_CALL_INTERRUPT_THREAD = Proc(Win32cr::System::Environment::VBS_BASIC_ENCLAVE_THREAD_DESCRIPTOR64*, Int32)
  {% end %}

  {% if flag?(:x86_64) || flag?(:aarch64) %}
  alias VBS_BASIC_ENCLAVE_BASIC_CALL_CREATE_THREAD = Proc(Win32cr::System::Environment::VBS_BASIC_ENCLAVE_THREAD_DESCRIPTOR64*, Int32)
  {% end %}

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_RETURN_FROM_ENCLAVE = Proc(LibC::UIntPtrT, Nil)

  {% if flag?(:i386) || flag?(:aarch64) %}
  alias VBS_BASIC_ENCLAVE_BASIC_CALL_RETURN_FROM_EXCEPTION = Proc(Void*, Int32)
  {% end %}

  {% if flag?(:i386) %}
  alias VBS_BASIC_ENCLAVE_BASIC_CALL_TERMINATE_THREAD = Proc(Win32cr::System::Environment::VBS_BASIC_ENCLAVE_THREAD_DESCRIPTOR32*, Int32)
  {% end %}

  {% if flag?(:i386) %}
  alias VBS_BASIC_ENCLAVE_BASIC_CALL_INTERRUPT_THREAD = Proc(Win32cr::System::Environment::VBS_BASIC_ENCLAVE_THREAD_DESCRIPTOR32*, Int32)
  {% end %}

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_COMMIT_PAGES = Proc(Void*, LibC::UIntPtrT, Void*, UInt32, Int32)

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_DECOMMIT_PAGES = Proc(Void*, LibC::UIntPtrT, Int32)

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_PROTECT_PAGES = Proc(Void*, LibC::UIntPtrT, UInt32, Int32)

  {% if flag?(:i386) %}
  alias VBS_BASIC_ENCLAVE_BASIC_CALL_CREATE_THREAD = Proc(Win32cr::System::Environment::VBS_BASIC_ENCLAVE_THREAD_DESCRIPTOR32*, Int32)
  {% end %}

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_GET_ENCLAVE_INFORMATION = Proc(Win32cr::System::Environment::ENCLAVE_INFORMATION*, Int32)

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_KEY = Proc(Win32cr::System::Environment::ENCLAVE_VBS_BASIC_KEY_REQUEST*, UInt32, UInt8*, Int32)

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_REPORT = Proc(UInt8*, Void*, UInt32, UInt32*, Int32)

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_VERIFY_REPORT = Proc(Void*, UInt32, Int32)

  alias VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_RANDOM_DATA = Proc(UInt8*, UInt32, UInt64*, Int32)

  ENCLAVE_RUNTIME_POLICY_ALLOW_FULL_DEBUG = 1_u32
  ENCLAVE_RUNTIME_POLICY_ALLOW_DYNAMIC_DEBUG = 2_u32
  ENCLAVE_UNSEAL_FLAG_STALE_KEY = 1_u32
  ENCLAVE_FLAG_FULL_DEBUG_ENABLED = 1_u32
  ENCLAVE_FLAG_DYNAMIC_DEBUG_ENABLED = 2_u32
  ENCLAVE_FLAG_DYNAMIC_DEBUG_ACTIVE = 4_u32
  VBS_ENCLAVE_REPORT_PKG_HEADER_VERSION_CURRENT = 1_u32
  VBS_ENCLAVE_REPORT_SIGNATURE_SCHEME_SHA256_RSA_PSS_SHA256 = 1_u32
  VBS_ENCLAVE_REPORT_VERSION_CURRENT = 1_u32
  ENCLAVE_REPORT_DATA_LENGTH = 64_u32
  VBS_ENCLAVE_VARDATA_INVALID = 0_u32
  VBS_ENCLAVE_VARDATA_MODULE = 1_u32
  VBS_ENCLAVE_VARDATA_PACKAGE = 2_u32
  ENCLAVE_VBS_BASIC_KEY_FLAG_MEASUREMENT = 1_u32
  ENCLAVE_VBS_BASIC_KEY_FLAG_FAMILY_ID = 2_u32
  ENCLAVE_VBS_BASIC_KEY_FLAG_IMAGE_ID = 4_u32
  ENCLAVE_VBS_BASIC_KEY_FLAG_DEBUG_KEY = 8_u32

  enum ENCLAVE_SEALING_IDENTITY_POLICY
    ENCLAVE_IDENTITY_POLICY_SEAL_INVALID = 0_i32
    ENCLAVE_IDENTITY_POLICY_SEAL_EXACT_CODE = 1_i32
    ENCLAVE_IDENTITY_POLICY_SEAL_SAME_PRIMARY_CODE = 2_i32
    ENCLAVE_IDENTITY_POLICY_SEAL_SAME_IMAGE = 3_i32
    ENCLAVE_IDENTITY_POLICY_SEAL_SAME_FAMILY = 4_i32
    ENCLAVE_IDENTITY_POLICY_SEAL_SAME_AUTHOR = 5_i32
  end

  @[Extern]
  @[Packed]
  struct ENCLAVE_IDENTITY
    property owner_id : UInt8[32]
    property unique_id : UInt8[32]
    property author_id : UInt8[32]
    property family_id : UInt8[16]
    property image_id : UInt8[16]
    property enclave_svn : UInt32
    property secure_kernel_svn : UInt32
    property platform_svn : UInt32
    property flags : UInt32
    property signing_level : UInt32
    property enclave_type : UInt32
    def initialize(@owner_id : UInt8[32], @unique_id : UInt8[32], @author_id : UInt8[32], @family_id : UInt8[16], @image_id : UInt8[16], @enclave_svn : UInt32, @secure_kernel_svn : UInt32, @platform_svn : UInt32, @flags : UInt32, @signing_level : UInt32, @enclave_type : UInt32)
    end
  end

  @[Extern]
  @[Packed]
  struct ENCLAVE_PACKAGE_IDENTITY
    property package_id : UInt8[32]
    property package_svn : UInt64
    def initialize(@package_id : UInt8[32], @package_svn : UInt64)
    end
  end

  @[Extern]
  @[Packed]
  struct VBS_ENCLAVE_REPORT_PKG_HEADER
    property package_size : UInt32
    property version : UInt32
    property signature_scheme : UInt32
    property signed_statement_size : UInt32
    property signature_size : UInt32
    property reserved : UInt32
    def initialize(@package_size : UInt32, @version : UInt32, @signature_scheme : UInt32, @signed_statement_size : UInt32, @signature_size : UInt32, @reserved : UInt32)
    end
  end

  @[Extern]
  @[Packed]
  struct VBS_ENCLAVE_REPORT
    property report_size : UInt32
    property report_version : UInt32
    property enclave_data : UInt8[64]
    property enclave_identity : Win32cr::System::Environment::ENCLAVE_IDENTITY
    def initialize(@report_size : UInt32, @report_version : UInt32, @enclave_data : UInt8[64], @enclave_identity : Win32cr::System::Environment::ENCLAVE_IDENTITY)
    end
  end

  @[Extern]
  @[Packed]
  struct VBS_ENCLAVE_REPORT_VARDATA_HEADER
    property data_type : UInt32
    property size : UInt32
    def initialize(@data_type : UInt32, @size : UInt32)
    end
  end

  @[Extern]
  @[Packed]
  struct VBS_ENCLAVE_REPORT_MODULE
    property header : Win32cr::System::Environment::VBS_ENCLAVE_REPORT_VARDATA_HEADER
    property unique_id : UInt8[32]
    property author_id : UInt8[32]
    property family_id : UInt8[16]
    property image_id : UInt8[16]
    property svn : UInt32
    property module_name : UInt16[1]
    def initialize(@header : Win32cr::System::Environment::VBS_ENCLAVE_REPORT_VARDATA_HEADER, @unique_id : UInt8[32], @author_id : UInt8[32], @family_id : UInt8[16], @image_id : UInt8[16], @svn : UInt32, @module_name : UInt16[1])
    end
  end

  @[Extern]
  struct VBS_ENCLAVE_REPORT_PACKAGE_ID
    property header : Win32cr::System::Environment::VBS_ENCLAVE_REPORT_VARDATA_HEADER
    property package_identity : Win32cr::System::Environment::ENCLAVE_PACKAGE_IDENTITY
    def initialize(@header : Win32cr::System::Environment::VBS_ENCLAVE_REPORT_VARDATA_HEADER, @package_identity : Win32cr::System::Environment::ENCLAVE_PACKAGE_IDENTITY)
    end
  end

  @[Extern]
  struct ENCLAVE_INFORMATION
    property enclave_type : UInt32
    property reserved : UInt32
    property base_address : Void*
    property size : LibC::UIntPtrT
    property identity : Win32cr::System::Environment::ENCLAVE_IDENTITY
    def initialize(@enclave_type : UInt32, @reserved : UInt32, @base_address : Void*, @size : LibC::UIntPtrT, @identity : Win32cr::System::Environment::ENCLAVE_IDENTITY)
    end
  end

  @[Extern]
  struct VBS_BASIC_ENCLAVE_THREAD_DESCRIPTOR32
    property thread_context : UInt32[4]
    property entry_point : UInt32
    property stack_pointer : UInt32
    property exception_entry_point : UInt32
    property exception_stack : UInt32
    property exception_active : UInt32
    def initialize(@thread_context : UInt32[4], @entry_point : UInt32, @stack_pointer : UInt32, @exception_entry_point : UInt32, @exception_stack : UInt32, @exception_active : UInt32)
    end
  end

  @[Extern]
  struct VBS_BASIC_ENCLAVE_THREAD_DESCRIPTOR64
    property thread_context : UInt64[4]
    property entry_point : UInt64
    property stack_pointer : UInt64
    property exception_entry_point : UInt64
    property exception_stack : UInt64
    property exception_active : UInt32
    def initialize(@thread_context : UInt64[4], @entry_point : UInt64, @stack_pointer : UInt64, @exception_entry_point : UInt64, @exception_stack : UInt64, @exception_active : UInt32)
    end
  end

  @[Extern]
  struct VBS_BASIC_ENCLAVE_EXCEPTION_AMD64
    property exception_code : UInt32
    property number_parameters : UInt32
    property exception_information : LibC::UIntPtrT[3]
    property exception_rax : LibC::UIntPtrT
    property exception_rcx : LibC::UIntPtrT
    property exception_rip : LibC::UIntPtrT
    property exception_rflags : LibC::UIntPtrT
    property exception_rsp : LibC::UIntPtrT
    def initialize(@exception_code : UInt32, @number_parameters : UInt32, @exception_information : LibC::UIntPtrT[3], @exception_rax : LibC::UIntPtrT, @exception_rcx : LibC::UIntPtrT, @exception_rip : LibC::UIntPtrT, @exception_rflags : LibC::UIntPtrT, @exception_rsp : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct ENCLAVE_VBS_BASIC_KEY_REQUEST
    property request_size : UInt32
    property flags : UInt32
    property enclave_svn : UInt32
    property system_key_id : UInt32
    property current_system_key_id : UInt32
    def initialize(@request_size : UInt32, @flags : UInt32, @enclave_svn : UInt32, @system_key_id : UInt32, @current_system_key_id : UInt32)
    end
  end

  @[Extern]
  struct VBS_BASIC_ENCLAVE_SYSCALL_PAGE
    property return_from_enclave : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_RETURN_FROM_ENCLAVE
    property return_from_exception : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_RETURN_FROM_EXCEPTION
    property terminate_thread : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_TERMINATE_THREAD
    property interrupt_thread : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_INTERRUPT_THREAD
    property commit_pages : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_COMMIT_PAGES
    property decommit_pages : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_DECOMMIT_PAGES
    property protect_pages : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_PROTECT_PAGES
    property create_thread : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_CREATE_THREAD
    property get_enclave_information : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_GET_ENCLAVE_INFORMATION
    property generate_key : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_KEY
    property generate_report : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_REPORT
    property verify_report : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_VERIFY_REPORT
    property generate_random_data : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_RANDOM_DATA
    def initialize(@return_from_enclave : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_RETURN_FROM_ENCLAVE, @return_from_exception : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_RETURN_FROM_EXCEPTION, @terminate_thread : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_TERMINATE_THREAD, @interrupt_thread : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_INTERRUPT_THREAD, @commit_pages : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_COMMIT_PAGES, @decommit_pages : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_DECOMMIT_PAGES, @protect_pages : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_PROTECT_PAGES, @create_thread : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_CREATE_THREAD, @get_enclave_information : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_GET_ENCLAVE_INFORMATION, @generate_key : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_KEY, @generate_report : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_REPORT, @verify_report : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_VERIFY_REPORT, @generate_random_data : Win32cr::System::Environment::VBS_BASIC_ENCLAVE_BASIC_CALL_GENERATE_RANDOM_DATA)
    end
  end

  @[Extern]
  struct PS_TRUSTLET_TKSESSION_ID
    property session_id : UInt64[4]
    def initialize(@session_id : UInt64[4])
    end
  end

  @[Extern]
  @[Packed]
  struct TRUSTLET_BINDING_DATA
    property trustlet_identity : UInt64
    property trustlet_session_id : Win32cr::System::Environment::PS_TRUSTLET_TKSESSION_ID
    property trustlet_svn : UInt32
    property reserved1 : UInt32
    property reserved2 : UInt64
    def initialize(@trustlet_identity : UInt64, @trustlet_session_id : Win32cr::System::Environment::PS_TRUSTLET_TKSESSION_ID, @trustlet_svn : UInt32, @reserved1 : UInt32, @reserved2 : UInt64)
    end
  end

  def setEnvironmentStringsW(new_environment : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetEnvironmentStringsW(new_environment), "kernel32.dll"
    {% end %}
  end

  def getCommandLineA : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCommandLineA, "kernel32.dll"
    {% end %}
  end

  def getCommandLineW : Win32cr::Foundation::PWSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCommandLineW, "kernel32.dll"
    {% end %}
  end

  def getEnvironmentStrings : Win32cr::Foundation::PSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetEnvironmentStrings, "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetEnvironmentStringsW`, which Crystal's standard library declares in `c/processenv`.
  def getEnvironmentStringsW : Win32cr::Foundation::PWSTR
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.GetEnvironmentStringsW, Win32cr::Foundation::PWSTR)
    {% end %}
  end

  def freeEnvironmentStringsA(penv : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FreeEnvironmentStringsA(penv), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.FreeEnvironmentStringsW`, which Crystal's standard library declares in `c/processenv`.
  def freeEnvironmentStringsW(penv : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.FreeEnvironmentStringsW(Win32cr::LibCBridge.arg(penv, ::LibC::LPWCH)), Win32cr::Foundation::BOOL)
    {% end %}
  end

  def getEnvironmentVariableA(lpName : Win32cr::Foundation::PSTR, lpBuffer : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetEnvironmentVariableA(lpName, lpBuffer, nSize), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetEnvironmentVariableW`, which Crystal's standard library declares in `c/processenv`.
  def getEnvironmentVariableW(lpName : Win32cr::Foundation::PWSTR, lpBuffer : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.GetEnvironmentVariableW(Win32cr::LibCBridge.arg(lpName, ::LibC::LPWSTR), Win32cr::LibCBridge.arg(lpBuffer, ::LibC::LPWSTR), Win32cr::LibCBridge.arg(nSize, ::LibC::DWORD)), UInt32)
    {% end %}
  end

  def setEnvironmentVariableA(lpName : Win32cr::Foundation::PSTR, lpValue : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetEnvironmentVariableA(lpName, lpValue), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.SetEnvironmentVariableW`, which Crystal's standard library declares in `c/processenv`.
  def setEnvironmentVariableW(lpName : Win32cr::Foundation::PWSTR, lpValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.SetEnvironmentVariableW(Win32cr::LibCBridge.arg(lpName, ::LibC::LPWSTR), Win32cr::LibCBridge.arg(lpValue, ::LibC::LPWSTR)), Win32cr::Foundation::BOOL)
    {% end %}
  end

  def expandEnvironmentStringsA(lpSrc : Win32cr::Foundation::PSTR, lpDst : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ExpandEnvironmentStringsA(lpSrc, lpDst, nSize), "kernel32.dll"
    {% end %}
  end

  def expandEnvironmentStringsW(lpSrc : Win32cr::Foundation::PWSTR, lpDst : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ExpandEnvironmentStringsW(lpSrc, lpDst, nSize), "kernel32.dll"
    {% end %}
  end

  def setCurrentDirectoryA(lpPathName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetCurrentDirectoryA(lpPathName), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.SetCurrentDirectoryW`, which Crystal's standard library declares in `c/processenv`.
  def setCurrentDirectoryW(lpPathName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.SetCurrentDirectoryW(Win32cr::LibCBridge.arg(lpPathName, ::LibC::LPWSTR)), Win32cr::Foundation::BOOL)
    {% end %}
  end

  def getCurrentDirectoryA(nBufferLength : UInt32, lpBuffer : Win32cr::Foundation::PSTR) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetCurrentDirectoryA(nBufferLength, lpBuffer), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetCurrentDirectoryW`, which Crystal's standard library declares in `c/processenv`.
  def getCurrentDirectoryW(nBufferLength : UInt32, lpBuffer : Win32cr::Foundation::PWSTR) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.GetCurrentDirectoryW(Win32cr::LibCBridge.arg(nBufferLength, ::LibC::DWORD), Win32cr::LibCBridge.arg(lpBuffer, ::LibC::LPWSTR)), UInt32)
    {% end %}
  end

  def needCurrentDirectoryForExePathA(exe_name : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.NeedCurrentDirectoryForExePathA(exe_name), "kernel32.dll"
    {% end %}
  end

  def needCurrentDirectoryForExePathW(exe_name : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.NeedCurrentDirectoryForExePathW(exe_name), "kernel32.dll"
    {% end %}
  end

  def createEnvironmentBlock(lpEnvironment : Void**, hToken : Win32cr::Foundation::HANDLE, bInherit : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateEnvironmentBlock(lpEnvironment, hToken, bInherit), "userenv.dll"
    {% end %}
  end

  def destroyEnvironmentBlock(lpEnvironment : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DestroyEnvironmentBlock(lpEnvironment), "userenv.dll"
    {% end %}
  end

  def expandEnvironmentStringsForUserA(hToken : Win32cr::Foundation::HANDLE, lpSrc : Win32cr::Foundation::PSTR, lpDest : Win32cr::Foundation::PSTR, dwSize : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ExpandEnvironmentStringsForUserA(hToken, lpSrc, lpDest, dwSize), "userenv.dll"
    {% end %}
  end

  def expandEnvironmentStringsForUserW(hToken : Win32cr::Foundation::HANDLE, lpSrc : Win32cr::Foundation::PWSTR, lpDest : Win32cr::Foundation::PWSTR, dwSize : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ExpandEnvironmentStringsForUserW(hToken, lpSrc, lpDest, dwSize), "userenv.dll"
    {% end %}
  end

  def isEnclaveTypeSupported(flEnclaveType : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsEnclaveTypeSupported(flEnclaveType), "kernel32.dll"
    {% end %}
  end

  def createEnclave(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, dwInitialCommitment : LibC::UIntPtrT, flEnclaveType : UInt32, lpEnclaveInformation : Void*, dwInfoLength : UInt32, lpEnclaveError : UInt32*) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateEnclave(hProcess, lpAddress, dwSize, dwInitialCommitment, flEnclaveType, lpEnclaveInformation, dwInfoLength, lpEnclaveError), "kernel32.dll"
    {% end %}
  end

  def loadEnclaveData(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, lpBuffer : Void*, nSize : LibC::UIntPtrT, flProtect : UInt32, lpPageInformation : Void*, dwInfoLength : UInt32, lpNumberOfBytesWritten : LibC::UIntPtrT*, lpEnclaveError : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadEnclaveData(hProcess, lpAddress, lpBuffer, nSize, flProtect, lpPageInformation, dwInfoLength, lpNumberOfBytesWritten, lpEnclaveError), "kernel32.dll"
    {% end %}
  end

  def initializeEnclave(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, lpEnclaveInformation : Void*, dwInfoLength : UInt32, lpEnclaveError : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.InitializeEnclave(hProcess, lpAddress, lpEnclaveInformation, dwInfoLength, lpEnclaveError), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-enclave-l1-1-1.dll` at runtime: there is no import library for it.
  def loadEnclaveImageA(lpEnclaveAddress : Void*, lpImageName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadEnclaveImageA(lpEnclaveAddress, lpImageName), "api-ms-win-core-enclave-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-enclave-l1-1-1.dll` at runtime: there is no import library for it.
  def loadEnclaveImageW(lpEnclaveAddress : Void*, lpImageName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LoadEnclaveImageW(lpEnclaveAddress, lpImageName), "api-ms-win-core-enclave-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def callEnclave(lpRoutine : LibC::IntPtrT, lpParameter : Void*, fWaitForThread : Win32cr::Foundation::BOOL, lpReturnValue : Void**) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CallEnclave(lpRoutine, lpParameter, fWaitForThread, lpReturnValue), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def terminateEnclave(lpAddress : Void*, fWait : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.TerminateEnclave(lpAddress, fWait), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-enclave-l1-1-1.dll` at runtime: there is no import library for it.
  def deleteEnclave(lpAddress : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DeleteEnclave(lpAddress), "api-ms-win-core-enclave-l1-1-1.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveGetAttestationReport(enclave_data : UInt8*, report : Void*, buffer_size : UInt32, output_size : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveGetAttestationReport(enclave_data, report, buffer_size, output_size), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveVerifyAttestationReport(enclave_type : UInt32, report : Void*, report_size : UInt32) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveVerifyAttestationReport(enclave_type, report, report_size), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveSealData(data_to_encrypt : Void*, data_to_encrypt_size : UInt32, identity_policy : Win32cr::System::Environment::ENCLAVE_SEALING_IDENTITY_POLICY, runtime_policy : UInt32, protected_blob : Void*, buffer_size : UInt32, protected_blob_size : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveSealData(data_to_encrypt, data_to_encrypt_size, identity_policy, runtime_policy, protected_blob, buffer_size, protected_blob_size), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveUnsealData(protected_blob : Void*, protected_blob_size : UInt32, decrypted_data : Void*, buffer_size : UInt32, decrypted_data_size : UInt32*, sealing_identity : Win32cr::System::Environment::ENCLAVE_IDENTITY*, unsealing_flags : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveUnsealData(protected_blob, protected_blob_size, decrypted_data, buffer_size, decrypted_data_size, sealing_identity, unsealing_flags), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveEncryptDataForTrustlet(data_to_encrypt : Void*, data_to_encrypt_size : UInt32, trustlet_binding_data : Win32cr::System::Environment::TRUSTLET_BINDING_DATA*, encrypted_data : Void*, buffer_size : UInt32, encrypted_data_size : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveEncryptDataForTrustlet(data_to_encrypt, data_to_encrypt_size, trustlet_binding_data, encrypted_data, buffer_size, encrypted_data_size), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveGetEnclaveInformation(information_size : UInt32, enclave_information : Win32cr::System::Environment::ENCLAVE_INFORMATION*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveGetEnclaveInformation(information_size, enclave_information), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveUsesAttestedKeys : Win32cr::Foundation::BOOLEAN
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveUsesAttestedKeys, "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveRestrictContainingProcessAccess(restrict_access : Win32cr::Foundation::BOOL, previously_restricted : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveRestrictContainingProcessAccess(restrict_access, previously_restricted), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveCopyIntoEnclave(enclave_address : Void*, unsecure_address : Void*, number_of_bytes : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveCopyIntoEnclave(enclave_address, unsecure_address, number_of_bytes), "vertdll.dll", link: false
    {% end %}
  end

  # Loaded from `vertdll.dll` at runtime: there is no import library for it.
  def enclaveCopyOutOfEnclave(unsecure_address : Void*, enclave_address : Void*, number_of_bytes : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnclaveCopyOutOfEnclave(unsecure_address, enclave_address, number_of_bytes), "vertdll.dll", link: false
    {% end %}
  end

  @[Link("kernel32")]
  @[Link("userenv")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun SetEnvironmentStringsW(new_environment : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetCommandLineA : Win32cr::Foundation::PSTR

    # :nodoc:
    fun GetCommandLineW : Win32cr::Foundation::PWSTR

    # :nodoc:
    fun GetEnvironmentStrings : Win32cr::Foundation::PSTR

    # Commented out due to being part of LibC (declared in c/processenv)
    # :nodoc:
    #fun GetEnvironmentStringsW : Win32cr::Foundation::PWSTR

    # :nodoc:
    fun FreeEnvironmentStringsA(penv : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/processenv)
    # :nodoc:
    #fun FreeEnvironmentStringsW(penv : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetEnvironmentVariableA(lpName : Win32cr::Foundation::PSTR, lpBuffer : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # Commented out due to being part of LibC (declared in c/processenv)
    # :nodoc:
    #fun GetEnvironmentVariableW(lpName : Win32cr::Foundation::PWSTR, lpBuffer : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun SetEnvironmentVariableA(lpName : Win32cr::Foundation::PSTR, lpValue : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/processenv)
    # :nodoc:
    #fun SetEnvironmentVariableW(lpName : Win32cr::Foundation::PWSTR, lpValue : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ExpandEnvironmentStringsA(lpSrc : Win32cr::Foundation::PSTR, lpDst : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun ExpandEnvironmentStringsW(lpSrc : Win32cr::Foundation::PWSTR, lpDst : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun SetCurrentDirectoryA(lpPathName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/processenv)
    # :nodoc:
    #fun SetCurrentDirectoryW(lpPathName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetCurrentDirectoryA(nBufferLength : UInt32, lpBuffer : Win32cr::Foundation::PSTR) : UInt32

    # Commented out due to being part of LibC (declared in c/processenv)
    # :nodoc:
    #fun GetCurrentDirectoryW(nBufferLength : UInt32, lpBuffer : Win32cr::Foundation::PWSTR) : UInt32

    # :nodoc:
    fun NeedCurrentDirectoryForExePathA(exe_name : Win32cr::Foundation::PSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun NeedCurrentDirectoryForExePathW(exe_name : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CreateEnvironmentBlock(lpEnvironment : Void**, hToken : Win32cr::Foundation::HANDLE, bInherit : Win32cr::Foundation::BOOL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun DestroyEnvironmentBlock(lpEnvironment : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ExpandEnvironmentStringsForUserA(hToken : Win32cr::Foundation::HANDLE, lpSrc : Win32cr::Foundation::PSTR, lpDest : Win32cr::Foundation::PSTR, dwSize : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ExpandEnvironmentStringsForUserW(hToken : Win32cr::Foundation::HANDLE, lpSrc : Win32cr::Foundation::PWSTR, lpDest : Win32cr::Foundation::PWSTR, dwSize : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsEnclaveTypeSupported(flEnclaveType : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CreateEnclave(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, dwInitialCommitment : LibC::UIntPtrT, flEnclaveType : UInt32, lpEnclaveInformation : Void*, dwInfoLength : UInt32, lpEnclaveError : UInt32*) : Void*

    # :nodoc:
    fun LoadEnclaveData(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, lpBuffer : Void*, nSize : LibC::UIntPtrT, flProtect : UInt32, lpPageInformation : Void*, dwInfoLength : UInt32, lpNumberOfBytesWritten : LibC::UIntPtrT*, lpEnclaveError : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun InitializeEnclave(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, lpEnclaveInformation : Void*, dwInfoLength : UInt32, lpEnclaveError : UInt32*) : Win32cr::Foundation::BOOL

    # LoadEnclaveImageA is loaded from api-ms-win-core-enclave-l1-1-1.dll at runtime; there is no import library for it.

    # LoadEnclaveImageW is loaded from api-ms-win-core-enclave-l1-1-1.dll at runtime; there is no import library for it.

    # CallEnclave is loaded from vertdll.dll at runtime; there is no import library for it.

    # TerminateEnclave is loaded from vertdll.dll at runtime; there is no import library for it.

    # DeleteEnclave is loaded from api-ms-win-core-enclave-l1-1-1.dll at runtime; there is no import library for it.

    # EnclaveGetAttestationReport is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveVerifyAttestationReport is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveSealData is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveUnsealData is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveEncryptDataForTrustlet is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveGetEnclaveInformation is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveUsesAttestedKeys is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveRestrictContainingProcessAccess is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveCopyIntoEnclave is loaded from vertdll.dll at runtime; there is no import library for it.

    # EnclaveCopyOutOfEnclave is loaded from vertdll.dll at runtime; there is no import library for it.

  end
  {% end %}
end