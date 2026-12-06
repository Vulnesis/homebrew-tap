class Keleustes < Formula
  desc "Desktop Software Factory that coordinates belai hosts"
  homepage "https://github.com/Vulnesis/keleustes"
  version "0.1.0-rc.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-arm64"
      sha256 "0cef43d8b988ba058d864b5c1c6d5983139133e086adda2734fdffadf220e462"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-arm64"
        sha256 "04173afee1c139e310ba0e98b7d7862aa423d30020d856840d15e21b7140aae5"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-amd64"
      sha256 "f1db4183a9d7d92d778f018290c1e9aa7dd8a0fee820f8b94b2e9af4f2ccfd90"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-darwin-amd64"
        sha256 "80a181391b1e067f7da417fa6f9a0327a5aba191fe5f58cba4d811a89244ce2b"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-arm64"
      sha256 "50298dced82801dc3a42b74bff0ef1ffa2308207f7433097bd693e316960bcc8"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-arm64"
        sha256 "206b90d7079eacbb6cb85527c878a213a00fe3a43528537a72d45d86fb179443"
      end
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-amd64"
      sha256 "c965b8daf2748e1f6a5c3aed007ca1ce52fbca7a7d638dd8dc87bab5ee487855"

      resource "kls-broker" do
        url "https://github.com/Vulnesis/keleustes/releases/download/v#{Keleustes.version}/kls-broker-linux-amd64"
        sha256 "3a196364fb870905497f26f0676d0173b30cf1d1a7dd7118432ab43b7161b2e9"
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
