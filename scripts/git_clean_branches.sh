#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  echo "git_clean_branches.sh: not inside a git repository" >&2
  exit 1
fi

protected_branches=("master" "release")
current_branch=$(git rev-parse --abbrev-ref HEAD)

while IFS= read -r branch; do
  skip=false
  for protected in "${protected_branches[@]}"; do
    if [[ "$branch" == "$protected" ]]; then
      skip=true
      break
    fi
  done

  if [[ "$branch" == "$current_branch" ]]; then
    skip=true
  fi

  if [[ "$skip" == false ]]; then
    git branch -D "$branch"
  fi
done < <(git for-each-ref --format='%(refname:short)' refs/heads/)

