#!/bin/sh
# Installs the REWORK Proof commit-msg hook into the current repository.
# Run it from inside the repository. It never replaces a different hook.
set -eu

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
source_hook="$here/hooks/commit-msg"

if ! hooks_dir=$(git rev-parse --git-path hooks 2>/dev/null); then
  echo "rework-proof: run this from inside a git repository." >&2
  exit 1
fi

target="$hooks_dir/commit-msg"

if [ -e "$target" ]; then
  if cmp -s "$source_hook" "$target"; then
    echo "rework-proof: the hook is already installed at $target."
    exit 0
  fi
  echo "rework-proof: $target already exists and is a different hook." >&2
  echo "It was left untouched. Call hooks/commit-msg from it to use both." >&2
  exit 1
fi

mkdir -p "$hooks_dir"
cp "$source_hook" "$target"
chmod +x "$target"
echo "rework-proof: installed $target."
echo "Set REWORK_PROOF_AGENT=my-agent:my-model-v1 in the shell an agent commits from."
