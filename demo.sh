#!/usr/bin/env bash
set -u
work="$(mktemp -d)"
cd "$work"
git init -q -b main
git config user.name "Demo"
git config user.email "demo@example.com"
printf 'status: draft\n' > note.txt
git add note.txt && git commit -qm "Add note"
git switch -qc feature
printf 'status: reviewed\n' > note.txt
git commit -qam "Mark note reviewed"
git switch -q main
printf 'status: published\n' > note.txt
git commit -qam "Mark note published"
echo "Attempting merge (a conflict is expected):"
git merge feature || true
echo
echo "--- note.txt with conflict markers ---"
cat note.txt
echo
echo "Demo repo left at: $work"
echo "Resolve note.txt there, then: git add note.txt && git commit"
