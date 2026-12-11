#!/usr/bin/env bash
input=$(cat)
model=$(printf '%s' "$input" | jq -r '.model.display_name // empty')
used=$(printf '%s' "$input" | jq -r '.context_window.used_percentage // empty')
out="$model"
[ -n "$used" ] && out="$out | ctx $(printf '%.0f' "$used")%"
printf '%s\n' "$out"
