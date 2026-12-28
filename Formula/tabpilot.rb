class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.4/tabpilot-darwin-arm64"
      sha256 "dc722c8703405bea031f203a2697912710609efcad0c3c6577138a1be93bfbda"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.4/tabpilot-darwin-x64"
      sha256 "edc057d4c8b05fa395a677e995c4d851ed6be699cd5531b0be916b4fe974ed05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.4/tabpilot-linux-arm64"
      sha256 "cb31ef8033ecfeddf032ab0a85fe9f1f9d63b644f35138a89a65172007e57581"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.9.4/tabpilot-linux-x64"
      sha256 "112c26395adbe4661e7306bacf2e8a9cbb91ce0946218647806b2c6bfa162bc0"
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
