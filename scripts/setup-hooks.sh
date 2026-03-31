#!/usr/bin/env bash
set -euo pipefail

HOOK=.git/hooks/pre-commit

cat > "$HOOK" <<'HOOK_CONTENT'
#!/usr/bin/env bash
npm run lint
HOOK_CONTENT

chmod +x "$HOOK"
echo "Pre-commit hook installed."
