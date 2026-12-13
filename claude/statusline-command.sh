#!/bin/sh
input=$(cat)
model=$(echo "$input" | jq -r '.model.display_name // "Claude"')
cwd=$(echo "$input" | jq -r '.cwd // ""')
short_cwd=$(echo "$cwd" | sed "s|^$HOME|~|")

branch=$(git -C "$cwd" branch --show-current 2>/dev/null)
dirty=$(git -C "$cwd" status --porcelain 2>/dev/null)

if [ -n "$branch" ]; then
  if [ -n "$dirty" ]; then
    git_part="[* $branch]"
  else
    git_part="[$branch]"
  fi
  printf '[%s] %s:%s/' "$model" "$git_part" "$short_cwd"
else
  printf '[%s] %s/' "$model" "$short_cwd"
fi
