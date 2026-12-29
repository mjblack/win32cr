require "./../foundation.cr"
require "./../libc_bridge.cr"

module Win32cr::System::SubsystemForLinux
  extend self

  @[Flags]
  enum WSL_DISTRIBUTION_FLAGS
    WSL_DISTRIBUTION_FLAGS_NONE = 0_i32
    WSL_DISTRIBUTION_FLAGS_ENABLE_INTEROP = 1_i32
    WSL_DISTRIBUTION_FLAGS_APPEND_NT_PATH = 2_i32
    WSL_DISTRIBUTION_FLAGS_ENABLE_DRIVE_MOUNTING = 4_i32
  end

  # Loaded from `api-ms-win-wsl-api-l1-1-0.dll` at runtime: there is no import library for it.
  def wslIsDistributionRegistered(distributionName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WslIsDistributionRegistered(distributionName), "api-ms-win-wsl-api-l1-1-0.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-wsl-api-l1-1-0.dll` at runtime: there is no import library for it.
  def wslRegisterDistribution(distributionName : Win32cr::Foundation::PWSTR, tarGzFilename : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WslRegisterDistribution(distributionName, tarGzFilename), "api-ms-win-wsl-api-l1-1-0.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-wsl-api-l1-1-0.dll` at runtime: there is no import library for it.
  def wslUnregisterDistribution(distributionName : Win32cr::Foundation::PWSTR) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WslUnregisterDistribution(distributionName), "api-ms-win-wsl-api-l1-1-0.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-wsl-api-l1-1-0.dll` at runtime: there is no import library for it.
  def wslConfigureDistribution(distributionName : Win32cr::Foundation::PWSTR, defaultUID : UInt32, wslDistributionFlags : Win32cr::System::SubsystemForLinux::WSL_DISTRIBUTION_FLAGS) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WslConfigureDistribution(distributionName, defaultUID, wslDistributionFlags), "api-ms-win-wsl-api-l1-1-0.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-wsl-api-l1-1-0.dll` at runtime: there is no import library for it.
  def wslGetDistributionConfiguration(distributionName : Win32cr::Foundation::PWSTR, distributionVersion : UInt32*, defaultUID : UInt32*, wslDistributionFlags : Win32cr::System::SubsystemForLinux::WSL_DISTRIBUTION_FLAGS*, defaultEnvironmentVariables : Win32cr::Foundation::PSTR**, defaultEnvironmentVariableCount : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WslGetDistributionConfiguration(distributionName, distributionVersion, defaultUID, wslDistributionFlags, defaultEnvironmentVariables, defaultEnvironmentVariableCount), "api-ms-win-wsl-api-l1-1-0.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-wsl-api-l1-1-0.dll` at runtime: there is no import library for it.
  def wslLaunchInteractive(distributionName : Win32cr::Foundation::PWSTR, command : Win32cr::Foundation::PWSTR, useCurrentWorkingDirectory : Win32cr::Foundation::BOOL, exitCode : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WslLaunchInteractive(distributionName, command, useCurrentWorkingDirectory, exitCode), "api-ms-win-wsl-api-l1-1-0.dll", link: false
    {% end %}
  end

  # Loaded from `api-ms-win-wsl-api-l1-1-0.dll` at runtime: there is no import library for it.
  def wslLaunch(distributionName : Win32cr::Foundation::PWSTR, command : Win32cr::Foundation::PWSTR, useCurrentWorkingDirectory : Win32cr::Foundation::BOOL, stdIn : Win32cr::Foundation::HANDLE, stdOut : Win32cr::Foundation::HANDLE, stdErr : Win32cr::Foundation::HANDLE, process : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WslLaunch(distributionName, command, useCurrentWorkingDirectory, stdIn, stdOut, stdErr, process), "api-ms-win-wsl-api-l1-1-0.dll", link: false
    {% end %}
  end

  {% if !flag?(:docs) %}
  lib C
    # WslIsDistributionRegistered is loaded from api-ms-win-wsl-api-l1-1-0.dll at runtime; there is no import library for it.

    # WslRegisterDistribution is loaded from api-ms-win-wsl-api-l1-1-0.dll at runtime; there is no import library for it.

    # WslUnregisterDistribution is loaded from api-ms-win-wsl-api-l1-1-0.dll at runtime; there is no import library for it.

    # WslConfigureDistribution is loaded from api-ms-win-wsl-api-l1-1-0.dll at runtime; there is no import library for it.

    # WslGetDistributionConfiguration is loaded from api-ms-win-wsl-api-l1-1-0.dll at runtime; there is no import library for it.

    # WslLaunchInteractive is loaded from api-ms-win-wsl-api-l1-1-0.dll at runtime; there is no import library for it.

    # WslLaunch is loaded from api-ms-win-wsl-api-l1-1-0.dll at runtime; there is no import library for it.

  end
  {% end %}
end