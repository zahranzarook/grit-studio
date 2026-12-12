#!/usr/bin/env bash
GRITENCODE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export GRITENCODE_ROOT
fe_say() { printf '[gritencode] %s\n' "$*"; }
fe_window_claim() {
  if [ -z "${GRITENCODE_WINDOW_CLAIM:-}" ]; then
    GRITENCODE_WINDOW_CLAIM="$(od -An -N24 -tx1 /dev/urandom | tr -d ' \n')"
    export GRITENCODE_WINDOW_CLAIM
  fi
}
fe_window_link() {
  if [ -t 1 ]; then
    fe_say "open the window: $1/#claim=$GRITENCODE_WINDOW_CLAIM (the link works once per engine start; keep it to yourself)"
  else
    fe_say "the window's link is printed only to a terminal; run this from one to get it"
  fi
}
fe_die() { printf '[gritencode] error: %s\n' "$*" >&2; exit 1; }
fe_os() {
  case "$(uname -s 2>/dev/null)" in
    Darwin) echo macos ;;
    Linux) echo linux ;;
    MINGW*|MSYS*|CYGWIN*) echo windows ;;
    *) echo unknown ;;
  esac
}
fe_python() {
  local c
  for c in python3.14 python3.13 python3.12 python3; do
    if command -v "$c" >/dev/null 2>&1 && "$c" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 12) else 1)' 2>/dev/null; then
      echo "$c"
      return 0
    fi
  done
  return 1
}
fe_venv() {
  [ -f "$GRITENCODE_ROOT/backend/venv/bin/activate" ] || fe_die "engine venv missing, run ./gritencode install"
  # shellcheck disable=SC1091
  source "$GRITENCODE_ROOT/backend/venv/bin/activate"
}
fe_target_triple() {
  if [ -n "${GRITENCODE_TARGET:-}" ]; then echo "$GRITENCODE_TARGET"; return 0; fi
  command -v rustc >/dev/null 2>&1 || return 1
  rustc -vV | awk '/^host:/ {print $2}'
}
fe_exe() { [ "$(fe_os)" = windows ] && echo ".exe" || echo ""; }
fe_rust_env() {
  [ -d "$HOME/.cargo/bin" ] && PATH="$HOME/.cargo/bin:$PATH"
  export PATH
  unset RUSTC RUSTC_WORKSPACE_WRAPPER RUSTFLAGS CARGO_ENCODED_RUSTFLAGS CARGO_BUILD_RUSTFLAGS CARGO_BUILD_TARGET CARGO_TARGET_DIR CARGO_BUILD_TARGET_DIR CARGO_BUILD_RUSTC
  export RUSTC_WRAPPER="" CARGO_BUILD_RUSTC_WRAPPER=""
  if command -v rustup >/dev/null 2>&1 && rustup toolchain list 2>/dev/null | grep -q '^stable'; then
    export RUSTUP_TOOLCHAIN="${GRITENCODE_RUST_TOOLCHAIN:-stable}"
  fi
}
fe_rust_fresh() {
  local dir="$GRITENCODE_ROOT/$1" target now
  target="$dir/target"
  now="$(rustc -vV 2>/dev/null | tr '\n' ' ')"
  if [ -d "$target/release" ] && [ "$(cat "$target/.gritencode-rustc" 2>/dev/null)" != "$now" ]; then
    fe_say "the Rust compiler differs from the one that built $1/target; cleaning it"
    ( cd "$dir" && cargo clean )
  fi
  mkdir -p "$target"
  printf '%s' "$now" > "$target/.gritencode-rustc"
}
