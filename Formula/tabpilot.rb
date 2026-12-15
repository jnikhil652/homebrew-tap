class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.6.0/tabpilot-darwin-arm64"
      sha256 "b539635734d5dfdd63de7ede8ed259aabb7eb1ed6da0f967a4d85991e9bb5f26"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.6.0/tabpilot-darwin-x64"
      sha256 "12c2f16878768d3b541757bf0a30902b1591a23270f75396ca0054994596c70b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.6.0/tabpilot-linux-arm64"
      sha256 "4ea481b85ba449bddcf3245e8acec9affecf15ff56f92eb9c36957d0e83a42a3"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.6.0/tabpilot-linux-x64"
      sha256 "9556cc3eb3b2f5051f382e0e781f424ca5cc3123d11472988cbc2d28759efa2d"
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
