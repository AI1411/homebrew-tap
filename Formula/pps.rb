class Pps < Formula
  desc "Interactive port snapshot and kill tool"
  homepage "https://github.com/AI1411/portpeek"
  version "0.1.0"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AI1411/portpeek/releases/download/v#{version}/pps-aarch64-macos.tar.gz"
      sha256 "16cf6cd15d20ad0fc27c7e9ccc46f57a4112085960305f8f15abbf3f61d1278b" # aarch64
    else
      url "https://github.com/AI1411/portpeek/releases/download/v#{version}/pps-x86_64-macos.tar.gz"
      sha256 "19e857e56a74e505eac943aa734b98c3dea81d2109014eb6e9c9239567390d7f" # x86_64
    end
  end

  def install
    bin.install "pps"
  end

  test do
    assert_predicate bin/"pps", :exist?
  end
end
