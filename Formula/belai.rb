class Belai < Formula
  desc "Role-managed, injection-safe LLM coding harness"
  homepage "https://github.com/Vulnesis/belai"
  version "0.3.0"
  # belai restarted its versions at 0.0.1 (the retired line ran to 0.176.3); the
  # scheme makes 0.0.1 newer than an installed 0.1xx, so brew upgrade moves it.
  version_scheme 1
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-arm64"
      sha256 "a69ed9d46f408505f1cde679bba1507baee457ecb8e80c79f868c84783513023"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-amd64"
      sha256 "a2e82c6bc87da21c601c651d794d1fd5ca75acee2d4695685e320925ff38d2e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-arm64"
      sha256 "9c24631bf5a96fa05d9cefae9bceaa8326bf78a6e55a286844ba783652ac7b3a"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-amd64"
      sha256 "451b6f8901b448acb01ed571a3b04e06a8126e88d6c7f54cd020e834c719cbc2"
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
