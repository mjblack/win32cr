require "./../foundation.cr"
require "./../security.cr"
require "c/heapapi"
require "c/memoryapi"
require "./../libc_bridge.cr"

module Win32cr::System::Memory
  extend self
  alias MEMORY_MAPPED_VIEW_ADDRESS = Void*
  alias AtlThunkData_t = LibC::IntPtrT
  alias PBAD_MEMORY_CALLBACK_ROUTINE = Proc(Nil)

  alias PSECURE_MEMORY_CACHE_CALLBACK = Proc(Void*, LibC::UIntPtrT, Win32cr::Foundation::BOOLEAN)

  FILE_CACHE_MAX_HARD_ENABLE = 1_u32
  FILE_CACHE_MAX_HARD_DISABLE = 2_u32
  FILE_CACHE_MIN_HARD_ENABLE = 4_u32
  FILE_CACHE_MIN_HARD_DISABLE = 8_u32
  MEHC_PATROL_SCRUBBER_PRESENT = 1_u32

  @[Flags]
  enum SECTION_FLAGS : UInt32
    SECTION_ALL_ACCESS = 983071_u32
    SECTION_QUERY = 1_u32
    SECTION_MAP_WRITE = 2_u32
    SECTION_MAP_READ = 4_u32
    SECTION_MAP_EXECUTE = 8_u32
    SECTION_EXTEND_SIZE = 16_u32
    SECTION_MAP_EXECUTE_EXPLICIT = 32_u32
  end
  @[Flags]
  enum FILE_MAP : UInt32
    FILE_MAP_WRITE = 2_u32
    FILE_MAP_READ = 4_u32
    FILE_MAP_ALL_ACCESS = 983071_u32
    FILE_MAP_EXECUTE = 32_u32
    FILE_MAP_COPY = 1_u32
    FILE_MAP_RESERVE = 2147483648_u32
    FILE_MAP_TARGETS_INVALID = 1073741824_u32
    FILE_MAP_LARGE_PAGES = 536870912_u32
  end
  @[Flags]
  enum HEAP_FLAGS : UInt32
    HEAP_NONE = 0_u32
    HEAP_NO_SERIALIZE = 1_u32
    HEAP_GROWABLE = 2_u32
    HEAP_GENERATE_EXCEPTIONS = 4_u32
    HEAP_ZERO_MEMORY = 8_u32
    HEAP_REALLOC_IN_PLACE_ONLY = 16_u32
    HEAP_TAIL_CHECKING_ENABLED = 32_u32
    HEAP_FREE_CHECKING_ENABLED = 64_u32
    HEAP_DISABLE_COALESCE_ON_FREE = 128_u32
    HEAP_CREATE_ALIGN_16 = 65536_u32
    HEAP_CREATE_ENABLE_TRACING = 131072_u32
    HEAP_CREATE_ENABLE_EXECUTE = 262144_u32
    HEAP_MAXIMUM_TAG = 4095_u32
    HEAP_PSEUDO_TAG_FLAG = 32768_u32
    HEAP_TAG_SHIFT = 18_u32
    HEAP_CREATE_SEGMENT_HEAP = 256_u32
    HEAP_CREATE_HARDENED = 512_u32
  end
  @[Flags]
  enum PAGE_PROTECTION_FLAGS : UInt32
    PAGE_NOACCESS = 1_u32
    PAGE_READONLY = 2_u32
    PAGE_READWRITE = 4_u32
    PAGE_WRITECOPY = 8_u32
    PAGE_EXECUTE = 16_u32
    PAGE_EXECUTE_READ = 32_u32
    PAGE_EXECUTE_READWRITE = 64_u32
    PAGE_EXECUTE_WRITECOPY = 128_u32
    PAGE_GUARD = 256_u32
    PAGE_NOCACHE = 512_u32
    PAGE_WRITECOMBINE = 1024_u32
    PAGE_GRAPHICS_NOACCESS = 2048_u32
    PAGE_GRAPHICS_READONLY = 4096_u32
    PAGE_GRAPHICS_READWRITE = 8192_u32
    PAGE_GRAPHICS_EXECUTE = 16384_u32
    PAGE_GRAPHICS_EXECUTE_READ = 32768_u32
    PAGE_GRAPHICS_EXECUTE_READWRITE = 65536_u32
    PAGE_GRAPHICS_COHERENT = 131072_u32
    PAGE_GRAPHICS_NOCACHE = 262144_u32
    PAGE_ENCLAVE_THREAD_CONTROL = 2147483648_u32
    PAGE_REVERT_TO_FILE_MAP = 2147483648_u32
    PAGE_TARGETS_NO_UPDATE = 1073741824_u32
    PAGE_TARGETS_INVALID = 1073741824_u32
    PAGE_ENCLAVE_UNVALIDATED = 536870912_u32
    PAGE_ENCLAVE_MASK = 268435456_u32
    PAGE_ENCLAVE_DECOMMIT = 268435456_u32
    PAGE_ENCLAVE_SS_FIRST = 268435457_u32
    PAGE_ENCLAVE_SS_REST = 268435458_u32
    SEC_PARTITION_OWNER_HANDLE = 262144_u32
    SEC_64K_PAGES = 524288_u32
    SEC_FILE = 8388608_u32
    SEC_IMAGE = 16777216_u32
    SEC_PROTECTED_IMAGE = 33554432_u32
    SEC_RESERVE = 67108864_u32
    SEC_COMMIT = 134217728_u32
    SEC_NOCACHE = 268435456_u32
    SEC_WRITECOMBINE = 1073741824_u32
    SEC_LARGE_PAGES = 2147483648_u32
    SEC_IMAGE_NO_EXECUTE = 285212672_u32
  end
  enum UNMAP_VIEW_OF_FILE_FLAGS : UInt32
    MEM_UNMAP_NONE = 0_u32
    MEM_UNMAP_WITH_TRANSIENT_BOOST = 1_u32
    MEM_PRESERVE_PLACEHOLDER = 2_u32
  end
  enum VIRTUAL_FREE_TYPE : UInt32
    MEM_DECOMMIT = 16384_u32
    MEM_RELEASE = 32768_u32
  end
  @[Flags]
  enum VIRTUAL_ALLOCATION_TYPE : UInt32
    MEM_COMMIT = 4096_u32
    MEM_RESERVE = 8192_u32
    MEM_RESET = 524288_u32
    MEM_RESET_UNDO = 16777216_u32
    MEM_REPLACE_PLACEHOLDER = 16384_u32
    MEM_LARGE_PAGES = 536870912_u32
    MEM_RESERVE_PLACEHOLDER = 262144_u32
    MEM_FREE = 65536_u32
  end
  @[Flags]
  enum LOCAL_ALLOC_FLAGS : UInt32
    LHND = 66_u32
    LMEM_FIXED = 0_u32
    LMEM_MOVEABLE = 2_u32
    LMEM_ZEROINIT = 64_u32
    LPTR = 64_u32
    NONZEROLHND = 2_u32
    NONZEROLPTR = 0_u32
  end
  @[Flags]
  enum GLOBAL_ALLOC_FLAGS : UInt32
    GHND = 66_u32
    GMEM_FIXED = 0_u32
    GMEM_MOVEABLE = 2_u32
    GMEM_ZEROINIT = 64_u32
    GPTR = 64_u32
  end
  @[Flags]
  enum PAGE_TYPE : UInt32
    MEM_PRIVATE = 131072_u32
    MEM_MAPPED = 262144_u32
    MEM_IMAGE = 16777216_u32
  end
  @[Flags]
  enum SETPROCESSWORKINGSETSIZEEX_FLAGS : UInt32
    QUOTA_LIMITS_HARDWS_MIN_ENABLE = 1_u32
    QUOTA_LIMITS_HARDWS_MIN_DISABLE = 2_u32
    QUOTA_LIMITS_HARDWS_MAX_ENABLE = 4_u32
    QUOTA_LIMITS_HARDWS_MAX_DISABLE = 8_u32
  end
  enum MEMORY_RESOURCE_NOTIFICATION_TYPE
    LowMemoryResourceNotification = 0_i32
    HighMemoryResourceNotification = 1_i32
  end
  enum OFFER_PRIORITY
    VmOfferPriorityVeryLow = 1_i32
    VmOfferPriorityLow = 2_i32
    VmOfferPriorityBelowNormal = 3_i32
    VmOfferPriorityNormal = 4_i32
  end
  enum WIN32_MEMORY_INFORMATION_CLASS
    MemoryRegionInfo = 0_i32
  end
  enum WIN32_MEMORY_PARTITION_INFORMATION_CLASS
    MemoryPartitionInfo = 0_i32
    MemoryPartitionDedicatedMemoryInfo = 1_i32
  end
  enum MEM_EXTENDED_PARAMETER_TYPE
    MemExtendedParameterInvalidType = 0_i32
    MemExtendedParameterAddressRequirements = 1_i32
    MemExtendedParameterNumaNode = 2_i32
    MemExtendedParameterPartitionHandle = 3_i32
    MemExtendedParameterUserPhysicalHandle = 4_i32
    MemExtendedParameterAttributeFlags = 5_i32
    MemExtendedParameterImageMachine = 6_i32
    MemExtendedParameterMax = 7_i32
  end
  enum MEM_DEDICATED_ATTRIBUTE_TYPE
    MemDedicatedAttributeReadBandwidth = 0_i32
    MemDedicatedAttributeReadLatency = 1_i32
    MemDedicatedAttributeWriteBandwidth = 2_i32
    MemDedicatedAttributeWriteLatency = 3_i32
    MemDedicatedAttributeMax = 4_i32
  end
  enum MEM_SECTION_EXTENDED_PARAMETER_TYPE
    MemSectionExtendedParameterInvalidType = 0_i32
    MemSectionExtendedParameterUserPhysicalFlags = 1_i32
    MemSectionExtendedParameterNumaNode = 2_i32
    MemSectionExtendedParameterSigningLevel = 3_i32
    MemSectionExtendedParameterAttributeFlags = 4_i32
    MemSectionExtendedParameterMax = 5_i32
  end
  enum HEAP_INFORMATION_CLASS
    HeapCompatibilityInformation = 0_i32
    HeapEnableTerminationOnCorruption = 1_i32
    HeapOptimizeResources = 3_i32
    HeapTag = 7_i32
    HeapMemoryUsageInformation = 8_i32
  end

  @[Extern]
  struct PROCESS_HEAP_ENTRY
    property lpData : Void*
    property cbData : UInt32
    property cbOverhead : UInt8
    property iRegionIndex : UInt8
    property wFlags : UInt16
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property block : Block_e__Struct_
    property region : Region_e__Struct_

      # Nested Type Block_e__Struct_
      @[Extern]
      struct Block_e__Struct_
    property hMem : Win32cr::Foundation::HANDLE
    property dwReserved : UInt32[3]
    def initialize(@hMem : Win32cr::Foundation::HANDLE, @dwReserved : UInt32[3])
    end
      end


      # Nested Type Region_e__Struct_
      @[Extern]
      struct Region_e__Struct_
    property dwCommittedSize : UInt32
    property dwUnCommittedSize : UInt32
    property lpFirstBlock : Void*
    property lpLastBlock : Void*
    def initialize(@dwCommittedSize : UInt32, @dwUnCommittedSize : UInt32, @lpFirstBlock : Void*, @lpLastBlock : Void*)
    end
      end

    def initialize(@block : Block_e__Struct_, @region : Region_e__Struct_)
    end
    end

    def initialize(@lpData : Void*, @cbData : UInt32, @cbOverhead : UInt8, @iRegionIndex : UInt8, @wFlags : UInt16, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct HEAP_SUMMARY
    property cb : UInt32
    property cbAllocated : LibC::UIntPtrT
    property cbCommitted : LibC::UIntPtrT
    property cbReserved : LibC::UIntPtrT
    property cbMaxReserve : LibC::UIntPtrT
    def initialize(@cb : UInt32, @cbAllocated : LibC::UIntPtrT, @cbCommitted : LibC::UIntPtrT, @cbReserved : LibC::UIntPtrT, @cbMaxReserve : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct WIN32_MEMORY_RANGE_ENTRY
    property virtual_address : Void*
    property number_of_bytes : LibC::UIntPtrT
    def initialize(@virtual_address : Void*, @number_of_bytes : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct WIN32_MEMORY_REGION_INFORMATION
    property allocation_base : Void*
    property allocation_protect : UInt32
    property anonymous : Anonymous_e__Union_
    property region_size : LibC::UIntPtrT
    property commit_size : LibC::UIntPtrT

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property flags : UInt32
    property anonymous : Anonymous_e__Struct_

      # Nested Type Anonymous_e__Struct_
      @[Extern]
      struct Anonymous_e__Struct_
    property _bitfield : UInt32
    def initialize(@_bitfield : UInt32)
    end
      end

    def initialize(@flags : UInt32, @anonymous : Anonymous_e__Struct_)
    end
    end

    def initialize(@allocation_base : Void*, @allocation_protect : UInt32, @anonymous : Anonymous_e__Union_, @region_size : LibC::UIntPtrT, @commit_size : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct WIN32_MEMORY_PARTITION_INFORMATION
    property flags : UInt32
    property numa_node : UInt32
    property channel : UInt32
    property number_of_numa_nodes : UInt32
    property resident_available_pages : UInt64
    property committed_pages : UInt64
    property commit_limit : UInt64
    property peak_commitment : UInt64
    property total_number_of_pages : UInt64
    property available_pages : UInt64
    property zero_pages : UInt64
    property free_pages : UInt64
    property standby_pages : UInt64
    property reserved : UInt64[16]
    property maximum_commit_limit : UInt64
    property reserved2 : UInt64
    property partition_id : UInt32
    def initialize(@flags : UInt32, @numa_node : UInt32, @channel : UInt32, @number_of_numa_nodes : UInt32, @resident_available_pages : UInt64, @committed_pages : UInt64, @commit_limit : UInt64, @peak_commitment : UInt64, @total_number_of_pages : UInt64, @available_pages : UInt64, @zero_pages : UInt64, @free_pages : UInt64, @standby_pages : UInt64, @reserved : UInt64[16], @maximum_commit_limit : UInt64, @reserved2 : UInt64, @partition_id : UInt32)
    end
  end

  @[Extern]
  struct NUMA_NODE_MEMORY_PERFORMANCE_MEASUREMENT_CONDITION
    property flags : Flags_e__Struct_
    property min_transfer_size_in_bytes : UInt64

    # Nested Type Flags_e__Struct_
    @[Extern]
    struct Flags_e__Struct_
    property _bitfield : UInt8
    def initialize(@_bitfield : UInt8)
    end
    end

    def initialize(@flags : Flags_e__Struct_, @min_transfer_size_in_bytes : UInt64)
    end
  end

  @[Extern]
  struct NUMA_NODE_MEMORY_PERFORMANCE_LATENCY
    property condition : Win32cr::System::Memory::NUMA_NODE_MEMORY_PERFORMANCE_MEASUREMENT_CONDITION
    property latency : UInt64
    def initialize(@condition : Win32cr::System::Memory::NUMA_NODE_MEMORY_PERFORMANCE_MEASUREMENT_CONDITION, @latency : UInt64)
    end
  end

  @[Extern]
  struct NUMA_NODE_MEMORY_PERFORMANCE_BANDWIDTH
    property condition : Win32cr::System::Memory::NUMA_NODE_MEMORY_PERFORMANCE_MEASUREMENT_CONDITION
    property bandwidth : UInt64
    def initialize(@condition : Win32cr::System::Memory::NUMA_NODE_MEMORY_PERFORMANCE_MEASUREMENT_CONDITION, @bandwidth : UInt64)
    end
  end

  {% if flag?(:x86_64) || flag?(:aarch64) %}
  @[Extern]
  struct MEMORY_BASIC_INFORMATION
    property base_address : Void*
    property allocation_base : Void*
    property allocation_protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS
    property partition_id : UInt16
    property region_size : LibC::UIntPtrT
    property state : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE
    property protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS
    property type__ : Win32cr::System::Memory::PAGE_TYPE
    def initialize(@base_address : Void*, @allocation_base : Void*, @allocation_protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, @partition_id : UInt16, @region_size : LibC::UIntPtrT, @state : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, @protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, @type__ : Win32cr::System::Memory::PAGE_TYPE)
    end
  end
  {% end %}

  {% if flag?(:i386) %}
  @[Extern]
  struct MEMORY_BASIC_INFORMATION
    property base_address : Void*
    property allocation_base : Void*
    property allocation_protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS
    property region_size : LibC::UIntPtrT
    property state : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE
    property protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS
    property type__ : Win32cr::System::Memory::PAGE_TYPE
    def initialize(@base_address : Void*, @allocation_base : Void*, @allocation_protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, @region_size : LibC::UIntPtrT, @state : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, @protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, @type__ : Win32cr::System::Memory::PAGE_TYPE)
    end
  end
  {% end %}

  @[Extern]
  struct MEMORY_BASIC_INFORMATION32
    property base_address : UInt32
    property allocation_base : UInt32
    property allocation_protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS
    property region_size : UInt32
    property state : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE
    property protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS
    property type__ : Win32cr::System::Memory::PAGE_TYPE
    def initialize(@base_address : UInt32, @allocation_base : UInt32, @allocation_protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, @region_size : UInt32, @state : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, @protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, @type__ : Win32cr::System::Memory::PAGE_TYPE)
    end
  end

  @[Extern]
  struct MEMORY_BASIC_INFORMATION64
    property base_address : UInt64
    property allocation_base : UInt64
    property allocation_protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS
    property __alignment1 : UInt32
    property region_size : UInt64
    property state : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE
    property protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS
    property type__ : Win32cr::System::Memory::PAGE_TYPE
    property __alignment2 : UInt32
    def initialize(@base_address : UInt64, @allocation_base : UInt64, @allocation_protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, @__alignment1 : UInt32, @region_size : UInt64, @state : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, @protect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, @type__ : Win32cr::System::Memory::PAGE_TYPE, @__alignment2 : UInt32)
    end
  end

  @[Extern]
  struct CFG_CALL_TARGET_INFO
    property offset : LibC::UIntPtrT
    property flags : LibC::UIntPtrT
    def initialize(@offset : LibC::UIntPtrT, @flags : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct MEM_EXTENDED_PARAMETER
    property anonymous1 : Anonymous1_e__Struct_
    property anonymous2 : Anonymous2_e__Union_

    # Nested Type Anonymous1_e__Struct_
    @[Extern]
    struct Anonymous1_e__Struct_
    property _bitfield : UInt64
    def initialize(@_bitfield : UInt64)
    end
    end


    # Nested Type Anonymous2_e__Union_
    @[Extern(union: true)]
    struct Anonymous2_e__Union_
    property u_long64 : UInt64
    property pointer : Void*
    property size : LibC::UIntPtrT
    property handle : Win32cr::Foundation::HANDLE
    property u_long : UInt32
    def initialize(@u_long64 : UInt64, @pointer : Void*, @size : LibC::UIntPtrT, @handle : Win32cr::Foundation::HANDLE, @u_long : UInt32)
    end
    end

    def initialize(@anonymous1 : Anonymous1_e__Struct_, @anonymous2 : Anonymous2_e__Union_)
    end
  end

  @[Extern]
  struct MEM_ADDRESS_REQUIREMENTS
    property lowest_starting_address : Void*
    property highest_ending_address : Void*
    property alignment : LibC::UIntPtrT
    def initialize(@lowest_starting_address : Void*, @highest_ending_address : Void*, @alignment : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct MEMORY_PARTITION_DEDICATED_MEMORY_ATTRIBUTE
    property type__ : Win32cr::System::Memory::MEM_DEDICATED_ATTRIBUTE_TYPE
    property reserved : UInt32
    property value : UInt64
    def initialize(@type__ : Win32cr::System::Memory::MEM_DEDICATED_ATTRIBUTE_TYPE, @reserved : UInt32, @value : UInt64)
    end
  end

  @[Extern]
  struct MEMORY_PARTITION_DEDICATED_MEMORY_INFORMATION
    property next_entry_offset : UInt32
    property size_of_information : UInt32
    property flags : UInt32
    property attributes_offset : UInt32
    property attribute_count : UInt32
    property reserved : UInt32
    property type_id : UInt64
    def initialize(@next_entry_offset : UInt32, @size_of_information : UInt32, @flags : UInt32, @attributes_offset : UInt32, @attribute_count : UInt32, @reserved : UInt32, @type_id : UInt64)
    end
  end

  def heapCreate(flOptions : Win32cr::System::Memory::HEAP_FLAGS, dwInitialSize : LibC::UIntPtrT, dwMaximumSize : LibC::UIntPtrT) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapCreate(flOptions, dwInitialSize, dwMaximumSize), "kernel32.dll"
    {% end %}
  end

  def heapDestroy(hHeap : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapDestroy(hHeap), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.HeapAlloc`, which Crystal's standard library declares in `c/heapapi`.
  def heapAlloc(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, dwBytes : LibC::UIntPtrT) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.HeapAlloc(Win32cr::LibCBridge.arg(hHeap, ::LibC::HANDLE), Win32cr::LibCBridge.arg(dwFlags, ::LibC::DWORD), Win32cr::LibCBridge.arg(dwBytes, ::LibC::SizeT)), Pointer(Void))
    {% end %}
  end

  # Forwards to `LibC.HeapReAlloc`, which Crystal's standard library declares in `c/heapapi`.
  def heapReAlloc(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, lpMem : Void*, dwBytes : LibC::UIntPtrT) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.HeapReAlloc(Win32cr::LibCBridge.arg(hHeap, ::LibC::HANDLE), Win32cr::LibCBridge.arg(dwFlags, ::LibC::DWORD), Win32cr::LibCBridge.arg(lpMem, Pointer(Void)), Win32cr::LibCBridge.arg(dwBytes, ::LibC::SizeT)), Pointer(Void))
    {% end %}
  end

  # Forwards to `LibC.HeapFree`, which Crystal's standard library declares in `c/heapapi`.
  def heapFree(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, lpMem : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.HeapFree(Win32cr::LibCBridge.arg(hHeap, ::LibC::HANDLE), Win32cr::LibCBridge.arg(dwFlags, ::LibC::DWORD), Win32cr::LibCBridge.arg(lpMem, Pointer(Void))), Win32cr::Foundation::BOOL)
    {% end %}
  end

  def heapSize(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, lpMem : Void*) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapSize(hHeap, dwFlags, lpMem), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.GetProcessHeap`, which Crystal's standard library declares in `c/heapapi`.
  def getProcessHeap : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.GetProcessHeap, Win32cr::Foundation::HANDLE)
    {% end %}
  end

  def heapCompact(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapCompact(hHeap, dwFlags), "kernel32.dll"
    {% end %}
  end

  def heapSetInformation(heap_handle : Win32cr::Foundation::HANDLE, heap_information_class : Win32cr::System::Memory::HEAP_INFORMATION_CLASS, heap_information : Void*, heap_information_length : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapSetInformation(heap_handle, heap_information_class, heap_information, heap_information_length), "kernel32.dll"
    {% end %}
  end

  def heapValidate(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, lpMem : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapValidate(hHeap, dwFlags, lpMem), "kernel32.dll"
    {% end %}
  end

  def heapSummary(hHeap : Win32cr::Foundation::HANDLE, dwFlags : UInt32, lpSummary : Win32cr::System::Memory::HEAP_SUMMARY*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapSummary(hHeap, dwFlags, lpSummary), "kernel32.dll"
    {% end %}
  end

  def getProcessHeaps(number_of_heaps : UInt32, process_heaps : Win32cr::Foundation::HANDLE*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessHeaps(number_of_heaps, process_heaps), "kernel32.dll"
    {% end %}
  end

  def heapLock(hHeap : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapLock(hHeap), "kernel32.dll"
    {% end %}
  end

  def heapUnlock(hHeap : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapUnlock(hHeap), "kernel32.dll"
    {% end %}
  end

  def heapWalk(hHeap : Win32cr::Foundation::HANDLE, lpEntry : Win32cr::System::Memory::PROCESS_HEAP_ENTRY*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapWalk(hHeap, lpEntry), "kernel32.dll"
    {% end %}
  end

  def heapQueryInformation(heap_handle : Win32cr::Foundation::HANDLE, heap_information_class : Win32cr::System::Memory::HEAP_INFORMATION_CLASS, heap_information : Void*, heap_information_length : LibC::UIntPtrT, return_length : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.HeapQueryInformation(heap_handle, heap_information_class, heap_information, heap_information_length, return_length), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.VirtualAlloc`, which Crystal's standard library declares in `c/memoryapi`.
  def virtualAlloc(lpAddress : Void*, dwSize : LibC::UIntPtrT, flAllocationType : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.VirtualAlloc(Win32cr::LibCBridge.arg(lpAddress, Pointer(Void)), Win32cr::LibCBridge.arg(dwSize, ::LibC::SizeT), Win32cr::LibCBridge.arg(flAllocationType, ::LibC::DWORD), Win32cr::LibCBridge.arg(flProtect, ::LibC::DWORD)), Pointer(Void))
    {% end %}
  end

  # Forwards to `LibC.VirtualProtect`, which Crystal's standard library declares in `c/memoryapi`.
  def virtualProtect(lpAddress : Void*, dwSize : LibC::UIntPtrT, flNewProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, lpflOldProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.VirtualProtect(Win32cr::LibCBridge.arg(lpAddress, Pointer(Void)), Win32cr::LibCBridge.arg(dwSize, ::LibC::SizeT), Win32cr::LibCBridge.arg(flNewProtect, ::LibC::DWORD), Win32cr::LibCBridge.arg(lpflOldProtect, Pointer(::LibC::DWORD))), Win32cr::Foundation::BOOL)
    {% end %}
  end

  # Forwards to `LibC.VirtualFree`, which Crystal's standard library declares in `c/memoryapi`.
  def virtualFree(lpAddress : Void*, dwSize : LibC::UIntPtrT, dwFreeType : Win32cr::System::Memory::VIRTUAL_FREE_TYPE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.VirtualFree(Win32cr::LibCBridge.arg(lpAddress, Pointer(Void)), Win32cr::LibCBridge.arg(dwSize, ::LibC::SizeT), Win32cr::LibCBridge.arg(dwFreeType, ::LibC::DWORD)), Win32cr::Foundation::BOOL)
    {% end %}
  end

  # Forwards to `LibC.VirtualQuery`, which Crystal's standard library declares in `c/memoryapi`.
  def virtualQuery(lpAddress : Void*, lpBuffer : Win32cr::System::Memory::MEMORY_BASIC_INFORMATION*, dwLength : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.VirtualQuery(Win32cr::LibCBridge.arg(lpAddress, Pointer(Void)), Win32cr::LibCBridge.arg(lpBuffer, Pointer(::LibC::MEMORY_BASIC_INFORMATION)), Win32cr::LibCBridge.arg(dwLength, ::LibC::SizeT)), LibC::UIntPtrT)
    {% end %}
  end

  def virtualAllocEx(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, flAllocationType : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualAllocEx(hProcess, lpAddress, dwSize, flAllocationType, flProtect), "kernel32.dll"
    {% end %}
  end

  def virtualProtectEx(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, flNewProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, lpflOldProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualProtectEx(hProcess, lpAddress, dwSize, flNewProtect, lpflOldProtect), "kernel32.dll"
    {% end %}
  end

  def virtualQueryEx(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, lpBuffer : Win32cr::System::Memory::MEMORY_BASIC_INFORMATION*, dwLength : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualQueryEx(hProcess, lpAddress, lpBuffer, dwLength), "kernel32.dll"
    {% end %}
  end

  def createFileMappingW(hFile : Win32cr::Foundation::HANDLE, lpFileMappingAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, dwMaximumSizeHigh : UInt32, dwMaximumSizeLow : UInt32, lpName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateFileMappingW(hFile, lpFileMappingAttributes, flProtect, dwMaximumSizeHigh, dwMaximumSizeLow, lpName), "kernel32.dll"
    {% end %}
  end

  def openFileMappingW(dwDesiredAccess : UInt32, bInheritHandle : Win32cr::Foundation::BOOL, lpName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenFileMappingW(dwDesiredAccess, bInheritHandle, lpName), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.MapViewOfFile`, which Crystal's standard library declares in `c/memoryapi`.
  def mapViewOfFile(hFileMappingObject : Win32cr::Foundation::HANDLE, dwDesiredAccess : Win32cr::System::Memory::FILE_MAP, dwFileOffsetHigh : UInt32, dwFileOffsetLow : UInt32, dwNumberOfBytesToMap : LibC::UIntPtrT) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.MapViewOfFile(Win32cr::LibCBridge.arg(hFileMappingObject, ::LibC::HANDLE), Win32cr::LibCBridge.arg(dwDesiredAccess, ::LibC::DWORD), Win32cr::LibCBridge.arg(dwFileOffsetHigh, ::LibC::DWORD), Win32cr::LibCBridge.arg(dwFileOffsetLow, ::LibC::DWORD), Win32cr::LibCBridge.arg(dwNumberOfBytesToMap, ::LibC::SizeT)), Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS)
    {% end %}
  end

  def mapViewOfFileEx(hFileMappingObject : Win32cr::Foundation::HANDLE, dwDesiredAccess : Win32cr::System::Memory::FILE_MAP, dwFileOffsetHigh : UInt32, dwFileOffsetLow : UInt32, dwNumberOfBytesToMap : LibC::UIntPtrT, lpBaseAddress : Void*) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MapViewOfFileEx(hFileMappingObject, dwDesiredAccess, dwFileOffsetHigh, dwFileOffsetLow, dwNumberOfBytesToMap, lpBaseAddress), "kernel32.dll"
    {% end %}
  end

  def virtualFreeEx(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, dwFreeType : Win32cr::System::Memory::VIRTUAL_FREE_TYPE) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualFreeEx(hProcess, lpAddress, dwSize, dwFreeType), "kernel32.dll"
    {% end %}
  end

  def flushViewOfFile(lpBaseAddress : Void*, dwNumberOfBytesToFlush : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FlushViewOfFile(lpBaseAddress, dwNumberOfBytesToFlush), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.UnmapViewOfFile`, which Crystal's standard library declares in `c/memoryapi`.
  def unmapViewOfFile(lpBaseAddress : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.UnmapViewOfFile(Win32cr::LibCBridge.arg(lpBaseAddress, Pointer(Void))), Win32cr::Foundation::BOOL)
    {% end %}
  end

  def getLargePageMinimum : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetLargePageMinimum, "kernel32.dll"
    {% end %}
  end

  def getProcessWorkingSetSizeEx(hProcess : Win32cr::Foundation::HANDLE, lpMinimumWorkingSetSize : LibC::UIntPtrT*, lpMaximumWorkingSetSize : LibC::UIntPtrT*, flags : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetProcessWorkingSetSizeEx(hProcess, lpMinimumWorkingSetSize, lpMaximumWorkingSetSize, flags), "kernel32.dll"
    {% end %}
  end

  def setProcessWorkingSetSizeEx(hProcess : Win32cr::Foundation::HANDLE, dwMinimumWorkingSetSize : LibC::UIntPtrT, dwMaximumWorkingSetSize : LibC::UIntPtrT, flags : Win32cr::System::Memory::SETPROCESSWORKINGSETSIZEEX_FLAGS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetProcessWorkingSetSizeEx(hProcess, dwMinimumWorkingSetSize, dwMaximumWorkingSetSize, flags), "kernel32.dll"
    {% end %}
  end

  def virtualLock(lpAddress : Void*, dwSize : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualLock(lpAddress, dwSize), "kernel32.dll"
    {% end %}
  end

  def virtualUnlock(lpAddress : Void*, dwSize : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualUnlock(lpAddress, dwSize), "kernel32.dll"
    {% end %}
  end

  def getWriteWatch(dwFlags : UInt32, lpBaseAddress : Void*, dwRegionSize : LibC::UIntPtrT, lpAddresses : Void**, lpdwCount : LibC::UIntPtrT*, lpdwGranularity : UInt32*) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetWriteWatch(dwFlags, lpBaseAddress, dwRegionSize, lpAddresses, lpdwCount, lpdwGranularity), "kernel32.dll"
    {% end %}
  end

  def resetWriteWatch(lpBaseAddress : Void*, dwRegionSize : LibC::UIntPtrT) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ResetWriteWatch(lpBaseAddress, dwRegionSize), "kernel32.dll"
    {% end %}
  end

  def createMemoryResourceNotification(notification_type : Win32cr::System::Memory::MEMORY_RESOURCE_NOTIFICATION_TYPE) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateMemoryResourceNotification(notification_type), "kernel32.dll"
    {% end %}
  end

  def queryMemoryResourceNotification(resource_notification_handle : Win32cr::Foundation::HANDLE, resource_state : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryMemoryResourceNotification(resource_notification_handle, resource_state), "kernel32.dll"
    {% end %}
  end

  def getSystemFileCacheSize(lpMinimumFileCacheSize : LibC::UIntPtrT*, lpMaximumFileCacheSize : LibC::UIntPtrT*, lpFlags : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetSystemFileCacheSize(lpMinimumFileCacheSize, lpMaximumFileCacheSize, lpFlags), "kernel32.dll"
    {% end %}
  end

  def setSystemFileCacheSize(minimum_file_cache_size : LibC::UIntPtrT, maximum_file_cache_size : LibC::UIntPtrT, flags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetSystemFileCacheSize(minimum_file_cache_size, maximum_file_cache_size, flags), "kernel32.dll"
    {% end %}
  end

  def createFileMappingNumaW(hFile : Win32cr::Foundation::HANDLE, lpFileMappingAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, dwMaximumSizeHigh : UInt32, dwMaximumSizeLow : UInt32, lpName : Win32cr::Foundation::PWSTR, nndPreferred : UInt32) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateFileMappingNumaW(hFile, lpFileMappingAttributes, flProtect, dwMaximumSizeHigh, dwMaximumSizeLow, lpName, nndPreferred), "kernel32.dll"
    {% end %}
  end

  def prefetchVirtualMemory(hProcess : Win32cr::Foundation::HANDLE, number_of_entries : LibC::UIntPtrT, virtual_addresses : Win32cr::System::Memory::WIN32_MEMORY_RANGE_ENTRY*, flags : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.PrefetchVirtualMemory(hProcess, number_of_entries, virtual_addresses, flags), "kernel32.dll"
    {% end %}
  end

  def createFileMappingFromApp(hFile : Win32cr::Foundation::HANDLE, security_attributes : Win32cr::Security::SECURITY_ATTRIBUTES*, page_protection : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, maximum_size : UInt64, name : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateFileMappingFromApp(hFile, security_attributes, page_protection, maximum_size, name), "kernel32.dll"
    {% end %}
  end

  def mapViewOfFileFromApp(hFileMappingObject : Win32cr::Foundation::HANDLE, desired_access : Win32cr::System::Memory::FILE_MAP, file_offset : UInt64, number_of_bytes_to_map : LibC::UIntPtrT) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MapViewOfFileFromApp(hFileMappingObject, desired_access, file_offset, number_of_bytes_to_map), "kernel32.dll"
    {% end %}
  end

  def unmapViewOfFileEx(base_address : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS, unmap_flags : Win32cr::System::Memory::UNMAP_VIEW_OF_FILE_FLAGS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UnmapViewOfFileEx(base_address, unmap_flags), "kernel32.dll"
    {% end %}
  end

  def allocateUserPhysicalPages(hProcess : Win32cr::Foundation::HANDLE, number_of_pages : LibC::UIntPtrT*, page_array : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AllocateUserPhysicalPages(hProcess, number_of_pages, page_array), "kernel32.dll"
    {% end %}
  end

  def freeUserPhysicalPages(hProcess : Win32cr::Foundation::HANDLE, number_of_pages : LibC::UIntPtrT*, page_array : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.FreeUserPhysicalPages(hProcess, number_of_pages, page_array), "kernel32.dll"
    {% end %}
  end

  def mapUserPhysicalPages(virtual_address : Void*, number_of_pages : LibC::UIntPtrT, page_array : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MapUserPhysicalPages(virtual_address, number_of_pages, page_array), "kernel32.dll"
    {% end %}
  end

  def allocateUserPhysicalPagesNuma(hProcess : Win32cr::Foundation::HANDLE, number_of_pages : LibC::UIntPtrT*, page_array : LibC::UIntPtrT*, nndPreferred : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AllocateUserPhysicalPagesNuma(hProcess, number_of_pages, page_array, nndPreferred), "kernel32.dll"
    {% end %}
  end

  def virtualAllocExNuma(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, flAllocationType : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, flProtect : UInt32, nndPreferred : UInt32) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualAllocExNuma(hProcess, lpAddress, dwSize, flAllocationType, flProtect, nndPreferred), "kernel32.dll"
    {% end %}
  end

  def getMemoryErrorHandlingCapabilities(capabilities : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetMemoryErrorHandlingCapabilities(capabilities), "kernel32.dll"
    {% end %}
  end

  def registerBadMemoryNotification(callback : Win32cr::System::Memory::PBAD_MEMORY_CALLBACK_ROUTINE) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RegisterBadMemoryNotification(callback), "kernel32.dll"
    {% end %}
  end

  def unregisterBadMemoryNotification(registration_handle : Void*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UnregisterBadMemoryNotification(registration_handle), "kernel32.dll"
    {% end %}
  end

  def offerVirtualMemory(virtual_address : Void*, size : LibC::UIntPtrT, priority : Win32cr::System::Memory::OFFER_PRIORITY) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OfferVirtualMemory(virtual_address, size, priority), "kernel32.dll"
    {% end %}
  end

  def reclaimVirtualMemory(virtual_address : Void*, size : LibC::UIntPtrT) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.ReclaimVirtualMemory(virtual_address, size), "kernel32.dll"
    {% end %}
  end

  def discardVirtualMemory(virtual_address : Void*, size : LibC::UIntPtrT) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DiscardVirtualMemory(virtual_address, size), "kernel32.dll"
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-3.dll` at runtime: there is no import library for it.
  def setProcessValidCallTargets(hProcess : Win32cr::Foundation::HANDLE, virtual_address : Void*, region_size : LibC::UIntPtrT, number_of_offsets : UInt32, offset_information : Win32cr::System::Memory::CFG_CALL_TARGET_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetProcessValidCallTargets(hProcess, virtual_address, region_size, number_of_offsets, offset_information), "api-ms-win-core-memory-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-7.dll` at runtime: there is no import library for it.
  def setProcessValidCallTargetsForMappedView(process : Win32cr::Foundation::HANDLE, virtual_address : Void*, region_size : LibC::UIntPtrT, number_of_offsets : UInt32, offset_information : Win32cr::System::Memory::CFG_CALL_TARGET_INFO*, section : Win32cr::Foundation::HANDLE, expected_file_offset : UInt64) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.SetProcessValidCallTargetsForMappedView(process, virtual_address, region_size, number_of_offsets, offset_information, section, expected_file_offset), "api-ms-win-core-memory-l1-1-7.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-3.dll` at runtime: there is no import library for it.
  def virtualAllocFromApp(base_address : Void*, size : LibC::UIntPtrT, allocation_type : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, protection : UInt32) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualAllocFromApp(base_address, size, allocation_type, protection), "api-ms-win-core-memory-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-3.dll` at runtime: there is no import library for it.
  def virtualProtectFromApp(address : Void*, size : LibC::UIntPtrT, new_protection : UInt32, old_protection : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualProtectFromApp(address, size, new_protection, old_protection), "api-ms-win-core-memory-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-3.dll` at runtime: there is no import library for it.
  def openFileMappingFromApp(desired_access : UInt32, inherit_handle : Win32cr::Foundation::BOOL, name : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenFileMappingFromApp(desired_access, inherit_handle, name), "api-ms-win-core-memory-l1-1-3.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-4.dll` at runtime: there is no import library for it.
  def queryVirtualMemoryInformation(process : Win32cr::Foundation::HANDLE, virtual_address : Void*, memory_information_class : Win32cr::System::Memory::WIN32_MEMORY_INFORMATION_CLASS, memory_information : Void*, memory_information_size : LibC::UIntPtrT, return_size : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryVirtualMemoryInformation(process, virtual_address, memory_information_class, memory_information, memory_information_size, return_size), "api-ms-win-core-memory-l1-1-4.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-5.dll` at runtime: there is no import library for it.
  def mapViewOfFileNuma2(file_mapping_handle : Win32cr::Foundation::HANDLE, process_handle : Win32cr::Foundation::HANDLE, offset : UInt64, base_address : Void*, view_size : LibC::UIntPtrT, allocation_type : UInt32, page_protection : UInt32, preferred_node : UInt32) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MapViewOfFileNuma2(file_mapping_handle, process_handle, offset, base_address, view_size, allocation_type, page_protection, preferred_node), "api-ms-win-core-memory-l1-1-5.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-5.dll` at runtime: there is no import library for it.
  def unmapViewOfFile2(process : Win32cr::Foundation::HANDLE, base_address : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS, unmap_flags : Win32cr::System::Memory::UNMAP_VIEW_OF_FILE_FLAGS) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.UnmapViewOfFile2(process, base_address, unmap_flags), "api-ms-win-core-memory-l1-1-5.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-5.dll` at runtime: there is no import library for it.
  def virtualUnlockEx(process : Win32cr::Foundation::HANDLE, address : Void*, size : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualUnlockEx(process, address, size), "api-ms-win-core-memory-l1-1-5.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-6.dll` at runtime: there is no import library for it.
  def virtualAlloc2(process : Win32cr::Foundation::HANDLE, base_address : Void*, size : LibC::UIntPtrT, allocation_type : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, page_protection : UInt32, extended_parameters : Win32cr::System::Memory::MEM_EXTENDED_PARAMETER*, parameter_count : UInt32) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualAlloc2(process, base_address, size, allocation_type, page_protection, extended_parameters, parameter_count), "api-ms-win-core-memory-l1-1-6.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-6.dll` at runtime: there is no import library for it.
  def mapViewOfFile3(file_mapping : Win32cr::Foundation::HANDLE, process : Win32cr::Foundation::HANDLE, base_address : Void*, offset : UInt64, view_size : LibC::UIntPtrT, allocation_type : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, page_protection : UInt32, extended_parameters : Win32cr::System::Memory::MEM_EXTENDED_PARAMETER*, parameter_count : UInt32) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MapViewOfFile3(file_mapping, process, base_address, offset, view_size, allocation_type, page_protection, extended_parameters, parameter_count), "api-ms-win-core-memory-l1-1-6.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-6.dll` at runtime: there is no import library for it.
  def virtualAlloc2FromApp(process : Win32cr::Foundation::HANDLE, base_address : Void*, size : LibC::UIntPtrT, allocation_type : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, page_protection : UInt32, extended_parameters : Win32cr::System::Memory::MEM_EXTENDED_PARAMETER*, parameter_count : UInt32) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.VirtualAlloc2FromApp(process, base_address, size, allocation_type, page_protection, extended_parameters, parameter_count), "api-ms-win-core-memory-l1-1-6.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-6.dll` at runtime: there is no import library for it.
  def mapViewOfFile3FromApp(file_mapping : Win32cr::Foundation::HANDLE, process : Win32cr::Foundation::HANDLE, base_address : Void*, offset : UInt64, view_size : LibC::UIntPtrT, allocation_type : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, page_protection : UInt32, extended_parameters : Win32cr::System::Memory::MEM_EXTENDED_PARAMETER*, parameter_count : UInt32) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MapViewOfFile3FromApp(file_mapping, process, base_address, offset, view_size, allocation_type, page_protection, extended_parameters, parameter_count), "api-ms-win-core-memory-l1-1-6.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-7.dll` at runtime: there is no import library for it.
  def createFileMapping2(file : Win32cr::Foundation::HANDLE, security_attributes : Win32cr::Security::SECURITY_ATTRIBUTES*, desired_access : UInt32, page_protection : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, allocation_attributes : UInt32, maximum_size : UInt64, name : Win32cr::Foundation::PWSTR, extended_parameters : Win32cr::System::Memory::MEM_EXTENDED_PARAMETER*, parameter_count : UInt32) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateFileMapping2(file, security_attributes, desired_access, page_protection, allocation_attributes, maximum_size, name, extended_parameters, parameter_count), "api-ms-win-core-memory-l1-1-7.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-8.dll` at runtime: there is no import library for it.
  def allocateUserPhysicalPages2(object_handle : Win32cr::Foundation::HANDLE, number_of_pages : LibC::UIntPtrT*, page_array : LibC::UIntPtrT*, extended_parameters : Win32cr::System::Memory::MEM_EXTENDED_PARAMETER*, extended_parameter_count : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AllocateUserPhysicalPages2(object_handle, number_of_pages, page_array, extended_parameters, extended_parameter_count), "api-ms-win-core-memory-l1-1-8.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-8.dll` at runtime: there is no import library for it.
  def openDedicatedMemoryPartition(partition : Win32cr::Foundation::HANDLE, dedicated_memory_type_id : UInt64, desired_access : UInt32, inherit_handle : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenDedicatedMemoryPartition(partition, dedicated_memory_type_id, desired_access, inherit_handle), "api-ms-win-core-memory-l1-1-8.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-8.dll` at runtime: there is no import library for it.
  def queryPartitionInformation(partition : Win32cr::Foundation::HANDLE, partition_information_class : Win32cr::System::Memory::WIN32_MEMORY_PARTITION_INFORMATION_CLASS, partition_information : Void*, partition_information_length : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.QueryPartitionInformation(partition, partition_information_class, partition_information, partition_information_length), "api-ms-win-core-memory-l1-1-8.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-9.dll` at runtime: there is no import library for it.
  def getNumaNodeMemoryClosestInitiatorNode(target_node_number : UInt16, initiator_node_number : UInt16*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNumaNodeMemoryClosestInitiatorNode(target_node_number, initiator_node_number), "api-ms-win-core-memory-l1-1-9.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-9.dll` at runtime: there is no import library for it.
  def getNumaNodeMemoryReadLatency(target_node_number : UInt16, initiator_node_number : UInt16, latency : Win32cr::System::Memory::NUMA_NODE_MEMORY_PERFORMANCE_LATENCY*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNumaNodeMemoryReadLatency(target_node_number, initiator_node_number, latency), "api-ms-win-core-memory-l1-1-9.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-9.dll` at runtime: there is no import library for it.
  def getNumaNodeMemoryWriteLatency(target_node_number : UInt16, initiator_node_number : UInt16, latency : Win32cr::System::Memory::NUMA_NODE_MEMORY_PERFORMANCE_LATENCY*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNumaNodeMemoryWriteLatency(target_node_number, initiator_node_number, latency), "api-ms-win-core-memory-l1-1-9.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-9.dll` at runtime: there is no import library for it.
  def getNumaNodeMemoryReadBandwidth(target_node_number : UInt16, initiator_node_number : UInt16, bandwidth : Win32cr::System::Memory::NUMA_NODE_MEMORY_PERFORMANCE_BANDWIDTH*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNumaNodeMemoryReadBandwidth(target_node_number, initiator_node_number, bandwidth), "api-ms-win-core-memory-l1-1-9.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-core-memory-l1-1-9.dll` at runtime: there is no import library for it.
  def getNumaNodeMemoryWriteBandwidth(target_node_number : UInt16, initiator_node_number : UInt16, bandwidth : Win32cr::System::Memory::NUMA_NODE_MEMORY_PERFORMANCE_BANDWIDTH*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GetNumaNodeMemoryWriteBandwidth(target_node_number, initiator_node_number, bandwidth), "api-ms-win-core-memory-l1-1-9.dll", link: false
    {% end %}
  end

  def rtlCompareMemory(source1 : Void*, source2 : Void*, length : LibC::UIntPtrT) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlCompareMemory(source1, source2, length), "kernel32.dll"
    {% end %}
  end

  def rtlCrc32(buffer : Void*, size : LibC::UIntPtrT, initial_crc : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlCrc32(buffer, size, initial_crc), "ntdll.dll"
    {% end %}
  end

  def rtlCrc64(buffer : Void*, size : LibC::UIntPtrT, initial_crc : UInt64) : UInt64
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlCrc64(buffer, size, initial_crc), "ntdll.dll"
    {% end %}
  end

  def rtlIsZeroMemory(buffer : Void*, length : LibC::UIntPtrT) : Win32cr::Foundation::BOOLEAN
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RtlIsZeroMemory(buffer, length), "ntdll.dll"
    {% end %}
  end

  def globalAlloc(uFlags : Win32cr::System::Memory::GLOBAL_ALLOC_FLAGS, dwBytes : LibC::UIntPtrT) : Win32cr::Foundation::HGLOBAL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalAlloc(uFlags, dwBytes), "kernel32.dll"
    {% end %}
  end

  def globalReAlloc(hMem : Win32cr::Foundation::HGLOBAL, dwBytes : LibC::UIntPtrT, uFlags : UInt32) : Win32cr::Foundation::HGLOBAL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalReAlloc(hMem, dwBytes, uFlags), "kernel32.dll"
    {% end %}
  end

  def globalSize(hMem : Win32cr::Foundation::HGLOBAL) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalSize(hMem), "kernel32.dll"
    {% end %}
  end

  def globalUnlock(hMem : Win32cr::Foundation::HGLOBAL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalUnlock(hMem), "kernel32.dll"
    {% end %}
  end

  def globalLock(hMem : Win32cr::Foundation::HGLOBAL) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalLock(hMem), "kernel32.dll"
    {% end %}
  end

  def globalFlags(hMem : Win32cr::Foundation::HGLOBAL) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalFlags(hMem), "kernel32.dll"
    {% end %}
  end

  def globalHandle(pMem : Void*) : Win32cr::Foundation::HGLOBAL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.GlobalHandle(pMem), "kernel32.dll"
    {% end %}
  end

  def localAlloc(uFlags : Win32cr::System::Memory::LOCAL_ALLOC_FLAGS, uBytes : LibC::UIntPtrT) : Win32cr::Foundation::HLOCAL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LocalAlloc(uFlags, uBytes), "kernel32.dll"
    {% end %}
  end

  def localReAlloc(hMem : Win32cr::Foundation::HLOCAL, uBytes : LibC::UIntPtrT, uFlags : UInt32) : Win32cr::Foundation::HLOCAL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LocalReAlloc(hMem, uBytes, uFlags), "kernel32.dll"
    {% end %}
  end

  def localLock(hMem : Win32cr::Foundation::HLOCAL) : Void*
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LocalLock(hMem), "kernel32.dll"
    {% end %}
  end

  def localHandle(pMem : Void*) : Win32cr::Foundation::HLOCAL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LocalHandle(pMem), "kernel32.dll"
    {% end %}
  end

  def localUnlock(hMem : Win32cr::Foundation::HLOCAL) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LocalUnlock(hMem), "kernel32.dll"
    {% end %}
  end

  def localSize(hMem : Win32cr::Foundation::HLOCAL) : LibC::UIntPtrT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LocalSize(hMem), "kernel32.dll"
    {% end %}
  end

  def localFlags(hMem : Win32cr::Foundation::HLOCAL) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.LocalFlags(hMem), "kernel32.dll"
    {% end %}
  end

  # Forwards to `LibC.CreateFileMappingA`, which Crystal's standard library declares in `c/memoryapi`.
  def createFileMappingA(hFile : Win32cr::Foundation::HANDLE, lpFileMappingAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, dwMaximumSizeHigh : UInt32, dwMaximumSizeLow : UInt32, lpName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.ret(::LibC.CreateFileMappingA(Win32cr::LibCBridge.arg(hFile, ::LibC::HANDLE), Win32cr::LibCBridge.arg(lpFileMappingAttributes, Pointer(::LibC::SECURITY_ATTRIBUTES)), Win32cr::LibCBridge.arg(flProtect, ::LibC::DWORD), Win32cr::LibCBridge.arg(dwMaximumSizeHigh, ::LibC::DWORD), Win32cr::LibCBridge.arg(dwMaximumSizeLow, ::LibC::DWORD), Win32cr::LibCBridge.arg(lpName, ::LibC::LPSTR)), Win32cr::Foundation::HANDLE)
    {% end %}
  end

  def createFileMappingNumaA(hFile : Win32cr::Foundation::HANDLE, lpFileMappingAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, dwMaximumSizeHigh : UInt32, dwMaximumSizeLow : UInt32, lpName : Win32cr::Foundation::PSTR, nndPreferred : UInt32) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CreateFileMappingNumaA(hFile, lpFileMappingAttributes, flProtect, dwMaximumSizeHigh, dwMaximumSizeLow, lpName, nndPreferred), "kernel32.dll"
    {% end %}
  end

  def openFileMappingA(dwDesiredAccess : UInt32, bInheritHandle : Win32cr::Foundation::BOOL, lpName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.OpenFileMappingA(dwDesiredAccess, bInheritHandle, lpName), "kernel32.dll"
    {% end %}
  end

  def mapViewOfFileExNuma(hFileMappingObject : Win32cr::Foundation::HANDLE, dwDesiredAccess : Win32cr::System::Memory::FILE_MAP, dwFileOffsetHigh : UInt32, dwFileOffsetLow : UInt32, dwNumberOfBytesToMap : LibC::UIntPtrT, lpBaseAddress : Void*, nndPreferred : UInt32) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MapViewOfFileExNuma(hFileMappingObject, dwDesiredAccess, dwFileOffsetHigh, dwFileOffsetLow, dwNumberOfBytesToMap, lpBaseAddress, nndPreferred), "kernel32.dll"
    {% end %}
  end

  def isBadReadPtr(lp : Void*, ucb : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsBadReadPtr(lp, ucb), "kernel32.dll"
    {% end %}
  end

  def isBadWritePtr(lp : Void*, ucb : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsBadWritePtr(lp, ucb), "kernel32.dll"
    {% end %}
  end

  def isBadCodePtr(lpfn : Win32cr::Foundation::FARPROC) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsBadCodePtr(lpfn), "kernel32.dll"
    {% end %}
  end

  def isBadStringPtrA(lpsz : Win32cr::Foundation::PSTR, ucchMax : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsBadStringPtrA(lpsz, ucchMax), "kernel32.dll"
    {% end %}
  end

  def isBadStringPtrW(lpsz : Win32cr::Foundation::PWSTR, ucchMax : LibC::UIntPtrT) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsBadStringPtrW(lpsz, ucchMax), "kernel32.dll"
    {% end %}
  end

  def mapUserPhysicalPagesScatter(virtual_addresses : Void**, number_of_pages : LibC::UIntPtrT, page_array : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MapUserPhysicalPagesScatter(virtual_addresses, number_of_pages, page_array), "kernel32.dll"
    {% end %}
  end

  def addSecureMemoryCacheCallback(pfnCallBack : Win32cr::System::Memory::PSECURE_MEMORY_CACHE_CALLBACK) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.AddSecureMemoryCacheCallback(pfnCallBack), "kernel32.dll"
    {% end %}
  end

  def removeSecureMemoryCacheCallback(pfnCallBack : Win32cr::System::Memory::PSECURE_MEMORY_CACHE_CALLBACK) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.RemoveSecureMemoryCacheCallback(pfnCallBack), "kernel32.dll"
    {% end %}
  end

  @[Link("kernel32")]
  @[Link("ntdll")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun HeapCreate(flOptions : Win32cr::System::Memory::HEAP_FLAGS, dwInitialSize : LibC::UIntPtrT, dwMaximumSize : LibC::UIntPtrT) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun HeapDestroy(hHeap : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/heapapi)
    # :nodoc:
    #fun HeapAlloc(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, dwBytes : LibC::UIntPtrT) : Void*

    # Commented out due to being part of LibC (declared in c/heapapi)
    # :nodoc:
    #fun HeapReAlloc(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, lpMem : Void*, dwBytes : LibC::UIntPtrT) : Void*

    # Commented out due to being part of LibC (declared in c/heapapi)
    # :nodoc:
    #fun HeapFree(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, lpMem : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun HeapSize(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, lpMem : Void*) : LibC::UIntPtrT

    # Commented out due to being part of LibC (declared in c/heapapi)
    # :nodoc:
    #fun GetProcessHeap : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun HeapCompact(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS) : LibC::UIntPtrT

    # :nodoc:
    fun HeapSetInformation(heap_handle : Win32cr::Foundation::HANDLE, heap_information_class : Win32cr::System::Memory::HEAP_INFORMATION_CLASS, heap_information : Void*, heap_information_length : LibC::UIntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun HeapValidate(hHeap : Win32cr::Foundation::HANDLE, dwFlags : Win32cr::System::Memory::HEAP_FLAGS, lpMem : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun HeapSummary(hHeap : Win32cr::Foundation::HANDLE, dwFlags : UInt32, lpSummary : Win32cr::System::Memory::HEAP_SUMMARY*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetProcessHeaps(number_of_heaps : UInt32, process_heaps : Win32cr::Foundation::HANDLE*) : UInt32

    # :nodoc:
    fun HeapLock(hHeap : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun HeapUnlock(hHeap : Win32cr::Foundation::HANDLE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun HeapWalk(hHeap : Win32cr::Foundation::HANDLE, lpEntry : Win32cr::System::Memory::PROCESS_HEAP_ENTRY*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun HeapQueryInformation(heap_handle : Win32cr::Foundation::HANDLE, heap_information_class : Win32cr::System::Memory::HEAP_INFORMATION_CLASS, heap_information : Void*, heap_information_length : LibC::UIntPtrT, return_length : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/memoryapi)
    # :nodoc:
    #fun VirtualAlloc(lpAddress : Void*, dwSize : LibC::UIntPtrT, flAllocationType : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS) : Void*

    # Commented out due to being part of LibC (declared in c/memoryapi)
    # :nodoc:
    #fun VirtualProtect(lpAddress : Void*, dwSize : LibC::UIntPtrT, flNewProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, lpflOldProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS*) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/memoryapi)
    # :nodoc:
    #fun VirtualFree(lpAddress : Void*, dwSize : LibC::UIntPtrT, dwFreeType : Win32cr::System::Memory::VIRTUAL_FREE_TYPE) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/memoryapi)
    # :nodoc:
    #fun VirtualQuery(lpAddress : Void*, lpBuffer : Win32cr::System::Memory::MEMORY_BASIC_INFORMATION*, dwLength : LibC::UIntPtrT) : LibC::UIntPtrT

    # :nodoc:
    fun VirtualAllocEx(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, flAllocationType : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS) : Void*

    # :nodoc:
    fun VirtualProtectEx(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, flNewProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, lpflOldProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun VirtualQueryEx(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, lpBuffer : Win32cr::System::Memory::MEMORY_BASIC_INFORMATION*, dwLength : LibC::UIntPtrT) : LibC::UIntPtrT

    # :nodoc:
    fun CreateFileMappingW(hFile : Win32cr::Foundation::HANDLE, lpFileMappingAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, dwMaximumSizeHigh : UInt32, dwMaximumSizeLow : UInt32, lpName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun OpenFileMappingW(dwDesiredAccess : UInt32, bInheritHandle : Win32cr::Foundation::BOOL, lpName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE

    # Commented out due to being part of LibC (declared in c/memoryapi)
    # :nodoc:
    #fun MapViewOfFile(hFileMappingObject : Win32cr::Foundation::HANDLE, dwDesiredAccess : Win32cr::System::Memory::FILE_MAP, dwFileOffsetHigh : UInt32, dwFileOffsetLow : UInt32, dwNumberOfBytesToMap : LibC::UIntPtrT) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS

    # :nodoc:
    fun MapViewOfFileEx(hFileMappingObject : Win32cr::Foundation::HANDLE, dwDesiredAccess : Win32cr::System::Memory::FILE_MAP, dwFileOffsetHigh : UInt32, dwFileOffsetLow : UInt32, dwNumberOfBytesToMap : LibC::UIntPtrT, lpBaseAddress : Void*) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS

    # :nodoc:
    fun VirtualFreeEx(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, dwFreeType : Win32cr::System::Memory::VIRTUAL_FREE_TYPE) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun FlushViewOfFile(lpBaseAddress : Void*, dwNumberOfBytesToFlush : LibC::UIntPtrT) : Win32cr::Foundation::BOOL

    # Commented out due to being part of LibC (declared in c/memoryapi)
    # :nodoc:
    #fun UnmapViewOfFile(lpBaseAddress : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetLargePageMinimum : LibC::UIntPtrT

    # :nodoc:
    fun GetProcessWorkingSetSizeEx(hProcess : Win32cr::Foundation::HANDLE, lpMinimumWorkingSetSize : LibC::UIntPtrT*, lpMaximumWorkingSetSize : LibC::UIntPtrT*, flags : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetProcessWorkingSetSizeEx(hProcess : Win32cr::Foundation::HANDLE, dwMinimumWorkingSetSize : LibC::UIntPtrT, dwMaximumWorkingSetSize : LibC::UIntPtrT, flags : Win32cr::System::Memory::SETPROCESSWORKINGSETSIZEEX_FLAGS) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun VirtualLock(lpAddress : Void*, dwSize : LibC::UIntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun VirtualUnlock(lpAddress : Void*, dwSize : LibC::UIntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetWriteWatch(dwFlags : UInt32, lpBaseAddress : Void*, dwRegionSize : LibC::UIntPtrT, lpAddresses : Void**, lpdwCount : LibC::UIntPtrT*, lpdwGranularity : UInt32*) : UInt32

    # :nodoc:
    fun ResetWriteWatch(lpBaseAddress : Void*, dwRegionSize : LibC::UIntPtrT) : UInt32

    # :nodoc:
    fun CreateMemoryResourceNotification(notification_type : Win32cr::System::Memory::MEMORY_RESOURCE_NOTIFICATION_TYPE) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun QueryMemoryResourceNotification(resource_notification_handle : Win32cr::Foundation::HANDLE, resource_state : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GetSystemFileCacheSize(lpMinimumFileCacheSize : LibC::UIntPtrT*, lpMaximumFileCacheSize : LibC::UIntPtrT*, lpFlags : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun SetSystemFileCacheSize(minimum_file_cache_size : LibC::UIntPtrT, maximum_file_cache_size : LibC::UIntPtrT, flags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CreateFileMappingNumaW(hFile : Win32cr::Foundation::HANDLE, lpFileMappingAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, dwMaximumSizeHigh : UInt32, dwMaximumSizeLow : UInt32, lpName : Win32cr::Foundation::PWSTR, nndPreferred : UInt32) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun PrefetchVirtualMemory(hProcess : Win32cr::Foundation::HANDLE, number_of_entries : LibC::UIntPtrT, virtual_addresses : Win32cr::System::Memory::WIN32_MEMORY_RANGE_ENTRY*, flags : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CreateFileMappingFromApp(hFile : Win32cr::Foundation::HANDLE, security_attributes : Win32cr::Security::SECURITY_ATTRIBUTES*, page_protection : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, maximum_size : UInt64, name : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun MapViewOfFileFromApp(hFileMappingObject : Win32cr::Foundation::HANDLE, desired_access : Win32cr::System::Memory::FILE_MAP, file_offset : UInt64, number_of_bytes_to_map : LibC::UIntPtrT) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS

    # :nodoc:
    fun UnmapViewOfFileEx(base_address : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS, unmap_flags : Win32cr::System::Memory::UNMAP_VIEW_OF_FILE_FLAGS) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun AllocateUserPhysicalPages(hProcess : Win32cr::Foundation::HANDLE, number_of_pages : LibC::UIntPtrT*, page_array : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun FreeUserPhysicalPages(hProcess : Win32cr::Foundation::HANDLE, number_of_pages : LibC::UIntPtrT*, page_array : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun MapUserPhysicalPages(virtual_address : Void*, number_of_pages : LibC::UIntPtrT, page_array : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun AllocateUserPhysicalPagesNuma(hProcess : Win32cr::Foundation::HANDLE, number_of_pages : LibC::UIntPtrT*, page_array : LibC::UIntPtrT*, nndPreferred : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun VirtualAllocExNuma(hProcess : Win32cr::Foundation::HANDLE, lpAddress : Void*, dwSize : LibC::UIntPtrT, flAllocationType : Win32cr::System::Memory::VIRTUAL_ALLOCATION_TYPE, flProtect : UInt32, nndPreferred : UInt32) : Void*

    # :nodoc:
    fun GetMemoryErrorHandlingCapabilities(capabilities : UInt32*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun RegisterBadMemoryNotification(callback : Win32cr::System::Memory::PBAD_MEMORY_CALLBACK_ROUTINE) : Void*

    # :nodoc:
    fun UnregisterBadMemoryNotification(registration_handle : Void*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun OfferVirtualMemory(virtual_address : Void*, size : LibC::UIntPtrT, priority : Win32cr::System::Memory::OFFER_PRIORITY) : UInt32

    # :nodoc:
    fun ReclaimVirtualMemory(virtual_address : Void*, size : LibC::UIntPtrT) : UInt32

    # :nodoc:
    fun DiscardVirtualMemory(virtual_address : Void*, size : LibC::UIntPtrT) : UInt32

    # SetProcessValidCallTargets is loaded from api-ms-win-core-memory-l1-1-3.dll at runtime; there is no import library for it.

    # SetProcessValidCallTargetsForMappedView is loaded from api-ms-win-core-memory-l1-1-7.dll at runtime; there is no import library for it.

    # VirtualAllocFromApp is loaded from api-ms-win-core-memory-l1-1-3.dll at runtime; there is no import library for it.

    # VirtualProtectFromApp is loaded from api-ms-win-core-memory-l1-1-3.dll at runtime; there is no import library for it.

    # OpenFileMappingFromApp is loaded from api-ms-win-core-memory-l1-1-3.dll at runtime; there is no import library for it.

    # QueryVirtualMemoryInformation is loaded from api-ms-win-core-memory-l1-1-4.dll at runtime; there is no import library for it.

    # MapViewOfFileNuma2 is loaded from api-ms-win-core-memory-l1-1-5.dll at runtime; there is no import library for it.

    # UnmapViewOfFile2 is loaded from api-ms-win-core-memory-l1-1-5.dll at runtime; there is no import library for it.

    # VirtualUnlockEx is loaded from api-ms-win-core-memory-l1-1-5.dll at runtime; there is no import library for it.

    # VirtualAlloc2 is loaded from api-ms-win-core-memory-l1-1-6.dll at runtime; there is no import library for it.

    # MapViewOfFile3 is loaded from api-ms-win-core-memory-l1-1-6.dll at runtime; there is no import library for it.

    # VirtualAlloc2FromApp is loaded from api-ms-win-core-memory-l1-1-6.dll at runtime; there is no import library for it.

    # MapViewOfFile3FromApp is loaded from api-ms-win-core-memory-l1-1-6.dll at runtime; there is no import library for it.

    # CreateFileMapping2 is loaded from api-ms-win-core-memory-l1-1-7.dll at runtime; there is no import library for it.

    # AllocateUserPhysicalPages2 is loaded from api-ms-win-core-memory-l1-1-8.dll at runtime; there is no import library for it.

    # OpenDedicatedMemoryPartition is loaded from api-ms-win-core-memory-l1-1-8.dll at runtime; there is no import library for it.

    # QueryPartitionInformation is loaded from api-ms-win-core-memory-l1-1-8.dll at runtime; there is no import library for it.

    # GetNumaNodeMemoryClosestInitiatorNode is loaded from api-ms-win-core-memory-l1-1-9.dll at runtime; there is no import library for it.

    # GetNumaNodeMemoryReadLatency is loaded from api-ms-win-core-memory-l1-1-9.dll at runtime; there is no import library for it.

    # GetNumaNodeMemoryWriteLatency is loaded from api-ms-win-core-memory-l1-1-9.dll at runtime; there is no import library for it.

    # GetNumaNodeMemoryReadBandwidth is loaded from api-ms-win-core-memory-l1-1-9.dll at runtime; there is no import library for it.

    # GetNumaNodeMemoryWriteBandwidth is loaded from api-ms-win-core-memory-l1-1-9.dll at runtime; there is no import library for it.

    # :nodoc:
    fun RtlCompareMemory(source1 : Void*, source2 : Void*, length : LibC::UIntPtrT) : LibC::UIntPtrT

    # :nodoc:
    fun RtlCrc32(buffer : Void*, size : LibC::UIntPtrT, initial_crc : UInt32) : UInt32

    # :nodoc:
    fun RtlCrc64(buffer : Void*, size : LibC::UIntPtrT, initial_crc : UInt64) : UInt64

    # :nodoc:
    fun RtlIsZeroMemory(buffer : Void*, length : LibC::UIntPtrT) : Win32cr::Foundation::BOOLEAN

    # :nodoc:
    fun GlobalAlloc(uFlags : Win32cr::System::Memory::GLOBAL_ALLOC_FLAGS, dwBytes : LibC::UIntPtrT) : Win32cr::Foundation::HGLOBAL

    # :nodoc:
    fun GlobalReAlloc(hMem : Win32cr::Foundation::HGLOBAL, dwBytes : LibC::UIntPtrT, uFlags : UInt32) : Win32cr::Foundation::HGLOBAL

    # :nodoc:
    fun GlobalSize(hMem : Win32cr::Foundation::HGLOBAL) : LibC::UIntPtrT

    # :nodoc:
    fun GlobalUnlock(hMem : Win32cr::Foundation::HGLOBAL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun GlobalLock(hMem : Win32cr::Foundation::HGLOBAL) : Void*

    # :nodoc:
    fun GlobalFlags(hMem : Win32cr::Foundation::HGLOBAL) : UInt32

    # :nodoc:
    fun GlobalHandle(pMem : Void*) : Win32cr::Foundation::HGLOBAL

    # :nodoc:
    fun LocalAlloc(uFlags : Win32cr::System::Memory::LOCAL_ALLOC_FLAGS, uBytes : LibC::UIntPtrT) : Win32cr::Foundation::HLOCAL

    # :nodoc:
    fun LocalReAlloc(hMem : Win32cr::Foundation::HLOCAL, uBytes : LibC::UIntPtrT, uFlags : UInt32) : Win32cr::Foundation::HLOCAL

    # :nodoc:
    fun LocalLock(hMem : Win32cr::Foundation::HLOCAL) : Void*

    # :nodoc:
    fun LocalHandle(pMem : Void*) : Win32cr::Foundation::HLOCAL

    # :nodoc:
    fun LocalUnlock(hMem : Win32cr::Foundation::HLOCAL) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun LocalSize(hMem : Win32cr::Foundation::HLOCAL) : LibC::UIntPtrT

    # :nodoc:
    fun LocalFlags(hMem : Win32cr::Foundation::HLOCAL) : UInt32

    # Commented out due to being part of LibC (declared in c/memoryapi)
    # :nodoc:
    #fun CreateFileMappingA(hFile : Win32cr::Foundation::HANDLE, lpFileMappingAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, dwMaximumSizeHigh : UInt32, dwMaximumSizeLow : UInt32, lpName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun CreateFileMappingNumaA(hFile : Win32cr::Foundation::HANDLE, lpFileMappingAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, flProtect : Win32cr::System::Memory::PAGE_PROTECTION_FLAGS, dwMaximumSizeHigh : UInt32, dwMaximumSizeLow : UInt32, lpName : Win32cr::Foundation::PSTR, nndPreferred : UInt32) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun OpenFileMappingA(dwDesiredAccess : UInt32, bInheritHandle : Win32cr::Foundation::BOOL, lpName : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HANDLE

    # :nodoc:
    fun MapViewOfFileExNuma(hFileMappingObject : Win32cr::Foundation::HANDLE, dwDesiredAccess : Win32cr::System::Memory::FILE_MAP, dwFileOffsetHigh : UInt32, dwFileOffsetLow : UInt32, dwNumberOfBytesToMap : LibC::UIntPtrT, lpBaseAddress : Void*, nndPreferred : UInt32) : Win32cr::System::Memory::MEMORY_MAPPED_VIEW_ADDRESS

    # :nodoc:
    fun IsBadReadPtr(lp : Void*, ucb : LibC::UIntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsBadWritePtr(lp : Void*, ucb : LibC::UIntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsBadCodePtr(lpfn : Win32cr::Foundation::FARPROC) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsBadStringPtrA(lpsz : Win32cr::Foundation::PSTR, ucchMax : LibC::UIntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsBadStringPtrW(lpsz : Win32cr::Foundation::PWSTR, ucchMax : LibC::UIntPtrT) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun MapUserPhysicalPagesScatter(virtual_addresses : Void**, number_of_pages : LibC::UIntPtrT, page_array : LibC::UIntPtrT*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun AddSecureMemoryCacheCallback(pfnCallBack : Win32cr::System::Memory::PSECURE_MEMORY_CACHE_CALLBACK) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun RemoveSecureMemoryCacheCallback(pfnCallBack : Win32cr::System::Memory::PSECURE_MEMORY_CACHE_CALLBACK) : Win32cr::Foundation::BOOL

  end
  {% end %}
end