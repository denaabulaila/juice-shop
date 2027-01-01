#!/usr/bin/env bash
# Run OWASP Juice Shop on this machine only
# Tool: docker | Chapter: 19
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file is needed.
#   bash juice-shop.sh             run the exercise
#   bash juice-shop.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
if [ -t 1 ]; then B=$'\e[1;36m'; Y=$'\e[33m'; R=$'\e[31m'; N=$'\e[0m'; else B=; Y=; R=; N=; fi

banner() {
  printf '%s\n' "$B============================================================" \
    "  Ethical Hacking Diploma  |  Author: Dena Abu Laila" \
    "  Chapter $1: $2" \
    "============================================================$N"
}
note() { printf '%s\n' "${Y}[*] $*$N" >&2; }
die()  { printf '%s\n' "${R}[!] $*$N" >&2; exit 1; }
show() {    # print a command the student can copy, then run it
  local a line=
  for a in "$@"; do
    case "$a" in as_root) a=sudo ;; ''|*[!A-Za-z0-9_./:=,@%+-]*) a="'$a'" ;; esac
    line+=" $a"
  done
  printf '\n%s$%s%s\n' "$B" "$line" "$N" >&2; "$@"
}
as_root() { if [ "$(id -u)" = 0 ]; then "$@"; else sudo "$@"; fi; }
need() { command -v "$1" >/dev/null 2>&1 || die "$1 is not installed. Run: sudo apt install ${2:-$1}"; }
confirm() {
  local a=; printf '%s' "${Y}[?] $* Type yes: $N" >&2; read -r a || true
  [ "$a" = yes ] || die "Cancelled."
}

banner 19 "Run OWASP Juice Shop on this machine only"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: docker.io docker-cli. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install docker.io docker-cli; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac

# ---------- exercise ----------
need docker docker.io
note "First run downloads the official image bkimminich/juice-shop (several hundred MB)."
confirm "Start Juice Shop on http://127.0.0.1:3000 ?"
note "Stop it with Ctrl+C."
show as_root docker run --rm -p 127.0.0.1:3000:3000 bkimminich/juice-shop
