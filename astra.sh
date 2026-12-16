#!/bin/sh
set -eu
case "${1:-}" in
  codex) shift; exec codex --model gpt-6.3-astra -c model_reasoning_effort=medium "$@" ;;
  opencode) shift; exec opencode --agent astra "$@" ;;
  *) echo "Usage: $0 {codex|opencode} [options...]" >&2; exit 2 ;;
esac
