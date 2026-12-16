#!/bin/sh
set -eu
case "${1:-}" in
  codex) model=gpt-6.3-astra ;;
  opencode) model=openai/gpt-6.3-astra ;;
  *) echo "Usage: $0 {codex|opencode} [options...]" >&2; exit 2 ;;
esac
client=$1
shift
exec "$client" --model "$model" "$@"
