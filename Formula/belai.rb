class Belai < Formula
  desc "Role-managed, injection-safe LLM coding harness"
  homepage "https://github.com/Vulnesis/belai"
  version "0.6.1"
  # belai restarted its versions at 0.0.1 (the retired line ran to 0.176.3); the
  # scheme makes 0.0.1 newer than an installed 0.1xx, so brew upgrade moves it.
  version_scheme 1
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-arm64"
      sha256 "9c1c3b48f185428f6a75cd67da3066888607c70c24a358ea6eedc2871fc03b65"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-darwin-amd64"
      sha256 "8f272905f1383d30910a264a4b7da0f328d70cd399ca8d87188075d7a53a353d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-arm64"
      sha256 "d3b5ba08bffeae145c1eefb75468665086d3a453e750e8f7e592fa5a15b4c391"
    end
    on_intel do
      url "https://github.com/Vulnesis/belai/releases/download/v#{version}/belai-bert-guardrails-linux-amd64"
      sha256 "fdccb52555354c9c8107fe01189d18e218a62afcbb04d3205c640acf13989fdc"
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
