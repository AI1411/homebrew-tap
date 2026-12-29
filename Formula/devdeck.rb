class Devdeck < Formula
  desc "Run development processes and read their logs in one terminal screen"
  homepage "https://github.com/AI1411/devdeck"
  url "https://github.com/AI1411/devdeck.git", revision: "d5618e4a45fd0bfaf2c077b499b2d8990f0dfd89"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  resource "blood" do
    url "https://github.com/anomalyco/blood/releases/download/v0.0.26/blood-0.0.26-macos-arm64.tar.gz"
    sha256 "d057a989731a975d68da322a5cee546b72dff5a0553ae9a7df0bf3cdbe2bf028"
  end

  def install
    source = buildpath
    # Blood はソースの中にキャッシュを置けない。Homebrew の仮のホームはソースの中にある。
    ENV["XDG_CACHE_HOME"] = (buildpath.parent/"blood-cache").to_s
    resource("blood").stage do
      compiler = Pathname.pwd/"blood"
      cd source do
        system compiler, "build", "-o", "devdeck"
      end
    end
    bin.install "devdeck"
  end

  test do
    assert_match "devdeck #{version}", shell_output("#{bin}/devdeck --version")
    (testpath/"devdeck.toml").write("[[process]]\nname = \"api\"\n")
    assert_match "command", shell_output("#{bin}/devdeck 2>&1", 2)
  end
end
