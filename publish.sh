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
  # The "pages build and deployment" run for this commit is what publishes the site.
  read -r status conclusion < <(gh run list -R "$REPO" --commit "$COMMIT" -L 1 \
    --json status,conclusion --jq '.[0] | "\(.status) \(.conclusion)"' 2>/dev/null || echo "pending none")
  if [ "$status" = "completed" ] && [ "$conclusion" = "success" ]; then
    # The ?v= part skips any copy your browser cached, so you see the new version now.
    URL="$SITE/?v=$(date +%s)"
    echo "Live: $URL"
    open "$URL"
    exit 0
  fi
  if [ "$status" = "completed" ]; then
    echo "The build failed ($conclusion). See https://github.com/$REPO/actions" >&2
    exit 1
  fi
  sleep 5
done
echo "Still building after 5 minutes. Check https://github.com/$REPO/actions" >&2
exit 1
