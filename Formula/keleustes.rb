class Keleustes < Formula
  desc "Desktop Software Factory that coordinates belai hosts"
  homepage "https://github.com/Vulnesis/keleustes"
  version "0.1.0-rc.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-arm64"
      sha256 "7b5921fdc48111d8009162227184c2870574728ce83292c070619dd36d8acce7"
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-darwin-amd64"
      sha256 "e5cff8812dc58cbe006e9e39b36ee4dd25beec4a92c70b3745df63ce3cd1411b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-arm64"
      sha256 "4e2e2f7f37b5ed439bdb1e90198648663a411bd1b89f5fa79fd54bf569f3ba5a"
    end
    on_intel do
      url "https://github.com/Vulnesis/keleustes/releases/download/v#{version}/keleustes-linux-amd64"
      sha256 "d91d61749a7b30d4d4efaf2ba194ac50afda17bcfe8587ae85c5ae16f2e884df"
    end
  end

  def install
    binary = Dir["keleustes*"].first
    bin.install binary => "keleustes"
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
  end
end
