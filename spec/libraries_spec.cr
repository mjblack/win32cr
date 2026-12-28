require "./spec_helper"
require "../src/win32cr/graphics/printing"
require "../src/win32cr/security/cryptography"
require "../src/win32cr/storage/file_system"
require "../src/win32cr/system/services"

# Namespaces with functions from DLLs whose import library is missing from the
# Windows SDK or has another name (`dll_libraries.json`).
module Win32cr
  describe "DLLs without an import library of their own" do
    it "links the library that has the functions" do
      Storage::FileSystem.getLogicalDrives.should_not eq(0)

      size = 0_u32
      Graphics::Printing.getPrinterDriverDirectoryW(Pointer(UInt16).null, Pointer(UInt16).null, 1_u32, Pointer(UInt8).null, 0_u32, pointerof(size)).should eq(0)
    end

    it "loads the functions at runtime where there is no library" do
      bytes = Bytes.new(32)
      Security::Cryptography.processPrng(bytes.to_unsafe, LibC::UIntPtrT.new(bytes.size)).should eq(1)
      bytes.any? { |byte| byte != 0 }.should be_true
    end

    it "passes callbacks to functions loaded at runtime" do
      manager = System::Services.openSCManagerW(Pointer(UInt16).null, Pointer(UInt16).null, 4_u32) # SC_MANAGER_ENUMERATE_SERVICE
      callback = System::Services::PSC_NOTIFICATION_CALLBACK.new { |_, _| nil }
      registration = uninitialized System::Services::PSC_NOTIFICATION_REGISTRATION
      # The last argument comes after the callback and receives the registration.
      result = System::Services.subscribeServiceChangeNotifications(manager, System::Services::SC_EVENT_TYPE::SC_EVENT_DATABASE_CHANGE, callback, Pointer(Void).null, pointerof(registration))
      result.should eq(0)
      System::Services.unsubscribeServiceChangeNotifications(registration)
      System::Services.closeServiceHandle(manager)
    end
  end
end
