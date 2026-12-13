class Mgy < Formula
  desc "Open-source local E2EE gateway for Multigravity (Google Antigravity mobile companion)"
  homepage "https://multigravity.app/"
  version "1.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-arm64.tar.gz"
      sha256 "899d4585b032027ad07cfc03f5e7c334dbaff289dc893b5b2daebab3ad2c8e13"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-amd64.tar.gz"
      sha256 "a1c4fd138004fc91ddb5bff68a6071e24f7134c7d50b4b64d1c010b9a0e094b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-arm64.tar.gz"
      sha256 "086231781d3f37c15b4865e8ae33d216c12a1ca06c3f521148bd3da52524cec1"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-amd64.tar.gz"
      sha256 "9c74aa628bab18ee0aad16a212d629e6a56cd701f40f4f679ebe1a16e0f4f7ef"
    end
  end

  def install
    bin.install "mgy"
  end

  def caveats
    <<~EOS
      Start the Multigravity gateway and print your pairing QR code:
        mgy

      Install as a background service (auto-start on login):
        mgy service install

      Upgrade later with Homebrew:
        brew upgrade mgy

      Mobile apps & documentation:
        https://multigravity.app/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mgy --version")
  end
end
