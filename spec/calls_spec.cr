require "./spec_helper"

# Compares the way that the bindings call functions with calls that Crystal links,
# for structs of every size, floating point numbers and callbacks. How those are
# passed depends on the architecture. Windows has too few such functions, so this
# builds a DLL with the C compiler that Crystal also uses to link programs.
module CallsSpec
  FIXTURES = Path[__DIR__] / "fixtures"

  private def self.run(command : String, args : Array(String), directory : String) : String
    output = IO::Memory.new
    status = Process.run(command, args, chdir: directory, output: output, error: output)
    raise "#{command} failed:\n#{output}" unless status.success?
    output.to_s
  end

  private def self.compiler(directory : String) : String
    target = {{ flag?(:aarch64) ? "arm64" : "x64" }}
    vswhere = Path[ENV["ProgramFiles(x86)"]] / "Microsoft Visual Studio" / "Installer" / "vswhere.exe"
    found = run(vswhere.to_s, ["-latest", "-products", "*", "-find", "VC\\Tools\\MSVC\\*\\bin\\Host*\\#{target}\\cl.exe"], directory)
    found.lines.last? || raise "Visual Studio has no C compiler for #{target}"
  end

  describe Win32cr::LibCBridge do
    it "passes and returns values as C does" do
      directory = File.tempname("win32cr_calls")
      Dir.mkdir(directory)
      begin
        run(compiler(directory), ["/nologo", "/O1", "/GS-", "/LD", (FIXTURES / "calls.c").to_s, "/link", "/NODEFAULTLIB", "/NOENTRY"], directory)
        run("crystal", ["build", "--no-color", (FIXTURES / "calls.cr").to_s, "-o", "calls_test.exe", "--link-flags", "/LIBPATH:#{directory}"], directory)
        run(File.join(directory, "calls_test.exe"), [] of String, directory).lines.should eq(["55 checks"])
      ensure
        Dir.each_child(directory) { |name| File.delete(File.join(directory, name)) }
        Dir.delete(directory)
      end
    end
  end
end
