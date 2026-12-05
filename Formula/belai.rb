class Belai < Formula
  desc "Role-managed, injection-safe LLM coding harness"
  homepage "https://github.com/Vulnesis/belai"
  version "0.2.0"
  # belai restarted its versions at 0.0.1 (the retired line ran to 0.176.3); the
  # scheme makes 0.0.1 newer than an installed 0.1xx, so brew upgrade moves it.
  version_scheme 1
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-arm64"
      sha256 "733f79c9c2be79b20550400698c80b3e13b132214d2f45556f03e371b89ffb5e"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-amd64"
      sha256 "5ea3b889be83c6f0819b5f2568699528b70943ae301a5dc423d4553830caa0df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-arm64"
      sha256 "82d0f103d4b7507cff66fdc599d2e9e47025dde1e70448cc03e0cd2c1df2f681"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-amd64"
      sha256 "d63fe80ca15e461030bf807437afdb2353b474b4f37b32292364d678041cee9b"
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
