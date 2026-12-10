class Mgy < Formula
  desc "Open-source local E2EE gateway for Multigravity (Google Antigravity mobile companion)"
  homepage "https://multigravity.app/"
  version "1.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-arm64.tar.gz"
      sha256 "53157137a93958d86487d1897aa8811e11a086562a909f362132bb6205d14543"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-amd64.tar.gz"
      sha256 "9053c72dd1e5bef5e550c95f586ae781aa4962c3d85a3d2a6da49bf961b66fea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-arm64.tar.gz"
      sha256 "8a1a53697650361f0fa55e019ed0b60b2751f58a351bc2962ef8aaa3f9f6e645"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-amd64.tar.gz"
      sha256 "85df4950bc6a8253a1d6429188924dafc390ed474f8f89086d73d969fabbcfc9"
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
