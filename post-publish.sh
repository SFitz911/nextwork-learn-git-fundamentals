#!/usr/bin/env bash
# Runs once after the repo is created: replays branch + conflict + merge on this real GitHub repo.
set -euo pipefail
cp learning-log.seed.md learning-log.md 2>/dev/null || true
cat > learning-log.md <<'M'
# My Learning Log

## Day 1
- Set up Git, an editor and GitHub.

## Goals
- Push my first repo to GitHub.
M
git add learning-log.md && git commit -qm "Add learning log"
printf '\n## Day 2\n- Practised commits and branches.\n' >> learning-log.md && git commit -qam "Add day 2 notes"
git switch -q -c update-goals
sed -i 's/- Push my first repo to GitHub./- Push my first repo to GitHub and open a pull request./' learning-log.md
git commit -qam "Expand goals on branch"
git push -q -u origin update-goals
git switch -q main
sed -i 's/- Push my first repo to GitHub./- Push my first repo to GitHub and share it publicly./' learning-log.md
git commit -qam "Edit goals on main"
git merge update-goals || true
python3 - <<'P'
import re
t = open("learning-log.md").read()
t = re.sub(r"<<<<<<< HEAD\n.*?=======\n.*?>>>>>>> update-goals\n",
           "- Push my first repo to GitHub, share it publicly, and open a pull request.\n", t, flags=re.S)
open("learning-log.md", "w").write(t)
P
git add learning-log.md && git commit -qm "Merge update-goals and resolve the goals conflict"
git push -q origin main
git log --oneline --graph --all | head -20
git ls-remote --heads origin
