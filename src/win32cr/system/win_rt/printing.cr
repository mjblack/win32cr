require "./../win_rt.cr"
require "./../../foundation.cr"
require "./../com.cr"
require "./../../storage/xps/printing.cr"
require "./../../storage/xps.cr"
require "./../../graphics/printing.cr"

module Win32cr::System::WinRT::Printing
  extend self


  @[Extern]
  struct IPrinting3DManagerInteropVtable
    getter query_interface : Proc(IPrinting3DManagerInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrinting3DManagerInterop*, UInt32)
    getter release : Proc(IPrinting3DManagerInterop*, UInt32)
    getter get_iids : Proc(IPrinting3DManagerInterop*, UInt32*, LibC::GUID**, Win32cr::Foundation::HRESULT)
    getter get_runtime_class_name : Proc(IPrinting3DManagerInterop*, Win32cr::System::WinRT::HSTRING*, Win32cr::Foundation::HRESULT)
    getter get_trust_level : Proc(IPrinting3DManagerInterop*, Win32cr::System::WinRT::TrustLevel*, Win32cr::Foundation::HRESULT)
    getter get_for_window : Proc(IPrinting3DManagerInterop*, Win32cr::Foundation::HWND, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter show_print_ui_for_window_async : Proc(IPrinting3DManagerInterop*, Win32cr::Foundation::HWND, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_iids, @get_runtime_class_name, @get_trust_level, @get_for_window, @show_print_ui_for_window_async)
    end
  end

  @[Extern]
  struct IPrinting3DManagerInterop
    GUID = LibC::GUID.new(0x9ca31010_u32, 0x1484_u16, 0x4587_u16, StaticArray[0xb2_u8, 0x6b_u8, 0xdd_u8, 0xdf_u8, 0x9f_u8, 0x9c_u8, 0xae_u8, 0xcd_u8])
    getter lpVtbl : IPrinting3DManagerInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrinting3DManagerInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrinting3DManagerInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrinting3DManagerInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_iids(this : IPrinting3DManagerInterop*, iidCount : UInt32*, iids : LibC::GUID**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_iids.call(this, iidCount, iids)
    end
    def get_runtime_class_name(this : IPrinting3DManagerInterop*, className : Win32cr::System::WinRT::HSTRING*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_runtime_class_name.call(this, className)
    end
    def get_trust_level(this : IPrinting3DManagerInterop*, trustLevel : Win32cr::System::WinRT::TrustLevel*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_trust_level.call(this, trustLevel)
    end
    def get_for_window(this : IPrinting3DManagerInterop*, appWindow : Win32cr::Foundation::HWND, riid : LibC::GUID*, printManager : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_for_window.call(this, appWindow, riid, printManager)
    end
    def show_print_ui_for_window_async(this : IPrinting3DManagerInterop*, appWindow : Win32cr::Foundation::HWND, riid : LibC::GUID*, asyncOperation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.show_print_ui_for_window_async.call(this, appWindow, riid, asyncOperation)
    end

  end

  @[Extern]
  struct IPrintManagerInteropVtable
    getter query_interface : Proc(IPrintManagerInterop*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrintManagerInterop*, UInt32)
    getter release : Proc(IPrintManagerInterop*, UInt32)
    getter get_iids : Proc(IPrintManagerInterop*, UInt32*, LibC::GUID**, Win32cr::Foundation::HRESULT)
    getter get_runtime_class_name : Proc(IPrintManagerInterop*, Win32cr::System::WinRT::HSTRING*, Win32cr::Foundation::HRESULT)
    getter get_trust_level : Proc(IPrintManagerInterop*, Win32cr::System::WinRT::TrustLevel*, Win32cr::Foundation::HRESULT)
    getter get_for_window : Proc(IPrintManagerInterop*, Win32cr::Foundation::HWND, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter show_print_ui_for_window_async : Proc(IPrintManagerInterop*, Win32cr::Foundation::HWND, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_iids, @get_runtime_class_name, @get_trust_level, @get_for_window, @show_print_ui_for_window_async)
    end
  end

  @[Extern]
  struct IPrintManagerInterop
    GUID = LibC::GUID.new(0xc5435a42_u32, 0x8d43_u16, 0x4e7b_u16, StaticArray[0xa6_u8, 0x8a_u8, 0xef_u8, 0x31_u8, 0x1e_u8, 0x39_u8, 0x20_u8, 0x87_u8])
    getter lpVtbl : IPrintManagerInteropVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrintManagerInterop*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrintManagerInterop*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrintManagerInterop*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_iids(this : IPrintManagerInterop*, iidCount : UInt32*, iids : LibC::GUID**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_iids.call(this, iidCount, iids)
    end
    def get_runtime_class_name(this : IPrintManagerInterop*, className : Win32cr::System::WinRT::HSTRING*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_runtime_class_name.call(this, className)
    end
    def get_trust_level(this : IPrintManagerInterop*, trustLevel : Win32cr::System::WinRT::TrustLevel*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_trust_level.call(this, trustLevel)
    end
    def get_for_window(this : IPrintManagerInterop*, appWindow : Win32cr::Foundation::HWND, riid : LibC::GUID*, printManager : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_for_window.call(this, appWindow, riid, printManager)
    end
    def show_print_ui_for_window_async(this : IPrintManagerInterop*, appWindow : Win32cr::Foundation::HWND, riid : LibC::GUID*, asyncOperation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.show_print_ui_for_window_async.call(this, appWindow, riid, asyncOperation)
    end

  end

  @[Extern]
  struct IPrintPreviewPageCollectionVtable
    getter query_interface : Proc(IPrintPreviewPageCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrintPreviewPageCollection*, UInt32)
    getter release : Proc(IPrintPreviewPageCollection*, UInt32)
    getter paginate : Proc(IPrintPreviewPageCollection*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter make_page : Proc(IPrintPreviewPageCollection*, UInt32, Float32, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @paginate, @make_page)
    end
  end

  @[Extern]
  struct IPrintPreviewPageCollection
    GUID = LibC::GUID.new(0xb31cc62_u32, 0xd7ec_u16, 0x4747_u16, StaticArray[0x9d_u8, 0x6e_u8, 0xf2_u8, 0x53_u8, 0x7d_u8, 0x87_u8, 0xf_u8, 0x2b_u8])
    getter lpVtbl : IPrintPreviewPageCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrintPreviewPageCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrintPreviewPageCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrintPreviewPageCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def paginate(this : IPrintPreviewPageCollection*, currentJobPage : UInt32, printTaskOptions : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.paginate.call(this, currentJobPage, printTaskOptions)
    end
    def make_page(this : IPrintPreviewPageCollection*, desiredJobPage : UInt32, width : Float32, height : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.make_page.call(this, desiredJobPage, width, height)
    end

  end

  @[Extern]
  struct IPrintDocumentPageSourceVtable
    getter query_interface : Proc(IPrintDocumentPageSource*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrintDocumentPageSource*, UInt32)
    getter release : Proc(IPrintDocumentPageSource*, UInt32)
    getter get_preview_page_collection : Proc(IPrintDocumentPageSource*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter make_document : Proc(IPrintDocumentPageSource*, Void*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_preview_page_collection, @make_document)
    end
  end

  @[Extern]
  struct IPrintDocumentPageSource
    GUID = LibC::GUID.new(0xa96bb1db_u32, 0x172e_u16, 0x4667_u16, StaticArray[0x82_u8, 0xb5_u8, 0xad_u8, 0x97_u8, 0xa2_u8, 0x52_u8, 0x31_u8, 0x8f_u8])
    getter lpVtbl : IPrintDocumentPageSourceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrintDocumentPageSource*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrintDocumentPageSource*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrintDocumentPageSource*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_preview_page_collection(this : IPrintDocumentPageSource*, docPackageTarget : Void*, docPageCollection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_preview_page_collection.call(this, docPackageTarget, docPageCollection)
    end
    def make_document(this : IPrintDocumentPageSource*, printTaskOptions : Void*, docPackageTarget : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.make_document.call(this, printTaskOptions, docPackageTarget)
    end

  end

  @[Extern]
  struct IPrintWorkflowXpsReceiverVtable
    getter query_interface : Proc(IPrintWorkflowXpsReceiver*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrintWorkflowXpsReceiver*, UInt32)
    getter release : Proc(IPrintWorkflowXpsReceiver*, UInt32)
    getter set_document_sequence_print_ticket : Proc(IPrintWorkflowXpsReceiver*, Void*, Win32cr::Foundation::HRESULT)
    getter set_document_sequence_uri : Proc(IPrintWorkflowXpsReceiver*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter add_document_data : Proc(IPrintWorkflowXpsReceiver*, UInt32, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter add_page : Proc(IPrintWorkflowXpsReceiver*, UInt32, UInt32, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter close : Proc(IPrintWorkflowXpsReceiver*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_document_sequence_print_ticket, @set_document_sequence_uri, @add_document_data, @add_page, @close)
    end
  end

  @[Extern]
  struct IPrintWorkflowXpsReceiver
    GUID = LibC::GUID.new(0x4097374_u32, 0x77b8_u16, 0x47f6_u16, StaticArray[0x81_u8, 0x67_u8, 0xaa_u8, 0xe2_u8, 0x9d_u8, 0x4c_u8, 0xf8_u8, 0x4b_u8])
    getter lpVtbl : IPrintWorkflowXpsReceiverVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrintWorkflowXpsReceiver*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrintWorkflowXpsReceiver*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrintWorkflowXpsReceiver*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_document_sequence_print_ticket(this : IPrintWorkflowXpsReceiver*, documentSequencePrintTicket : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_document_sequence_print_ticket.call(this, documentSequencePrintTicket)
    end
    def set_document_sequence_uri(this : IPrintWorkflowXpsReceiver*, documentSequenceUri : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_document_sequence_uri.call(this, documentSequenceUri)
    end
    def add_document_data(this : IPrintWorkflowXpsReceiver*, documentId : UInt32, documentPrintTicket : Void*, documentUri : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_document_data.call(this, documentId, documentPrintTicket, documentUri)
    end
    def add_page(this : IPrintWorkflowXpsReceiver*, documentId : UInt32, pageId : UInt32, pageReference : Void*, pageUri : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_page.call(this, documentId, pageId, pageReference, pageUri)
    end
    def close(this : IPrintWorkflowXpsReceiver*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end

  end

  @[Extern]
  struct IPrintWorkflowXpsReceiver2Vtable
    getter query_interface : Proc(IPrintWorkflowXpsReceiver2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrintWorkflowXpsReceiver2*, UInt32)
    getter release : Proc(IPrintWorkflowXpsReceiver2*, UInt32)
    getter set_document_sequence_print_ticket : Proc(IPrintWorkflowXpsReceiver2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_document_sequence_uri : Proc(IPrintWorkflowXpsReceiver2*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter add_document_data : Proc(IPrintWorkflowXpsReceiver2*, UInt32, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter add_page : Proc(IPrintWorkflowXpsReceiver2*, UInt32, UInt32, Void*, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter close : Proc(IPrintWorkflowXpsReceiver2*, Win32cr::Foundation::HRESULT)
    getter failed : Proc(IPrintWorkflowXpsReceiver2*, Win32cr::Foundation::HRESULT, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_document_sequence_print_ticket, @set_document_sequence_uri, @add_document_data, @add_page, @close, @failed)
    end
  end

  @[Extern]
  struct IPrintWorkflowXpsReceiver2
    GUID = LibC::GUID.new(0x23bcc0c_u32, 0xdfab_u16, 0x4a61_u16, StaticArray[0xb0_u8, 0x74_u8, 0x49_u8, 0xc_u8, 0x69_u8, 0x95_u8, 0x58_u8, 0xd_u8])
    getter lpVtbl : IPrintWorkflowXpsReceiver2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrintWorkflowXpsReceiver2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrintWorkflowXpsReceiver2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrintWorkflowXpsReceiver2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_document_sequence_print_ticket(this : IPrintWorkflowXpsReceiver2*, documentSequencePrintTicket : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_document_sequence_print_ticket.call(this, documentSequencePrintTicket)
    end
    def set_document_sequence_uri(this : IPrintWorkflowXpsReceiver2*, documentSequenceUri : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_document_sequence_uri.call(this, documentSequenceUri)
    end
    def add_document_data(this : IPrintWorkflowXpsReceiver2*, documentId : UInt32, documentPrintTicket : Void*, documentUri : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_document_data.call(this, documentId, documentPrintTicket, documentUri)
    end
    def add_page(this : IPrintWorkflowXpsReceiver2*, documentId : UInt32, pageId : UInt32, pageReference : Void*, pageUri : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_page.call(this, documentId, pageId, pageReference, pageUri)
    end
    def close(this : IPrintWorkflowXpsReceiver2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.close.call(this)
    end
    def failed(this : IPrintWorkflowXpsReceiver2*, xps_error : Win32cr::Foundation::HRESULT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.failed.call(this, xps_error)
    end

  end

  @[Extern]
  struct IPrintWorkflowObjectModelSourceFileContentNativeVtable
    getter query_interface : Proc(IPrintWorkflowObjectModelSourceFileContentNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrintWorkflowObjectModelSourceFileContentNative*, UInt32)
    getter release : Proc(IPrintWorkflowObjectModelSourceFileContentNative*, UInt32)
    getter start_xps_om_generation : Proc(IPrintWorkflowObjectModelSourceFileContentNative*, Void*, Win32cr::Foundation::HRESULT)
    getter get_ObjectFactory : Proc(IPrintWorkflowObjectModelSourceFileContentNative*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @start_xps_om_generation, @get_ObjectFactory)
    end
  end

  @[Extern]
  struct IPrintWorkflowObjectModelSourceFileContentNative
    GUID = LibC::GUID.new(0x68c9e477_u32, 0x993e_u16, 0x4052_u16, StaticArray[0x8a_u8, 0xc6_u8, 0x45_u8, 0x4e_u8, 0xff_u8, 0x58_u8, 0xdb_u8, 0x9d_u8])
    getter lpVtbl : IPrintWorkflowObjectModelSourceFileContentNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrintWorkflowObjectModelSourceFileContentNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrintWorkflowObjectModelSourceFileContentNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrintWorkflowObjectModelSourceFileContentNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def start_xps_om_generation(this : IPrintWorkflowObjectModelSourceFileContentNative*, receiver : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_xps_om_generation.call(this, receiver)
    end
    def get_ObjectFactory(this : IPrintWorkflowObjectModelSourceFileContentNative*, value : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ObjectFactory.call(this, value)
    end

  end

  @[Extern]
  struct IPrintWorkflowXpsObjectModelTargetPackageNativeVtable
    getter query_interface : Proc(IPrintWorkflowXpsObjectModelTargetPackageNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrintWorkflowXpsObjectModelTargetPackageNative*, UInt32)
    getter release : Proc(IPrintWorkflowXpsObjectModelTargetPackageNative*, UInt32)
    getter get_DocumentPackageTarget : Proc(IPrintWorkflowXpsObjectModelTargetPackageNative*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_DocumentPackageTarget)
    end
  end

  @[Extern]
  struct IPrintWorkflowXpsObjectModelTargetPackageNative
    GUID = LibC::GUID.new(0x7d96bc74_u32, 0x9b54_u16, 0x4ca1_u16, StaticArray[0xad_u8, 0x3a_u8, 0x97_u8, 0x9c_u8, 0x3d_u8, 0x44_u8, 0xdd_u8, 0xac_u8])
    getter lpVtbl : IPrintWorkflowXpsObjectModelTargetPackageNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrintWorkflowXpsObjectModelTargetPackageNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrintWorkflowXpsObjectModelTargetPackageNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrintWorkflowXpsObjectModelTargetPackageNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_DocumentPackageTarget(this : IPrintWorkflowXpsObjectModelTargetPackageNative*, value : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DocumentPackageTarget.call(this, value)
    end

  end

  @[Extern]
  struct IPrintWorkflowConfigurationNativeVtable
    getter query_interface : Proc(IPrintWorkflowConfigurationNative*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPrintWorkflowConfigurationNative*, UInt32)
    getter release : Proc(IPrintWorkflowConfigurationNative*, UInt32)
    getter get_PrinterQueue : Proc(IPrintWorkflowConfigurationNative*, Void**, Win32cr::Foundation::HRESULT)
    getter get_DriverProperties : Proc(IPrintWorkflowConfigurationNative*, Void**, Win32cr::Foundation::HRESULT)
    getter get_UserProperties : Proc(IPrintWorkflowConfigurationNative*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_PrinterQueue, @get_DriverProperties, @get_UserProperties)
    end
  end

  @[Extern]
  struct IPrintWorkflowConfigurationNative
    GUID = LibC::GUID.new(0xc056be0a_u32, 0x9ee2_u16, 0x450a_u16, StaticArray[0x98_u8, 0x23_u8, 0x96_u8, 0x4f_u8, 0x0_u8, 0x6_u8, 0xf2_u8, 0xbb_u8])
    getter lpVtbl : IPrintWorkflowConfigurationNativeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPrintWorkflowConfigurationNative*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPrintWorkflowConfigurationNative*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPrintWorkflowConfigurationNative*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_PrinterQueue(this : IPrintWorkflowConfigurationNative*, value : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PrinterQueue.call(this, value)
    end
    def get_DriverProperties(this : IPrintWorkflowConfigurationNative*, value : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_DriverProperties.call(this, value)
    end
    def get_UserProperties(this : IPrintWorkflowConfigurationNative*, value : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_UserProperties.call(this, value)
    end

  end

end