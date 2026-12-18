---
name: feedback-mr-deploy-section
description: "MR \"How to deploy\" holds only the deploy command, no follow-up steps or explanations"
metadata:
  type: feedback
---

The MR "How to deploy" section is just `:white_check_mark: Todo:` and the `make ...` command. No "then run a second plan", no follow-up cleanup steps (delete legacy JSON, remove import file).

**Why:** the user finds those extra lines unnecessary; follow-ups live in Jira subtasks.

**How to apply:** in /create-mr texts, deploy = command block only. Related: [[feedback-docs-style]], [[feedback-mr-slack-link]].
