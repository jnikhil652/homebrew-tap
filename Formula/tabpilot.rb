class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.5.0/tabpilot-darwin-arm64"
      sha256 "a5b69d6de51bc7cc700f0752d0c692b3cacb026c3635c8aafb8c3f3472d3c1a4"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.5.0/tabpilot-darwin-x64"
      sha256 "6ba3bfc376dc32ccd25ab4bcd814768ebda1c70da9a9d52159891bffe643a66f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.5.0/tabpilot-linux-arm64"
      sha256 "2670ab886e7bf5bdbfcc6cd347bcd56f1627164878eaed2c5df11c20e01c78ae"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.5.0/tabpilot-linux-x64"
      sha256 "c8fa7d961484a3564763cf95057fb27f9b1ebad50692cd4bad3cdb21d4549233"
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
