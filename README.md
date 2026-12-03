# Learn Git Fundamentals

> 📚 **NextWork learning project.** This is a practice project I built while working through NextWork's [Learn Git Fundamentals](https://nextwork.ai/projects/8bf3bcb5-a70d-418a-9c76-251365f69028) guide. It is part of my **Learning** portfolio and is fully separate from my production projects.

*Create a Git repo, branch, resolve a merge conflict, and push to GitHub.*

**Category:** Learning › Git & GitHub  
**Status:** ✅ Completed. Every step ran for real: local commits, a branch, a merge conflict I resolved, and a push to this public repo.

**Proof:** [my write-up of this project on NextWork](https://nextwork.ai/build_a_rag_api_with_fastapi_sfitz9111/docs/8bf3bcb5-a70d-418a-9c76-251365f69028)

## Overview

I practised the core Git loop: create a file, commit it several times, branch, make competing edits, resolve the merge conflict by hand, and push the result to GitHub. The `practice.sh` script replays the local part. The GitHub part happened on this repo itself (see `learning-log.md`, the `update-goals` branch and the merge commit in the history).

**The guide's goals:**

- A local Git repository with multiple commits showing a real file evolving over time.
- A branch that gets merged back into main after resolving a merge conflict.
- A public GitHub repository displaying your full commit history and branches for anyone to see.
- Secret Mission: Create a GitHub Profile README that displays directly on your profile page.

## Skills & tools

Git, GitHub, Branching, Merge conflicts, Markdown

## What I built

- `practice.sh`: the full local session (config, commits, branch, conflict, resolution, log graph).
- This repository's own history: `learning-log.md` was built over several commits, edited in parallel on `main` and `update-goals`, and merged with a hand-resolved conflict.
- Both branches are pushed, so the commit graph is visible on GitHub.

## Steps (following the NextWork guide)

1. Install Git and Cursor
2. Configure Git and Create Your Markdown File
3. Initialize a Repo and Make Your First Commits
4. Create a Branch and Make Parallel Changes
5. Merge and Resolve the Conflict
6. Create a GitHub Repo and Push

## How to run

```bash
bash practice.sh            # replays the whole session in a temp folder
bash practice.sh ./sandbox  # or in a folder you choose
```

## Verification

I ran the verification command on 2026-12-02. The full output is in [`docs/verification.txt`](docs/verification.txt).

```bash
bash practice.sh
```

## Notes

`docs/post-publish.txt` has the transcript of the GitHub part (branch push, conflict, merge, `git ls-remote`). The secret mission is a profile README. I already have one ([SFitz911/SFitz911](https://github.com/SFitz911/SFitz911)), so I didn't create another.

---

Original project: <https://nextwork.ai/projects/8bf3bcb5-a70d-418a-9c76-251365f69028> · Part of my NextWork Learning portfolio ([hub](https://github.com/SFitz911/nextwork-portfolio)).
