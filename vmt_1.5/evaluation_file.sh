#!/usr/bin/env bash
set -e

REPO_DIR=repo

err(){
  echo "Error: $*"
  exit 1
}

if [ ! -d "$REPO_DIR" ]; then
  err "repo directory does not exist"
fi

cd "$REPO_DIR"

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  err "Not a git repository"
fi

# Check branches
if ! git rev-parse --verify feature/update-hello >/dev/null 2>&1; then
  err "Branch feature/update-hello not found"
fi

# Ensure master exists
if ! git rev-parse --verify master >/dev/null 2>&1; then
  err "master branch missing"
fi

# Ensure working on master
git checkout master >/dev/null 2>&1

# Validate contents

if ! [ -f hello.txt ]; then
  err "hello.txt missing"
fi

EXPECTED=$'Hello Beautiful World\nHello Awesome World'
ACTUAL=$(cat hello.txt)

if [ "$EXPECTED" != "$ACTUAL" ]; then
  echo "hello.txt content incorrect"
  echo "Expected:"
  echo "$EXPECTED"
  echo "---"
  echo "Got:"
  echo "$ACTUAL"
  exit 1
fi

# Ensure a merge commit exists
MERGE_COUNT=$(git log --merges --pretty=%H | wc -l)

if [ "$MERGE_COUNT" -lt 1 ]; then
  err "No merge commit detected"
fi

# Check tag
if ! git rev-parse v1.0 >/dev/null 2>&1; then
  err "Tag v1.0 missing"
fi

echo "Test case Passed"

