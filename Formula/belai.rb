class Belai < Formula
  desc "Role-managed, injection-safe LLM coding harness"
  homepage "https://github.com/Vulnesis/belai"
  version "0.5.0"
  # belai restarted its versions at 0.0.1 (the retired line ran to 0.176.3); the
  # scheme makes 0.0.1 newer than an installed 0.1xx, so brew upgrade moves it.
  version_scheme 1
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-arm64"
      sha256 "4aebff18534fdcd8ceeae6ddb60a955e074afe20f4442ac916bd0dc4f93cc5c2"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-amd64"
      sha256 "03b7d3706171411b806efca4667cf1f286e8aaf8e5bb13a2df6ddf53ef3d020f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-arm64"
      sha256 "95b63e114aec88237076a30ae70e9b00f5def121c591ab9e4a6569e28e439d89"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-amd64"
      sha256 "e80f040df62a1e0c5b058f8586065c34054b24fd7083c46f8dcc2d7018d4a1df"
    end
  end

  def install
    binary = Dir["belai*"].first
    bin.install binary => "belai"
  end

  test do
    refute_empty shell_output("#{bin}/belai --version 2>&1", 0)
  end
end
