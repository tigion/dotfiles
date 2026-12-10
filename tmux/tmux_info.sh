#!/usr/bin/env bash

cd -- "$(dirname -- "$0")" || exit 1

allow_passthrough=$(tmux show-option -gv allow-passthrough)
allow_passthrough_pane=$(tmux show-option -pv allow-passthrough)
set_clipboard=$(tmux show-option -sv set-clipboard)

passthrough=""
case "$allow_passthrough" in
  "all") passthrough="" ;;
  "on") passthrough="" ;;
esac
case "$allow_passthrough_pane" in
  "all") passthrough="" ;;
  "on") passthrough="" ;;
  *) passthrough="" ;;
esac

clipboard=""
case "$set_clipboard" in
  "on") clipboard="" ;;
  "external") clipboard="" ;;
esac

printf '%s %s\n' "$passthrough" "$clipboard"
