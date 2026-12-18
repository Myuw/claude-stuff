---
name: feedback-no-unasked-git-branch-commit
description: "Don't create branches or commits unless the user asks; ask where to commit first"
metadata:
  type: feedback
---

Never create a git branch or a commit on my own initiative, even when a request ("make it shareable", "add it to the repo") seems to imply one. Stage-ready files are enough; then ask whether to commit and on which branch.

**Why:** once, asked to make a skill shareable in a repo, I created a branch from main and committed. The user: "why did you created a branch ? never asked you that", then "please create them in main and i'll handle git".

**How to apply:** leave changes uncommitted in the working tree of the branch the user is on (or the one they name); show `git status`/diff and, at most, suggest a commit message. Never switch or create branches unless asked. Applies to every repo. Related: [[feedback-destructive-commands-gate]], [[feedback-no-git]].
