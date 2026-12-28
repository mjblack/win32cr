require "./../foundation.cr"
require "./../system/com.cr"
require "./../system/registry.cr"
require "./../system/com/structured_storage.cr"
require "./../system/ole.cr"

module Win32cr::UI::LegacyWindowsEnvironmentFeatures
  extend self
  EVCCBF_LASTNOTIFICATION = 1_u32
  STATEBITS_FLAT = 1_u32
  REC_S_IDIDTHEUPDATES = 266240_i32
  REC_S_NOTCOMPLETE = 266241_i32
  REC_S_NOTCOMPLETEBUTPROPAGATE = 266242_i32
  REC_E_ABORTED = -2147217408_i32
  REC_E_NOCALLBACK = -2147217407_i32
  REC_E_NORESIDUES = -2147217406_i32
  REC_E_TOODIFFERENT = -2147217405_i32
  REC_E_INEEDTODOTHEUPDATES = -2147217404_i32

  enum EMPTY_VOLUME_CACHE_FLAGS : UInt32
    EVCF_HASSETTINGS = 1_u32
    EVCF_ENABLEBYDEFAULT = 2_u32
    EVCF_REMOVEFROMLIST = 4_u32
    EVCF_ENABLEBYDEFAULT_AUTO = 8_u32
    EVCF_DONTSHOWIFZERO = 16_u32
    EVCF_SETTINGSMODE = 32_u32
    EVCF_OUTOFDISKSPACE = 64_u32
    EVCF_USERCONSENTOBTAINED = 128_u32
    EVCF_SYSTEMAUTORUN = 256_u32
  end
  enum RECONCILEF
    RECONCILEF_MAYBOTHERUSER = 1_i32
    RECONCILEF_FEEDBACKWINDOWVALID = 2_i32
    RECONCILEF_NORESIDUESOK = 4_i32
    RECONCILEF_OMITSELFRESIDUE = 8_i32
    RECONCILEF_RESUMERECONCILIATION = 16_i32
    RECONCILEF_YOUMAYDOTHEUPDATES = 32_i32
    RECONCILEF_ONLYYOUWERECHANGED = 64_i32
    ALL_RECONCILE_FLAGS = 127_i32
  end

  @[Extern]
  struct IEmptyVolumeCacheCallBackVtable
    getter query_interface : Proc(IEmptyVolumeCacheCallBack*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEmptyVolumeCacheCallBack*, UInt32)
    getter release : Proc(IEmptyVolumeCacheCallBack*, UInt32)
    getter scan_progress : Proc(IEmptyVolumeCacheCallBack*, UInt64, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    getter purge_progress : Proc(IEmptyVolumeCacheCallBack*, UInt64, UInt64, UInt32, Win32cr::Foundation::PWSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @scan_progress, @purge_progress)
    end
  end

  @[Extern]
  struct IEmptyVolumeCacheCallBack
    GUID = LibC::GUID.new(0x6e793361_u32, 0x73c6_u16, 0x11d0_u16, StaticArray[0x84_u8, 0x69_u8, 0x0_u8, 0xaa_u8, 0x0_u8, 0x44_u8, 0x29_u8, 0x1_u8])
    getter lpVtbl : IEmptyVolumeCacheCallBackVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEmptyVolumeCacheCallBack*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEmptyVolumeCacheCallBack*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEmptyVolumeCacheCallBack*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def scan_progress(this : IEmptyVolumeCacheCallBack*, dwlSpaceUsed : UInt64, dwFlags : UInt32, pcwszStatus : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scan_progress.call(this, dwlSpaceUsed, dwFlags, pcwszStatus)
    end
    def purge_progress(this : IEmptyVolumeCacheCallBack*, dwlSpaceFreed : UInt64, dwlSpaceToFree : UInt64, dwFlags : UInt32, pcwszStatus : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.purge_progress.call(this, dwlSpaceFreed, dwlSpaceToFree, dwFlags, pcwszStatus)
    end

  end

  @[Extern]
  struct IEmptyVolumeCacheVtable
    getter query_interface : Proc(IEmptyVolumeCache*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEmptyVolumeCache*, UInt32)
    getter release : Proc(IEmptyVolumeCache*, UInt32)
    getter initialize__ : Proc(IEmptyVolumeCache*, Win32cr::System::Registry::HKEY, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*, Win32cr::Foundation::HRESULT)
    getter get_space_used : Proc(IEmptyVolumeCache*, UInt64*, Void*, Win32cr::Foundation::HRESULT)
    getter purge : Proc(IEmptyVolumeCache*, UInt64, Void*, Win32cr::Foundation::HRESULT)
    getter show_properties : Proc(IEmptyVolumeCache*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter deactivate : Proc(IEmptyVolumeCache*, Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @get_space_used, @purge, @show_properties, @deactivate)
    end
  end

  @[Extern]
  struct IEmptyVolumeCache
    GUID = LibC::GUID.new(0x8fce5227_u32, 0x4da_u16, 0x11d1_u16, StaticArray[0xa0_u8, 0x4_u8, 0x0_u8, 0x80_u8, 0x5f_u8, 0x8a_u8, 0xbe_u8, 0x6_u8])
    getter lpVtbl : IEmptyVolumeCacheVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEmptyVolumeCache*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEmptyVolumeCache*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEmptyVolumeCache*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IEmptyVolumeCache*, hkRegKey : Win32cr::System::Registry::HKEY, pcwszVolume : Win32cr::Foundation::PWSTR, ppwszDisplayName : Win32cr::Foundation::PWSTR*, ppwszDescription : Win32cr::Foundation::PWSTR*, pdwFlags : Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, hkRegKey, pcwszVolume, ppwszDisplayName, ppwszDescription, pdwFlags)
    end
    def get_space_used(this : IEmptyVolumeCache*, pdwlSpaceUsed : UInt64*, picb : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_space_used.call(this, pdwlSpaceUsed, picb)
    end
    def purge(this : IEmptyVolumeCache*, dwlSpaceToFree : UInt64, picb : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.purge.call(this, dwlSpaceToFree, picb)
    end
    def show_properties(this : IEmptyVolumeCache*, hwnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.show_properties.call(this, hwnd)
    end
    def deactivate(this : IEmptyVolumeCache*, pdwFlags : Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.deactivate.call(this, pdwFlags)
    end

  end

  @[Extern]
  struct IEmptyVolumeCache2Vtable
    getter query_interface : Proc(IEmptyVolumeCache2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IEmptyVolumeCache2*, UInt32)
    getter release : Proc(IEmptyVolumeCache2*, UInt32)
    getter initialize__ : Proc(IEmptyVolumeCache2*, Win32cr::System::Registry::HKEY, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*, Win32cr::Foundation::HRESULT)
    getter get_space_used : Proc(IEmptyVolumeCache2*, UInt64*, Void*, Win32cr::Foundation::HRESULT)
    getter purge : Proc(IEmptyVolumeCache2*, UInt64, Void*, Win32cr::Foundation::HRESULT)
    getter show_properties : Proc(IEmptyVolumeCache2*, Win32cr::Foundation::HWND, Win32cr::Foundation::HRESULT)
    getter deactivate : Proc(IEmptyVolumeCache2*, Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*, Win32cr::Foundation::HRESULT)
    getter initialize_ex : Proc(IEmptyVolumeCache2*, Win32cr::System::Registry::HKEY, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @initialize__, @get_space_used, @purge, @show_properties, @deactivate, @initialize_ex)
    end
  end

  @[Extern]
  struct IEmptyVolumeCache2
    GUID = LibC::GUID.new(0x2b7e3ba_u32, 0x4db3_u16, 0x11d2_u16, StaticArray[0xb2_u8, 0xd9_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0x8e_u8, 0xec_u8, 0x8c_u8])
    getter lpVtbl : IEmptyVolumeCache2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IEmptyVolumeCache2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IEmptyVolumeCache2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IEmptyVolumeCache2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def initialize__(this : IEmptyVolumeCache2*, hkRegKey : Win32cr::System::Registry::HKEY, pcwszVolume : Win32cr::Foundation::PWSTR, ppwszDisplayName : Win32cr::Foundation::PWSTR*, ppwszDescription : Win32cr::Foundation::PWSTR*, pdwFlags : Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize__.call(this, hkRegKey, pcwszVolume, ppwszDisplayName, ppwszDescription, pdwFlags)
    end
    def get_space_used(this : IEmptyVolumeCache2*, pdwlSpaceUsed : UInt64*, picb : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_space_used.call(this, pdwlSpaceUsed, picb)
    end
    def purge(this : IEmptyVolumeCache2*, dwlSpaceToFree : UInt64, picb : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.purge.call(this, dwlSpaceToFree, picb)
    end
    def show_properties(this : IEmptyVolumeCache2*, hwnd : Win32cr::Foundation::HWND) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.show_properties.call(this, hwnd)
    end
    def deactivate(this : IEmptyVolumeCache2*, pdwFlags : Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.deactivate.call(this, pdwFlags)
    end
    def initialize_ex(this : IEmptyVolumeCache2*, hkRegKey : Win32cr::System::Registry::HKEY, pcwszVolume : Win32cr::Foundation::PWSTR, pcwszKeyName : Win32cr::Foundation::PWSTR, ppwszDisplayName : Win32cr::Foundation::PWSTR*, ppwszDescription : Win32cr::Foundation::PWSTR*, ppwszBtnText : Win32cr::Foundation::PWSTR*, pdwFlags : Win32cr::UI::LegacyWindowsEnvironmentFeatures::EMPTY_VOLUME_CACHE_FLAGS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.initialize_ex.call(this, hkRegKey, pcwszVolume, pcwszKeyName, ppwszDisplayName, ppwszDescription, ppwszBtnText, pdwFlags)
    end

  end

  @[Extern]
  struct IReconcileInitiatorVtable
    getter query_interface : Proc(IReconcileInitiator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IReconcileInitiator*, UInt32)
    getter release : Proc(IReconcileInitiator*, UInt32)
    getter set_abort_callback : Proc(IReconcileInitiator*, Void*, Win32cr::Foundation::HRESULT)
    getter set_progress_feedback : Proc(IReconcileInitiator*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_abort_callback, @set_progress_feedback)
    end
  end

  @[Extern]
  struct IReconcileInitiator
    GUID = LibC::GUID.new(0x99180161_u32, 0xda16_u16, 0x101a_u16, StaticArray[0x93_u8, 0x5c_u8, 0x44_u8, 0x45_u8, 0x53_u8, 0x54_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IReconcileInitiatorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IReconcileInitiator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IReconcileInitiator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IReconcileInitiator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_abort_callback(this : IReconcileInitiator*, punkForAbort : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_abort_callback.call(this, punkForAbort)
    end
    def set_progress_feedback(this : IReconcileInitiator*, ulProgress : UInt32, ulProgressMax : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_progress_feedback.call(this, ulProgress, ulProgressMax)
    end

  end

  @[Extern]
  struct IReconcilableObjectVtable
    getter query_interface : Proc(IReconcilableObject*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IReconcilableObject*, UInt32)
    getter release : Proc(IReconcilableObject*, UInt32)
    getter reconcile : Proc(IReconcilableObject*, Void*, UInt32, Win32cr::Foundation::HWND, Win32cr::Foundation::HWND, UInt32, Void**, Int32*, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter get_progress_feedback_max_estimate : Proc(IReconcilableObject*, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @reconcile, @get_progress_feedback_max_estimate)
    end
  end

  @[Extern]
  struct IReconcilableObject
    GUID = LibC::GUID.new(0x99180162_u32, 0xda16_u16, 0x101a_u16, StaticArray[0x93_u8, 0x5c_u8, 0x44_u8, 0x45_u8, 0x53_u8, 0x54_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IReconcilableObjectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IReconcilableObject*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IReconcilableObject*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IReconcilableObject*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def reconcile(this : IReconcilableObject*, pInitiator : Void*, dwFlags : UInt32, hwndOwner : Win32cr::Foundation::HWND, hwndProgressFeedback : Win32cr::Foundation::HWND, ulcInput : UInt32, rgpmkOtherInput : Void**, plOutIndex : Int32*, pstgNewResidues : Void*, pvReserved : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reconcile.call(this, pInitiator, dwFlags, hwndOwner, hwndProgressFeedback, ulcInput, rgpmkOtherInput, plOutIndex, pstgNewResidues, pvReserved)
    end
    def get_progress_feedback_max_estimate(this : IReconcilableObject*, pulProgressMax : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_progress_feedback_max_estimate.call(this, pulProgressMax)
    end

  end

  @[Extern]
  struct IBriefcaseInitiatorVtable
    getter query_interface : Proc(IBriefcaseInitiator*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IBriefcaseInitiator*, UInt32)
    getter release : Proc(IBriefcaseInitiator*, UInt32)
    getter is_moniker_in_briefcase : Proc(IBriefcaseInitiator*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @is_moniker_in_briefcase)
    end
  end

  @[Extern]
  struct IBriefcaseInitiator
    GUID = LibC::GUID.new(0x99180164_u32, 0xda16_u16, 0x101a_u16, StaticArray[0x93_u8, 0x5c_u8, 0x44_u8, 0x45_u8, 0x53_u8, 0x54_u8, 0x0_u8, 0x0_u8])
    getter lpVtbl : IBriefcaseInitiatorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IBriefcaseInitiator*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IBriefcaseInitiator*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IBriefcaseInitiator*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def is_moniker_in_briefcase(this : IBriefcaseInitiator*, pmk : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.is_moniker_in_briefcase.call(this, pmk)
    end

  end

  @[Extern]
  struct IActiveDesktopPVtable
    getter query_interface : Proc(IActiveDesktopP*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IActiveDesktopP*, UInt32)
    getter release : Proc(IActiveDesktopP*, UInt32)
    getter set_safe_mode : Proc(IActiveDesktopP*, UInt32, Win32cr::Foundation::HRESULT)
    getter ensure_update_html : Proc(IActiveDesktopP*, Win32cr::Foundation::HRESULT)
    getter set_scheme : Proc(IActiveDesktopP*, Win32cr::Foundation::PWSTR, UInt32, Win32cr::Foundation::HRESULT)
    getter get_scheme : Proc(IActiveDesktopP*, Win32cr::Foundation::PWSTR, UInt32*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_safe_mode, @ensure_update_html, @set_scheme, @get_scheme)
    end
  end

  @[Extern]
  struct IActiveDesktopP
    GUID = LibC::GUID.new(0x52502ee0_u32, 0xec80_u16, 0x11d0_u16, StaticArray[0x89_u8, 0xab_u8, 0x0_u8, 0xc0_u8, 0x4f_u8, 0xc2_u8, 0x97_u8, 0x2d_u8])
    getter lpVtbl : IActiveDesktopPVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IActiveDesktopP*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IActiveDesktopP*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IActiveDesktopP*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_safe_mode(this : IActiveDesktopP*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_safe_mode.call(this, dwFlags)
    end
    def ensure_update_html(this : IActiveDesktopP*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.ensure_update_html.call(this)
    end
    def set_scheme(this : IActiveDesktopP*, pwszSchemeName : Win32cr::Foundation::PWSTR, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scheme.call(this, pwszSchemeName, dwFlags)
    end
    def get_scheme(this : IActiveDesktopP*, pwszSchemeName : Win32cr::Foundation::PWSTR, pdwcchBuffer : UInt32*, dwFlags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_scheme.call(this, pwszSchemeName, pdwcchBuffer, dwFlags)
    end

  end

  @[Extern]
  struct IADesktopP2Vtable
    getter query_interface : Proc(IADesktopP2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IADesktopP2*, UInt32)
    getter release : Proc(IADesktopP2*, UInt32)
    getter re_read_wallpaper : Proc(IADesktopP2*, Win32cr::Foundation::HRESULT)
    getter get_ad_object_flags : Proc(IADesktopP2*, UInt32*, UInt32, Win32cr::Foundation::HRESULT)
    getter update_all_desktop_subscriptions : Proc(IADesktopP2*, Win32cr::Foundation::HRESULT)
    getter make_dynamic_changes : Proc(IADesktopP2*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @re_read_wallpaper, @get_ad_object_flags, @update_all_desktop_subscriptions, @make_dynamic_changes)
    end
  end

  @[Extern]
  struct IADesktopP2
    GUID = LibC::GUID.new(0xb22754e2_u32, 0x4574_u16, 0x11d1_u16, StaticArray[0x98_u8, 0x88_u8, 0x0_u8, 0x60_u8, 0x97_u8, 0xde_u8, 0xac_u8, 0xf9_u8])
    getter lpVtbl : IADesktopP2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IADesktopP2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IADesktopP2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IADesktopP2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def re_read_wallpaper(this : IADesktopP2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.re_read_wallpaper.call(this)
    end
    def get_ad_object_flags(this : IADesktopP2*, pdwFlags : UInt32*, dwMask : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_ad_object_flags.call(this, pdwFlags, dwMask)
    end
    def update_all_desktop_subscriptions(this : IADesktopP2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.update_all_desktop_subscriptions.call(this)
    end
    def make_dynamic_changes(this : IADesktopP2*, pOleObj : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.make_dynamic_changes.call(this, pOleObj)
    end

  end

end