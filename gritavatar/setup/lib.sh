#!/usr/bin/env bash
GRITAVATAR_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GRITAVATAR_WINDOW_PORT=6320
GRITAVATAR_PREVIEW_PORT=6321
GRITAVATAR_PORT="${GRITAVATAR_PORT:-8420}"
export GRITAVATAR_ROOT GRITAVATAR_PORT
app_say() { printf '[gritavatar] %s\n' "$*"; }
app_die() { printf '[gritavatar] error: %s\n' "$*" >&2; exit 1; }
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
  local act="$GRITAVATAR_ROOT/backend/venv/bin/activate"
  [ -f "$act" ] || act="$GRITAVATAR_ROOT/backend/venv/Scripts/activate"
  [ -f "$act" ] || app_die "backend venv missing, run ./gritavatar install"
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
  sed -n "s/^export const VERSION = '\(.*\)';$/\1/p" "$GRITAVATAR_ROOT/frontend/src/version.ts" 2>/dev/null
}
app_rust_env() {
  [ -d "$HOME/.cargo/bin" ] && PATH="$HOME/.cargo/bin:$PATH"
  export PATH
  unset RUSTC RUSTC_WORKSPACE_WRAPPER RUSTFLAGS CARGO_ENCODED_RUSTFLAGS CARGO_BUILD_RUSTFLAGS CARGO_BUILD_TARGET CARGO_TARGET_DIR CARGO_BUILD_TARGET_DIR CARGO_BUILD_RUSTC
  export RUSTC_WRAPPER="" CARGO_BUILD_RUSTC_WRAPPER=""
  if [ -n "${GRITAVATAR_RUST_TOOLCHAIN:-}" ]; then export RUSTUP_TOOLCHAIN="$GRITAVATAR_RUST_TOOLCHAIN"; fi
  if [ -n "${GRITAVATAR_CARGO_TARGET_DIR:-}" ]; then export CARGO_TARGET_DIR="$GRITAVATAR_CARGO_TARGET_DIR"; fi
}
app_port_busy() { (exec 3<>"/dev/tcp/127.0.0.1/$1") 2>/dev/null; }
app_engine_port_clash() {
  case "$GRITAVATAR_PORT" in
    ''|0*|*[!0-9]*) echo "GRITAVATAR_PORT is \"$GRITAVATAR_PORT\", which is not a port number. Unset GRITAVATAR_PORT to use 8420, or set it to a free port from 1024 to 65535." ;;
    *)
      if [ "$GRITAVATAR_PORT" -lt 1024 ] || [ "$GRITAVATAR_PORT" -gt 65535 ]; then
        echo "GRITAVATAR_PORT is $GRITAVATAR_PORT, outside 1024 to 65535. Unset GRITAVATAR_PORT to use 8420, or set it to a free port in that range."
      elif [ "$GRITAVATAR_PORT" = "$GRITAVATAR_WINDOW_PORT" ] || [ "$GRITAVATAR_PORT" = "$GRITAVATAR_PREVIEW_PORT" ]; then
        echo "GRITAVATAR_PORT is $GRITAVATAR_PORT, a port the window takes ($GRITAVATAR_WINDOW_PORT for the window, $GRITAVATAR_PREVIEW_PORT for its preview), so the window would send its engine requests to itself. Unset GRITAVATAR_PORT to use 8420, or set it to another free port."
      fi ;;
  esac
}
app_engine_port_ok() {
  local clash
  clash="$(app_engine_port_clash)"
  [ -z "$clash" ] || app_die "$clash"
}
app_port_free() {
  app_port_busy "$1" || return 0
  case "$1" in
    "$GRITAVATAR_PORT") app_die "port $1, the engine's, is taken by another program, perhaps GritAvatar started earlier. Stop that program, or set GRITAVATAR_PORT to a free port." ;;
    *) app_die "port $1, the window's, is taken by another program, perhaps GritAvatar started earlier. Stop that program, then start again; ./gritavatar doctor lists the three ports." ;;
  esac
}
