require "./spec_helper"
require "../src/win32cr/security/authentication/identity"
require "../src/win32cr/system/com"

# Calls through function pointers with arguments after a callback, which must
# reach Windows in the right place.
module Win32cr::CallbacksSpec
  class_property user_data = 0_u64

  describe "callbacks" do
    it "are one argument of an interface method" do
      System::Com.coInitializeEx(Pointer(Void).null, System::Com::COINIT::COINIT_APARTMENTTHREADED)
      iid = System::Com::IContextCallback::GUID
      object = Pointer(Void).null
      System::Com.coGetObjectContext(pointerof(iid), pointerof(object)).should eq(0)
      context = object.as(System::Com::IContextCallback*)

      callback = System::Com::PFNCONTEXTCALL.new do |data|
        CallbacksSpec.user_data = data.value.pUserDefined.address
        0
      end
      data = System::Com::ComCallData.new(0_u32, 0_u32, Pointer(Void).new(777_u64))
      unknown = System::Com::IUnknown::GUID
      context.value.context_callback(context, callback, pointerof(data), pointerof(unknown), 5, Pointer(Void).null).should eq(0)
      CallbacksSpec.user_data.should eq(777)
      context.value.release(context)
    end

    it "are pointers in a function type" do
      credential = Security::Credentials::SecHandle.new(LibC::UIntPtrT.new(0), LibC::UIntPtrT.new(0))
      expiry = 0_i64
      null = Pointer(Void).null
      table = Security::Authentication::Identity.initSecurityInterfaceW.value
      outbound = 2_u32 # SECPKG_CRED_OUTBOUND
      table.acquire_credentials_handle_w.call(Pointer(UInt16).null, "Negotiate".to_utf16.to_unsafe, outbound, null, null, null, null, pointerof(credential), pointerof(expiry)).should eq(0)
      expiry.should_not eq(0)
      table.free_credentials_handle.call(pointerof(credential)).should eq(0)
    end
  end
end
