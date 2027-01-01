# frozen_string_literal: true

class Vulnesis < Formula
  desc "Scan dependencies, code, secrets, IaC and containers, and query the Vulnesis VDB"
  homepage "https://github.com/Vulnesis/cli"
  version "0.20.1"
  license "AGPL-3.0-only"
  # The CLI was the vulnetix formula up to 4.27.0 and restarted at 0.0.1 as
  # vulnesis (formula_renames.json moves existing installs here). The scheme
  # makes 0.0.1 newer than any installed 4.x.
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-arm64"
      sha256 "aed982e9325210bbbf15b4add10502b40fb13441fa2d9e7ae505eca11b9f392e"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-amd64"
      sha256 "45c46febc1e3f74c1e4de523b1759ccbb0bb041f18a2da3652379879873a5c77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-arm64"
      sha256 "103eec447eb9189eebf9ae120a7b7c24dc185fcc4dfd2203fdf7e0f3fdde1203"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-amd64"
      sha256 "edb2d97d2d0b90fde0bf92bb79783c9e9d2a06f0a7a9636216451b60854c0d9e"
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
