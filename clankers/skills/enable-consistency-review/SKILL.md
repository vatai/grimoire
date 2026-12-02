---
name: enable-consistency-review
description: Enable the agy consistency-reviewer hooks in the current project. Use when the user asks to enable/turn on consistency review (agy consistency-reviewer) for this project.
---

# Enable consistency review

Adds the `PostToolUse` and `Stop` hooks that run `~/.claude/hooks/consistency-review.sh`
and `~/.claude/hooks/apply-consistency-review.sh` to the project's settings.
Running it again is safe: existing consistency-review hook entries are replaced, other hooks are kept.

## Steps

1. Pick the target file: `.claude/settings.local.json` if the user wants it uncommitted/personal,
   otherwise `.claude/settings.json`.
2. Run, from the project root:

   ```bash
   ~/.claude/skills/enable-consistency-review/enable.sh .claude/settings.json
   ```

3. Unless the project is not a git repository, ensure `.claude/consistency-review/` is in `.gitignore`.
4. Tell the user the hooks take effect after restarting Claude Code (or opening `/hooks`).
