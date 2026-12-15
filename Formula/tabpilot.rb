class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.7.0/tabpilot-darwin-arm64"
      sha256 "d830bf286ae81ad88d657f2ab48c8ab548467d29d8429a7a82f9b08771259523"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.7.0/tabpilot-darwin-x64"
      sha256 "d1eb07b3d9d61d399c99d67f0dc277b96d4fc1e1f408619825a69d47b56ff121"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.7.0/tabpilot-linux-arm64"
      sha256 "3a0ca6bb533be63d428aab97647667ce67f9be57ad376098c1ff96e786581316"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.7.0/tabpilot-linux-x64"
      sha256 "90b7664610b4da2d9e6c512fcfc6c37adfdda0e92449ddb0961e9d224585ac21"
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
