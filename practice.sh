#!/usr/bin/env bash
# Replays the NextWork guide's Git session in a throwaway directory and prints every command.
set -euo pipefail
exec 2>&1
WORK=${1:-$(mktemp -d)}
mkdir -p "$WORK" && cd "$WORK"
export GIT_AUTHOR_DATE="2026-01-01T09:00:00" GIT_COMMITTER_DATE="2026-01-01T09:00:00"
run() { echo; echo "\$ $*"; "$@"; }
step() { echo; echo "=================== $* ==================="; }
git init -q -b main . && git config user.name "Learner" && git config user.email "learner@example.com"
git config advice.detachedHead false

step "Configure Git and create the Markdown file"
cat > learning-log.md <<'M'
# My Learning Log

## Day 1
- Installed Git and configured my name/email.
M
run git status --short
step "Initialize the repo and make the first commits"
run git add learning-log.md
run git commit -qm "Add learning log"
printf '\n## Day 2\n- Learned git add, git commit and git log.\n' >> learning-log.md
run git commit -qam "Add day 2 notes"
printf '\n## Goals\n- Push my first repo to GitHub.\n' >> learning-log.md
run git commit -qam "Add goals section"
run git log --oneline
step "Create a branch and make parallel changes"
run git switch -c update-goals
sed -i 's/- Push my first repo to GitHub./- Push my first repo to GitHub and open a pull request./' learning-log.md
run git commit -qam "Expand goals on branch"
run git switch main
sed -i 's/- Push my first repo to GitHub./- Push my first repo to GitHub and share it publicly./' learning-log.md
run git commit -qam "Edit goals on main"
step "Merge and resolve the conflict"
echo '$ git merge update-goals'; git merge update-goals || true
run git status --short
echo "--- conflicted file ---"; cat learning-log.md
# Resolve: keep both ideas in one line
python3 - <<'P'
import re
t = open("learning-log.md").read()
t = re.sub(r"<<<<<<< HEAD\n.*?=======\n.*?>>>>>>> update-goals\n",
           "- Push my first repo to GitHub, share it publicly, and open a pull request.\n", t, flags=re.S)
open("learning-log.md", "w").write(t)
P
echo "--- resolved file ---"; cat learning-log.md
run git add learning-log.md
run git commit -qm "Merge update-goals and resolve the goals conflict"
run git log --oneline --graph --all
! grep -q '<<<<<<<' learning-log.md && echo "OK: no conflict markers left"
run git branch -a
