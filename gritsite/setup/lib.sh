#!/usr/bin/env bash
GRITSITE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GRITSITE_PYTHON="$GRITSITE_ROOT/backend/venv/bin/python"
if [ ! -x "$GRITSITE_PYTHON" ]; then
  GRITSITE_PYTHON="${GRITSITE_PYTHON_BIN:-python3}"
fi
GRITSITE_CARGO="$(command -v cargo || true)"
if [ -z "$GRITSITE_CARGO" ] && [ -x "$HOME/.cargo/bin/cargo" ]; then
  GRITSITE_CARGO="$HOME/.cargo/bin/cargo"
fi
export GRITSITE_ROOT GRITSITE_PYTHON GRITSITE_CARGO
fw_say() { printf '[gritsite] %s\n' "$*"; }
fw_require() { command -v "$1" >/dev/null 2>&1 || { fw_say "missing $1" >&2; exit 1; }; }
