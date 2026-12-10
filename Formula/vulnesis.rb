# frozen_string_literal: true

class Vulnesis < Formula
  desc "Scan dependencies, code, secrets, IaC and containers, and query the Vulnesis VDB"
  homepage "https://github.com/Vulnesis/cli"
  version "0.2.4"
  license "AGPL-3.0-only"
  # The CLI was the vulnetix formula up to 4.27.0 and restarted at 0.0.1 as
  # vulnesis (formula_renames.json moves existing installs here). The scheme
  # makes 0.0.1 newer than any installed 4.x.
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-arm64"
      sha256 "851ff49a16453fcfe60443c0deb8d16d371cc7ef63392b62a6242f24a4a10bd5"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-amd64"
      sha256 "a3ea4d8fd01890ecde4c8ae688be503483f0ed352ebb6f904a74ef561f9b5845"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-arm64"
      sha256 "bd2d169a1d356ab2bd90a25139c517b342518df18f4ade92718e22194586d191"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-amd64"
      sha256 "27eb2e2743cfd3df634638df7ccf5e46b8694e023d6f25101a0e793331fa42dc"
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
