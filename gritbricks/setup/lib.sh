#!/usr/bin/env bash
GRITBRICKS_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GRITBRICKS_WINDOW_PORT=5410
GRITBRICKS_PREVIEW_PORT=5411
GRITBRICKS_PORT="${GRITBRICKS_PORT:-8410}"
export GRITBRICKS_ROOT GRITBRICKS_PORT
app_say() { printf '[gritbricks] %s\n' "$*"; }
app_die() { printf '[gritbricks] error: %s\n' "$*" >&2; exit 1; }
app_os() {
  case "$(uname -s 2>/dev/null)" in
    Darwin) echo macos ;;
    Linux) echo linux ;;
    MINGW*|MSYS*|CYGWIN*|*_NT-*) echo windows ;;
    *) echo unknown ;;
  esac
}
app_python() {
  local c
  for c in python3.14 python3.13 python3.12 python3 python; do
    if command -v "$c" >/dev/null 2>&1 && "$c" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 12) else 1)' 2>/dev/null; then
      echo "$c"
      return 0
    fi
  done
  return 1
}
app_venv() {
  local act="$GRITBRICKS_ROOT/backend/venv/bin/activate"
  [ -f "$act" ] || act="$GRITBRICKS_ROOT/backend/venv/Scripts/activate"
  [ -f "$act" ] || app_die "backend venv missing, run ./gritbricks install"
  source "$act"
}
app_node_ok() {
  command -v node >/dev/null 2>&1 && node -e 'const [a, b] = process.versions.node.split(".").map(Number); process.exit(a > 22 || (a === 22 && b >= 12) ? 0 : 1)'
}
app_native_path() {
  if [ "$(app_os)" = windows ] && command -v cygpath >/dev/null 2>&1; then cygpath -w "$1"; else printf '%s\n' "$1"; fi
}
app_exe() { [ "$(app_os)" = windows ] && echo ".exe" || echo ""; }
app_version() {
  sed -n "s/^export const VERSION = '\(.*\)';$/\1/p" "$GRITBRICKS_ROOT/frontend/src/version.ts" 2>/dev/null
}
app_rust_env() {
  [ -d "$HOME/.cargo/bin" ] && PATH="$HOME/.cargo/bin:$PATH"
  export PATH
  unset RUSTC RUSTC_WORKSPACE_WRAPPER RUSTFLAGS CARGO_ENCODED_RUSTFLAGS CARGO_BUILD_RUSTFLAGS CARGO_BUILD_TARGET CARGO_TARGET_DIR CARGO_BUILD_TARGET_DIR CARGO_BUILD_RUSTC
  export RUSTC_WRAPPER="" CARGO_BUILD_RUSTC_WRAPPER=""
  [ -z "${GRITBRICKS_CARGO_TARGET_DIR:-}" ] || export CARGO_TARGET_DIR="$GRITBRICKS_CARGO_TARGET_DIR"
  if [ -n "${GRITBRICKS_RUST_TOOLCHAIN:-}" ]; then export RUSTUP_TOOLCHAIN="$GRITBRICKS_RUST_TOOLCHAIN"; fi
}
app_port_busy() { (exec 3<>"/dev/tcp/127.0.0.1/$1") 2>/dev/null; }
