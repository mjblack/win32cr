require "./../foundation.cr"
require "./../libc_bridge.cr"

module Win32cr::System::ProcessStatus
  extend self
  alias PENUM_PAGE_FILE_CALLBACKW = Proc(Void*, Win32cr::System::ProcessStatus::ENUM_PAGE_FILE_INFORMATION*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::BOOL)

  alias PENUM_PAGE_FILE_CALLBACKA = Proc(Void*, Win32cr::System::ProcessStatus::ENUM_PAGE_FILE_INFORMATION*, Win32cr::Foundation::PSTR, Win32cr::Foundation::BOOL)

  PSAPI_VERSION = 2_u32

  enum ENUM_PROCESS_MODULES_EX_FLAGS : UInt32
    LIST_MODULES_ALL = 3_u32
    LIST_MODULES_DEFAULT = 0_u32
    LIST_MODULES_32BIT = 1_u32
    LIST_MODULES_64BIT = 2_u32
  end

  @[Extern]
  struct MODULEINFO
    property lpBaseOfDll : Void*
    property size_of_image : UInt32
    property entry_point : Void*
    def initialize(@lpBaseOfDll : Void*, @size_of_image : UInt32, @entry_point : Void*)
    end
  end

  @[Extern]
  struct PSAPI_WS_WATCH_INFORMATION
    property faulting_pc : Void*
    property faulting_va : Void*
    def initialize(@faulting_pc : Void*, @faulting_va : Void*)
    end
  end

  @[Extern]
  struct PSAPI_WS_WATCH_INFORMATION_EX
    property basic_info : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION
    property faulting_thread_id : LibC::UIntPtrT
    property flags : LibC::UIntPtrT
    def initialize(@basic_info : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION, @faulting_thread_id : LibC::UIntPtrT, @flags : LibC::UIntPtrT)
    end
  end

  @[Extern(union: true)]
  struct PSAPI_WORKING_SET_BLOCK
    property flags : LibC::UIntPtrT
    property anonymous : Anonymous_e__Struct_

    # Nested Type Anonymous_e__Struct_
    @[Extern]
    struct Anonymous_e__Struct_
    property _bitfield : LibC::UIntPtrT
    def initialize(@_bitfield : LibC::UIntPtrT)
    end
    end

    def initialize(@flags : LibC::UIntPtrT, @anonymous : Anonymous_e__Struct_)
    end
  end

  @[Extern]
  struct PSAPI_WORKING_SET_INFORMATION
    property number_of_entries : LibC::UIntPtrT
    property working_set_info : Win32cr::System::ProcessStatus::PSAPI_WORKING_SET_BLOCK[1]
    def initialize(@number_of_entries : LibC::UIntPtrT, @working_set_info : Win32cr::System::ProcessStatus::PSAPI_WORKING_SET_BLOCK[1])
    end
  end

  @[Extern(union: true)]
  struct PSAPI_WORKING_SET_EX_BLOCK
    property flags : LibC::UIntPtrT
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property anonymous : Anonymous_e__Struct_
    property invalid : Invalid_e__Struct_

      # Nested Type Anonymous_e__Struct_
      @[Extern]
      struct Anonymous_e__Struct_
    property _bitfield : LibC::UIntPtrT
    def initialize(@_bitfield : LibC::UIntPtrT)
    end
      end


      # Nested Type Invalid_e__Struct_
      @[Extern]
      struct Invalid_e__Struct_
    property _bitfield : LibC::UIntPtrT
    def initialize(@_bitfield : LibC::UIntPtrT)
    end
      end

    def initialize(@anonymous : Anonymous_e__Struct_, @invalid : Invalid_e__Struct_)
    end
    end

    def initialize(@flags : LibC::UIntPtrT, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct PSAPI_WORKING_SET_EX_INFORMATION
    property virtual_address : Void*
    property virtual_attributes : Win32cr::System::ProcessStatus::PSAPI_WORKING_SET_EX_BLOCK
    def initialize(@virtual_address : Void*, @virtual_attributes : Win32cr::System::ProcessStatus::PSAPI_WORKING_SET_EX_BLOCK)
    end
  end

  @[Extern]
  struct PROCESS_MEMORY_COUNTERS
    property cb : UInt32
    property page_fault_count : UInt32
    property peak_working_set_size : LibC::UIntPtrT
    property working_set_size : LibC::UIntPtrT
    property quota_peak_paged_pool_usage : LibC::UIntPtrT
    property quota_paged_pool_usage : LibC::UIntPtrT
    property quota_peak_non_paged_pool_usage : LibC::UIntPtrT
    property quota_non_paged_pool_usage : LibC::UIntPtrT
    property pagefile_usage : LibC::UIntPtrT
    property peak_pagefile_usage : LibC::UIntPtrT
    def initialize(@cb : UInt32, @page_fault_count : UInt32, @peak_working_set_size : LibC::UIntPtrT, @working_set_size : LibC::UIntPtrT, @quota_peak_paged_pool_usage : LibC::UIntPtrT, @quota_paged_pool_usage : LibC::UIntPtrT, @quota_peak_non_paged_pool_usage : LibC::UIntPtrT, @quota_non_paged_pool_usage : LibC::UIntPtrT, @pagefile_usage : LibC::UIntPtrT, @peak_pagefile_usage : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct PROCESS_MEMORY_COUNTERS_EX
    property cb : UInt32
    property page_fault_count : UInt32
    property peak_working_set_size : LibC::UIntPtrT
    property working_set_size : LibC::UIntPtrT
    property quota_peak_paged_pool_usage : LibC::UIntPtrT
    property quota_paged_pool_usage : LibC::UIntPtrT
    property quota_peak_non_paged_pool_usage : LibC::UIntPtrT
    property quota_non_paged_pool_usage : LibC::UIntPtrT
    property pagefile_usage : LibC::UIntPtrT
    property peak_pagefile_usage : LibC::UIntPtrT
    property private_usage : LibC::UIntPtrT
    def initialize(@cb : UInt32, @page_fault_count : UInt32, @peak_working_set_size : LibC::UIntPtrT, @working_set_size : LibC::UIntPtrT, @quota_peak_paged_pool_usage : LibC::UIntPtrT, @quota_paged_pool_usage : LibC::UIntPtrT, @quota_peak_non_paged_pool_usage : LibC::UIntPtrT, @quota_non_paged_pool_usage : LibC::UIntPtrT, @pagefile_usage : LibC::UIntPtrT, @peak_pagefile_usage : LibC::UIntPtrT, @private_usage : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct PROCESS_MEMORY_COUNTERS_EX2
    property cb : UInt32
    property page_fault_count : UInt32
    property peak_working_set_size : LibC::UIntPtrT
    property working_set_size : LibC::UIntPtrT
    property quota_peak_paged_pool_usage : LibC::UIntPtrT
    property quota_paged_pool_usage : LibC::UIntPtrT
    property quota_peak_non_paged_pool_usage : LibC::UIntPtrT
    property quota_non_paged_pool_usage : LibC::UIntPtrT
    property pagefile_usage : LibC::UIntPtrT
    property peak_pagefile_usage : LibC::UIntPtrT
    property private_usage : LibC::UIntPtrT
    property private_working_set_size : LibC::UIntPtrT
    property shared_commit_usage : UInt64
    def initialize(@cb : UInt32, @page_fault_count : UInt32, @peak_working_set_size : LibC::UIntPtrT, @working_set_size : LibC::UIntPtrT, @quota_peak_paged_pool_usage : LibC::UIntPtrT, @quota_paged_pool_usage : LibC::UIntPtrT, @quota_peak_non_paged_pool_usage : LibC::UIntPtrT, @quota_non_paged_pool_usage : LibC::UIntPtrT, @pagefile_usage : LibC::UIntPtrT, @peak_pagefile_usage : LibC::UIntPtrT, @private_usage : LibC::UIntPtrT, @private_working_set_size : LibC::UIntPtrT, @shared_commit_usage : UInt64)
    end
  end

  @[Extern]
  struct PERFORMANCE_INFORMATION
    property cb : UInt32
    property commit_total : LibC::UIntPtrT
    property commit_limit : LibC::UIntPtrT
    property commit_peak : LibC::UIntPtrT
    property physical_total : LibC::UIntPtrT
    property physical_available : LibC::UIntPtrT
    property system_cache : LibC::UIntPtrT
    property kernel_total : LibC::UIntPtrT
    property kernel_paged : LibC::UIntPtrT
    property kernel_nonpaged : LibC::UIntPtrT
    property page_size : LibC::UIntPtrT
    property handle_count : UInt32
    property process_count : UInt32
    property thread_count : UInt32
    def initialize(@cb : UInt32, @commit_total : LibC::UIntPtrT, @commit_limit : LibC::UIntPtrT, @commit_peak : LibC::UIntPtrT, @physical_total : LibC::UIntPtrT, @physical_available : LibC::UIntPtrT, @system_cache : LibC::UIntPtrT, @kernel_total : LibC::UIntPtrT, @kernel_paged : LibC::UIntPtrT, @kernel_nonpaged : LibC::UIntPtrT, @page_size : LibC::UIntPtrT, @handle_count : UInt32, @process_count : UInt32, @thread_count : UInt32)
    end
  end

  @[Extern]
  struct ENUM_PAGE_FILE_INFORMATION
    property cb : UInt32
    property reserved : UInt32
    property total_size : LibC::UIntPtrT
    property total_in_use : LibC::UIntPtrT
    property peak_usage : LibC::UIntPtrT
    def initialize(@cb : UInt32, @reserved : UInt32, @total_size : LibC::UIntPtrT, @total_in_use : LibC::UIntPtrT, @peak_usage : LibC::UIntPtrT)
    end
  end

  def enumProcesses(lpidProcess : UInt32*, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumProcesses(lpidProcess, cb, lpcbNeeded), "psapi.dll"
    {% end %}
  end

  def enumProcessModules(hProcess : Win32cr::Foundation::HANDLE, lphModule : Win32cr::Foundation::HMODULE*, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumProcessModules(hProcess, lphModule, cb, lpcbNeeded), "psapi.dll"
    {% end %}
  end

  def enumProcessModulesEx(hProcess : Win32cr::Foundation::HANDLE, lphModule : Win32cr::Foundation::HMODULE*, cb : UInt32, lpcbNeeded : UInt32*, dwFilterFlag : Win32cr::System::ProcessStatus::ENUM_PROCESS_MODULES_EX_FLAGS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumProcessModulesEx(hProcess, lphModule, cb, lpcbNeeded, dwFilterFlag), "psapi.dll"
    {% end %}
  end

  def getModuleBaseNameA(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpBaseName : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleBaseNameA(hProcess, hModule, lpBaseName, nSize), "psapi.dll"
    {% end %}
  end

  def getModuleBaseNameW(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpBaseName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleBaseNameW(hProcess, hModule, lpBaseName, nSize), "psapi.dll"
    {% end %}
  end

  def getModuleFileNameExA(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleFileNameExA(hProcess, hModule, lpFilename, nSize), "psapi.dll"
    {% end %}
  end

  def getModuleFileNameExW(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleFileNameExW(hProcess, hModule, lpFilename, nSize), "psapi.dll"
    {% end %}
  end

  def getModuleInformation(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpmodinfo : Win32cr::System::ProcessStatus::MODULEINFO*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetModuleInformation(hProcess, hModule, lpmodinfo, cb), "psapi.dll"
    {% end %}
  end

  def emptyWorkingSet(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EmptyWorkingSet(hProcess), "psapi.dll"
    {% end %}
  end

  def initializeProcessForWsWatch(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.InitializeProcessForWsWatch(hProcess), "psapi.dll"
    {% end %}
  end

  def getWsChanges(hProcess : Win32cr::Foundation::HANDLE, lpWatchInfo : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetWsChanges(hProcess, lpWatchInfo, cb), "psapi.dll"
    {% end %}
  end

  def getWsChangesEx(hProcess : Win32cr::Foundation::HANDLE, lpWatchInfoEx : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION_EX*, cb : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetWsChangesEx(hProcess, lpWatchInfoEx, cb), "psapi.dll"
    {% end %}
  end

  def getMappedFileNameW(hProcess : Win32cr::Foundation::HANDLE, lpv : Void*, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetMappedFileNameW(hProcess, lpv, lpFilename, nSize), "psapi.dll"
    {% end %}
  end

  def getMappedFileNameA(hProcess : Win32cr::Foundation::HANDLE, lpv : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetMappedFileNameA(hProcess, lpv, lpFilename, nSize), "psapi.dll"
    {% end %}
  end

  def enumDeviceDrivers(lpImageBase : Void**, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumDeviceDrivers(lpImageBase, cb, lpcbNeeded), "psapi.dll"
    {% end %}
  end

  def getDeviceDriverBaseNameA(image_base : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDeviceDriverBaseNameA(image_base, lpFilename, nSize), "psapi.dll"
    {% end %}
  end

  def getDeviceDriverBaseNameW(image_base : Void*, lpBaseName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDeviceDriverBaseNameW(image_base, lpBaseName, nSize), "psapi.dll"
    {% end %}
  end

  def getDeviceDriverFileNameA(image_base : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDeviceDriverFileNameA(image_base, lpFilename, nSize), "psapi.dll"
    {% end %}
  end

  def getDeviceDriverFileNameW(image_base : Void*, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetDeviceDriverFileNameW(image_base, lpFilename, nSize), "psapi.dll"
    {% end %}
  end

  def queryWorkingSet(hProcess : Win32cr::Foundation::HANDLE, pv : Void*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryWorkingSet(hProcess, pv, cb), "psapi.dll"
    {% end %}
  end

  def queryWorkingSetEx(hProcess : Win32cr::Foundation::HANDLE, pv : Void*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryWorkingSetEx(hProcess, pv, cb), "psapi.dll"
    {% end %}
  end

  def getProcessMemoryInfo(process : Win32cr::Foundation::HANDLE, ppsmemCounters : Win32cr::System::ProcessStatus::PROCESS_MEMORY_COUNTERS*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessMemoryInfo(process, ppsmemCounters, cb), "psapi.dll"
    {% end %}
  end

  def getPerformanceInfo(pPerformanceInformation : Win32cr::System::ProcessStatus::PERFORMANCE_INFORMATION*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetPerformanceInfo(pPerformanceInformation, cb), "psapi.dll"
    {% end %}
  end

  def enumPageFilesW(pCallBackRoutine : Win32cr::System::ProcessStatus::PENUM_PAGE_FILE_CALLBACKW, pContext : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumPageFilesW(pCallBackRoutine, pContext), "psapi.dll"
    {% end %}
  end

  def enumPageFilesA(pCallBackRoutine : Win32cr::System::ProcessStatus::PENUM_PAGE_FILE_CALLBACKA, pContext : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.EnumPageFilesA(pCallBackRoutine, pContext), "psapi.dll"
    {% end %}
  end

  def getProcessImageFileNameA(hProcess : Win32cr::Foundation::HANDLE, lpImageFileName : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessImageFileNameA(hProcess, lpImageFileName, nSize), "psapi.dll"
    {% end %}
  end

  def getProcessImageFileNameW(hProcess : Win32cr::Foundation::HANDLE, lpImageFileName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessImageFileNameW(hProcess, lpImageFileName, nSize), "psapi.dll"
    {% end %}
  end

  def k32EnumProcesses(lpidProcess : UInt32*, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32EnumProcesses(lpidProcess, cb, lpcbNeeded), "kernel32.dll"
    {% end %}
  end

  def k32EnumProcessModules(hProcess : Win32cr::Foundation::HANDLE, lphModule : Win32cr::Foundation::HMODULE*, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32EnumProcessModules(hProcess, lphModule, cb, lpcbNeeded), "kernel32.dll"
    {% end %}
  end

  def k32EnumProcessModulesEx(hProcess : Win32cr::Foundation::HANDLE, lphModule : Win32cr::Foundation::HMODULE*, cb : UInt32, lpcbNeeded : UInt32*, dwFilterFlag : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32EnumProcessModulesEx(hProcess, lphModule, cb, lpcbNeeded, dwFilterFlag), "kernel32.dll"
    {% end %}
  end

  def k32GetModuleBaseNameA(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpBaseName : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetModuleBaseNameA(hProcess, hModule, lpBaseName, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetModuleBaseNameW(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpBaseName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetModuleBaseNameW(hProcess, hModule, lpBaseName, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetModuleFileNameExA(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetModuleFileNameExA(hProcess, hModule, lpFilename, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetModuleFileNameExW(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetModuleFileNameExW(hProcess, hModule, lpFilename, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetModuleInformation(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpmodinfo : Win32cr::System::ProcessStatus::MODULEINFO*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetModuleInformation(hProcess, hModule, lpmodinfo, cb), "kernel32.dll"
    {% end %}
  end

  def k32EmptyWorkingSet(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32EmptyWorkingSet(hProcess), "kernel32.dll"
    {% end %}
  end

  def k32InitializeProcessForWsWatch(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32InitializeProcessForWsWatch(hProcess), "kernel32.dll"
    {% end %}
  end

  def k32GetWsChanges(hProcess : Win32cr::Foundation::HANDLE, lpWatchInfo : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetWsChanges(hProcess, lpWatchInfo, cb), "kernel32.dll"
    {% end %}
  end

  def k32GetWsChangesEx(hProcess : Win32cr::Foundation::HANDLE, lpWatchInfoEx : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION_EX*, cb : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetWsChangesEx(hProcess, lpWatchInfoEx, cb), "kernel32.dll"
    {% end %}
  end

  def k32GetMappedFileNameW(hProcess : Win32cr::Foundation::HANDLE, lpv : Void*, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetMappedFileNameW(hProcess, lpv, lpFilename, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetMappedFileNameA(hProcess : Win32cr::Foundation::HANDLE, lpv : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetMappedFileNameA(hProcess, lpv, lpFilename, nSize), "kernel32.dll"
    {% end %}
  end

  def k32EnumDeviceDrivers(lpImageBase : Void**, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32EnumDeviceDrivers(lpImageBase, cb, lpcbNeeded), "kernel32.dll"
    {% end %}
  end

  def k32GetDeviceDriverBaseNameA(image_base : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetDeviceDriverBaseNameA(image_base, lpFilename, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetDeviceDriverBaseNameW(image_base : Void*, lpBaseName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetDeviceDriverBaseNameW(image_base, lpBaseName, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetDeviceDriverFileNameA(image_base : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetDeviceDriverFileNameA(image_base, lpFilename, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetDeviceDriverFileNameW(image_base : Void*, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetDeviceDriverFileNameW(image_base, lpFilename, nSize), "kernel32.dll"
    {% end %}
  end

  def k32QueryWorkingSet(hProcess : Win32cr::Foundation::HANDLE, pv : Void*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32QueryWorkingSet(hProcess, pv, cb), "kernel32.dll"
    {% end %}
  end

  def k32QueryWorkingSetEx(hProcess : Win32cr::Foundation::HANDLE, pv : Void*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32QueryWorkingSetEx(hProcess, pv, cb), "kernel32.dll"
    {% end %}
  end

  def k32GetProcessMemoryInfo(process : Win32cr::Foundation::HANDLE, ppsmemCounters : Win32cr::System::ProcessStatus::PROCESS_MEMORY_COUNTERS*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetProcessMemoryInfo(process, ppsmemCounters, cb), "kernel32.dll"
    {% end %}
  end

  def k32GetPerformanceInfo(pPerformanceInformation : Win32cr::System::ProcessStatus::PERFORMANCE_INFORMATION*, cb : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetPerformanceInfo(pPerformanceInformation, cb), "kernel32.dll"
    {% end %}
  end

  def k32EnumPageFilesW(pCallBackRoutine : Win32cr::System::ProcessStatus::PENUM_PAGE_FILE_CALLBACKW, pContext : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32EnumPageFilesW(pCallBackRoutine, pContext), "kernel32.dll"
    {% end %}
  end

  def k32EnumPageFilesA(pCallBackRoutine : Win32cr::System::ProcessStatus::PENUM_PAGE_FILE_CALLBACKA, pContext : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32EnumPageFilesA(pCallBackRoutine, pContext), "kernel32.dll"
    {% end %}
  end

  def k32GetProcessImageFileNameA(hProcess : Win32cr::Foundation::HANDLE, lpImageFileName : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetProcessImageFileNameA(hProcess, lpImageFileName, nSize), "kernel32.dll"
    {% end %}
  end

  def k32GetProcessImageFileNameW(hProcess : Win32cr::Foundation::HANDLE, lpImageFileName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.K32GetProcessImageFileNameW(hProcess, lpImageFileName, nSize), "kernel32.dll"
    {% end %}
  end

  @[Link("psapi")]
  @[Link("kernel32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun EnumProcesses(lpidProcess : UInt32*, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumProcessModules(hProcess : Win32cr::Foundation::HANDLE, lphModule : Win32cr::Foundation::HMODULE*, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumProcessModulesEx(hProcess : Win32cr::Foundation::HANDLE, lphModule : Win32cr::Foundation::HMODULE*, cb : UInt32, lpcbNeeded : UInt32*, dwFilterFlag : Win32cr::System::ProcessStatus::ENUM_PROCESS_MODULES_EX_FLAGS) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetModuleBaseNameA(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpBaseName : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetModuleBaseNameW(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpBaseName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetModuleFileNameExA(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetModuleFileNameExW(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetModuleInformation(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpmodinfo : Win32cr::System::ProcessStatus::MODULEINFO*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EmptyWorkingSet(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun InitializeProcessForWsWatch(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetWsChanges(hProcess : Win32cr::Foundation::HANDLE, lpWatchInfo : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetWsChangesEx(hProcess : Win32cr::Foundation::HANDLE, lpWatchInfoEx : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION_EX*, cb : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetMappedFileNameW(hProcess : Win32cr::Foundation::HANDLE, lpv : Void*, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetMappedFileNameA(hProcess : Win32cr::Foundation::HANDLE, lpv : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun EnumDeviceDrivers(lpImageBase : Void**, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetDeviceDriverBaseNameA(image_base : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetDeviceDriverBaseNameW(image_base : Void*, lpBaseName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetDeviceDriverFileNameA(image_base : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetDeviceDriverFileNameW(image_base : Void*, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun QueryWorkingSet(hProcess : Win32cr::Foundation::HANDLE, pv : Void*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun QueryWorkingSetEx(hProcess : Win32cr::Foundation::HANDLE, pv : Void*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetProcessMemoryInfo(process : Win32cr::Foundation::HANDLE, ppsmemCounters : Win32cr::System::ProcessStatus::PROCESS_MEMORY_COUNTERS*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetPerformanceInfo(pPerformanceInformation : Win32cr::System::ProcessStatus::PERFORMANCE_INFORMATION*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumPageFilesW(pCallBackRoutine : Win32cr::System::ProcessStatus::PENUM_PAGE_FILE_CALLBACKW, pContext : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun EnumPageFilesA(pCallBackRoutine : Win32cr::System::ProcessStatus::PENUM_PAGE_FILE_CALLBACKA, pContext : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetProcessImageFileNameA(hProcess : Win32cr::Foundation::HANDLE, lpImageFileName : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun GetProcessImageFileNameW(hProcess : Win32cr::Foundation::HANDLE, lpImageFileName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32EnumProcesses(lpidProcess : UInt32*, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32EnumProcessModules(hProcess : Win32cr::Foundation::HANDLE, lphModule : Win32cr::Foundation::HMODULE*, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32EnumProcessModulesEx(hProcess : Win32cr::Foundation::HANDLE, lphModule : Win32cr::Foundation::HMODULE*, cb : UInt32, lpcbNeeded : UInt32*, dwFilterFlag : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32GetModuleBaseNameA(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpBaseName : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetModuleBaseNameW(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpBaseName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetModuleFileNameExA(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetModuleFileNameExW(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetModuleInformation(hProcess : Win32cr::Foundation::HANDLE, hModule : Win32cr::Foundation::HMODULE, lpmodinfo : Win32cr::System::ProcessStatus::MODULEINFO*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32EmptyWorkingSet(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32InitializeProcessForWsWatch(hProcess : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32GetWsChanges(hProcess : Win32cr::Foundation::HANDLE, lpWatchInfo : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32GetWsChangesEx(hProcess : Win32cr::Foundation::HANDLE, lpWatchInfoEx : Win32cr::System::ProcessStatus::PSAPI_WS_WATCH_INFORMATION_EX*, cb : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32GetMappedFileNameW(hProcess : Win32cr::Foundation::HANDLE, lpv : Void*, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetMappedFileNameA(hProcess : Win32cr::Foundation::HANDLE, lpv : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32EnumDeviceDrivers(lpImageBase : Void**, cb : UInt32, lpcbNeeded : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32GetDeviceDriverBaseNameA(image_base : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetDeviceDriverBaseNameW(image_base : Void*, lpBaseName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetDeviceDriverFileNameA(image_base : Void*, lpFilename : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetDeviceDriverFileNameW(image_base : Void*, lpFilename : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32QueryWorkingSet(hProcess : Win32cr::Foundation::HANDLE, pv : Void*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32QueryWorkingSetEx(hProcess : Win32cr::Foundation::HANDLE, pv : Void*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32GetProcessMemoryInfo(process : Win32cr::Foundation::HANDLE, ppsmemCounters : Win32cr::System::ProcessStatus::PROCESS_MEMORY_COUNTERS*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32GetPerformanceInfo(pPerformanceInformation : Win32cr::System::ProcessStatus::PERFORMANCE_INFORMATION*, cb : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32EnumPageFilesW(pCallBackRoutine : Win32cr::System::ProcessStatus::PENUM_PAGE_FILE_CALLBACKW, pContext : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32EnumPageFilesA(pCallBackRoutine : Win32cr::System::ProcessStatus::PENUM_PAGE_FILE_CALLBACKA, pContext : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun K32GetProcessImageFileNameA(hProcess : Win32cr::Foundation::HANDLE, lpImageFileName : Win32cr::Foundation::PSTR, nSize : UInt32) : UInt32

    # :nodoc:
    fun K32GetProcessImageFileNameW(hProcess : Win32cr::Foundation::HANDLE, lpImageFileName : Win32cr::Foundation::PWSTR, nSize : UInt32) : UInt32

  end
  {% end %}
end