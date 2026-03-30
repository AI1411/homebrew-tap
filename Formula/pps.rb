class Pps < Formula
  desc "Interactive port snapshot and kill tool"
  homepage "https://github.com/AI1411/portpeek"
  version "0.0.0"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AI1411/portpeek/releases/download/v#{version}/pps-aarch64-macos.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # aarch64
    else
      url "https://github.com/AI1411/portpeek/releases/download/v#{version}/pps-x86_64-macos.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # x86_64
    end
  end

  def install
    bin.install "pps"
  end

  test do
    assert_predicate bin/"pps", :exist?
  end
end
