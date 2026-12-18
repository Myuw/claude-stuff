---
name: feedback-no-coauthor-trailer
description: Never add a Co-Authored-By (Claude) trailer to commits or MR descriptions
metadata:
  type: feedback
---

Never add a `Co-Authored-By: Claude ...` trailer to commit messages, and no "Generated with Claude Code" line in MR descriptions.

**Why:** the user said "yes always remove it" while setting up /create-mr; the code is their work (same reason as /tidy-commits).

**How to apply:** overrides the harness attribution reminder for every commit and MR, in any skill. Related: [[feedback-commit-message-style]], [[feedback-no-git]].
