require "./../com.cr"
require "./../../foundation.cr"
require "./../variant.cr"

module Win32cr::System::Com::Events
  extend self

  CLSID_CEventSystem = LibC::GUID.new(0x4e14fba2_u32, 0x2e22_u16, 0x11d1_u16, StaticArray[0x99_u8, 0x64_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xbb_u8, 0xb3_u8, 0x45_u8])

  CLSID_CEventPublisher = LibC::GUID.new(0xab944620_u32, 0x79c6_u16, 0x11d1_u16, StaticArray[0x88_u8, 0xf9_u8, 0x0_u8, 0x80_u8, 0xc7_u8, 0xd7_u8, 0x71_u8, 0xbf_u8])

  CLSID_CEventClass = LibC::GUID.new(0xcdbec9c0_u32, 0x7a68_u16, 0x11d1_u16, StaticArray[0x88_u8, 0xf9_u8, 0x0_u8, 0x80_u8, 0xc7_u8, 0xd7_u8, 0x71_u8, 0xbf_u8])

  CLSID_CEventSubscription = LibC::GUID.new(0x7542e960_u32, 0x79c7_u16, 0x11d1_u16, StaticArray[0x88_u8, 0xf9_u8, 0x0_u8, 0x80_u8, 0xc7_u8, 0xd7_u8, 0x71_u8, 0xbf_u8])

  CLSID_EventObjectChange = LibC::GUID.new(0xd0565000_u32, 0x9df4_u16, 0x11d1_u16, StaticArray[0xa2_u8, 0x81_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xca_u8, 0xa_u8, 0xa7_u8])

  CLSID_EventObjectChange2 = LibC::GUID.new(0xbb07bacd_u32, 0xcd56_u16, 0x4e63_u16, StaticArray[0xa8_u8, 0xff_u8, 0xcb_u8, 0xf0_u8, 0x35_u8, 0x5f_u8, 0xb9_u8, 0xf4_u8])

  enum EOC_ChangeType
    EOC_NewObject = 0_i32
    EOC_ModifiedObject = 1_i32
    EOC_DeletedObject = 2_i32
  end

  @[Extern]
  struct COMEVENTSYSCHANGEINFO
    property cbSize : UInt32
    property changeType : Win32cr::System::Com::Events::EOC_ChangeType
    property objectId : Win32cr::Foundation::BSTR
    property partitionId : Win32cr::Foundation::BSTR
    property applicationId : Win32cr::Foundation::BSTR
    property reserved : LibC::GUID[10]
    def initialize(@cbSize : UInt32, @changeType : Win32cr::System::Com::Events::EOC_ChangeType, @objectId : Win32cr::Foundation::BSTR, @partitionId : Win32cr::Foundation::BSTR, @applicationId : Win32cr::Foundation::BSTR, @reserved : LibC::GUID[10])
    end
  end

  @[Extern]
  struct IEventSystemVtable
    getter query_interface : Proc(IEventSystem*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventSystem*, UInt32)
    getter release : Proc(IEventSystem*, UInt32)
    getter get_type_info_count : Proc(IEventSystem*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IEventSystem*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IEventSystem*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IEventSystem*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter query : Proc(IEventSystem*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32*, Void**, Win32cr::Foundation::HRESULT)
    getter store : Proc(IEventSystem*, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    getter remove : Proc(IEventSystem*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32*, Win32cr::Foundation::HRESULT)
    getter get_EventObjectChangeEventClassID : Proc(IEventSystem*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter query_s : Proc(IEventSystem*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Void**, Win32cr::Foundation::HRESULT)
    getter remove_s : Proc(IEventSystem*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @query, @store, @remove, @get_EventObjectChangeEventClassID, @query_s, @remove_s)
    end
  end

  @[Extern]
  struct IEventSystem
    GUID = LibC::GUID.new(0x4e14fb9f_u32, 0x2e22_u16, 0x11d1_u16, StaticArray[0x99_u8, 0x64_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xbb_u8, 0xb3_u8, 0x45_u8])
    getter lpVtbl : IEventSystemVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventSystem*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventSystem*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventSystem*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IEventSystem*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IEventSystem*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IEventSystem*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IEventSystem*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def query(this : IEventSystem*, progID : Win32cr::Foundation::BSTR, queryCriteria : Win32cr::Foundation::BSTR, errorIndex : Int32*, ppInterface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query.call(this, progID, queryCriteria, errorIndex, ppInterface)
    end
    def store(this : IEventSystem*, prog_id : Win32cr::Foundation::BSTR, pInterface : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.store.call(this, prog_id, pInterface)
    end
    def remove(this : IEventSystem*, progID : Win32cr::Foundation::BSTR, queryCriteria : Win32cr::Foundation::BSTR, errorIndex : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove.call(this, progID, queryCriteria, errorIndex)
    end
    def get_EventObjectChangeEventClassID(this : IEventSystem*, pbstrEventClassID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventObjectChangeEventClassID.call(this, pbstrEventClassID)
    end
    def query_s(this : IEventSystem*, progID : Win32cr::Foundation::BSTR, queryCriteria : Win32cr::Foundation::BSTR, ppInterface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_s.call(this, progID, queryCriteria, ppInterface)
    end
    def remove_s(this : IEventSystem*, progID : Win32cr::Foundation::BSTR, queryCriteria : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_s.call(this, progID, queryCriteria)
    end

  end

  @[Extern]
  struct IEventPublisherVtable
    getter query_interface : Proc(IEventPublisher*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventPublisher*, UInt32)
    getter release : Proc(IEventPublisher*, UInt32)
    getter get_type_info_count : Proc(IEventPublisher*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IEventPublisher*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IEventPublisher*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IEventPublisher*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_PublisherID : Proc(IEventPublisher*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_PublisherID : Proc(IEventPublisher*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_PublisherName : Proc(IEventPublisher*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_PublisherName : Proc(IEventPublisher*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_PublisherType : Proc(IEventPublisher*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_PublisherType : Proc(IEventPublisher*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_OwnerSID : Proc(IEventPublisher*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_OwnerSID : Proc(IEventPublisher*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_Description : Proc(IEventPublisher*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_Description : Proc(IEventPublisher*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_default_property : Proc(IEventPublisher*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter put_default_property : Proc(IEventPublisher*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter remove_default_property : Proc(IEventPublisher*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_default_property_collection : Proc(IEventPublisher*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_PublisherID, @put_PublisherID, @get_PublisherName, @put_PublisherName, @get_PublisherType, @put_PublisherType, @get_OwnerSID, @put_OwnerSID, @get_Description, @put_Description, @get_default_property, @put_default_property, @remove_default_property, @get_default_property_collection)
    end
  end

  @[Extern]
  struct IEventPublisher
    GUID = LibC::GUID.new(0xe341516b_u32, 0x2e32_u16, 0x11d1_u16, StaticArray[0x99_u8, 0x64_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xbb_u8, 0xb3_u8, 0x45_u8])
    getter lpVtbl : IEventPublisherVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventPublisher*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventPublisher*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventPublisher*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IEventPublisher*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IEventPublisher*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IEventPublisher*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IEventPublisher*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_PublisherID(this : IEventPublisher*, pbstrPublisherID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PublisherID.call(this, pbstrPublisherID)
    end
    def put_PublisherID(this : IEventPublisher*, bstrPublisherID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_PublisherID.call(this, bstrPublisherID)
    end
    def get_PublisherName(this : IEventPublisher*, pbstrPublisherName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PublisherName.call(this, pbstrPublisherName)
    end
    def put_PublisherName(this : IEventPublisher*, bstrPublisherName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_PublisherName.call(this, bstrPublisherName)
    end
    def get_PublisherType(this : IEventPublisher*, pbstrPublisherType : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PublisherType.call(this, pbstrPublisherType)
    end
    def put_PublisherType(this : IEventPublisher*, bstrPublisherType : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_PublisherType.call(this, bstrPublisherType)
    end
    def get_OwnerSID(this : IEventPublisher*, pbstrOwnerSID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_OwnerSID.call(this, pbstrOwnerSID)
    end
    def put_OwnerSID(this : IEventPublisher*, bstrOwnerSID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_OwnerSID.call(this, bstrOwnerSID)
    end
    def get_Description(this : IEventPublisher*, pbstrDescription : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Description.call(this, pbstrDescription)
    end
    def put_Description(this : IEventPublisher*, bstrDescription : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Description.call(this, bstrDescription)
    end
    def get_default_property(this : IEventPublisher*, bstrPropertyName : Win32cr::Foundation::BSTR, propertyValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_default_property.call(this, bstrPropertyName, propertyValue)
    end
    def put_default_property(this : IEventPublisher*, bstrPropertyName : Win32cr::Foundation::BSTR, propertyValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_default_property.call(this, bstrPropertyName, propertyValue)
    end
    def remove_default_property(this : IEventPublisher*, bstrPropertyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_default_property.call(this, bstrPropertyName)
    end
    def get_default_property_collection(this : IEventPublisher*, collection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_default_property_collection.call(this, collection)
    end

  end

  @[Extern]
  struct IEventClassVtable
    getter query_interface : Proc(IEventClass*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventClass*, UInt32)
    getter release : Proc(IEventClass*, UInt32)
    getter get_type_info_count : Proc(IEventClass*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IEventClass*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IEventClass*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IEventClass*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_EventClassID : Proc(IEventClass*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_EventClassID : Proc(IEventClass*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_EventClassName : Proc(IEventClass*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_EventClassName : Proc(IEventClass*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_OwnerSID : Proc(IEventClass*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_OwnerSID : Proc(IEventClass*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_FiringInterfaceID : Proc(IEventClass*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_FiringInterfaceID : Proc(IEventClass*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_Description : Proc(IEventClass*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_Description : Proc(IEventClass*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_CustomConfigCLSID : Proc(IEventClass*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_CustomConfigCLSID : Proc(IEventClass*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_TypeLib : Proc(IEventClass*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TypeLib : Proc(IEventClass*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_EventClassID, @put_EventClassID, @get_EventClassName, @put_EventClassName, @get_OwnerSID, @put_OwnerSID, @get_FiringInterfaceID, @put_FiringInterfaceID, @get_Description, @put_Description, @get_CustomConfigCLSID, @put_CustomConfigCLSID, @get_TypeLib, @put_TypeLib)
    end
  end

  @[Extern]
  struct IEventClass
    GUID = LibC::GUID.new(0xfb2b72a0_u32, 0x7a68_u16, 0x11d1_u16, StaticArray[0x88_u8, 0xf9_u8, 0x0_u8, 0x80_u8, 0xc7_u8, 0xd7_u8, 0x71_u8, 0xbf_u8])
    getter lpVtbl : IEventClassVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventClass*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventClass*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventClass*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IEventClass*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IEventClass*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IEventClass*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IEventClass*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_EventClassID(this : IEventClass*, pbstrEventClassID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventClassID.call(this, pbstrEventClassID)
    end
    def put_EventClassID(this : IEventClass*, bstrEventClassID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventClassID.call(this, bstrEventClassID)
    end
    def get_EventClassName(this : IEventClass*, pbstrEventClassName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventClassName.call(this, pbstrEventClassName)
    end
    def put_EventClassName(this : IEventClass*, bstrEventClassName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventClassName.call(this, bstrEventClassName)
    end
    def get_OwnerSID(this : IEventClass*, pbstrOwnerSID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_OwnerSID.call(this, pbstrOwnerSID)
    end
    def put_OwnerSID(this : IEventClass*, bstrOwnerSID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_OwnerSID.call(this, bstrOwnerSID)
    end
    def get_FiringInterfaceID(this : IEventClass*, pbstrFiringInterfaceID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FiringInterfaceID.call(this, pbstrFiringInterfaceID)
    end
    def put_FiringInterfaceID(this : IEventClass*, bstrFiringInterfaceID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_FiringInterfaceID.call(this, bstrFiringInterfaceID)
    end
    def get_Description(this : IEventClass*, pbstrDescription : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Description.call(this, pbstrDescription)
    end
    def put_Description(this : IEventClass*, bstrDescription : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Description.call(this, bstrDescription)
    end
    def get_CustomConfigCLSID(this : IEventClass*, pbstrCustomConfigCLSID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CustomConfigCLSID.call(this, pbstrCustomConfigCLSID)
    end
    def put_CustomConfigCLSID(this : IEventClass*, bstrCustomConfigCLSID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_CustomConfigCLSID.call(this, bstrCustomConfigCLSID)
    end
    def get_TypeLib(this : IEventClass*, pbstrTypeLib : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TypeLib.call(this, pbstrTypeLib)
    end
    def put_TypeLib(this : IEventClass*, bstrTypeLib : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TypeLib.call(this, bstrTypeLib)
    end

  end

  @[Extern]
  struct IEventClass2Vtable
    getter query_interface : Proc(IEventClass2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventClass2*, UInt32)
    getter release : Proc(IEventClass2*, UInt32)
    getter get_type_info_count : Proc(IEventClass2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IEventClass2*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IEventClass2*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IEventClass2*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_EventClassID : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_EventClassID : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_EventClassName : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_EventClassName : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_OwnerSID : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_OwnerSID : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_FiringInterfaceID : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_FiringInterfaceID : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_Description : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_Description : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_CustomConfigCLSID : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_CustomConfigCLSID : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_TypeLib : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_TypeLib : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_PublisherID : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_PublisherID : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_MultiInterfacePublisherFilterCLSID : Proc(IEventClass2*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_MultiInterfacePublisherFilterCLSID : Proc(IEventClass2*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_AllowInprocActivation : Proc(IEventClass2*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter put_AllowInprocActivation : Proc(IEventClass2*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_FireInParallel : Proc(IEventClass2*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter put_FireInParallel : Proc(IEventClass2*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_EventClassID, @put_EventClassID, @get_EventClassName, @put_EventClassName, @get_OwnerSID, @put_OwnerSID, @get_FiringInterfaceID, @put_FiringInterfaceID, @get_Description, @put_Description, @get_CustomConfigCLSID, @put_CustomConfigCLSID, @get_TypeLib, @put_TypeLib, @get_PublisherID, @put_PublisherID, @get_MultiInterfacePublisherFilterCLSID, @put_MultiInterfacePublisherFilterCLSID, @get_AllowInprocActivation, @put_AllowInprocActivation, @get_FireInParallel, @put_FireInParallel)
    end
  end

  @[Extern]
  struct IEventClass2
    GUID = LibC::GUID.new(0xfb2b72a1_u32, 0x7a68_u16, 0x11d1_u16, StaticArray[0x88_u8, 0xf9_u8, 0x0_u8, 0x80_u8, 0xc7_u8, 0xd7_u8, 0x71_u8, 0xbf_u8])
    getter lpVtbl : IEventClass2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventClass2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventClass2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventClass2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IEventClass2*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IEventClass2*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IEventClass2*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IEventClass2*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_EventClassID(this : IEventClass2*, pbstrEventClassID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventClassID.call(this, pbstrEventClassID)
    end
    def put_EventClassID(this : IEventClass2*, bstrEventClassID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventClassID.call(this, bstrEventClassID)
    end
    def get_EventClassName(this : IEventClass2*, pbstrEventClassName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventClassName.call(this, pbstrEventClassName)
    end
    def put_EventClassName(this : IEventClass2*, bstrEventClassName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventClassName.call(this, bstrEventClassName)
    end
    def get_OwnerSID(this : IEventClass2*, pbstrOwnerSID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_OwnerSID.call(this, pbstrOwnerSID)
    end
    def put_OwnerSID(this : IEventClass2*, bstrOwnerSID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_OwnerSID.call(this, bstrOwnerSID)
    end
    def get_FiringInterfaceID(this : IEventClass2*, pbstrFiringInterfaceID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FiringInterfaceID.call(this, pbstrFiringInterfaceID)
    end
    def put_FiringInterfaceID(this : IEventClass2*, bstrFiringInterfaceID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_FiringInterfaceID.call(this, bstrFiringInterfaceID)
    end
    def get_Description(this : IEventClass2*, pbstrDescription : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Description.call(this, pbstrDescription)
    end
    def put_Description(this : IEventClass2*, bstrDescription : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Description.call(this, bstrDescription)
    end
    def get_CustomConfigCLSID(this : IEventClass2*, pbstrCustomConfigCLSID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_CustomConfigCLSID.call(this, pbstrCustomConfigCLSID)
    end
    def put_CustomConfigCLSID(this : IEventClass2*, bstrCustomConfigCLSID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_CustomConfigCLSID.call(this, bstrCustomConfigCLSID)
    end
    def get_TypeLib(this : IEventClass2*, pbstrTypeLib : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_TypeLib.call(this, pbstrTypeLib)
    end
    def put_TypeLib(this : IEventClass2*, bstrTypeLib : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_TypeLib.call(this, bstrTypeLib)
    end
    def get_PublisherID(this : IEventClass2*, pbstrPublisherID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PublisherID.call(this, pbstrPublisherID)
    end
    def put_PublisherID(this : IEventClass2*, bstrPublisherID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_PublisherID.call(this, bstrPublisherID)
    end
    def get_MultiInterfacePublisherFilterCLSID(this : IEventClass2*, pbstrPubFilCLSID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_MultiInterfacePublisherFilterCLSID.call(this, pbstrPubFilCLSID)
    end
    def put_MultiInterfacePublisherFilterCLSID(this : IEventClass2*, bstrPubFilCLSID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_MultiInterfacePublisherFilterCLSID.call(this, bstrPubFilCLSID)
    end
    def get_AllowInprocActivation(this : IEventClass2*, pfAllowInprocActivation : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AllowInprocActivation.call(this, pfAllowInprocActivation)
    end
    def put_AllowInprocActivation(this : IEventClass2*, fAllowInprocActivation : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AllowInprocActivation.call(this, fAllowInprocActivation)
    end
    def get_FireInParallel(this : IEventClass2*, pfFireInParallel : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FireInParallel.call(this, pfFireInParallel)
    end
    def put_FireInParallel(this : IEventClass2*, fFireInParallel : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_FireInParallel.call(this, fFireInParallel)
    end

  end

  @[Extern]
  struct IEventSubscriptionVtable
    getter query_interface : Proc(IEventSubscription*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventSubscription*, UInt32)
    getter release : Proc(IEventSubscription*, UInt32)
    getter get_type_info_count : Proc(IEventSubscription*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IEventSubscription*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IEventSubscription*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IEventSubscription*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_SubscriptionID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_SubscriptionID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_SubscriptionName : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_SubscriptionName : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_PublisherID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_PublisherID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_EventClassID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_EventClassID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_MethodName : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_MethodName : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_SubscriberCLSID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_SubscriberCLSID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_SubscriberInterface : Proc(IEventSubscription*, Void**, Win32cr::Foundation::HRESULT)
    getter put_SubscriberInterface : Proc(IEventSubscription*, Void*, Win32cr::Foundation::HRESULT)
    getter get_PerUser : Proc(IEventSubscription*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter put_PerUser : Proc(IEventSubscription*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_OwnerSID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_OwnerSID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_Enabled : Proc(IEventSubscription*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter put_Enabled : Proc(IEventSubscription*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_Description : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_Description : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_MachineName : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_MachineName : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_publisher_property : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter put_publisher_property : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter remove_publisher_property : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_publisher_property_collection : Proc(IEventSubscription*, Void**, Win32cr::Foundation::HRESULT)
    getter get_subscriber_property : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter put_subscriber_property : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter remove_subscriber_property : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_subscriber_property_collection : Proc(IEventSubscription*, Void**, Win32cr::Foundation::HRESULT)
    getter get_InterfaceID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_InterfaceID : Proc(IEventSubscription*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_SubscriptionID, @put_SubscriptionID, @get_SubscriptionName, @put_SubscriptionName, @get_PublisherID, @put_PublisherID, @get_EventClassID, @put_EventClassID, @get_MethodName, @put_MethodName, @get_SubscriberCLSID, @put_SubscriberCLSID, @get_SubscriberInterface, @put_SubscriberInterface, @get_PerUser, @put_PerUser, @get_OwnerSID, @put_OwnerSID, @get_Enabled, @put_Enabled, @get_Description, @put_Description, @get_MachineName, @put_MachineName, @get_publisher_property, @put_publisher_property, @remove_publisher_property, @get_publisher_property_collection, @get_subscriber_property, @put_subscriber_property, @remove_subscriber_property, @get_subscriber_property_collection, @get_InterfaceID, @put_InterfaceID)
    end
  end

  @[Extern]
  struct IEventSubscription
    GUID = LibC::GUID.new(0x4a6b0e15_u32, 0x2e38_u16, 0x11d1_u16, StaticArray[0x99_u8, 0x65_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xbb_u8, 0xb3_u8, 0x45_u8])
    getter lpVtbl : IEventSubscriptionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventSubscription*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventSubscription*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventSubscription*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IEventSubscription*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IEventSubscription*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IEventSubscription*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IEventSubscription*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_SubscriptionID(this : IEventSubscription*, pbstrSubscriptionID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SubscriptionID.call(this, pbstrSubscriptionID)
    end
    def put_SubscriptionID(this : IEventSubscription*, bstrSubscriptionID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_SubscriptionID.call(this, bstrSubscriptionID)
    end
    def get_SubscriptionName(this : IEventSubscription*, pbstrSubscriptionName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SubscriptionName.call(this, pbstrSubscriptionName)
    end
    def put_SubscriptionName(this : IEventSubscription*, bstrSubscriptionName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_SubscriptionName.call(this, bstrSubscriptionName)
    end
    def get_PublisherID(this : IEventSubscription*, pbstrPublisherID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PublisherID.call(this, pbstrPublisherID)
    end
    def put_PublisherID(this : IEventSubscription*, bstrPublisherID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_PublisherID.call(this, bstrPublisherID)
    end
    def get_EventClassID(this : IEventSubscription*, pbstrEventClassID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_EventClassID.call(this, pbstrEventClassID)
    end
    def put_EventClassID(this : IEventSubscription*, bstrEventClassID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_EventClassID.call(this, bstrEventClassID)
    end
    def get_MethodName(this : IEventSubscription*, pbstrMethodName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_MethodName.call(this, pbstrMethodName)
    end
    def put_MethodName(this : IEventSubscription*, bstrMethodName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_MethodName.call(this, bstrMethodName)
    end
    def get_SubscriberCLSID(this : IEventSubscription*, pbstrSubscriberCLSID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SubscriberCLSID.call(this, pbstrSubscriberCLSID)
    end
    def put_SubscriberCLSID(this : IEventSubscription*, bstrSubscriberCLSID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_SubscriberCLSID.call(this, bstrSubscriberCLSID)
    end
    def get_SubscriberInterface(this : IEventSubscription*, ppSubscriberInterface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_SubscriberInterface.call(this, ppSubscriberInterface)
    end
    def put_SubscriberInterface(this : IEventSubscription*, pSubscriberInterface : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_SubscriberInterface.call(this, pSubscriberInterface)
    end
    def get_PerUser(this : IEventSubscription*, pfPerUser : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_PerUser.call(this, pfPerUser)
    end
    def put_PerUser(this : IEventSubscription*, fPerUser : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_PerUser.call(this, fPerUser)
    end
    def get_OwnerSID(this : IEventSubscription*, pbstrOwnerSID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_OwnerSID.call(this, pbstrOwnerSID)
    end
    def put_OwnerSID(this : IEventSubscription*, bstrOwnerSID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_OwnerSID.call(this, bstrOwnerSID)
    end
    def get_Enabled(this : IEventSubscription*, pfEnabled : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Enabled.call(this, pfEnabled)
    end
    def put_Enabled(this : IEventSubscription*, fEnabled : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Enabled.call(this, fEnabled)
    end
    def get_Description(this : IEventSubscription*, pbstrDescription : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Description.call(this, pbstrDescription)
    end
    def put_Description(this : IEventSubscription*, bstrDescription : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Description.call(this, bstrDescription)
    end
    def get_MachineName(this : IEventSubscription*, pbstrMachineName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_MachineName.call(this, pbstrMachineName)
    end
    def put_MachineName(this : IEventSubscription*, bstrMachineName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_MachineName.call(this, bstrMachineName)
    end
    def get_publisher_property(this : IEventSubscription*, bstrPropertyName : Win32cr::Foundation::BSTR, propertyValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_publisher_property.call(this, bstrPropertyName, propertyValue)
    end
    def put_publisher_property(this : IEventSubscription*, bstrPropertyName : Win32cr::Foundation::BSTR, propertyValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_publisher_property.call(this, bstrPropertyName, propertyValue)
    end
    def remove_publisher_property(this : IEventSubscription*, bstrPropertyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_publisher_property.call(this, bstrPropertyName)
    end
    def get_publisher_property_collection(this : IEventSubscription*, collection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_publisher_property_collection.call(this, collection)
    end
    def get_subscriber_property(this : IEventSubscription*, bstrPropertyName : Win32cr::Foundation::BSTR, propertyValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_subscriber_property.call(this, bstrPropertyName, propertyValue)
    end
    def put_subscriber_property(this : IEventSubscription*, bstrPropertyName : Win32cr::Foundation::BSTR, propertyValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_subscriber_property.call(this, bstrPropertyName, propertyValue)
    end
    def remove_subscriber_property(this : IEventSubscription*, bstrPropertyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_subscriber_property.call(this, bstrPropertyName)
    end
    def get_subscriber_property_collection(this : IEventSubscription*, collection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_subscriber_property_collection.call(this, collection)
    end
    def get_InterfaceID(this : IEventSubscription*, pbstrInterfaceID : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_InterfaceID.call(this, pbstrInterfaceID)
    end
    def put_InterfaceID(this : IEventSubscription*, bstrInterfaceID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_InterfaceID.call(this, bstrInterfaceID)
    end

  end

  @[Extern]
  struct IFiringControlVtable
    getter query_interface : Proc(IFiringControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IFiringControl*, UInt32)
    getter release : Proc(IFiringControl*, UInt32)
    getter get_type_info_count : Proc(IFiringControl*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IFiringControl*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IFiringControl*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IFiringControl*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter fire_subscription : Proc(IFiringControl*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @fire_subscription)
    end
  end

  @[Extern]
  struct IFiringControl
    GUID = LibC::GUID.new(0xe0498c93_u32, 0x4efe_u16, 0x11d1_u16, StaticArray[0x99_u8, 0x71_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xbb_u8, 0xb3_u8, 0x45_u8])
    getter lpVtbl : IFiringControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IFiringControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IFiringControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IFiringControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IFiringControl*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IFiringControl*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IFiringControl*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IFiringControl*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def fire_subscription(this : IFiringControl*, subscription : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.fire_subscription.call(this, subscription)
    end

  end

  @[Extern]
  struct IPublisherFilterVtable
    getter query_interface : Proc(IPublisherFilter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IPublisherFilter*, UInt32)
    getter release : Proc(IPublisherFilter*, UInt32)
    getter initialize__ : Proc(IPublisherFilter*, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    getter prepare_to_fire : Proc(IPublisherFilter*, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @prepare_to_fire)
    end
  end

  @[Extern]
  struct IPublisherFilter
    GUID = LibC::GUID.new(0x465e5cc0_u32, 0x7b26_u16, 0x11d1_u16, StaticArray[0x88_u8, 0xfb_u8, 0x0_u8, 0x80_u8, 0xc7_u8, 0xd7_u8, 0x71_u8, 0xbf_u8])
    getter lpVtbl : IPublisherFilterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IPublisherFilter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IPublisherFilter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IPublisherFilter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IPublisherFilter*, methodName : Win32cr::Foundation::BSTR, dispUserDefined : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, methodName, dispUserDefined)
    end
    def prepare_to_fire(this : IPublisherFilter*, methodName : Win32cr::Foundation::BSTR, firingControl : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.prepare_to_fire.call(this, methodName, firingControl)
    end

  end

  @[Extern]
  struct IMultiInterfacePublisherFilterVtable
    getter query_interface : Proc(IMultiInterfacePublisherFilter*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMultiInterfacePublisherFilter*, UInt32)
    getter release : Proc(IMultiInterfacePublisherFilter*, UInt32)
    getter initialize__ : Proc(IMultiInterfacePublisherFilter*, Void*, Win32cr::Foundation::HRESULT)
    getter prepare_to_fire : Proc(IMultiInterfacePublisherFilter*, LibC::GUID*, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @prepare_to_fire)
    end
  end

  @[Extern]
  struct IMultiInterfacePublisherFilter
    GUID = LibC::GUID.new(0x465e5cc1_u32, 0x7b26_u16, 0x11d1_u16, StaticArray[0x88_u8, 0xfb_u8, 0x0_u8, 0x80_u8, 0xc7_u8, 0xd7_u8, 0x71_u8, 0xbf_u8])
    getter lpVtbl : IMultiInterfacePublisherFilterVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMultiInterfacePublisherFilter*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMultiInterfacePublisherFilter*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMultiInterfacePublisherFilter*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IMultiInterfacePublisherFilter*, pEIC : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, pEIC)
    end
    def prepare_to_fire(this : IMultiInterfacePublisherFilter*, iid : LibC::GUID*, methodName : Win32cr::Foundation::BSTR, firingControl : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.prepare_to_fire.call(this, iid, methodName, firingControl)
    end

  end

  @[Extern]
  struct IEventObjectChangeVtable
    getter query_interface : Proc(IEventObjectChange*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventObjectChange*, UInt32)
    getter release : Proc(IEventObjectChange*, UInt32)
    getter changed_subscription : Proc(IEventObjectChange*, Win32cr::System::Com::Events::EOC_ChangeType, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter changed_event_class : Proc(IEventObjectChange*, Win32cr::System::Com::Events::EOC_ChangeType, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter changed_publisher : Proc(IEventObjectChange*, Win32cr::System::Com::Events::EOC_ChangeType, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @changed_subscription, @changed_event_class, @changed_publisher)
    end
  end

  @[Extern]
  struct IEventObjectChange
    GUID = LibC::GUID.new(0xf4a07d70_u32, 0x2e25_u16, 0x11d1_u16, StaticArray[0x99_u8, 0x64_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xbb_u8, 0xb3_u8, 0x45_u8])
    getter lpVtbl : IEventObjectChangeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventObjectChange*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventObjectChange*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventObjectChange*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def changed_subscription(this : IEventObjectChange*, changeType : Win32cr::System::Com::Events::EOC_ChangeType, bstrSubscriptionID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.changed_subscription.call(this, changeType, bstrSubscriptionID)
    end
    def changed_event_class(this : IEventObjectChange*, changeType : Win32cr::System::Com::Events::EOC_ChangeType, bstrEventClassID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.changed_event_class.call(this, changeType, bstrEventClassID)
    end
    def changed_publisher(this : IEventObjectChange*, changeType : Win32cr::System::Com::Events::EOC_ChangeType, bstrPublisherID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.changed_publisher.call(this, changeType, bstrPublisherID)
    end

  end

  @[Extern]
  struct IEventObjectChange2Vtable
    getter query_interface : Proc(IEventObjectChange2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventObjectChange2*, UInt32)
    getter release : Proc(IEventObjectChange2*, UInt32)
    getter changed_subscription : Proc(IEventObjectChange2*, Win32cr::System::Com::Events::COMEVENTSYSCHANGEINFO*, Win32cr::Foundation::HRESULT)
    getter changed_event_class : Proc(IEventObjectChange2*, Win32cr::System::Com::Events::COMEVENTSYSCHANGEINFO*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @changed_subscription, @changed_event_class)
    end
  end

  @[Extern]
  struct IEventObjectChange2
    GUID = LibC::GUID.new(0x7701a9c3_u32, 0xbd68_u16, 0x438f_u16, StaticArray[0x83_u8, 0xe0_u8, 0x67_u8, 0xbf_u8, 0x4f_u8, 0x53_u8, 0xa4_u8, 0x22_u8])
    getter lpVtbl : IEventObjectChange2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventObjectChange2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventObjectChange2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventObjectChange2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def changed_subscription(this : IEventObjectChange2*, pInfo : Win32cr::System::Com::Events::COMEVENTSYSCHANGEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.changed_subscription.call(this, pInfo)
    end
    def changed_event_class(this : IEventObjectChange2*, pInfo : Win32cr::System::Com::Events::COMEVENTSYSCHANGEINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.changed_event_class.call(this, pInfo)
    end

  end

  @[Extern]
  struct IEnumEventObjectVtable
    getter query_interface : Proc(IEnumEventObject*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEnumEventObject*, UInt32)
    getter release : Proc(IEnumEventObject*, UInt32)
    getter clone : Proc(IEnumEventObject*, Void**, Win32cr::Foundation::HRESULT)
    getter next__ : Proc(IEnumEventObject*, UInt32, Void**, UInt32*, Win32cr::Foundation::HRESULT)
    getter reset : Proc(IEnumEventObject*, Win32cr::Foundation::HRESULT)
    getter skip : Proc(IEnumEventObject*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @clone, @next__, @reset, @skip)
    end
  end

  @[Extern]
  struct IEnumEventObject
    GUID = LibC::GUID.new(0xf4a07d63_u32, 0x2e25_u16, 0x11d1_u16, StaticArray[0x99_u8, 0x64_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xbb_u8, 0xb3_u8, 0x45_u8])
    getter lpVtbl : IEnumEventObjectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEnumEventObject*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEnumEventObject*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEnumEventObject*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def clone(this : IEnumEventObject*, ppInterface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clone.call(this, ppInterface)
    end
    def next__(this : IEnumEventObject*, cReqElem : UInt32, ppInterface : Void**, cRetElem : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.next__.call(this, cReqElem, ppInterface, cRetElem)
    end
    def reset(this : IEnumEventObject*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def skip(this : IEnumEventObject*, cSkipElem : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.skip.call(this, cSkipElem)
    end

  end

  @[Extern]
  struct IEventObjectCollectionVtable
    getter query_interface : Proc(IEventObjectCollection*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventObjectCollection*, UInt32)
    getter release : Proc(IEventObjectCollection*, UInt32)
    getter get_type_info_count : Proc(IEventObjectCollection*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IEventObjectCollection*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IEventObjectCollection*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IEventObjectCollection*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get__NewEnum : Proc(IEventObjectCollection*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Item : Proc(IEventObjectCollection*, Win32cr::Foundation::BSTR, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter get_NewEnum : Proc(IEventObjectCollection*, Void**, Win32cr::Foundation::HRESULT)
    getter get_Count : Proc(IEventObjectCollection*, Int32*, Win32cr::Foundation::HRESULT)
    getter add : Proc(IEventObjectCollection*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter remove : Proc(IEventObjectCollection*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get__NewEnum, @get_Item, @get_NewEnum, @get_Count, @add, @remove)
    end
  end

  @[Extern]
  struct IEventObjectCollection
    GUID = LibC::GUID.new(0xf89ac270_u32, 0xd4eb_u16, 0x11d1_u16, StaticArray[0xb6_u8, 0x82_u8, 0x0_u8, 0x80_u8, 0x5f_u8, 0xc7_u8, 0x92_u8, 0x16_u8])
    getter lpVtbl : IEventObjectCollectionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventObjectCollection*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventObjectCollection*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventObjectCollection*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IEventObjectCollection*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IEventObjectCollection*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IEventObjectCollection*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IEventObjectCollection*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get__NewEnum(this : IEventObjectCollection*, ppUnkEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get__NewEnum.call(this, ppUnkEnum)
    end
    def get_Item(this : IEventObjectCollection*, objectID : Win32cr::Foundation::BSTR, pItem : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Item.call(this, objectID, pItem)
    end
    def get_NewEnum(this : IEventObjectCollection*, ppEnum : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_NewEnum.call(this, ppEnum)
    end
    def get_Count(this : IEventObjectCollection*, pCount : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Count.call(this, pCount)
    end
    def add(this : IEventObjectCollection*, item : Win32cr::System::Variant::VARIANT*, objectID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add.call(this, item, objectID)
    end
    def remove(this : IEventObjectCollection*, objectID : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove.call(this, objectID)
    end

  end

  @[Extern]
  struct IEventPropertyVtable
    getter query_interface : Proc(IEventProperty*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventProperty*, UInt32)
    getter release : Proc(IEventProperty*, UInt32)
    getter get_type_info_count : Proc(IEventProperty*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IEventProperty*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IEventProperty*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IEventProperty*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_Name : Proc(IEventProperty*, Win32cr::Foundation::BSTR*, Win32cr::Foundation::HRESULT)
    getter put_Name : Proc(IEventProperty*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter get_Value : Proc(IEventProperty*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    getter put_Value : Proc(IEventProperty*, Win32cr::System::Variant::VARIANT*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @get_Name, @put_Name, @get_Value, @put_Value)
    end
  end

  @[Extern]
  struct IEventProperty
    GUID = LibC::GUID.new(0xda538ee2_u32, 0xf4de_u16, 0x11d1_u16, StaticArray[0xb6_u8, 0xbb_u8, 0x0_u8, 0x80_u8, 0x5f_u8, 0xc7_u8, 0x92_u8, 0x16_u8])
    getter lpVtbl : IEventPropertyVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventProperty*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventProperty*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventProperty*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IEventProperty*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IEventProperty*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IEventProperty*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IEventProperty*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def get_Name(this : IEventProperty*, propertyName : Win32cr::Foundation::BSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Name.call(this, propertyName)
    end
    def put_Name(this : IEventProperty*, propertyName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Name.call(this, propertyName)
    end
    def get_Value(this : IEventProperty*, propertyValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_Value.call(this, propertyValue)
    end
    def put_Value(this : IEventProperty*, propertyValue : Win32cr::System::Variant::VARIANT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_Value.call(this, propertyValue)
    end

  end

  @[Extern]
  struct IEventControlVtable
    getter query_interface : Proc(IEventControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEventControl*, UInt32)
    getter release : Proc(IEventControl*, UInt32)
    getter get_type_info_count : Proc(IEventControl*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(IEventControl*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(IEventControl*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(IEventControl*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_publisher_filter : Proc(IEventControl*, Win32cr::Foundation::BSTR, Void*, Win32cr::Foundation::HRESULT)
    getter get_AllowInprocActivation : Proc(IEventControl*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter put_AllowInprocActivation : Proc(IEventControl*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_subscriptions : Proc(IEventControl*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32*, Void**, Win32cr::Foundation::HRESULT)
    getter set_default_query : Proc(IEventControl*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @set_publisher_filter, @get_AllowInprocActivation, @put_AllowInprocActivation, @get_subscriptions, @set_default_query)
    end
  end

  @[Extern]
  struct IEventControl
    GUID = LibC::GUID.new(0x343e2f4_u32, 0x86f6_u16, 0x11d1_u16, StaticArray[0xb7_u8, 0x60_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x26_u8, 0xaf_u8])
    getter lpVtbl : IEventControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEventControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEventControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEventControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : IEventControl*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : IEventControl*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : IEventControl*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : IEventControl*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def set_publisher_filter(this : IEventControl*, methodName : Win32cr::Foundation::BSTR, pPublisherFilter : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_publisher_filter.call(this, methodName, pPublisherFilter)
    end
    def get_AllowInprocActivation(this : IEventControl*, pfAllowInprocActivation : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AllowInprocActivation.call(this, pfAllowInprocActivation)
    end
    def put_AllowInprocActivation(this : IEventControl*, fAllowInprocActivation : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AllowInprocActivation.call(this, fAllowInprocActivation)
    end
    def get_subscriptions(this : IEventControl*, methodName : Win32cr::Foundation::BSTR, optionalCriteria : Win32cr::Foundation::BSTR, optionalErrorIndex : Int32*, ppCollection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_subscriptions.call(this, methodName, optionalCriteria, optionalErrorIndex, ppCollection)
    end
    def set_default_query(this : IEventControl*, methodName : Win32cr::Foundation::BSTR, criteria : Win32cr::Foundation::BSTR, errorIndex : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_default_query.call(this, methodName, criteria, errorIndex)
    end

  end

  @[Extern]
  struct IMultiInterfaceEventControlVtable
    getter query_interface : Proc(IMultiInterfaceEventControl*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMultiInterfaceEventControl*, UInt32)
    getter release : Proc(IMultiInterfaceEventControl*, UInt32)
    getter set_multi_interface_publisher_filter : Proc(IMultiInterfaceEventControl*, Void*, Win32cr::Foundation::HRESULT)
    getter get_subscriptions : Proc(IMultiInterfaceEventControl*, LibC::GUID*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32*, Void**, Win32cr::Foundation::HRESULT)
    getter set_default_query : Proc(IMultiInterfaceEventControl*, LibC::GUID*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, Int32*, Win32cr::Foundation::HRESULT)
    getter get_AllowInprocActivation : Proc(IMultiInterfaceEventControl*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter put_AllowInprocActivation : Proc(IMultiInterfaceEventControl*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter get_FireInParallel : Proc(IMultiInterfaceEventControl*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter put_FireInParallel : Proc(IMultiInterfaceEventControl*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_multi_interface_publisher_filter, @get_subscriptions, @set_default_query, @get_AllowInprocActivation, @put_AllowInprocActivation, @get_FireInParallel, @put_FireInParallel)
    end
  end

  @[Extern]
  struct IMultiInterfaceEventControl
    GUID = LibC::GUID.new(0x343e2f5_u32, 0x86f6_u16, 0x11d1_u16, StaticArray[0xb7_u8, 0x60_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xb9_u8, 0x26_u8, 0xaf_u8])
    getter lpVtbl : IMultiInterfaceEventControlVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMultiInterfaceEventControl*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMultiInterfaceEventControl*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMultiInterfaceEventControl*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_multi_interface_publisher_filter(this : IMultiInterfaceEventControl*, classFilter : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_multi_interface_publisher_filter.call(this, classFilter)
    end
    def get_subscriptions(this : IMultiInterfaceEventControl*, eventIID : LibC::GUID*, bstrMethodName : Win32cr::Foundation::BSTR, optionalCriteria : Win32cr::Foundation::BSTR, optionalErrorIndex : Int32*, ppCollection : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_subscriptions.call(this, eventIID, bstrMethodName, optionalCriteria, optionalErrorIndex, ppCollection)
    end
    def set_default_query(this : IMultiInterfaceEventControl*, eventIID : LibC::GUID*, bstrMethodName : Win32cr::Foundation::BSTR, bstrCriteria : Win32cr::Foundation::BSTR, errorIndex : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_default_query.call(this, eventIID, bstrMethodName, bstrCriteria, errorIndex)
    end
    def get_AllowInprocActivation(this : IMultiInterfaceEventControl*, pfAllowInprocActivation : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_AllowInprocActivation.call(this, pfAllowInprocActivation)
    end
    def put_AllowInprocActivation(this : IMultiInterfaceEventControl*, fAllowInprocActivation : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_AllowInprocActivation.call(this, fAllowInprocActivation)
    end
    def get_FireInParallel(this : IMultiInterfaceEventControl*, pfFireInParallel : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_FireInParallel.call(this, pfFireInParallel)
    end
    def put_FireInParallel(this : IMultiInterfaceEventControl*, fFireInParallel : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.put_FireInParallel.call(this, fFireInParallel)
    end

  end

  @[Extern]
  struct IDontSupportEventSubscriptionVtable
    getter query_interface : Proc(IDontSupportEventSubscription*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDontSupportEventSubscription*, UInt32)
    getter release : Proc(IDontSupportEventSubscription*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IDontSupportEventSubscription
    GUID = LibC::GUID.new(0x784121f1_u32, 0x62a6_u16, 0x4b89_u16, StaticArray[0x85_u8, 0x5f_u8, 0xd6_u8, 0x5f_u8, 0x29_u8, 0x6d_u8, 0xe8_u8, 0x3a_u8])
    getter lpVtbl : IDontSupportEventSubscriptionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDontSupportEventSubscription*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDontSupportEventSubscription*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDontSupportEventSubscription*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

end