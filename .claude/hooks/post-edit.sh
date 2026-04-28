#!/bin/bash
# Hook: PostToolUse (Write|Edit) — Auto-format with prettier if available

FILE="$1"

if [[ "$FILE" =~ \.(html|css|js|jsx|tsx|ts|json|md)$ ]]; then
  if command -v prettier &> /dev/null; then
    prettier --write "$FILE" 2>/dev/null
  fi
fi

exit 0
