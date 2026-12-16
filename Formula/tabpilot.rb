class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.3/tabpilot-darwin-arm64"
      sha256 "08fa5514f320c0fdce3c8b5ba76463c202024e1208821a06181400c01f35dfb3"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.3/tabpilot-darwin-x64"
      sha256 "05fae8d5406e2b265828124e4ecddbf4422df16becebadf158608da27a243b31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.3/tabpilot-linux-arm64"
      sha256 "1f9bfc9291f1234d3fb961f72aebbb6570cc9a1f7d7b5ff25677681989dbe64b"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.3/tabpilot-linux-x64"
      sha256 "83116b5c6bfd32e189d41eb7e82d30c9478b015cf538e763fa7760eb9d8fc031"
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
