class Keleustes < Formula
  desc "Desktop Software Factory that coordinates belai hosts"
  homepage "https://github.com/Vulnesis/keleustes"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-arm64"
      sha256 "13fa3f4675befd46fd3c6611631a8e94b02475efba5a75eb19986a9ed9a22ad1"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-arm64"
        sha256 "30e55fab4d08d90fdc8d294ee8625612c60f7bec30163b8d47d2af9a1e138307"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-amd64"
      sha256 "2beda54737cd7fca9f88329e35becf8adf62dfa152d3f8c811afdf71e25476a3"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-amd64"
        sha256 "fbcafa34618d193bc0903ca421dfb7c7c664e803322f807519faa42a9fa73eb7"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-arm64"
      sha256 "76154af9078c55d3fbe73560860f8b4a7497eb8efe069f48ff78fdf970e5eb0e"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-arm64"
        sha256 "99158e382844e3216cea43ab84bf90a5468676c0dc909b4e3e324b806eb9707e"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-amd64"
      sha256 "6e0f627e326921f230e56f86fd0392ffe541fc965a3d6ecd9890e9ee1281b422"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-amd64"
        sha256 "c14d9b9f476867e6b40e8d07a592ac89d144561e26fed745a1ab094c2d83ad14"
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
