#!/usr/bin/env bash
# format-on-save.sh
#
# Runs after Claude edits or writes a file. Formats with Prettier if the
# file matches a known extension. Silent on success; non-zero exits do
# NOT block the edit (PostToolUse can't undo what already happened) but
# the warning text helps Claude see what went wrong.

set -u

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Bail if no file path or file no longer exists
if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

# Only format languages Prettier handles in this project
case "$FILE_PATH" in
  *.ts|*.tsx|*.js|*.jsx|*.json|*.md|*.yml|*.yaml|*.css|*.html)
    if command -v npx >/dev/null 2>&1; then
      # --log-level warn keeps output quiet on success
      npx --no-install prettier --write --log-level warn "$FILE_PATH" 2>&1 \
        | head -20 >&2 || true
    fi
    ;;
esac

exit 0
