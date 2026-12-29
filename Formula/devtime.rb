class Devtime < Formula
  desc "Estimate daily and weekly development time"
  homepage "https://github.com/AI1411/devtime"
  url "https://github.com/AI1411/devtime.git", revision: "f5b3b38dad8febb856fa90bd644247de3d12ccba"
  version "0.1.0"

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
        system compiler, "build", "devtime", "--emit", "cdylib", "-o", "core.dylib"
      end
    end

    inreplace "devtime", "#!/usr/bin/env python3", "#!#{python}"
    libexec.install "devtime", "core.dylib"

    bin.install_symlink libexec/"devtime"
  end

  test do
    ENV["XDG_DATA_HOME"] = testpath.to_s
    assert_match "Total 0", shell_output("#{bin}/devtime today")
  end
end
