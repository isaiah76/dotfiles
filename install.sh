#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=0

usage() {
  cat <<EOF
Usage: $(basename "$0") [-n|--dry-run] [-h|--help]

Symlink config/* directories into \${XDG_CONFIG_HOME:-\$HOME/.config}.
Existing non-matching configs are backed up before linking.
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    -n|--dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_BASE="${XDG_DATA_HOME:-$HOME/.local/share}/dotfiles-backups"
BACKUP_DIR="$BACKUP_BASE/$(date +%Y%m%d-%H%M%S)"
BACKUP_CREATED=0

linked_count=0
skipped_count=0
backed_up_count=0

if [ "$DRY_RUN" -eq 0 ]; then
  mkdir -p "$CONFIG_DIR"
elif [ ! -d "$CONFIG_DIR" ]; then
  echo "[dry-run] would create $CONFIG_DIR"
fi

for src in "$DOTFILES_DIR/config"/*; do
  [ -d "$src" ] || continue

  name="$(basename "$src")"
  dest="$CONFIG_DIR/$name"

  if [ -L "$dest" ] && [ "$(readlink -f "$dest")" = "$(readlink -f "$src")" ]; then
    echo "[skip] $dest already linked"
    skipped_count=$((skipped_count + 1))
    continue
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ "$DRY_RUN" -eq 1 ]; then
      echo "[dry-run] backup $dest -> $BACKUP_DIR/$name"
    else
      if [ "$BACKUP_CREATED" -eq 0 ]; then
        mkdir -p "$BACKUP_DIR"
        BACKUP_CREATED=1
      fi
      mv "$dest" "$BACKUP_DIR/$name"
      echo "[backup] $dest -> $BACKUP_DIR/$name"
    fi
    backed_up_count=$((backed_up_count + 1))
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] link $dest -> $src"
  else
    ln -s "$src" "$dest"
    echo "[link] $dest -> $src"
  fi
  linked_count=$((linked_count + 1))
done

echo ""
if [ "$DRY_RUN" -eq 1 ]; then
  echo "Dry-run summary: $linked_count to link ($backed_up_count to backup), $skipped_count already linked."
else
  echo "Summary: $linked_count linked, $skipped_count skipped, $backed_up_count backed up."
  if [ "$BACKUP_CREATED" -eq 1 ]; then
    echo "Backups saved to: $BACKUP_DIR"
  fi
fi
