#!/usr/bin/env bash
cd "$CLAUDE_PROJECT_DIR" || exit 0
state_dir=.claude/consistency-review
mkdir -p "$state_dir"
touch "$state_dir/pending"

review_prompt="Review the current state of this project for consistency. List each inconsistency with file, location and suggested fix. Output nothing if there are none."

review_until_no_pending_edits() {
  flock -n 9 || return 0
  while [ -e "$state_dir/pending" ]; do
    rm -f "$state_dir/pending"
    agy --agent consistency-reviewer -p "$review_prompt" >"$state_dir/review.tmp" \
      && mv "$state_dir/review.tmp" "$state_dir/review.md"
  done
}

( review_until_no_pending_edits ) 9>"$state_dir/lock" >/dev/null 2>>"$state_dir/log" </dev/null &
disown
exit 0
