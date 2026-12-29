class Envdiff < Formula
  desc "Compare dotenv files without displaying their values"
  homepage "https://github.com/AI1411/envdiff"
  url "https://github.com/AI1411/envdiff.git", revision: "5f6b5458ce0cdd160947eca47ef6e876cda4bb81"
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
        system compiler, "build", "envdiff", "--emit", "cdylib", "-o", "core.dylib"
      end
    end

    inreplace "envdiff", "#!/usr/bin/env python3", "#!#{python}"
    libexec.install "envdiff", "core.dylib"

    bin.install_symlink libexec/"envdiff"
  end

  test do
    (testpath/"a").write "PORT=3000"
    assert_match "same", shell_output("#{bin}/envdiff a a")
  end
end
