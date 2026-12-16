class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.2/tabpilot-darwin-arm64"
      sha256 "f8ea06238a295b18569365cf38e89407b816a110970433a99623f62ed3039e08"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.2/tabpilot-darwin-x64"
      sha256 "84124dc81c0a05588d47a9819fa4cff9d914936806a1a2cc60cbba5a0e6f4b3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.2/tabpilot-linux-arm64"
      sha256 "f9b858fbd37328a2a18c9fd30b224342b71ae533028cc30078fbab5ae12f8e85"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.2/tabpilot-linux-x64"
      sha256 "256fa22ce6b38d59561bb4d0274eb79ff6eddf02c4cbebf94c0f70d2d9c88bc3"
    end
  end

  def install
    bin.install Dir["tabpilot-*"].first => "tabpilot"
  end

  def caveats
    <<~EOS
      Add the browser extension, then connect it with its id:
        tabpilot install --extension-id <id>
      Steps: https://github.com/jnikhil652/tabpilot#quickstart

      After an upgrade, run "tabpilot install" again.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tabpilot --version")
  end
end
