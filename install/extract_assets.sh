#!/usr/bin/env bash
# Extract frontend .rar archives shipped in the repo (Pusher / jQuery / Layui / images, etc.).
# Safe to re-run: skips archives whose target directory already exists and is non-empty.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

UNRAR=""
if command -v unrar >/dev/null 2>&1; then
  UNRAR="unrar"
elif command -v unrar-free >/dev/null 2>&1; then
  UNRAR="unrar-free"
else
  echo "ERROR: need unrar or unrar-free on PATH (apt install unrar-free / yum install unrar)" >&2
  exit 1
fi

extract_one() {
  local archive="$1"
  local dest_hint="${2:-}"
  if [[ ! -f "$archive" ]]; then
    echo "skip missing: $archive"
    return 0
  fi
  if [[ -n "$dest_hint" && -d "$dest_hint" ]] && [[ -n "$(ls -A "$dest_hint" 2>/dev/null || true)" ]]; then
    echo "skip (exists): $dest_hint"
    return 0
  fi
  echo "extract: $archive"
  # unrar-free uses -x; proprietary unrar uses x
  if [[ "$UNRAR" == "unrar-free" ]]; then
    (cd "$(dirname "$archive")" && unrar-free -x "$(basename "$archive")" >/dev/null)
  else
    (cd "$(dirname "$archive")" && unrar x -o+ "$(basename "$archive")" >/dev/null)
  fi
}

# assets/*
extract_one "public/assets/libs.rar" "public/assets/libs"
extract_one "public/assets/images.rar" "public/assets/images"
extract_one "public/assets/mobile.rar" "public/assets/mobile"
extract_one "public/assets/style1.rar" "public/assets/style1"
extract_one "public/assets/ueditor.rar" "public/assets/ueditor"
extract_one "public/assets/ueditor2.rar" "public/assets/ueditor2"
extract_one "public/assets/upload.rar" "public/assets/upload"

# public root packs
extract_one "public/layuiadmin.rar" "public/layuiadmin"
extract_one "public/plugins.rar" "public/plugins"
extract_one "public/style.rar" "public/style"
extract_one "public/zxkf.rar" "public/zxkf"
extract_one "public/caches.rar" "public/caches"
extract_one "public/upload.rar" "public/upload"
extract_one "public/uploads.rar" "public/uploads"

echo "Done. Critical check:"
test -f public/assets/libs/push/pusher.min.js && echo "  OK pusher.min.js" || echo "  MISSING pusher.min.js"
