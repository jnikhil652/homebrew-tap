#!/bin/bash
# Write Formula/tabpilot.rb for a published TabPilot release: scripts/update.sh 0.4.0
set -euo pipefail
version="$1"
base="https://github.com/jnikhil652/tabpilot/releases/download/v${version}"
sums="$(curl -fsSL "${base}/SHA256SUMS")"
sum() { echo "$sums" | awk -v f="tabpilot-$1" '$2 == f { print $1 }' | grep -E '^[0-9a-f]{64}$'; }
cat > "$(dirname "$0")/../Formula/tabpilot.rb" <<RUBY
class Tabpilot < Formula
  desc "Local browser control for coding agents"
  homepage "https://github.com/jnikhil652/tabpilot"
  version "${version}"
  license "MIT"

  on_macos do
    on_arm do
      url "${base}/tabpilot-darwin-arm64"
      sha256 "$(sum darwin-arm64)"
    end
    on_intel do
      url "${base}/tabpilot-darwin-x64"
      sha256 "$(sum darwin-x64)"
    end
  end

  on_linux do
    on_arm do
      url "${base}/tabpilot-linux-arm64"
      sha256 "$(sum linux-arm64)"
    end
    on_intel do
      url "${base}/tabpilot-linux-x64"
      sha256 "$(sum linux-x64)"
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
RUBY
