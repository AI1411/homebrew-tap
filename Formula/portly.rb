class Portly < Formula
  desc "Inspect local TCP listeners"
  homepage "https://github.com/AI1411/portly"
  url "https://github.com/AI1411/portly.git", revision: "af5adb58ffd70a1a46a30542bfe5e4a28146554b"
  version "0.1.0"
  revision 1

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "python@3.13"

  resource "blood" do
    url "https://github.com/anomalyco/blood/releases/download/v0.0.26/blood-0.0.26-macos-arm64.tar.gz"
    sha256 "d057a989731a975d68da322a5cee546b72dff5a0553ae9a7df0bf3cdbe2bf028"
  end

  def install
    python = Formula["python@3.13"].opt_bin/"python3.13"
    source = buildpath
    resource("blood").stage do
      compiler = Pathname.pwd/"blood"
      cd source do
        system compiler, "build", "portly", "--emit", "cdylib", "-o", "core.dylib"
      end
    end

    inreplace "portly", "#!/usr/bin/env python3", "#!#{python}"
    libexec.install "portly", "core.dylib"

    bin.install_symlink libexec/"portly"
  end

  test do
    assert_includes 1..65535, shell_output("#{bin}/portly free").to_i
  end
end
