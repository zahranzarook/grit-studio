#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
echo "Installing GritCode. This can take a few minutes."
echo
if ./gritcode_oc_install; then
  echo
  printf "GritCode is installed. Start it now? [Y/n] "
  read -r answer
  case "${answer:-y}" in
    [Yy]*) ./gritcode ;;
    *) echo "Start it any time with ./gritcode in this folder." ;;
  esac
else
  echo
  echo "The install stopped. Read the message above, fix it, and run this file again."
fi
echo
printf "Press Enter to close this window. "
read -r _
