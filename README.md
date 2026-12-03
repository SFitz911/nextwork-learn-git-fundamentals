# Learn Git Fundamentals

> 📚 **NextWork learning project.** This is a practice project I built while working through NextWork's [Learn Git Fundamentals](https://nextwork.ai/projects/8bf3bcb5-a70d-418a-9c76-251365f69028) guide. It is part of my **Learning** portfolio and is fully separate from my production projects.

**Category:** Learning › Git & GitHub  
**Status:** ✅ Completed

**Proof:** Official NextWork write-up: [web](https://nextwork.ai/build_a_rag_api_with_fastapi_sfitz9111/docs/8bf3bcb5-a70d-418a-9c76-251365f69028) · [PDF](proof/learn-git-fundamentals.pdf)

## Overview

I practised the core Git loop: create a file, commit it several times, branch, make competing edits, resolve the merge conflict by hand, and push the result to GitHub. The `practice.sh` script replays the local part. The GitHub part happened on this repo itself (see `learning-log.md`, the `update-goals` branch and the merge commit in the history).

## Summary

Every step ran for real: local commits, a branch, a merge conflict I resolved, and a push to this public repo.

The checks behind this are in [`docs/verification.txt`](docs/verification.txt).

## Skills & tools

Git, GitHub, Branching, Merge conflicts, Markdown

## What I built

- `practice.sh`: the full local session (config, commits, branch, conflict, resolution, log graph).
- This repository's own history: `learning-log.md` was built over several commits, edited in parallel on `main` and `update-goals`, and merged with a hand-resolved conflict.
- Both branches are pushed, so the commit graph is visible on GitHub.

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
