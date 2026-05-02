#!/usr/bin/env bash
# protect-files.sh
#
# PreToolUse hook that blocks edits to sensitive or generated files,
# even when Claude is in acceptEdits or auto mode. Permission rules in
# settings.json are the primary defense; this is belt-and-suspenders
# for files that should NEVER be touched by an automated agent.
#
# Exit 2 = block the edit and feed the message back to Claude.

set -u

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

if [ -z "$FILE_PATH" ]; then
  exit 0
fi

# Patterns that are NEVER editable by Claude.
# Add anything secret, generated, or governed by an external process.
PROTECTED_PATTERNS=(
  ".env"
  "secrets/"
  ".git/"
  "prisma/migrations/"
  "node_modules/"
  "pnpm-lock.yaml"
  "package-lock.json"
  "yarn.lock"
)

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == *"$pattern"* ]]; then
    echo "Blocked: '$FILE_PATH' matches protected pattern '$pattern'." >&2
    echo "If you genuinely need to change this file, ask the human to do it." >&2
    exit 2
  fi
done

exit 0
