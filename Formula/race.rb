class Race < Formula
  desc "Run shell commands concurrently or benchmark them"
  homepage "https://github.com/AI1411/race"
  url "https://github.com/AI1411/race.git", revision: "b693e9bab92df6d3a8ddfefa4c7f547986ddc62f"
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
        system compiler, "build", "race", "--emit", "cdylib", "-o", "core.dylib"
      end
    end

    inreplace "race", "#!/usr/bin/env python3", "#!#{python}"
    libexec.install "race", "core.dylib"

    bin.install_symlink libexec/"race"
  end

  test do
    assert_match "exit=0", shell_output("#{bin}/race true")
  end
end
