#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
export GRITMEMORY_NO_SETUP_OFFER=1

close_window() {
  echo
  printf 'Press Enter to close. '
  read -r _ || true
}
trap close_window EXIT

echo "Installing gritmemory"
echo

if [ -d cli ] && [ -d core ] && [ ! -x target/release/gritmemory-cli ]; then
  echo "First, building gritmemory. This takes a few minutes and only happens once."
  echo
  ./gritmemory_oc_install || {
    echo
    echo "The build did not finish. The messages above say what is missing; install it, then double-click this file again."
    exit 1
  }
fi

./gritmemory setup
