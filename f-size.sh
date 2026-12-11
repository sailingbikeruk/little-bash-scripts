#!/usr/bin/env bash
path="${1:?Usage: $0 <path>}"
interval="${2:-60}"   # seconds, default 1 min

trap 'echo; echo "Stopped."; exit 0' INT

while true; do
  echo "=== $(date '+%Y-%m-%d %H:%M:%S') ==="
  du -sh "$path"
  sleep "$interval"
done
