#!/bin/sh
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Enlace installer, https://github.com/JumperLuko/Enlace
#
#   curl -fsSL https://raw.githubusercontent.com/JumperLuko/Enlace/main/install.sh | sh
#
# Downloads the package for this system (pacman, apt, dnf, zypper, yum or
# rpm-ostree), checks its SHA256 and the signature of the release, and installs
# it with the package manager. Run it again to update. "| sh -s -- uninstall"
# removes Enlace, "uninstall --purge" also its networks and keys.
#
# Enlace and Elo can be on the same PC, and do not touch each other. Enlace 2
# takes the place of Enlace 1, and begins from zero: it is another network.
#
#   ENLACE_VERSION=2.0.0   that version instead of the newest one
#   ENLACE_SERVER=1        only the service and its menus in the terminal, on
#                          with the PC and without anything of a desktop. It is
#                          chosen by itself when the PC has no desktop; 0 says no
#   ENLACE_NO_START=1      do not open Enlace at the end
#   ENLACE_URL=...         another folder with the files of a release
set -eu
KEY='MCowBQYDK2VwAyEAQ1mL+VW5jvV6xk9jzXrC0fGpKU75CaSX/YiwhNnGD5o='
main() {
  has() { command -v "$1" >/dev/null 2>&1; }
  say() { printf '%s\n' "enlace: $*"; }
  die() { printf '%s\n' "enlace: $*" >&2; exit 1; }
  root() {
    if [ "$(id -u)" = 0 ]; then "$@"
    elif has sudo && { sudo -n true 2>/dev/null || (: </dev/tty) 2>/dev/null; }; then sudo "$@"
    elif has pkexec; then pkexec "$@"
    else die "this needs root: install sudo or run as root"; fi
  }
  [ "$(uname -s)" = Linux ] || die "Enlace runs only on Linux, for now"
  if has pacman; then kind=arch
  elif has apt-get && has dpkg; then kind=deb
  elif has rpm-ostree && [ -e /run/ostree-booted ]; then kind=ostree
  elif has dnf || has zypper || has yum; then kind=rpm
  else die "no pacman, apt, dnf, zypper or yum here. See how to build it at https://github.com/JumperLuko/Enlace"; fi

  installed() {
    case $kind in
      arch) pacman -Qq "$1" ;;
      deb) dpkg -s "$1" | grep -q '^Status: .* installed$' ;;
      *) rpm -q "$1" ;;
    esac >/dev/null 2>&1
  }

  if [ "${1-}" = uninstall ]; then
    ! has pkill || pkill -x enlace || :
    pkg=enlace-vpn; ! installed enlace-server || pkg=enlace-server
    case $kind in
      arch) root pacman -R --noconfirm $pkg ;;
      deb) root apt-get remove -y $pkg ;;
      ostree) root rpm-ostree uninstall $pkg ;;
      rpm) if has dnf; then root dnf remove -y $pkg; elif has zypper; then root zypper --non-interactive remove $pkg; else root yum remove -y $pkg; fi ;;
    esac
    if [ "${2-}" = --purge ]; then root rm -rf /var/lib/private/enlace /var/lib/enlace /etc/enlace; say "removed, with its networks and keys"
    else say "removed. Its networks and keys are still in /var/lib/private/enlace"; fi
    return
  fi
  [ $# = 0 ] || die "unknown option $1"

  [ "$(uname -m)" = x86_64 ] || die "the packages are for x86_64. See how to build it at https://github.com/JumperLuko/Enlace"
  [ -d /run/systemd/system ] || say "warning: systemd is not running here, and Enlace needs it"
  has curl || die "curl is missing"
  v=${ENLACE_VERSION:-}; v=${v#v}
  site=https://raw.githubusercontent.com/JumperLuko/Enlace/updates
  case $v in
    '') url=$site/latest ;;
    *[!0-9.]*) die "invalid version" ;;
    *) url=$site/v$v ;;
  esac
  url=${ENLACE_URL:-$url}
  tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT; chmod 755 "$tmp"
  curl -fsSL -o "$tmp/SHA256SUMS" "$url/SHA256SUMS" -o "$tmp/SHA256SUMS.sig" "$url/SHA256SUMS.sig" || die "no answer from $url"
  # OpenSSL 1 cannot check this kind of signature; the SHA256 is always checked
  case $(openssl version 2>/dev/null) in
    "OpenSSL "[3-9]*)
      printf -- '-----BEGIN PUBLIC KEY-----\n%s\n-----END PUBLIC KEY-----\n' "$KEY" >"$tmp/key"
      openssl pkeyutl -verify -pubin -inkey "$tmp/key" -rawin -in "$tmp/SHA256SUMS" -sigfile "$tmp/SHA256SUMS.sig" >/dev/null 2>&1 || die "the signature of the release is not valid, nothing was installed"
      say "signature of the release checked" ;;
  esac
  pkg=enlace-vpn
  desktop() { [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ] || ls /usr/share/wayland-sessions/*.desktop /usr/share/xsessions/*.desktop 2>/dev/null | grep -q .; }
  case ${ENLACE_SERVER:-} in
    0) ;;
    ?*) pkg=enlace-server ;;
    *) if installed enlace-server; then pkg=enlace-server
       elif ! desktop; then
         if installed enlace-vpn; then say "this PC has no desktop. ENLACE_SERVER=1 installs the light version, for a server"
         else pkg=enlace-server; say "no desktop here, so this is the version for a server. ENLACE_SERVER=0 installs the one with the window"; fi
       fi ;;
  esac
  case $kind in arch) p="$pkg-.*-x86_64\.pkg\.tar\.zst" ;; deb) p="${pkg}_.*_amd64\.deb" ;; *) p="$pkg-.*\.x86_64\.rpm" ;; esac
  f=$(sed -n 's/^[0-9a-f]*  //p' "$tmp/SHA256SUMS" | grep -x "$p" | head -n 1) || die "the release has no package for this system"
  case $f in */*) die "strange file name" ;; esac
  # latest only contains the signed manifest. Download from the immutable
  # version directory, even if the next update lands in the meantime.
  if [ -z "${ENLACE_URL:-}$v" ]; then
    version=$(echo "$f" | sed -n 's/^enlace-[a-z]*[-_]\([0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\)-.*/\1/p')
    [ -n "$version" ] || die "invalid version in package name"
    url=$site/v$version
  fi
  say "downloading $f"
  curl -fsSL -o "$tmp/$f" "$url/$f" || die "could not download $f"
  (cd "$tmp" && grep -F "  $f" SHA256SUMS | sha256sum -c - >/dev/null 2>&1) || die "$f does not match its SHA256, nothing was installed"
  chmod 644 "$tmp/$f"
  # Up to 1.8.0 the programs of Enlace had the names of the ones of Elo
  one=; if grep -qs '^Description=Enlace' /usr/lib/systemd/system/elo.service; then
    one=1; say "Enlace 2 is another network, and begins from zero: make your networks again, and invite your friends again"
    ! has pkill || pkill -x "elo|elo-window" || :
    old=${XDG_CONFIG_HOME:-$HOME/.config}/autostart/elo.desktop
    if grep -qs '^Name=Enlace' "$old"; then sed 's|^Exec=.*|Exec="/usr/bin/enlace" --tray|; s|^Icon=.*|Icon=enlace-vpn|' "$old" >"${old%elo.desktop}enlace.desktop" && rm "$old"; fi
  fi
  # the version with the window and the one without it have the same files, so
  # the other one goes first. The state in /var/lib stays. apt does this by itself
  for old in enlace-vpn enlace-server; do
    [ $old != $pkg ] && installed $old || continue
    say "taking the place of $old"
    case $kind in
      arch) root pacman -R --noconfirm $old ;;
      ostree) root rpm-ostree uninstall $old ;;
      rpm) root rpm -e $old ;;
    esac
  done
  case $kind in
    arch) root pacman -U --noconfirm "$tmp/$f" ;;
    deb) root apt-get install -y "$tmp/$f" ;;
    ostree) root rpm-ostree install -y "$tmp/$f"; say "installed. Restart the PC to use it"; return ;;
    rpm)
      if has dnf; then root dnf install -y "$tmp/$f"
      elif has zypper; then root zypper --non-interactive install --allow-unsigned-rpm "$tmp/$f"
      else root yum install -y "$tmp/$f"; fi ;;
  esac
  if [ $pkg = enlace-server ]; then
    say "installed, and on. It starts with the PC and does not turn off by itself. Now run: enlace-cli"
  elif [ -n "${ENLACE_NO_START:-}" ] || [ "$(id -u)" = 0 ] || [ -z "${WAYLAND_DISPLAY:-}${DISPLAY:-}" ]; then
    say "installed. Open Enlace from the menu of applications"
  else
    if [ -z "$one" ] && pkill -x enlace 2>/dev/null; then sleep 1; fi
    setsid enlace >/dev/null 2>&1 </dev/null &
    say "installed. Enlace is open, look for the knot next to the clock"
  fi
}
main "$@"
