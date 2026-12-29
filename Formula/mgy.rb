class Mgy < Formula
  desc "Open-source local E2EE gateway for Multigravity (Google Antigravity mobile companion)"
  homepage "https://multigravity.app/"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-arm64.tar.gz"
      sha256 "e3ba16d3b50f1070cd314a840c6fbf6992ff6fcba34ac32c834c14cb3994e2be"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-darwin-amd64.tar.gz"
      sha256 "08c192e145e02be77135378633fe3cd7d2665ff901394436a822b0e82de33ad8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-arm64.tar.gz"
      sha256 "322beac7ae1d98879cf0332b8eab538dd6952f2bcb9a196f89a48feb0c16c218"
    end
    on_intel do
      url "https://github.com/GHSaiMo/antigravity-mobile/releases/download/v#{version}/multigravity-linux-amd64.tar.gz"
      sha256 "cec75a3be99882ab33eefd9f06c2a9b1e8a46d005656345f510263e7eb8f6579"
    end
  end

  def install
    bin.install "mgy"
  end

  def caveats
    <<~EOS
      For a new installation, start the gateway in a private terminal:
        mgy

      Already running? Check status and pair locally (keep the code private):
        mgy service status
        mgy pair

      For auto-start, stop the foreground process first, then run:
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
