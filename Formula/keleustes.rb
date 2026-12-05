class Keleustes < Formula
  desc "Desktop Software Factory that coordinates belai hosts"
  homepage "https://github.com/Vulnesis/keleustes"
  version "0.1.0-rc.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-arm64"
      sha256 "2caaaa898a417ac3812fc6ee13c54c4f11c364da74e133fd2df8f1e9127dc807"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-arm64"
        sha256 "9e354ae1d70bdff0b467268779904f03b3bbd71db00ee901098cd6f1b28efd30"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-amd64"
      sha256 "80b54e12704af44d5276c501546b13eab378be8b6cd88465e2c436f87d5dee91"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-amd64"
        sha256 "37a97f096c35d22eeb13867012eb36f784a236b369e14592ebc49b53d34c307f"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-arm64"
      sha256 "bfd7769b06dc69dbb2eb65da2a318ce336cfcb80032fa7e0a0fd6623cff985ef"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-arm64"
        sha256 "44775c1eb1b3b6268229d4171561bb059a9b9c9a426efa43884617a93a557929"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-amd64"
      sha256 "a429009f3245fb20471fb84adb56e524ffa7fc858e898144181fbad838ada0a6"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-amd64"
        sha256 "c8d31bf2bc4db71266d8306611e20f57effefb3a58b1cfb979aefbd86b671372"
      end
    end
  end

  def install
    binary = Dir["keleustes*"].first
    bin.install binary => "keleustes"
    resource("kls-broker").stage do
      bin.install Dir["kls-broker*"].first => "kls-broker"
    end
  end

  def caveats
    on_linux do
      <<~EOS
        The Linux binary loads the system GTK 3 and, for the tray icon,
        libayatana-appindicator. Install them with the distribution's packages:
          Debian/Ubuntu: sudo apt-get install libgtk-3-0 libayatana-appindicator3-1
          Fedora:        sudo dnf install gtk3 libayatana-appindicator-gtk3
          Arch:          sudo pacman -S gtk3 libayatana-appindicator

        To add Keleustes to the application menu (and open keleustes:// links),
        run once:
          keleustes install-desktop
        The window also does this each time it opens.
      EOS
    end
  end

  test do
    refute_empty shell_output("#{bin}/keleustes --version 2>&1", 0)
    assert_match version.to_s, shell_output("#{bin}/kls-broker version")
  end
end
