#!/usr/bin/env bash
hook_input=$(cat)
[ "$(jq -r .stop_hook_active <<<"$hook_input")" = true ] && exit 0

cd "$CLAUDE_PROJECT_DIR" || exit 0
state_dir=.claude/consistency-review
review="$state_dir/review.md"
[ -d "$state_dir" ] || exit 0

exec 9>"$state_dir/lock"
flock -n 9 || exit 0   # review still running: do not wait, deliver it at a later Stop
[ -s "$review" ] || exit 0

jq -n --rawfile review_text "$review" \
  '{decision: "block", reason: ("A consistency reviewer checked your recent edits. Apply the fixes you agree with:\n\n" + $review_text)}'
mv "$review" "$state_dir/review.applied.md"
