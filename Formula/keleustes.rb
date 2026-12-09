class Keleustes < Formula
  desc "Desktop Software Factory that coordinates belai hosts"
  homepage "https://github.com/Vulnesis/keleustes"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-arm64"
      sha256 "a4b55fc8bacac1510b6da6e3277e2b887e6b318f39c4ae400cde6f0b170553b9"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-arm64"
        sha256 "220aa9978a3d07afcb64366b37f77dc869781601332885074a8897288a6522ac"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-amd64"
      sha256 "fc80ca930528793ee673c8f0e5e9b3e7bf30eaa417474303802750b2cda123bc"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-amd64"
        sha256 "78a35f49c6bec5b02891cff33ae39488a0c7aa973b8a0df44acab746c4863074"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-arm64"
      sha256 "0388501c2d2c477ddeda168a5759b03147764544bc3f4e144f98e29dbd25ed81"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-arm64"
        sha256 "7609ce8ecc20818287d48e477a5632c68ea6fe87d8957a116e62c33e95edcfed"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-amd64"
      sha256 "07c363bc313aff4feef1925ad11fa998de2af90561cf86f6d3a86654186b206f"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-amd64"
        sha256 "f1fee222c09bec75602eb1fc7f77b0c78072315270357b42a6a2001f385d4b1d"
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
