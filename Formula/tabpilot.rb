class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.5.1/tabpilot-darwin-arm64"
      sha256 "e7c4ebd88df8f627fd100cc27598eaa193f2b84ea37554e572e1f2e7b011922e"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.5.1/tabpilot-darwin-x64"
      sha256 "3a09bfe3cda7606ef719061fd48305d3cfc4e2d0dd5461c1c4a3589cd76c3c0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.5.1/tabpilot-linux-arm64"
      sha256 "dd4735981d7a073aea805aa457d9d3759e9fff6cef50fc0fc82ce16a507d7c78"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.5.1/tabpilot-linux-x64"
      sha256 "f57fb55e068044fadbd983d061d509bc454d7c3b58b850b531a616a8beb38003"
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
