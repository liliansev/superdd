#!/usr/bin/env bash
# Installs or updates SuperDD from the latest GitHub release.
#   curl -fsSL https://raw.githubusercontent.com/liliansev/superdd/main/script/install.sh | bash
#   SUPERDD_INSTALL_DIR=…   where the app goes (default: /Applications)
set -euo pipefail

RELEASE="https://github.com/liliansev/superdd/releases/latest/download"

fail() { echo "SuperDD: $1" >&2; exit 1; }

# Everything sits in a function, so that a download cut halfway runs nothing.
main() {
  local folder="${SUPERDD_INSTALL_DIR:-/Applications}"
  local app="$folder/SuperDD.app"

  [[ "$(uname -s)" == "Darwin" ]] || fail "this app only runs on a Mac."
  local version; version="$(sw_vers -productVersion)"
  (( ${version%%.*} >= 26 )) || fail "macOS 26 or later is needed. This Mac runs macOS $version."
  [[ -d "$folder" && -w "$folder" ]] || fail "$folder cannot be written to. Choose another folder with SUPERDD_INSTALL_DIR."
  # Replacing the app while it moves files is not worth the risk.
  if pgrep -qf "^$app/Contents/MacOS/SuperDD"; then fail "quit SuperDD first, then run this command again."; fi

  work="$(mktemp -d)"
  trap 'hdiutil detach -quiet "$work/disk" 2>/dev/null || true; rm -rf "$work" "${incoming:-}"' EXIT

  echo "Downloading SuperDD…"
  curl -fsSL --proto '=https' -o "$work/SuperDD.dmg" "$RELEASE/SuperDD.dmg" || fail "the download failed."
  curl -fsSL --proto '=https' -o "$work/SuperDD.dmg.sha256" "$RELEASE/SuperDD.dmg.sha256" || fail "the download failed."
  (cd "$work" && shasum -a 256 -c SuperDD.dmg.sha256 >/dev/null 2>&1) || fail "the download is damaged. Nothing was installed."

  hdiutil attach -quiet -nobrowse -readonly -mountpoint "$work/disk" "$work/SuperDD.dmg" </dev/null
  incoming="$(mktemp -d "$folder/.superdd.XXXXXX")"
  ditto "$work/disk/SuperDD.app" "$incoming/SuperDD.app"
  codesign --verify --strict "$incoming/SuperDD.app" || fail "the app is damaged. Nothing was installed."

  rm -rf "$app"
  mv "$incoming/SuperDD.app" "$app"
  echo "Installed in $folder."
  [[ -n "${SUPERDD_INSTALL_DIR:-}" ]] || open "$app"
}

main
