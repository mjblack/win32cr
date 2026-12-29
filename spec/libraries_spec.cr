require "./spec_helper"
require "../src/win32cr/globalization"
require "../src/win32cr/graphics/printing"
require "../src/win32cr/networking/active_directory"
require "../src/win32cr/security/authentication/identity"
require "../src/win32cr/security/cryptography"
require "../src/win32cr/storage/file_system"
require "../src/win32cr/system/services"
require "../src/win32cr/system/win_rt"
require "../src/win32cr/ui/shell"

# Namespaces with functions from DLLs whose import library is missing from the
# Windows SDK or has another name (`dll_libraries.json`). These run with
# -Dwin32cr_link too, which links the libraries instead of loading the DLLs.
module Win32cr
  describe "DLLs without an import library of their own" do
    it "finds the functions" do
      Storage::FileSystem.getLogicalDrives.should_not eq(0)

      size = 0_u32
      Graphics::Printing.getPrinterDriverDirectoryW(Pointer(UInt16).null, Pointer(UInt16).null, 1_u32, Pointer(UInt8).null, 0_u32, pointerof(size)).should eq(0)
    end

    it "finds the functions of API sets" do
      text = "Crystal".to_utf16
      string = System::WinRT::HSTRING.null
      System::WinRT.windowsCreateString(text.to_unsafe, text.size.to_u32, pointerof(string)).should eq(0)
      System::WinRT.windowsGetStringLen(string).should eq(7)
      System::WinRT.windowsDeleteString(string).should eq(0)

      path = Slice(UInt16).new(16)
      "C:\\a".to_utf16.copy_to(path)
      UI::Shell.pathCchAppend(path.to_unsafe, LibC::UIntPtrT.new(path.size), "b.txt".to_utf16.to_unsafe).should eq(0)
      String.from_utf16(path.to_unsafe)[0].should eq("C:\\a\\b.txt")
    end

    # On ARM64 only calling them shows that the DLLs that the bindings load have them.
    it "finds functions that the libraries take from another DLL" do
      Storage::FileSystem.lZStart.should eq(1)

      capabilities = uninitialized Storage::FileSystem::IORING_CAPABILITIES
      Storage::FileSystem.queryIoRingCapabilities(pointerof(capabilities)).should eq(0)

      quoted = Slice(UInt16).new(16)
      size = quoted.size.to_u32
      Networking::ActiveDirectory.dsQuoteRdnValueW(3_u32, "a,b".to_utf16.to_unsafe, pointerof(size), quoted.to_unsafe).should eq(0)
      String.from_utf16(quoted[0, size]).should eq("a\\,b")

      Globalization.idnToNameprepUnicode(0_u32, "B\u00DCCHER".to_utf16.to_unsafe, 6, quoted.to_unsafe, quoted.size).should eq(6)
      String.from_utf16(quoted[0, 6]).should eq("b\u00FCcher")
    end

    it "uses the names that the DLL exports" do
      bytes = Bytes.new(16, 7)
      Security::Authentication::Identity.rtlEncryptMemory(bytes.to_unsafe.as(Void*), bytes.size.to_u32, 0_u32).should eq(0)
      bytes.should_not eq(Bytes.new(16, 7))
      Security::Authentication::Identity.rtlDecryptMemory(bytes.to_unsafe.as(Void*), bytes.size.to_u32, 0_u32).should eq(0)
      bytes.should eq(Bytes.new(16, 7))
    end

    it "loads the functions where there is no library" do
      bytes = Bytes.new(32)
      Security::Cryptography.processPrng(bytes.to_unsafe, LibC::UIntPtrT.new(bytes.size)).should eq(1)
      bytes.any? { |byte| byte != 0 }.should be_true
    end

    it "passes callbacks" do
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
