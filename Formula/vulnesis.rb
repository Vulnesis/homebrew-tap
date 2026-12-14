# frozen_string_literal: true

class Vulnesis < Formula
  desc "Scan dependencies, code, secrets, IaC and containers, and query the Vulnesis VDB"
  homepage "https://github.com/Vulnesis/cli"
  version "0.2.12"
  license "AGPL-3.0-only"
  # The CLI was the vulnetix formula up to 4.27.0 and restarted at 0.0.1 as
  # vulnesis (formula_renames.json moves existing installs here). The scheme
  # makes 0.0.1 newer than any installed 4.x.
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-arm64"
      sha256 "b563e5c2418ce1b24c1539e4b0627dd0420e4bd5f458be823f53506d53f98655"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-amd64"
      sha256 "88707c247544e9c4df24df626dd447e62ca853c8a4b97bcf1b64fdd8d5878434"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-arm64"
      sha256 "81635a1ca3757c78ab5ca3163b300e443dfe7dbbb1c72a5ac921a061d1671aee"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-amd64"
      sha256 "ceb75fd44b0b8fe385540b0a4054368bc36ee918b2139e48d7efbf277653fab0"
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
