class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.1/tabpilot-darwin-arm64"
      sha256 "289777896fb8977c23c72e2c1c891922ea60570290c268abdd4100fd53d00ff2"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.1/tabpilot-darwin-x64"
      sha256 "fa2cd2bf31b0b2b92ba58053321b3526350f35b28cf515e86f22e4b1848853f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.1/tabpilot-linux-arm64"
      sha256 "40de9ccea5fb617155f265e220887976e31e8583da5a6daf92076b1fe80c4dd9"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.1/tabpilot-linux-x64"
      sha256 "934ead81ad292f4f572a8cbd36f8a96b997c9cc2c6224432fdbf239daf40f88a"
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
