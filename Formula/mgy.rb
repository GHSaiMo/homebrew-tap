class Mgy < Formula
  desc "Open-source local E2EE gateway for Multigravity (Google Antigravity mobile companion)"
  homepage "https://multigravity.app/"
  version "1.3.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-arm64.tar.gz"
      sha256 "f777e65326fdf255f75fd7e02490f4ddc49077a15ea862342fedb043ccd67902"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-amd64.tar.gz"
      sha256 "44106112fe1d8c3311d3404e1ce8593f599756cf46a253032eebf7cbb4081b5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-arm64.tar.gz"
      sha256 "ce388e7b0e521de1bdddda1bb72c56b58fdba1a2dc757a7e90ef7c014a9a82c9"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-amd64.tar.gz"
      sha256 "a7e3302b42165898f8add944edc780e7d9d54db0428149256dd804efc545d0bb"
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
