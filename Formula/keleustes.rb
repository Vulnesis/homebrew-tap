class Keleustes < Formula
  desc "Desktop Software Factory that coordinates belai hosts"
  homepage "https://github.com/Vulnesis/keleustes"
  version "0.1.0-rc.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-arm64"
      sha256 "dd3b0478a4a77df087d0ca46f3089d9705e44513f3578dd58b73d317d19a4d0a"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-arm64"
        sha256 "5c3fe1622a009808fedf029a29ca0ebcc73c2bd01f8c793a416c9f6717e9af9d"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-amd64"
      sha256 "d3aa72b0e23dbe7740e6070041a71bc9c6247111ba756c623a8eeaa6d1ea8c0c"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-amd64"
        sha256 "fe26a3acfe857e861cb7b7d8ae6db531a1d7bf9eb92b6e0e0de3b3722383da4a"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-arm64"
      sha256 "3420d2462966eb27d04ce2710d8aa1942bd383fc7fb3e8ccb10ad003bcf10b91"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-arm64"
        sha256 "1e8d57d4e3c4254a034f34330428e7f387ad853a3b2758498fd6e3ef792a7c53"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-amd64"
      sha256 "713c0f269e97a1961dcde762b2348df31755acc8249264aad212e2c17ce93852"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-amd64"
        sha256 "ee49871c9dd3ab6e8f0ab78953c52baffb3fa4374c28a879d262543cfd9f2ba7"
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
