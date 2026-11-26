#!/bin/bash
# Publishes the site and opens it as soon as GitHub Pages has rebuilt it.
# Usage: ./publish.sh "What you changed"
set -euo pipefail
cd "$(dirname "$0")"

REPO="CoolSubash/CoolSubash.github.io"
SITE="https://coolsubash.github.io"
MESSAGE="${1:-Update site}"

git add -A
if git diff --cached --quiet; then
  echo "Nothing changed, nothing to publish."
  exit 0
fi
git commit -q -m "$MESSAGE"
git push -q
COMMIT=$(git rev-parse HEAD)
echo "Pushed. Waiting for GitHub Pages to rebuild..."

for _ in $(seq 1 60); do
  read -r status built_commit < <(gh api "repos/$REPO/pages/builds/latest" \
    --jq '"\(.status) \(.commit)"' 2>/dev/null || echo "pending none")
  if [ "$built_commit" = "$COMMIT" ] && [ "$status" = "built" ]; then
    # The ?v= part skips any copy your browser cached, so you see the new version now.
    URL="$SITE/?v=$(date +%s)"
    echo "Live: $URL"
    open "$URL"
    exit 0
  fi
  if [ "$built_commit" = "$COMMIT" ] && [ "$status" = "errored" ]; then
    echo "The build failed. See https://github.com/$REPO/actions" >&2
    exit 1
  fi
  sleep 5
done
echo "Still building after 5 minutes. Check https://github.com/$REPO/actions" >&2
exit 1
