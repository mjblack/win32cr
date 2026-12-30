require "./spec_helper"
require "../src/win32cr/devices/bluetooth"
require "../src/win32cr/graphics/gdi"
require "../src/win32cr/media/audio"
require "../src/win32cr/network_management/rras"
require "../src/win32cr/system/diagnostics/debug"
require "../src/win32cr/system/kernel"
require "../src/win32cr/system/library_loader"
require "../src/win32cr/ui/controls"
require "../src/win32cr/ui/controls/rich_edit"
require "../src/win32cr/ui/windows_and_messaging"

# Windows packs some structs, so their fields sit closer together than Crystal
# would place them. The numbers are the ones of the C compiler.
module Win32cr::StructLayoutSpec
  alias RichEdit = UI::Controls::RichEdit
  alias WM = UI::WindowsAndMessaging

  class_property input = Bytes.empty

  describe "packed structs" do
    it "have the size they have in C" do
      sizeof(UI::Controls::TASKDIALOGCONFIG).should eq(160)
      sizeof(UI::Controls::TASKDIALOG_BUTTON).should eq(12)
      sizeof(RichEdit::EDITSTREAM).should eq(20)
      sizeof(RichEdit::GETTEXTEX).should eq(28)
      sizeof(Graphics::Gdi::BITMAPFILEHEADER).should eq(14)
      sizeof(Media::Audio::WAVEFORMATEX).should eq(18)
      sizeof(Devices::Bluetooth::SOCKADDR_BTH).should eq(30)
      sizeof(System::Diagnostics::Debug::MINIDUMP_EXCEPTION_INFORMATION).should eq(16)
    end

    it "have the fields where they are in C" do
      offsetof(UI::Controls::TASKDIALOGCONFIG, @hwndParent).should eq(4)
      offsetof(RichEdit::EDITSTREAM, @pfnCallback).should eq(12)
      offsetof(Devices::Bluetooth::SOCKADDR_BTH, @btAddr).should eq(2)
      offsetof(System::Diagnostics::Debug::MINIDUMP_EXCEPTION_INFORMATION, @exception_pointers).should eq(4)
    end

    it "keep the gaps they have in C" do
      # Packed to four bytes, with two unused ones at the end.
      sizeof(NetworkManagement::Rras::RASCONNW).should eq(1388)
      # Aligned to 16 bytes.
      sizeof(System::Kernel::SLIST_ENTRY).should eq(16)
    end

    it "reach Windows correctly" do
      System::LibraryLoader.loadLibraryW(pwstr("Msftedit.dll")).null?.should be_false
      null = Pointer(Void).null
      style = WM::WINDOW_STYLE[:ws_popup].value | WM::ES_MULTILINE.to_u32
      edit = WM.createWindowExW(0_u32, pwstr(RichEdit::MSFTEDIT_CLASS), pwstr(""), style, 0, 0, 100, 100, null, null, null, null)
      edit.null?.should be_false

      text = "Grüße, 世界"
      StructLayoutSpec.input = text.to_utf16.to_unsafe_bytes
      callback = RichEdit::EDITSTREAMCALLBACK.new do |cookie, buffer, size, written|
        input = StructLayoutSpec.input
        count = Math.min(size, input.size)
        input.to_unsafe.copy_to(buffer, count)
        StructLayoutSpec.input = input + count
        written.value = count
        cookie == 42 ? 0_u32 : 1_u32
      end
      stream = RichEdit::EDITSTREAM.new(LibC::UIntPtrT.new(42), 0_u32, callback)
      format = LibC::UIntPtrT.new(RichEdit::SF_TEXT | RichEdit::SF_UNICODE)
      WM.sendMessageW(edit, RichEdit::EM_STREAMIN, format, LibC::IntPtrT.new(pointerof(stream).address))
      stream.dwError.should eq(0)

      result = Slice(UInt16).new(100)
      length = WM.getWindowTextW(edit, result.to_unsafe, result.size)
      String.from_utf16(result[0, length]).should eq(text)
      WM.destroyWindow(edit)
    end
  end
end
