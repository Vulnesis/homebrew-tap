# frozen_string_literal: true

class Vulnesis < Formula
  desc "Scan dependencies, code, secrets, IaC and containers, and query the Vulnesis VDB"
  homepage "https://github.com/Vulnesis/cli"
  version "0.3.0"
  license "AGPL-3.0-only"
  # The CLI was the vulnetix formula up to 4.27.0 and restarted at 0.0.1 as
  # vulnesis (formula_renames.json moves existing installs here). The scheme
  # makes 0.0.1 newer than any installed 4.x.
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-arm64"
      sha256 "c3b11f0d62088c4147ae4c83201639af3f3665d5cbdfc9eca0214e50de73176e"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-amd64"
      sha256 "6e4d1c10ebf7a996476ba2b2ed02378f51c1f1c17f45304a13d7e7c57a74a20a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-arm64"
      sha256 "03d6c4ea9df6ba21174e410c3696f39c842fdced87fb3dcceb5bbd466ebc9022"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-amd64"
      sha256 "b23286e394eda222b82a646ada065cd8df74d7ad85a7796631bfec155504535b"
    end
  end

  def install
    binary = Dir["vulnesis*"].first
    bin.install binary => "vulnesis"
  end

  test do
    assert_match "Vulnesis CLI", shell_output("#{bin}/vulnesis version 2>&1")
  end
end
