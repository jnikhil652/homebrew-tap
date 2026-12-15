class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.4.1/tabpilot-darwin-arm64"
      sha256 "971d358089e167190e7c5ac68e34d7a7d0a3a039d8e461f6680e51b981a51687"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.4.1/tabpilot-darwin-x64"
      sha256 "9922172fcece20c124f88dcf9833b2f1d5da72af255955ffd362408238e8c76d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.4.1/tabpilot-linux-arm64"
      sha256 "9b07481584a677d6065e68ebcd378956960f4bbf336deefd7a8b21e3e39863ad"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.4.1/tabpilot-linux-x64"
      sha256 "bc0aaefecc9f34e1816561cee0ed4fa031eb875569c224f80a96d4310e4b6101"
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
