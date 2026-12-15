class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.4.0/tabpilot-darwin-arm64"
      sha256 "87858c73a51d07619fb558e712dbb2beaa8110b00aac0f195284d8366d7f0f53"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.4.0/tabpilot-darwin-x64"
      sha256 "211bb861eb4e4c04372214f65121e917116b31ebe06f5734646d15b52c9190f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.4.0/tabpilot-linux-arm64"
      sha256 "b62727d7082f1d6f653bc0000cf253b064a88908de71eb2860e8474296dbb115"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.4.0/tabpilot-linux-x64"
      sha256 "bcfcd40831254463ec695b2b679c1ba5c2fa81404c35810480c23b858b4a33fd"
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
