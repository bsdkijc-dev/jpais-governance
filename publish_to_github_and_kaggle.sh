#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${GITHUB_REPO:-bsdkijc-dev/jpais-governance}"
KAGGLE_SLUG="${KAGGLE_DATASET:-judicialcollege/jpais-governance-architecture-v1}"
WORKDIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== 1. Publishing to GitHub & GitHub Pages ($REPO_NAME) ==="
cd "$WORKDIR"
if [ ! -d ".git" ]; then
  git init -b main
  git add .
  git commit -m "Release JPAIS Governance Architecture v1.0 (APPROVED GATE 1-6)"
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push || {
    git remote add origin "git@github.com:${REPO_NAME}.git" || true
    git push -u origin main
  }
else
  git add .
  git commit -m "Update JPAIS Governance Architecture v1.0 (APPROVED GATE 1-6)" || true
  git push origin main
fi

echo "=== Enabling GitHub Pages from main /docs ==="
gh api -X POST "repos/${REPO_NAME}/pages" -f source[branch]=main -f source[path]=/docs || \
  gh api -X PUT "repos/${REPO_NAME}/pages" -f source[branch]=main -f source[path]=/docs || true

echo "=== 2. Publishing to Kaggle ($KAGGLE_SLUG) ==="
mkdir -p "$WORKDIR/kaggle_upload"
cp "$WORKDIR"/artifacts/* "$WORKDIR/kaggle_upload/"
cp "$WORKDIR/kaggle/dataset-metadata.json" "$WORKDIR/kaggle_upload/"
if kaggle datasets status "$KAGGLE_SLUG" >/dev/null 2>&1; then
  kaggle datasets version -p "$WORKDIR/kaggle_upload" -m "APPROVED GATE 1-6 release (2026-12-11)" --dir-mode zip
else
  kaggle datasets create -p "$WORKDIR/kaggle_upload" --dir-mode zip
fi

echo "Done! Published to GitHub, GitHub Pages, and Kaggle."
