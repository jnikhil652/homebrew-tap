class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.1/tabpilot-darwin-arm64"
      sha256 "2d3a213a618aa1c57f984f2cb2d9491f699e47003ad1ba961ed350a9e21d63f1"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.1/tabpilot-darwin-x64"
      sha256 "23b6c5628e2f026c53cfc3f112b607a76ce327bcfb07dd559b93653cbee1bbf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.1/tabpilot-linux-arm64"
      sha256 "c941a98abf0d9c60d1f7b10603f70faa69e283929fe4a61f5bb4fa980e14ba34"
    end
    on_intel do
      url "https://github.com/jnikhil652/tabpilot/releases/download/v0.8.1/tabpilot-linux-x64"
      sha256 "c069c6deccf73fba8c004b59bd95667ef794adb6334ed8040d1c7a3490a7aaf8"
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
