class Belai < Formula
  desc "Role-managed, injection-safe LLM coding harness"
  homepage "https://github.com/Vulnesis/belai"
  version "0.0.1"
  # belai restarted its versions at 0.0.1 (the retired line ran to 0.176.3); the
  # scheme makes 0.0.1 newer than an installed 0.1xx, so brew upgrade moves it.
  version_scheme 1
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-arm64"
      sha256 "ac2dae13b7f61d73148c7321fb8620c870e8a7293fc540b25d946ae616751925"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-amd64"
      sha256 "a4690e6f5afa9189ee962cd21ed541ea33586e2860e2ec7db7775cc91b78004c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-arm64"
      sha256 "a7347ac777c6bccd55d64af8bafa259842ccce3ff624fea094fade6e44ba0cb4"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-amd64"
      sha256 "31f650058b8ccbfd729dc09571a37e6dd95a8de6dfdc4c49d27f4880211841a8"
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
