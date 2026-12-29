require "./com.cr"
require "./../foundation.cr"
require "./../libc_bridge.cr"

module Win32cr::System::EventNotificationService
  extend self
  NETWORK_ALIVE_LAN = 1_u32
  NETWORK_ALIVE_WAN = 2_u32
  NETWORK_ALIVE_AOL = 4_u32
  NETWORK_ALIVE_INTERNET = 8_u32
  CONNECTION_AOL = 4_u32
  SENSGUID_PUBLISHER = LibC::GUID.new(0x5fee1bd6_u32, 0x5b9b_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
  SENSGUID_SUBSCRIBER_LCE = LibC::GUID.new(0xd3938ab0_u32, 0x5b9d_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
  SENSGUID_SUBSCRIBER_WININET = LibC::GUID.new(0xd3938ab5_u32, 0x5b9d_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
  SENSGUID_EVENTCLASS_NETWORK = LibC::GUID.new(0xd5978620_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
  SENSGUID_EVENTCLASS_LOGON = LibC::GUID.new(0xd5978630_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
  SENSGUID_EVENTCLASS_ONNOW = LibC::GUID.new(0xd5978640_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
  SENSGUID_EVENTCLASS_LOGON2 = LibC::GUID.new(0xd5978650_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])

  CLSID_SENS = LibC::GUID.new(0xd597cafe_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])

  enum SENS_CONNECTION_TYPE : UInt32
    CONNECTION_LAN = 0_u32
    CONNECTION_WAN = 1_u32
  end

  @[Extern]
  struct QOCINFO
    property dwSize : UInt32
    property dwFlags : UInt32
    property dwInSpeed : UInt32
    property dwOutSpeed : UInt32
    def initialize(@dwSize : UInt32, @dwFlags : UInt32, @dwInSpeed : UInt32, @dwOutSpeed : UInt32)
    end
  end

  @[Extern]
  struct SENS_QOCINFO
    property dwSize : UInt32
    property dwFlags : UInt32
    property dwOutSpeed : UInt32
    property dwInSpeed : UInt32
    def initialize(@dwSize : UInt32, @dwFlags : UInt32, @dwOutSpeed : UInt32, @dwInSpeed : UInt32)
    end
  end

  @[Extern]
  struct ISensNetworkVtable
    getter query_interface : Proc(ISensNetwork*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISensNetwork*, UInt32)
    getter release : Proc(ISensNetwork*, UInt32)
    getter get_type_info_count : Proc(ISensNetwork*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISensNetwork*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISensNetwork*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISensNetwork*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter connection_made : Proc(ISensNetwork*, Win32cr::Foundation::BSTR, UInt32, Win32cr::System::EventNotificationService::SENS_QOCINFO*, Win32cr::Foundation::HRESULT)
    getter connection_made_no_qoc_info : Proc(ISensNetwork*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter connection_lost : Proc(ISensNetwork*, Win32cr::Foundation::BSTR, Win32cr::System::EventNotificationService::SENS_CONNECTION_TYPE, Win32cr::Foundation::HRESULT)
    getter destination_reachable : Proc(ISensNetwork*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, UInt32, Win32cr::System::EventNotificationService::SENS_QOCINFO*, Win32cr::Foundation::HRESULT)
    getter destination_reachable_no_qoc_info : Proc(ISensNetwork*, Win32cr::Foundation::BSTR, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @connection_made, @connection_made_no_qoc_info, @connection_lost, @destination_reachable, @destination_reachable_no_qoc_info)
    end
  end

  @[Extern]
  struct ISensNetwork
    GUID = LibC::GUID.new(0xd597bab1_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
    getter lpVtbl : ISensNetworkVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISensNetwork*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISensNetwork*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISensNetwork*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISensNetwork*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISensNetwork*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISensNetwork*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISensNetwork*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def connection_made(this : ISensNetwork*, bstrConnection : Win32cr::Foundation::BSTR, ulType : UInt32, lpQOCInfo : Win32cr::System::EventNotificationService::SENS_QOCINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connection_made.call(this, bstrConnection, ulType, lpQOCInfo)
    end
    def connection_made_no_qoc_info(this : ISensNetwork*, bstrConnection : Win32cr::Foundation::BSTR, ulType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connection_made_no_qoc_info.call(this, bstrConnection, ulType)
    end
    def connection_lost(this : ISensNetwork*, bstrConnection : Win32cr::Foundation::BSTR, ulType : Win32cr::System::EventNotificationService::SENS_CONNECTION_TYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.connection_lost.call(this, bstrConnection, ulType)
    end
    def destination_reachable(this : ISensNetwork*, bstrDestination : Win32cr::Foundation::BSTR, bstrConnection : Win32cr::Foundation::BSTR, ulType : UInt32, lpQOCInfo : Win32cr::System::EventNotificationService::SENS_QOCINFO*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.destination_reachable.call(this, bstrDestination, bstrConnection, ulType, lpQOCInfo)
    end
    def destination_reachable_no_qoc_info(this : ISensNetwork*, bstrDestination : Win32cr::Foundation::BSTR, bstrConnection : Win32cr::Foundation::BSTR, ulType : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.destination_reachable_no_qoc_info.call(this, bstrDestination, bstrConnection, ulType)
    end

  end

  @[Extern]
  struct ISensOnNowVtable
    getter query_interface : Proc(ISensOnNow*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISensOnNow*, UInt32)
    getter release : Proc(ISensOnNow*, UInt32)
    getter get_type_info_count : Proc(ISensOnNow*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISensOnNow*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISensOnNow*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISensOnNow*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter on_ac_power : Proc(ISensOnNow*, Win32cr::Foundation::HRESULT)
    getter on_battery_power : Proc(ISensOnNow*, UInt32, Win32cr::Foundation::HRESULT)
    getter battery_low : Proc(ISensOnNow*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @on_ac_power, @on_battery_power, @battery_low)
    end
  end

  @[Extern]
  struct ISensOnNow
    GUID = LibC::GUID.new(0xd597bab2_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
    getter lpVtbl : ISensOnNowVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISensOnNow*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISensOnNow*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISensOnNow*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISensOnNow*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISensOnNow*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISensOnNow*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISensOnNow*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def on_ac_power(this : ISensOnNow*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_ac_power.call(this)
    end
    def on_battery_power(this : ISensOnNow*, dwBatteryLifePercent : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.on_battery_power.call(this, dwBatteryLifePercent)
    end
    def battery_low(this : ISensOnNow*, dwBatteryLifePercent : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.battery_low.call(this, dwBatteryLifePercent)
    end

  end

  @[Extern]
  struct ISensLogonVtable
    getter query_interface : Proc(ISensLogon*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISensLogon*, UInt32)
    getter release : Proc(ISensLogon*, UInt32)
    getter get_type_info_count : Proc(ISensLogon*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISensLogon*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISensLogon*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISensLogon*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter logon : Proc(ISensLogon*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter logoff : Proc(ISensLogon*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter start_shell : Proc(ISensLogon*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter display_lock : Proc(ISensLogon*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter display_unlock : Proc(ISensLogon*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter start_screen_saver : Proc(ISensLogon*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    getter stop_screen_saver : Proc(ISensLogon*, Win32cr::Foundation::BSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @logon, @logoff, @start_shell, @display_lock, @display_unlock, @start_screen_saver, @stop_screen_saver)
    end
  end

  @[Extern]
  struct ISensLogon
    GUID = LibC::GUID.new(0xd597bab3_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
    getter lpVtbl : ISensLogonVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISensLogon*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISensLogon*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISensLogon*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISensLogon*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISensLogon*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISensLogon*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISensLogon*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def logon(this : ISensLogon*, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.logon.call(this, bstrUserName)
    end
    def logoff(this : ISensLogon*, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.logoff.call(this, bstrUserName)
    end
    def start_shell(this : ISensLogon*, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_shell.call(this, bstrUserName)
    end
    def display_lock(this : ISensLogon*, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_lock.call(this, bstrUserName)
    end
    def display_unlock(this : ISensLogon*, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.display_unlock.call(this, bstrUserName)
    end
    def start_screen_saver(this : ISensLogon*, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_screen_saver.call(this, bstrUserName)
    end
    def stop_screen_saver(this : ISensLogon*, bstrUserName : Win32cr::Foundation::BSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.stop_screen_saver.call(this, bstrUserName)
    end

  end

  @[Extern]
  struct ISensLogon2Vtable
    getter query_interface : Proc(ISensLogon2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(ISensLogon2*, UInt32)
    getter release : Proc(ISensLogon2*, UInt32)
    getter get_type_info_count : Proc(ISensLogon2*, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_type_info : Proc(ISensLogon2*, UInt32, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_i_ds_of_names : Proc(ISensLogon2*, LibC::GUID*, Win32cr::Foundation::PWSTR*, UInt32, UInt32, Int32*, Win32cr::Foundation::HRESULT)
    getter invoke : Proc(ISensLogon2*, Int32, LibC::GUID*, UInt32, Win32cr::System::Com::DISPATCH_FLAGS, Win32cr::System::Com::DISPPARAMS*, Win32cr::System::Variant::VARIANT*, Win32cr::System::Com::EXCEPINFO*, UInt32*, Win32cr::Foundation::HRESULT)
    getter logon : Proc(ISensLogon2*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter logoff : Proc(ISensLogon2*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter session_disconnect : Proc(ISensLogon2*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter session_reconnect : Proc(ISensLogon2*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter post_shell : Proc(ISensLogon2*, Win32cr::Foundation::BSTR, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_type_info_count, @get_type_info, @get_i_ds_of_names, @invoke, @logon, @logoff, @session_disconnect, @session_reconnect, @post_shell)
    end
  end

  @[Extern]
  struct ISensLogon2
    GUID = LibC::GUID.new(0xd597bab4_u32, 0x5b9f_u16, 0x11d1_u16, StaticArray[0x8d_u8, 0xd2_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x4a_u8, 0xbd_u8, 0x5e_u8])
    getter lpVtbl : ISensLogon2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : ISensLogon2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : ISensLogon2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : ISensLogon2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_type_info_count(this : ISensLogon2*, pctinfo : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info_count.call(this, pctinfo)
    end
    def get_type_info(this : ISensLogon2*, iTInfo : UInt32, lcid : UInt32, ppTInfo : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_type_info.call(this, iTInfo, lcid, ppTInfo)
    end
    def get_i_ds_of_names(this : ISensLogon2*, riid : LibC::GUID*, rgszNames : Win32cr::Foundation::PWSTR*, cNames : UInt32, lcid : UInt32, rgDispId : Int32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_i_ds_of_names.call(this, riid, rgszNames, cNames, lcid, rgDispId)
    end
    def invoke(this : ISensLogon2*, dispIdMember : Int32, riid : LibC::GUID*, lcid : UInt32, wFlags : Win32cr::System::Com::DISPATCH_FLAGS, pDispParams : Win32cr::System::Com::DISPPARAMS*, pVarResult : Win32cr::System::Variant::VARIANT*, pExcepInfo : Win32cr::System::Com::EXCEPINFO*, puArgErr : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.invoke.call(this, dispIdMember, riid, lcid, wFlags, pDispParams, pVarResult, pExcepInfo, puArgErr)
    end
    def logon(this : ISensLogon2*, bstrUserName : Win32cr::Foundation::BSTR, dwSessionId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.logon.call(this, bstrUserName, dwSessionId)
    end
    def logoff(this : ISensLogon2*, bstrUserName : Win32cr::Foundation::BSTR, dwSessionId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.logoff.call(this, bstrUserName, dwSessionId)
    end
    def session_disconnect(this : ISensLogon2*, bstrUserName : Win32cr::Foundation::BSTR, dwSessionId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.session_disconnect.call(this, bstrUserName, dwSessionId)
    end
    def session_reconnect(this : ISensLogon2*, bstrUserName : Win32cr::Foundation::BSTR, dwSessionId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.session_reconnect.call(this, bstrUserName, dwSessionId)
    end
    def post_shell(this : ISensLogon2*, bstrUserName : Win32cr::Foundation::BSTR, dwSessionId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.post_shell.call(this, bstrUserName, dwSessionId)
    end

  end

  def isDestinationReachableA(lpszDestination : Win32cr::Foundation::PSTR, lpQOCInfo : Win32cr::System::EventNotificationService::QOCINFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsDestinationReachableA(lpszDestination, lpQOCInfo), "sensapi.dll"
    {% end %}
  end

  def isDestinationReachableW(lpszDestination : Win32cr::Foundation::PWSTR, lpQOCInfo : Win32cr::System::EventNotificationService::QOCINFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsDestinationReachableW(lpszDestination, lpQOCInfo), "sensapi.dll"
    {% end %}
  end

  def isNetworkAlive(lpdwFlags : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.IsNetworkAlive(lpdwFlags), "sensapi.dll"
    {% end %}
  end

  @[Link("sensapi")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun IsDestinationReachableA(lpszDestination : Win32cr::Foundation::PSTR, lpQOCInfo : Win32cr::System::EventNotificationService::QOCINFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsDestinationReachableW(lpszDestination : Win32cr::Foundation::PWSTR, lpQOCInfo : Win32cr::System::EventNotificationService::QOCINFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun IsNetworkAlive(lpdwFlags : UInt32*) : Win32cr::Foundation::BOOL

  end
  {% end %}
end