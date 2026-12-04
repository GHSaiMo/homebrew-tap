class Mgy < Formula
  desc "Open-source local E2EE gateway for Multigravity (Google Antigravity mobile companion)"
  homepage "https://multigravity.app/"
  version "1.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-arm64.tar.gz"
      sha256 "72a8d0408430f32cc6827fc7047bc8a2c97140cd8d4f8d0c0d3219a6b5570641"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-amd64.tar.gz"
      sha256 "6f8ce52686bcc08cd3dbaeef94606c8ac3d3c21e7acd3046b733f410c49dd7e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-arm64.tar.gz"
      sha256 "204f78a497631f8dbe643214926ab1ca7e1492842cd4d31b79ae6690729a6d2a"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-amd64.tar.gz"
      sha256 "a82a2fe47adce6bc2cae2725ec73cea4d1d7e964a948b3420fca544563319c80"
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
