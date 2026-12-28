require "../spec_helper"
require "../../src/win32cr/system/hypervisor"

# Only sizes: a program that calls these functions does not start on machines
# without the Windows Hypervisor Platform feature.
module Win32cr::System
  describe Win32cr::System::Hypervisor do
    it "has the struct sizes of WinHvPlatformDefs.h on every architecture" do
      sizeof(Hypervisor::WHV_PROCESSOR_FEATURES_BANKS).should eq(24)
      sizeof(Hypervisor::WHV_TRIGGER_PARAMETERS).should eq(32)
      sizeof(Hypervisor::WHV_INTERRUPT_CONTROL).should eq({{ flag?(:aarch64) ? 32 : 16 }})
    end
  end
end
