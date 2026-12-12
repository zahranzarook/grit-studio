#!/usr/bin/env bash
GRITVECTOR_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export GRITVECTOR_ROOT
fp_say() { printf '[gritvector] %s\n' "$*"; }
fp_die() { printf '[gritvector] error: %s\n' "$*" >&2; exit 1; }
fp_os() {
  case "$(uname -s 2>/dev/null)" in
    Darwin) echo macos ;;
    Linux) echo linux ;;
    MINGW*|MSYS*|CYGWIN*) echo windows ;;
    *) echo unknown ;;
  esac
}
fp_python() {
  local c
  for c in python3.14 python3.13 python3.12 python3 python; do
    if command -v "$c" >/dev/null 2>&1 && "$c" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 12) else 1)' 2>/dev/null; then
      echo "$c"
      return 0
    fi
  done
  return 1
}
fp_venv() {
  if [ -f "$GRITVECTOR_ROOT/backend/venv/bin/activate" ]; then
    source "$GRITVECTOR_ROOT/backend/venv/bin/activate"
  elif [ -f "$GRITVECTOR_ROOT/backend/venv/Scripts/activate" ]; then
    source "$GRITVECTOR_ROOT/backend/venv/Scripts/activate"
  else
    fp_die "engine venv missing, run ./gritvector install"
  fi
}
fp_target_triple() {
  if [ -n "${GRITVECTOR_TARGET:-}" ]; then echo "$GRITVECTOR_TARGET"; return 0; fi
  command -v rustc >/dev/null 2>&1 || return 1
  rustc -vV | awk '/^host:/ {print $2}'
}
fp_exe() { [ "$(fp_os)" = windows ] && echo ".exe" || echo ""; }
fp_rust_env() {
  [ -d "$HOME/.cargo/bin" ] && PATH="$HOME/.cargo/bin:$PATH"
  export PATH
  unset RUSTC RUSTC_WORKSPACE_WRAPPER RUSTFLAGS CARGO_ENCODED_RUSTFLAGS CARGO_BUILD_RUSTFLAGS CARGO_BUILD_TARGET CARGO_TARGET_DIR CARGO_BUILD_TARGET_DIR CARGO_BUILD_RUSTC
  export RUSTC_WRAPPER="" CARGO_BUILD_RUSTC_WRAPPER=""
  if command -v rustup >/dev/null 2>&1 && rustup toolchain list 2>/dev/null | grep -q '^stable'; then
    export RUSTUP_TOOLCHAIN="${GRITVECTOR_RUST_TOOLCHAIN:-stable}"
  fi
}
fp_rust_fresh() {
  local target="$GRITVECTOR_ROOT/src-tauri/target" now
  now="$(rustc -vV 2>/dev/null | tr '\n' ' ')"
  if [ -d "$target/release" ] && [ "$(cat "$target/.gritvector-rustc" 2>/dev/null)" != "$now" ]; then
    fp_say "the Rust compiler differs from the one that built src-tauri/target; cleaning it"
    ( cd "$GRITVECTOR_ROOT/src-tauri" && cargo clean )
  fi
  mkdir -p "$target"
  printf '%s' "$now" > "$target/.gritvector-rustc"
}
