class Codeweight < Formula
  desc "Measure Node.js dependency sizes and version overlap"
  homepage "https://github.com/AI1411/codeweight"
  url "https://github.com/AI1411/codeweight.git", revision: "9ee2a45fe8c64fe79b613059e56fc6cd1dc52992"
  version "0.1.0"
  revision 1

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "python@3.13"

  resource "blood" do
    url "https://github.com/anomalyco/blood/releases/download/v0.0.26/blood-0.0.26-macos-arm64.tar.gz"
    sha256 "d057a989731a975d68da322a5cee546b72dff5a0553ae9a7df0bf3cdbe2bf028"
  end

  resource "tree-sitter" do
    url "https://files.pythonhosted.org/packages/4e/9c/a278b15e6b263e86c5e301c82a60923fa7c59d44f78d7a110a89a413e640/tree_sitter-0.25.2-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "f5ddcd3e291a749b62521f71fc953f66f5fd9743973fd6dd962b092773569601"
  end

  resource "tree-sitter-typescript" do
    url "https://files.pythonhosted.org/packages/8f/2f/1f36fda564518d84593f2740d5905ac127d590baf5c5753cef2a88a89c15/tree_sitter_typescript-0.23.2-cp39-abi3-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "c7cc1b0ff5d91bac863b0e38b1578d5505e718156c9db577c8baea2557f66de8"
  end

  def install
    python = Formula["python@3.13"].opt_bin/"python3.13"
    source = buildpath
    resource("blood").stage do
      compiler = Pathname.pwd/"blood"
      cd source do
        system compiler, "build", "codeweight", "--emit", "cdylib", "-o", "core.dylib"
      end
    end

    inreplace "codeweight", "#!/usr/bin/env python3", "#!#{python}"
    libexec.install "codeweight", "core.dylib"

    resources.each do |wheel|
      next if wheel.name == "blood"

      wheel.stage do
        system python, "-m", "zipfile", "-e", Dir["*.whl"].fetch(0), libexec
      end
    end

    bin.install_symlink libexec/"codeweight"
  end

  test do
    (testpath/"node_modules").mkpath
    (testpath/"package.json").write "{}"
    assert_match "Total", shell_output("#{bin}/codeweight . --unused")
  end
end
