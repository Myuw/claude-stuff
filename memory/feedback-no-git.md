---
name: feedback-no-git
description: No git writes unless asked; read-only git (status/diff/log/blame/show) is fine
metadata:
  type: feedback
---

Never run git commands that change repo state (add, commit, mv, rm, stash, checkout, restore, reset, branch, push) unless the user explicitly asks. Read-only git (status, diff, log, blame, show) is allowed and expected for verifying diffs.

**Why:** the user manages git themselves and does not want unsolicited git operations. Inspecting git state is fine: verifying a result relies on `git diff --stat`.

**How to apply:** use plain `mv` / `cp` for file moves, not `git mv`/`git rm`. Never stage or commit on your own. Exceptions: when the user runs /tidy-commits or /create-mr, the git commands those skills list are allowed for that run only (create-mr may push new branches; never force). Related: [[feedback-no-unasked-git-branch-commit]].
