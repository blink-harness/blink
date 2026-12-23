#!/bin/bash
# Installs Blink: the app, its engine and its model. It needs no administrator and
# none of Apple's developer tools. Everything goes into ~/Blink, plus an icon on the
# Desktop. Running it again repairs or updates Blink and keeps chats and settings.
main() {
  set -u
  local from="${BLINK_FROM:-https://github.com/blink-harness/blink/releases}" home="${BLINK_DIR:-$HOME/Blink}" desk="${BLINK_DESKTOP:-$HOME/Desktop}"
  stop() { printf '\nBlink: %s\n' "$*" >&2; exit 1; }
  [ "$(uname -s)" = Darwin ] || stop "this installer is for the Mac."
  [ "$(id -u)" != 0 ] || stop "run this without sudo."
  local v major minor; v=$(/usr/bin/sw_vers -productVersion); major=${v%%.*}; minor=$(echo "$v.0" | cut -d. -f2)
  if [ "$major" -lt 13 ] || { [ "$major" = 13 ] && [ "$minor" -lt 3 ]; }; then stop "it needs macOS 13.3 or newer. This Mac has $v."; fi
  local gb=$(( $(/usr/sbin/sysctl -n hw.memsize) / 1073741824 ))
  [ "$gb" -ge 8 ] || stop "it needs 8 GB of memory. This Mac has $gb GB."
  mkdir -p "$home/Blink Files" 2>/dev/null || stop "cannot write to $home"
  local free; free=$(df -k "$home" | awk 'NR==2{print int($4/1048576)}')
  if [ ! -f "$home/Blink Files/installed.txt" ] && [ "$free" -lt 5 ]; then stop "it needs 5 GB of free space. This Mac has $free GB."; fi
  if [ "$(/usr/sbin/sysctl -n hw.optional.arm64 2>/dev/null)" != 1 ]; then
    echo "Note: this Mac has an Intel chip, so Blink's replies will be slow."
  fi
  echo "Installing Blink in $home"
  local list updater file sha
  list=$(curl -fsSL --retry 3 --connect-timeout 20 "$from/latest/download/latest.txt") || stop "could not reach the download page. Check the internet connection."
  read -r _ _ file _ sha <<< "$(grep '^updater ' <<< "$list")"
  [ -n "${sha:-}" ] || stop "the download page is not complete."
  updater="$home/Blink Files/installing.sh"
  curl -fsSL --retry 3 --connect-timeout 20 -o "$updater" "$from/download/$file" || stop "the download did not finish."
  [ "$(/usr/bin/shasum -a 256 "$updater" | cut -c1-64)" = "$sha" ] || stop "the download is damaged. Try again."
  BLINK_FILES="$home/Blink Files" BLINK_FROM="$from" /bin/sh "$updater" install || exit 1
  # Files with this flag need a developer's certificate. curl never sets it; this is for certainty.
  /usr/bin/xattr -dr com.apple.quarantine "$home" 2>/dev/null

  local icon="$desk/Blink.app"
  if [ -L "$icon" ] || [ ! -e "$icon" ]; then
    ln -sfn "$home/Blink.app" "$icon" 2>/dev/null || { icon="$home/Blink.app"; echo "Terminal may not write to the Desktop, so Blink's icon is in $home."; }
  else icon="$home/Blink.app"; echo "There is already another Blink on the Desktop, so it was left alone. The new one is in $home."; fi
  echo; echo "Blink is installed. Open it with the Blink icon: $icon"
  [ -n "${BLINK_NO_OPEN:-}" ] || /usr/bin/open "$home/Blink.app"
}
main "$@"
