require "../spec_helper"
require "../../src/win32cr"
require "../../src/win32cr/system/com"

module Win32cr::System
  describe "LibWin32 System Com" do

    null_ptr = Pointer(Void).null
    iid = pwstr("{13709620-C279-11CE-A49E-444553540000}")
    ppguid = Pointer(LibC::GUID).malloc(sizeof(LibC::GUID))
    cfguid = Pointer(LibC::GUID).malloc(sizeof(LibC::GUID))
    result = SysCom.iIDFromString(iid, ppguid)
    guid = ppguid.value
    SysCom.iIDFromString(pwstr("{00000001-0000-0000-C000-000000000046}"), cfguid)
    describe "Win32cr::System::Com::C.CoInitializeEx" do
      it "should equal zero" do
      result = SysCom.coInitializeEx(null_ptr, SysCom::COINIT::COINIT_APARTMENTTHREADED)
      result.should eq(Fd::S_OK)
      end
    end

    describe "Win32cr::System::Com::C.IIDFromString" do
      it "result should be zero" do
        result.should eq(Fd::S_OK)
      end
      it "guid should be equal to \"13709620-C279-11CE-A49E-444553540000\"" do
        guid.to_s.should eq("13709620-C279-11CE-A49E-444553540000")
      end
    end

    describe "Win32cr::System::Com::C.CoGetClassObject" do
      it "should return zero" do
        comobj = Pointer(Pointer(Void)).malloc(sizeof(Pointer(Void)))
        result = SysCom.coGetClassObject(pointerof(guid), SysCom::CLSCTX::CLSCTX_INPROC_SERVER, null_ptr, cfguid, comobj)
        result.should eq(Fd::S_OK)
      end
    end

    describe "IMalloc 100 bytes" do
      malloc = Pointer(Void).malloc(sizeof(Void))
      SysCom.coGetMalloc(1_u32, pointerof(malloc))
      imalloc = malloc.as(SysCom::IMalloc*)
      ptr = imalloc.value.alloc(imalloc, 100_u64)
      size = imalloc.value.get_size(imalloc, ptr)

      it "should not be null" do
        ptr.null?.should eq(false)
      end

      it "should report 100 bytes" do
        size.should eq(100_u64)
      end
      imalloc.value.free(imalloc, ptr)
    end

    describe "IStream#clone" do
      it "should return a second stream on the same data" do
        stream = UIShell.sHCreateMemStream(Bytes[7, 8, 9].to_unsafe, 3_u32).as(SysCom::IStream*)
        ppstm = Pointer(Void).null
        stream.value.clone(stream, pointerof(ppstm)).should eq(0)

        copy = ppstm.as(SysCom::IStream*)
        copy.should_not eq(stream)
        data = Bytes.new(3)
        count = 0_u32
        copy.value.read(copy, data.to_unsafe.as(Void*), 3_u32, pointerof(count)).should eq(0)
        count.should eq(3)
        data.should eq(Bytes[7, 8, 9])

        copy.value.release(copy)
        stream.value.release(stream)
      end
    end

    describe "ComPtr#release" do
      it "should release the object only once" do
        stream = UIShell.sHCreateMemStream(Bytes[7, 8, 9].to_unsafe, 3_u32).as(SysCom::IStream*)
        stream.value.add_ref(stream).should eq(2)
        com = ComPtr(SysCom::IStream).new(stream)
        com.release
        com.release
        com.to_unsafe.null?.should be_true
        stream.value.release(stream).should eq(0)
      end
    end

    describe "ComPtr creation" do
      it "should be a valid com pointer" do
        begin
          com = ComPtr(UIShell::IFileOpenDialog).new(UIShell::CLSID_FileOpenDialog, UIShell::IFileOpenDialog::GUID)
          com.to_unsafe.null?.should eq(false)
        rescue
          fail("Failed to create com object")
        end
      end

      it "should throw exception on bad interface guid" do
       begin
         bad_iid = pwstr("{17777620-C279-11CE-A49E-444553540000}")
         pbad_guid = Pointer(LibC::GUID).malloc(sizeof(LibC::GUID))
         SysCom.iIDFromString(bad_iid, pbad_guid)
         bad_guid = pbad_guid.value
         com = ComPtr(UIShell::IFileOpenDialog).new(UIShell::CLSID_FileOpenDialog, bad_guid)
       rescue e
         e.message.should eq("Failed to create COM instance. (error -2147467262)")
       end
      end
    end
  end
end
