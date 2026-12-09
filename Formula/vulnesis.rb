# frozen_string_literal: true

class Vulnesis < Formula
  desc "Scan dependencies, code, secrets, IaC and containers, and query the Vulnesis VDB"
  homepage "https://github.com/Vulnesis/cli"
  version "0.2.2"
  license "AGPL-3.0-only"
  # The CLI was the vulnetix formula up to 4.27.0 and restarted at 0.0.1 as
  # vulnesis (formula_renames.json moves existing installs here). The scheme
  # makes 0.0.1 newer than any installed 4.x.
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-arm64"
      sha256 "d0adcbd5fafbe80ea3e24026710a609b1f674e69a0770c71089936c162911ae9"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-darwin-amd64"
      sha256 "20b3accc5f959954cf10f1efd110f0a80293f6ebf21a05b2abd902c9b253d56e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-arm64"
      sha256 "84a9fd5261fb94702039a73cec4ae437ca4805bcf86e9d46afc269279cb33cfd"
    end
    on_intel do
      url "https://github.com/Vulnesis/cli/releases/download/v#{version}/vulnesis-linux-amd64"
      sha256 "a4c21a39c95ce9031361894d98edce143455f0ba8116da8483741872151d9039"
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
