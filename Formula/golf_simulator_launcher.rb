# Generated for each release by packaging/homebrew/formula.py in moexx399/golf_simulator_launcher: edits are overwritten.
class GolfSimulatorLauncher < Formula
  desc "Full-screen, touch-friendly menu for booting golf simulators"
  homepage "https://github.com/moexx399/golf_simulator_launcher"
  version "0.2.0"
  license "MIT"

  depends_on "tesseract"

  on_macos do
    on_arm do
      url "https://github.com/moexx399/golf_simulator_launcher/releases/download/v0.2.0/golf_simulator_launcher-macos-arm64.tar.gz"
      sha256 "f04d8ea15a7e6dd42fc034ccf1ab43dca177f0ae1a909b95e5997e0475f4deed"
    end
    on_intel do
      url "https://github.com/moexx399/golf_simulator_launcher/releases/download/v0.2.0/golf_simulator_launcher-macos-x64.tar.gz"
      sha256 "be78ad88d71701af33f57965b02ef1dcd655ed2ad4857949cdd5daf513836115"
    end
    depends_on "cliclick"
  end

  on_linux do
    on_intel do
      url "https://github.com/moexx399/golf_simulator_launcher/releases/download/v0.2.0/golf_simulator_launcher-linux-x64.tar.gz"
      sha256 "295a33ab0e1a1e88e0195d2f92aba0b9a9cb413d8ebf6174f43e0da36c73f123"
    end
    depends_on "imagemagick"
    depends_on "xdotool"
    depends_on "xwininfo"
  end

  # A prebuilt bundle: its files are all where it expects them.
  skip_clean "libexec"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"golf_simulator_launcher"
  end

  def caveats
    <<~EOS
      Your launcher.json and launcher.log are kept in your user data folder:
        #{OS.mac? ? "~/Library/Application Support/golf_simulator_launcher" : "~/.local/share/golf_simulator_launcher"}
      The simulators in the sample config are Windows programs and need Wine or similar.
      Try it without starting anything: golf_simulator_launcher --windowed --dry-run
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/golf_simulator_launcher --version")
  end
end
