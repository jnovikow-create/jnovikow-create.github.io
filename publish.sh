#!/usr/bin/env bash
# Push the developer hub + app-ads.txt to GitHub Pages
# Live: https://jnovikow-create.github.io/
set -euo pipefail
cd "$(dirname "$0")"

USER_NAME="${1:-jnovikow-create}"
REPO="https://github.com/${USER_NAME}/${USER_NAME}.github.io.git"
PAGES="https://${USER_NAME}.github.io/"

if [[ ! -f app-ads.txt ]]; then
  echo "Missing app-ads.txt — aborting so AdMob keep working."
  exit 1
fi

if [[ ! -d .git ]]; then
  git init
  git branch -M main
fi

git add -A
git status

if git diff --cached --quiet; then
  echo "Nothing new to commit."
else
  git commit -m "Update developer hub (Arc Tunes, Kin Score, TapCount, Ultra Beep Test)"
fi

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REPO"
else
  git remote add origin "$REPO"
fi

echo ""
echo "Pushing to $REPO ..."
git push -u origin main

echo ""
echo "Live hub: $PAGES"
echo "  app-ads.txt: ${PAGES}app-ads.txt"
echo "Confirm that URL still returns the Google publisher line before verifying apps in AdMob."
