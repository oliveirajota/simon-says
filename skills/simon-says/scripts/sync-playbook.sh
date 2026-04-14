#!/usr/bin/env bash
set -euo pipefail

cache_dir="${SIMON_SAYS_PLAYBOOK_CACHE:-$HOME/.cache/simon-says}"
playbook_dir_env="${SIMON_SAYS_PLAYBOOK_DIR:-}"
playbook_repo="${SIMON_SAYS_PLAYBOOK_REPO:-https://github.com/oliveirajota/simon-says.git}"

has_manifest() {
  local candidate="$1"
  [[ -n "$candidate" && -f "$candidate/playbook/manifest.json" ]]
}

print_path() {
  local candidate="$1"
  printf '%s\n' "$candidate"
}

if has_manifest "$PWD"; then
  print_path "$PWD"
  exit 0
fi

if has_manifest "$playbook_dir_env"; then
  print_path "$playbook_dir_env"
  exit 0
fi

if has_manifest "$cache_dir"; then
  if [[ -d "$cache_dir/.git" ]]; then
    git -C "$cache_dir" pull --ff-only >/dev/null 2>&1 || true
  fi
  print_path "$cache_dir"
  exit 0
fi

if [[ -n "$playbook_repo" ]]; then
  mkdir -p "$(dirname "$cache_dir")"
  if [[ -d "$cache_dir/.git" ]]; then
    git -C "$cache_dir" pull --ff-only
  else
    git clone "$playbook_repo" "$cache_dir"
  fi
  if has_manifest "$cache_dir"; then
    print_path "$cache_dir"
    exit 0
  fi
fi

echo "No playbook repository found. Checked current repo, SIMON_SAYS_PLAYBOOK_DIR, cache, and SIMON_SAYS_PLAYBOOK_REPO." >&2
exit 1
