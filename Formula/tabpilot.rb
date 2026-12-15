class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.0/tabpilot-darwin-arm64"
      sha256 "b14cb18aacef398519d41d89146bba09792aa959beb98b296f51e6a2de6579f3"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.0/tabpilot-darwin-x64"
      sha256 "942126d596c22b1ed7b2d5e7728d564f35f894457675714570a052eca09b2af1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.0/tabpilot-linux-arm64"
      sha256 "8837617b006690c1a7ea32e3b7260c900307f94ce3c43ce59f21eb29501feb70"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.0/tabpilot-linux-x64"
      sha256 "c281e3575eb8581fc8ad6a64d267c4e2cb5d6501ac4b10d37870e04b7db595a2"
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
