#!/usr/bin/env bash
GRITLAYOUT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export GRITLAYOUT_ROOT
fd_say() { printf '[gritlayout] %s\n' "$*"; }
fd_die() { printf '[gritlayout] error: %s\n' "$*" >&2; exit 1; }
fd_os() {
  case "$(uname -s 2>/dev/null)" in
    Darwin) echo macos ;;
    Linux) echo linux ;;
    MINGW*|MSYS*|CYGWIN*) echo windows ;;
    *) echo unknown ;;
  esac
}
fd_python() {
  local c
  for c in python3.14 python3.13 python3.12 python3; do
    if command -v "$c" >/dev/null 2>&1 && "$c" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 12) else 1)' 2>/dev/null; then
      echo "$c"
      return 0
    fi
  done
  return 1
}
fd_venv() {
  [ -f "$GRITLAYOUT_ROOT/backend/venv/bin/activate" ] || fd_die "engine venv missing, run ./gritlayout install"
  # shellcheck disable=SC1091
  source "$GRITLAYOUT_ROOT/backend/venv/bin/activate"
}
fd_target_triple() {
  if [ -n "${GRITLAYOUT_TARGET:-}" ]; then echo "$GRITLAYOUT_TARGET"; return 0; fi
  command -v rustc >/dev/null 2>&1 || return 1
  rustc -vV | awk '/^host:/ {print $2}'
}
fd_exe() { [ "$(fd_os)" = windows ] && echo ".exe" || echo ""; }
fd_core() {
  local exe
  exe="$(fd_exe)"
  if [ -n "${GRITLAYOUT_CORE:-}" ] && [ -x "$GRITLAYOUT_CORE" ]; then echo "$GRITLAYOUT_CORE"; return 0; fi
  for p in "$GRITLAYOUT_ROOT/native/target/release/gritlayout-core$exe" "$GRITLAYOUT_ROOT/native/bin/gritlayout-core$exe"; do
    if [ -x "$p" ]; then echo "$p"; return 0; fi
  done
  return 1
}
