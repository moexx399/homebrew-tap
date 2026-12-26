#!/bin/bash
# Audits, installs and runs one package from this working copy with Homebrew.
# Meant for CI: it replaces any moexx399/tap that is already tapped.
#   scripts/test_package.sh TOOL VERSION
set -euo pipefail
tool=$1 version=$2
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1 HOMEBREW_NO_ANALYTICS=1 HOMEBREW_NO_ENV_HINTS=1

# installed on GitHub's Linux runners, but not on PATH
command -v brew >/dev/null || eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
brew --version

# brew only audits and installs by name from a tap, so put this working copy there
tap=$(brew --repository)/Library/Taps/moexx399/homebrew-tap
rm -rf "$tap"
mkdir -p "$tap"
cp -R .git Casks Formula "$tap/"

if [ -f "Casks/$tool.rb" ]; then kind=--cask; else kind=--formula; fi
brew trust "$kind" "moexx399/tap/$tool"
if [ "$tool" = vaultui ]; then brew trust --cask moexx399/tap/vaultctx; fi   # its dependency

# Style only warns: an update can't change the lines it complains about, and a new
# rule in Homebrew shouldn't hold back a release.
file=$(ls Casks/"$tool.rb" Formula/"$tool.rb" 2>/dev/null || true)
brew style "$tap/$file" || echo "::warning title=$tool::brew style has complaints about $file"
# The formula's version line repeats the one in its URLs, which brew calls redundant,
# but the updater needs it.
skip=()
if [ "$kind" = --formula ]; then skip=(--except=version); fi
brew audit "$kind" --strict --skip-style ${skip[@]+"${skip[@]}"} "moexx399/tap/$tool"
brew install "$kind" "moexx399/tap/$tool"   # checks the SHA-256

case $tool in
  vaultui) out=$(vaultui -version) ;;
  *) out=$("$tool" version) ;;
esac
echo "$out"
if ! grep -qwF -- "$version" <<<"$out"; then
  echo "::error title=$tool::the installed program isn't version $version"
  exit 1
fi
if [ "$kind" = --formula ]; then brew test "moexx399/tap/$tool"; fi
