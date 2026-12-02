class Mgy < Formula
  desc "Open-source local E2EE gateway for Multigravity (Google Antigravity mobile companion)"
  homepage "https://multigravity.app/"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-arm64.tar.gz"
      sha256 "467a368c8dd5d655866adf08fe8ad94668f10327f77a1a48b8a07f20f79b2740"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-amd64.tar.gz"
      sha256 "699d9ab5d61c3eeef197a91afe7930ee69c70f77e5bf658b9a2855cbdcaba512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-arm64.tar.gz"
      sha256 "fafd3d72b49ccbe2dc4081b354d65d910d022649014f3c07290fb7179eccd767"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-amd64.tar.gz"
      sha256 "84809bd12f4ce14118153d872831546badd356e15b93c52419c0805f95b21044"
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
