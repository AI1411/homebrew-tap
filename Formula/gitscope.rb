class Gitscope < Formula
  desc "Analyze files that change together in Git"
  homepage "https://github.com/AI1411/gitscope"
  url "https://github.com/AI1411/gitscope.git", revision: "855f02495eb61c02a0f56164349f698520731c91"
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
        system compiler, "build", "gitscope", "--emit", "cdylib", "-o", "core.dylib"
      end
    end

    inreplace "gitscope", "#!/usr/bin/env python3", "#!#{python}"
    libexec.install "gitscope", "core.dylib"

    bin.install_symlink libexec/"gitscope"
  end

  test do
    system "git", "init", "-q"
    assert_match "No commits", shell_output("#{bin}/gitscope .")
  end
end
