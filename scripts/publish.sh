#!/usr/bin/env bash
# Publish the current HEAD tree to rpesce/pescelab-site as a single squashed commit.
# README.md is swapped for the deploy-repo version (.github/deploy-repo-readme.md)
# so each repo's README describes itself.
# The push triggers the "Deploy to GitHub Pages" workflow automatically.
set -euo pipefail
cd "$(dirname "$0")/.."

TREE=$(git rev-parse HEAD^{tree})

# Build the published tree with the deploy-repo README in place of this repo's.
TMP_INDEX=$(mktemp)
trap 'rm -f "$TMP_INDEX"' EXIT
GIT_INDEX_FILE="$TMP_INDEX" git read-tree "$TREE"
BLOB=$(git hash-object -w .github/deploy-repo-readme.md)
GIT_INDEX_FILE="$TMP_INDEX" git update-index --cacheinfo "100644,$BLOB,README.md"
PUBLISHED_TREE=$(GIT_INDEX_FILE="$TMP_INDEX" git write-tree)

NEW=$(GIT_AUTHOR_NAME="Roberto Pesce" \
  GIT_AUTHOR_EMAIL="17520278+rpesce@users.noreply.github.com" \
  GIT_COMMITTER_NAME="Roberto Pesce" \
  GIT_COMMITTER_EMAIL="17520278+rpesce@users.noreply.github.com" \
  git commit-tree "$PUBLISHED_TREE" -m "pescelab.com — personal site

Single-page portfolio: React + Vite + Tailwind, deployed via GitHub Actions.

Co-Authored-By: Kimchi <noreply@kimchi.dev>")

git push pages "$NEW:refs/heads/main" --force
echo "Published ${NEW:0:7} → rpesce/pescelab-site (deploy runs automatically)"
