#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/.agents/skills"

if [[ "${1:-}" == "--global" ]]; then
  DEST_DIR="$HOME/.gemini/config/skills"
elif [[ "${1:-}" == "--workspace" && -n "${2:-}" ]]; then
  DEST_DIR="${2%/}/.agents/skills"
else
  echo "Kullanim:"
  echo "  bash install_skills.sh --global"
  echo "  bash install_skills.sh --workspace /yol/ME536"
  exit 1
fi

mkdir -p "$DEST_DIR"
cp -R "$SRC_DIR/"* "$DEST_DIR/"
echo "Kurulum tamamlandi -> $DEST_DIR"
ls -1 "$DEST_DIR"
