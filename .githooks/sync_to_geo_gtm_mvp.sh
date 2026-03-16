#!/usr/bin/env bash
set -euo pipefail
SRC_ROOT="$(git rev-parse --show-toplevel)"
TARGET_REMOTE="git@github.com:cmialiubusiness-del/geo-gtm-mvp.git"
TARGET_BRANCH="main"
TARGET_FOLDER="GEO-Yamaguchi"
CACHE_DIR="$SRC_ROOT/.sync-cache/geo-gtm-mvp"
SSH_CMD='ssh -i ~/.ssh/id_ed25519_codex -o IdentitiesOnly=yes'

mkdir -p "$SRC_ROOT/.sync-cache"
if [ ! -d "$CACHE_DIR/.git" ]; then
  GIT_SSH_COMMAND="$SSH_CMD" git clone "$TARGET_REMOTE" "$CACHE_DIR" >/dev/null 2>&1
fi

cd "$CACHE_DIR"
GIT_SSH_COMMAND="$SSH_CMD" git fetch origin "$TARGET_BRANCH" >/dev/null 2>&1
if git show-ref --verify --quiet "refs/heads/$TARGET_BRANCH"; then
  git checkout "$TARGET_BRANCH" >/dev/null 2>&1
else
  git checkout -b "$TARGET_BRANCH" "origin/$TARGET_BRANCH" >/dev/null 2>&1
fi
GIT_SSH_COMMAND="$SSH_CMD" git pull --rebase origin "$TARGET_BRANCH" >/dev/null 2>&1 || true

mkdir -p "$TARGET_FOLDER"
rsync -a --delete \
  --exclude '.git' \
  --exclude '.githooks' \
  --exclude '.sync-cache' \
  --exclude '.DS_Store' \
  "$SRC_ROOT/" "$TARGET_FOLDER/"
find "$TARGET_FOLDER" -name '.DS_Store' -delete || true

git add "$TARGET_FOLDER"
if ! git diff --cached --quiet; then
  SRC_SHA="$(git -C "$SRC_ROOT" rev-parse --short HEAD 2>/dev/null || echo unknown)"
  git commit -m "sync: GEO-Yamaguchi update from $SRC_SHA" >/dev/null 2>&1
  GIT_SSH_COMMAND="$SSH_CMD" git push origin "$TARGET_BRANCH" >/dev/null 2>&1
  echo "[sync] pushed $TARGET_REMOTE:$TARGET_BRANCH/$TARGET_FOLDER"
else
  echo "[sync] no changes to push"
fi
