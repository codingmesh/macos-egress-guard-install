#!/bin/bash
# Download and verify the published macOS Egress Guard installer.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
umask 077

usage() { echo "Usage: bash install.sh [--check] [--non-interactive]"; }
for option in "$@"; do
  case "$option" in
    --check|--non-interactive) ;;
    --help|-h) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done

[[ $(uname -s) == Darwin ]] || { echo "macOS is required." >&2; exit 1; }
[[ $EUID != 0 ]] || { echo "Run as a regular user. The installer requests sudo locally." >&2; exit 1; }

tag=v0.1.0
sha256=0902293739c7d65b13d897e4758d91a096e8e79716016ee8139c0ad223d09357
archive="macos-egress-guard-$tag.tar.gz"
url="https://github.com/codingmesh/macos-egress-guard-install/releases/download/$tag/$archive"
work=$(mktemp -d)
trap '/bin/rm -r -- "$work"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
/usr/bin/curl --disable --fail --silent --show-error --location \
  --proto '=https' --proto-redir '=https' --connect-timeout 15 --max-time 120 \
  --output "$work/$archive" "$url"
cd "$work"
printf '%s  %s\n' "$sha256" "$archive" | /usr/bin/shasum -a 256 -c -
/usr/bin/tar -xzf "$archive"
./macos-egress-guard/install.sh "$@"
