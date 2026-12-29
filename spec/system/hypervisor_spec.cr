require "../spec_helper"
require "../../src/win32cr/system/hypervisor"

# Only sizes: these functions need the Windows Hypervisor Platform feature, and
# with -Dwin32cr_link a program that calls them does not start without it.
module Win32cr::System
  describe Win32cr::System::Hypervisor do
    it "has the struct sizes of WinHvPlatformDefs.h on every architecture" do
      sizeof(Hypervisor::WHV_PROCESSOR_FEATURES_BANKS).should eq(24)
      sizeof(Hypervisor::WHV_TRIGGER_PARAMETERS).should eq(32)
      sizeof(Hypervisor::WHV_INTERRUPT_CONTROL).should eq({{ flag?(:aarch64) ? 32 : 16 }})
    end
  end
end
