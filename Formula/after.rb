class After < Formula
  desc "Report filesystem changes after a command"
  homepage "https://github.com/AI1411/after"
  url "https://github.com/AI1411/after.git", revision: "8dd74346ba28c3274011049d66193038301b3df5"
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
        system compiler, "build", "after", "--emit", "cdylib", "-o", "core.dylib"
      end
    end

    inreplace "after", "#!/usr/bin/env python3", "#!#{python}"
    libexec.install "after", "core.dylib"

    bin.install_symlink libexec/"after"
  end

  test do
    assert_match "1 added", shell_output("#{bin}/after -- touch generated")
  end
end
