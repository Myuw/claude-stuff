---
name: feedback-commit-message-style
description: "Commit subject format the user wants: type(scope): component - what, no ticket id unless asked"
metadata:
  type: feedback
---

Commit subjects follow `type(scope): <component(s)> - <what>`, e.g.
`feat(ansible): aws-load-balancer-controller/cert-manager - add controllers role`,
`feat(ansible): 00-base - deploy controllers role behind a feature flag`.
Several components are joined with `/`. No ticket id (`PROJ-1234`) in the subject unless the user asks for it, even when the branch name carries one. Exception: on a /create-mr branch with a ticket, the first commit ends with ` PROJ-NNNN` (it is also the MR title), per the create-mr skill.

**Why:** the user rewrote proposed messages during /tidy-commits ("i prefer like this (remember my style)", "remove the ticket").

**How to apply:** use this format whenever proposing commit messages (/tidy-commits plans, commits). Component goes first, then a short verb phrase. Related: [[feedback-no-git]].
