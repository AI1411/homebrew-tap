class Mockly < Formula
  desc "Serve local mock APIs from JSON and OpenAPI examples"
  homepage "https://github.com/AI1411/mockly"
  url "https://github.com/AI1411/mockly.git", revision: "266387f51b54b8b215bc199b2f5d1670a0b81be1"
  version "0.1.0"
  revision 1

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "python@3.13"

  resource "blood" do
    url "https://github.com/anomalyco/blood/releases/download/v0.0.26/blood-0.0.26-macos-arm64.tar.gz"
    sha256 "d057a989731a975d68da322a5cee546b72dff5a0553ae9a7df0bf3cdbe2bf028"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/b1/16/95309993f1d3748cd644e02e38b75d50cbc0d9561d21f390a76242ce073f/pyyaml-6.0.3-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "2283a07e2c21a2aa78d9c4442724ec1eb15f5e42a723b99cb3d822d48f5f7ad1"
  end

  def install
    python = Formula["python@3.13"].opt_bin/"python3.13"
    source = buildpath
    resource("blood").stage do
      compiler = Pathname.pwd/"blood"
      cd source do
        system compiler, "build", "mockly", "--emit", "cdylib", "-o", "core.dylib"
      end
    end

    inreplace "mockly", "#!/usr/bin/env python3", "#!#{python}"
    libexec.install "mockly", "core.dylib"

    resources.each do |wheel|
      next if wheel.name == "blood"

      wheel.stage do
        system python, "-m", "zipfile", "-e", Dir["*.whl"].fetch(0), libexec
      end
    end

    bin.install_symlink libexec/"mockly"
  end

  test do
    (testpath/"bad.yaml").write "openapi: 3.0.0"
    assert_match "invalid resource", shell_output("#{bin}/mockly bad.yaml 2>&1", 2)
  end
end
