# Generated for each release by packaging/homebrew/formula.py in moexx399/square_impact: edits are overwritten.
class SquareImpact < Formula
  desc "Instant high-speed replays from the Square Omni launch monitor's own cameras"
  homepage "https://github.com/moexx399/square_impact"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/moexx399/square_impact/releases/download/v0.17.0/square_impact-macos-arm64.zip"
      sha256 "c546469146fb31137a22b3626947c51593a56a726fe994e9a2d64ffdc97ca3f3"
    end
    on_intel do
      url "https://github.com/moexx399/square_impact/releases/download/v0.17.0/square_impact-macos-x64.zip"
      sha256 "f0efd62266abe8cc89422b1017b5241198c4e9ee2c8b861e0991a20e7ee60997"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/moexx399/square_impact/releases/download/v0.17.0/square_impact-linux-x64.zip"
      sha256 "ff4062f787cbb8f390053048c6ff5d810fac1300f5f02b79232947224d6db652"
    end
  end

  def install
    # one self-contained executable, adb built in
    chmod 0755, "square_impact"
    bin.install "square_impact"
    doc.install "README.md", "CHANGELOG.md"
    (share/"square_impact").install "adb-NOTICE.txt"
  end

  def caveats
    s = <<~EOS
      Shots and settings (square_impact.json) are kept in your user data folder:
        #{OS.mac? ? "~/Library/Application Support/square_impact" : "~/.local/share/square_impact"}
      Settings page while it runs: http://localhost:8765/settings
      Update with: brew upgrade square_impact
    EOS
    if OS.linux?
      s += <<~EOS

        Linux: adb needs permission to open the Omni's USB device without root.
        Add a udev rule, then unplug and replug the Omni:
          sudo tee /etc/udev/rules.d/51-square-omni.rules <<'RULE'
          SUBSYSTEM=="usb", ATTR{idVendor}=="18d1", ATTR{idProduct}=="d002", MODE="0660", TAG+="uaccess"
          RULE
          sudo udevadm control --reload-rules
      EOS
    end
    s
  end

  test do
    assert_match "square_impact", shell_output("#{bin}/square_impact --help")
  end
end
