require "./../foundation.cr"
require "./../security.cr"
require "./io.cr"
require "./../storage/file_system.cr"
require "c/winbase"
require "./../libc_bridge.cr"

module Win32cr::System::Pipes
  extend self
  PIPE_UNLIMITED_INSTANCES = 255_u32
  NMPWAIT_WAIT_FOREVER = 4294967295_u32
  NMPWAIT_NOWAIT = 1_u32
  NMPWAIT_USE_DEFAULT_WAIT = 0_u32

  @[Flags]
  enum NAMED_PIPE_MODE : UInt32
    PIPE_WAIT = 0_u32
    PIPE_NOWAIT = 1_u32
    PIPE_READMODE_BYTE = 0_u32
    PIPE_READMODE_MESSAGE = 2_u32
    PIPE_CLIENT_END = 0_u32
    PIPE_SERVER_END = 1_u32
    PIPE_TYPE_BYTE = 0_u32
    PIPE_TYPE_MESSAGE = 4_u32
    PIPE_ACCEPT_REMOTE_CLIENTS = 0_u32
    PIPE_REJECT_REMOTE_CLIENTS = 8_u32
  end

  def createPipe(hReadPipe : Win32cr::Foundation::HANDLE*, hWritePipe : Win32cr::Foundation::HANDLE*, lpPipeAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, nSize : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreatePipe(hReadPipe, hWritePipe, lpPipeAttributes, nSize), "kernel32.dll"
    {% end %}
  end

  def connectNamedPipe(hNamedPipe : Win32cr::Foundation::HANDLE, lpOverlapped : Win32cr::System::IO::OVERLAPPED*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ConnectNamedPipe(hNamedPipe, lpOverlapped), "kernel32.dll"
    {% end %}
  end

  def disconnectNamedPipe(hNamedPipe : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DisconnectNamedPipe(hNamedPipe), "kernel32.dll"
    {% end %}
  end

  def setNamedPipeHandleState(hNamedPipe : Win32cr::Foundation::HANDLE, lpMode : Win32cr::System::Pipes::NAMED_PIPE_MODE*, lpMaxCollectionCount : UInt32*, lpCollectDataTimeout : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetNamedPipeHandleState(hNamedPipe, lpMode, lpMaxCollectionCount, lpCollectDataTimeout), "kernel32.dll"
    {% end %}
  end

  def peekNamedPipe(hNamedPipe : Win32cr::Foundation::HANDLE, lpBuffer : Void*, nBufferSize : UInt32, lpBytesRead : UInt32*, lpTotalBytesAvail : UInt32*, lpBytesLeftThisMessage : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PeekNamedPipe(hNamedPipe, lpBuffer, nBufferSize, lpBytesRead, lpTotalBytesAvail, lpBytesLeftThisMessage), "kernel32.dll"
    {% end %}
  end

  def transactNamedPipe(hNamedPipe : Win32cr::Foundation::HANDLE, lpInBuffer : Void*, nInBufferSize : UInt32, lpOutBuffer : Void*, nOutBufferSize : UInt32, lpBytesRead : UInt32*, lpOverlapped : Win32cr::System::IO::OVERLAPPED*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.TransactNamedPipe(hNamedPipe, lpInBuffer, nInBufferSize, lpOutBuffer, nOutBufferSize, lpBytesRead, lpOverlapped), "kernel32.dll"
    {% end %}
  end

  def createNamedPipeW(lpName : Win32cr::Foundation::PWSTR, dwOpenMode : Win32cr::Storage::FileSystem::FILE_FLAGS_AND_ATTRIBUTES, dwPipeMode : Win32cr::System::Pipes::NAMED_PIPE_MODE, nMaxInstances : UInt32, nOutBufferSize : UInt32, nInBufferSize : UInt32, nDefaultTimeOut : UInt32, lpSecurityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateNamedPipeW(lpName, dwOpenMode, dwPipeMode, nMaxInstances, nOutBufferSize, nInBufferSize, nDefaultTimeOut, lpSecurityAttributes), "kernel32.dll"
    {% end %}
  end

  def waitNamedPipeW(lpNamedPipeName : Win32cr::Foundation::PWSTR, nTimeOut : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WaitNamedPipeW(lpNamedPipeName, nTimeOut), "kernel32.dll"
    {% end %}
  end

  def getNamedPipeClientComputerNameW(pipe : Win32cr::Foundation::HANDLE, client_computer_name : Win32cr::Foundation::PWSTR, client_computer_name_length : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeClientComputerNameW(pipe, client_computer_name, client_computer_name_length), "kernel32.dll"
    {% end %}
  end

  def impersonateNamedPipeClient(hNamedPipe : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ImpersonateNamedPipeClient(hNamedPipe), "advapi32.dll"
    {% end %}
  end

  def getNamedPipeInfo(hNamedPipe : Win32cr::Foundation::HANDLE, lpFlags : Win32cr::System::Pipes::NAMED_PIPE_MODE*, lpOutBufferSize : UInt32*, lpInBufferSize : UInt32*, lpMaxInstances : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeInfo(hNamedPipe, lpFlags, lpOutBufferSize, lpInBufferSize, lpMaxInstances), "kernel32.dll"
    {% end %}
  end

  def getNamedPipeHandleStateW(hNamedPipe : Win32cr::Foundation::HANDLE, lpState : Win32cr::System::Pipes::NAMED_PIPE_MODE*, lpCurInstances : UInt32*, lpMaxCollectionCount : UInt32*, lpCollectDataTimeout : UInt32*, lpUserName : Win32cr::Foundation::PWSTR, nMaxUserNameSize : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeHandleStateW(hNamedPipe, lpState, lpCurInstances, lpMaxCollectionCount, lpCollectDataTimeout, lpUserName, nMaxUserNameSize), "kernel32.dll"
    {% end %}
  end

  def callNamedPipeW(lpNamedPipeName : Win32cr::Foundation::PWSTR, lpInBuffer : Void*, nInBufferSize : UInt32, lpOutBuffer : Void*, nOutBufferSize : UInt32, lpBytesRead : UInt32*, nTimeOut : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CallNamedPipeW(lpNamedPipeName, lpInBuffer, nInBufferSize, lpOutBuffer, nOutBufferSize, lpBytesRead, nTimeOut), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.CreateNamedPipeA`, which Crystal's standard library declares in `c/winbase`.
  def createNamedPipeA(lpName : Win32cr::Foundation::PSTR, dwOpenMode : Win32cr::Storage::FileSystem::FILE_FLAGS_AND_ATTRIBUTES, dwPipeMode : Win32cr::System::Pipes::NAMED_PIPE_MODE, nMaxInstances : UInt32, nOutBufferSize : UInt32, nInBufferSize : UInt32, nDefaultTimeOut : UInt32, lpSecurityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.CreateNamedPipeA(Win32cr::LibCBridge.arg(lpName, ::LibC::LPSTR), Win32cr::LibCBridge.arg(dwOpenMode, ::LibC::DWORD), Win32cr::LibCBridge.arg(dwPipeMode, ::LibC::DWORD), Win32cr::LibCBridge.arg(nMaxInstances, ::LibC::DWORD), Win32cr::LibCBridge.arg(nOutBufferSize, ::LibC::DWORD), Win32cr::LibCBridge.arg(nInBufferSize, ::LibC::DWORD), Win32cr::LibCBridge.arg(nDefaultTimeOut, ::LibC::DWORD), Win32cr::LibCBridge.arg(lpSecurityAttributes, Pointer(::LibC::SECURITY_ATTRIBUTES))), Win32cr::Foundation::HANDLE)
    {% end %}
  end

  def getNamedPipeHandleStateA(hNamedPipe : Win32cr::Foundation::HANDLE, lpState : Win32cr::System::Pipes::NAMED_PIPE_MODE*, lpCurInstances : UInt32*, lpMaxCollectionCount : UInt32*, lpCollectDataTimeout : UInt32*, lpUserName : Win32cr::Foundation::PSTR, nMaxUserNameSize : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeHandleStateA(hNamedPipe, lpState, lpCurInstances, lpMaxCollectionCount, lpCollectDataTimeout, lpUserName, nMaxUserNameSize), "kernel32.dll"
    {% end %}
  end

  def callNamedPipeA(lpNamedPipeName : Win32cr::Foundation::PSTR, lpInBuffer : Void*, nInBufferSize : UInt32, lpOutBuffer : Void*, nOutBufferSize : UInt32, lpBytesRead : UInt32*, nTimeOut : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CallNamedPipeA(lpNamedPipeName, lpInBuffer, nInBufferSize, lpOutBuffer, nOutBufferSize, lpBytesRead, nTimeOut), "kernel32.dll"
    {% end %}
  end

  def waitNamedPipeA(lpNamedPipeName : Win32cr::Foundation::PSTR, nTimeOut : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WaitNamedPipeA(lpNamedPipeName, nTimeOut), "kernel32.dll"
    {% end %}
  end

  def getNamedPipeClientComputerNameA(pipe : Win32cr::Foundation::HANDLE, client_computer_name : Win32cr::Foundation::PSTR, client_computer_name_length : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeClientComputerNameA(pipe, client_computer_name, client_computer_name_length), "kernel32.dll"
    {% end %}
  end

  def getNamedPipeClientProcessId(pipe : Win32cr::Foundation::HANDLE, client_process_id : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeClientProcessId(pipe, client_process_id), "kernel32.dll"
    {% end %}
  end

  def getNamedPipeClientSessionId(pipe : Win32cr::Foundation::HANDLE, client_session_id : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeClientSessionId(pipe, client_session_id), "kernel32.dll"
    {% end %}
  end

  def getNamedPipeServerProcessId(pipe : Win32cr::Foundation::HANDLE, server_process_id : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeServerProcessId(pipe, server_process_id), "kernel32.dll"
    {% end %}
  end

  def getNamedPipeServerSessionId(pipe : Win32cr::Foundation::HANDLE, server_session_id : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNamedPipeServerSessionId(pipe, server_session_id), "kernel32.dll"
    {% end %}
  end

  @[Link("kernel32")]
  @[Link("advapi32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun CreatePipe(hReadPipe : Win32cr::Foundation::HANDLE*, hWritePipe : Win32cr::Foundation::HANDLE*, lpPipeAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, nSize : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ConnectNamedPipe(hNamedPipe : Win32cr::Foundation::HANDLE, lpOverlapped : Win32cr::System::IO::OVERLAPPED*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun DisconnectNamedPipe(hNamedPipe : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetNamedPipeHandleState(hNamedPipe : Win32cr::Foundation::HANDLE, lpMode : Win32cr::System::Pipes::NAMED_PIPE_MODE*, lpMaxCollectionCount : UInt32*, lpCollectDataTimeout : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun PeekNamedPipe(hNamedPipe : Win32cr::Foundation::HANDLE, lpBuffer : Void*, nBufferSize : UInt32, lpBytesRead : UInt32*, lpTotalBytesAvail : UInt32*, lpBytesLeftThisMessage : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun TransactNamedPipe(hNamedPipe : Win32cr::Foundation::HANDLE, lpInBuffer : Void*, nInBufferSize : UInt32, lpOutBuffer : Void*, nOutBufferSize : UInt32, lpBytesRead : UInt32*, lpOverlapped : Win32cr::System::IO::OVERLAPPED*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CreateNamedPipeW(lpName : Win32cr::Foundation::PWSTR, dwOpenMode : Win32cr::Storage::FileSystem::FILE_FLAGS_AND_ATTRIBUTES, dwPipeMode : Win32cr::System::Pipes::NAMED_PIPE_MODE, nMaxInstances : UInt32, nOutBufferSize : UInt32, nInBufferSize : UInt32, nDefaultTimeOut : UInt32, lpSecurityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun WaitNamedPipeW(lpNamedPipeName : Win32cr::Foundation::PWSTR, nTimeOut : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNamedPipeClientComputerNameW(pipe : Win32cr::Foundation::HANDLE, client_computer_name : Win32cr::Foundation::PWSTR, client_computer_name_length : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun ImpersonateNamedPipeClient(hNamedPipe : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNamedPipeInfo(hNamedPipe : Win32cr::Foundation::HANDLE, lpFlags : Win32cr::System::Pipes::NAMED_PIPE_MODE*, lpOutBufferSize : UInt32*, lpInBufferSize : UInt32*, lpMaxInstances : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNamedPipeHandleStateW(hNamedPipe : Win32cr::Foundation::HANDLE, lpState : Win32cr::System::Pipes::NAMED_PIPE_MODE*, lpCurInstances : UInt32*, lpMaxCollectionCount : UInt32*, lpCollectDataTimeout : UInt32*, lpUserName : Win32cr::Foundation::PWSTR, nMaxUserNameSize : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CallNamedPipeW(lpNamedPipeName : Win32cr::Foundation::PWSTR, lpInBuffer : Void*, nInBufferSize : UInt32, lpOutBuffer : Void*, nOutBufferSize : UInt32, lpBytesRead : UInt32*, nTimeOut : UInt32) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/winbase)
    # :nodoc:
    #fun CreateNamedPipeA(lpName : Win32cr::Foundation::PSTR, dwOpenMode : Win32cr::Storage::FileSystem::FILE_FLAGS_AND_ATTRIBUTES, dwPipeMode : Win32cr::System::Pipes::NAMED_PIPE_MODE, nMaxInstances : UInt32, nOutBufferSize : UInt32, nInBufferSize : UInt32, nDefaultTimeOut : UInt32, lpSecurityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun GetNamedPipeHandleStateA(hNamedPipe : Win32cr::Foundation::HANDLE, lpState : Win32cr::System::Pipes::NAMED_PIPE_MODE*, lpCurInstances : UInt32*, lpMaxCollectionCount : UInt32*, lpCollectDataTimeout : UInt32*, lpUserName : Win32cr::Foundation::PSTR, nMaxUserNameSize : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CallNamedPipeA(lpNamedPipeName : Win32cr::Foundation::PSTR, lpInBuffer : Void*, nInBufferSize : UInt32, lpOutBuffer : Void*, nOutBufferSize : UInt32, lpBytesRead : UInt32*, nTimeOut : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun WaitNamedPipeA(lpNamedPipeName : Win32cr::Foundation::PSTR, nTimeOut : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNamedPipeClientComputerNameA(pipe : Win32cr::Foundation::HANDLE, client_computer_name : Win32cr::Foundation::PSTR, client_computer_name_length : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNamedPipeClientProcessId(pipe : Win32cr::Foundation::HANDLE, client_process_id : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNamedPipeClientSessionId(pipe : Win32cr::Foundation::HANDLE, client_session_id : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNamedPipeServerProcessId(pipe : Win32cr::Foundation::HANDLE, server_process_id : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetNamedPipeServerSessionId(pipe : Win32cr::Foundation::HANDLE, server_session_id : UInt32*) : Win32cr::Foundation::BOOL

  end
  {% end %}
end