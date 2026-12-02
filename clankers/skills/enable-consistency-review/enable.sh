#!/usr/bin/env bash
set -euo pipefail
settings_file="${1:-.claude/settings.json}"

# "$HOME" stays literal in the JSON; the shell running the hook expands it.
review_hooks='{
  "PostToolUse": [{
    "matcher": "Edit|Write|MultiEdit|NotebookEdit",
    "hooks": [{ "type": "command", "command": "$HOME/.claude/hooks/consistency-review.sh" }]
  }],
  "Stop": [{
    "hooks": [{ "type": "command", "command": "$HOME/.claude/hooks/apply-consistency-review.sh", "timeout": 600 }]
  }]
}'

merge_review_hooks='
  def without_review_hooks:
    map(select(all(.hooks[]; .command | contains("consistency-review.sh") | not)));
  .hooks //= {}
  | .hooks.PostToolUse = ((.hooks.PostToolUse // []) | without_review_hooks) + $new.PostToolUse
  | .hooks.Stop = ((.hooks.Stop // []) | without_review_hooks) + $new.Stop'

mkdir -p "$(dirname "$settings_file")"
[ -s "$settings_file" ] || echo '{}' >"$settings_file"
updated=$(jq --argjson new "$review_hooks" "$merge_review_hooks" "$settings_file")
printf '%s\n' "$updated" >"$settings_file"
echo "Consistency review hooks enabled in $settings_file"
