class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.2/tabpilot-darwin-arm64"
      sha256 "5685ce0d0422739248b4d084becddccaaeee54f33172f27c961f964742d334b8"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.2/tabpilot-darwin-x64"
      sha256 "0dc048e5c5e16028d5efe5137cb41fb8da4f98c8fcd8429e54c1f32e9fe7715a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.2/tabpilot-linux-arm64"
      sha256 "d87abcedac4228b21747e1332383f08da0b5c865d16291310506ef6abfaba7e5"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.2/tabpilot-linux-x64"
      sha256 "873176fb308cb6358b242e3835a90c064a2735859a596dd37620d55439e37cfe"
    end
  end

  def install
    bin.install Dir["tabpilot-*"].first => "tabpilot"
  end

  def caveats
    <<~EOS
      Add TabPilot from the Chrome Web Store, then connect it:
        tabpilot install
      Steps: https://github.com/jnikhil652/tabpilot#quickstart

      After an upgrade, run "tabpilot install" again.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tabpilot --version")
  end
end
