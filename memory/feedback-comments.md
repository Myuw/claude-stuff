---
name: feedback-comments
description: "Code comments only when justified, and only to explain why the code exists, never what/how"
metadata:
  type: feedback
---

Add few comments. A comment must be justified, and must only explain why the code exists (a constraint, a non-obvious reason, an ordering that matters), never what it does or how.

**Why:** the user removed most comments from a set of Ansible tasks as noise: they restated the task name or the code.

**How to apply:** before writing a comment, ask "would a reader wonder why this is here?". If not, or if the task `name:` already says it, write none. Reference links (e.g. k8s docs) and the reason for a magic number are OK. Related: [[feedback-keep-it-simple]].
