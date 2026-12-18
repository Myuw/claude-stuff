---
name: feedback-role-names-code
description: "Ansible role names and other code identifiers always in backticks in MR text, docs and chat prose"
metadata:
  type: feedback
---

Write Ansible role names as inline code in prose: `postgres`, `k8s_job`, `secrets`, `clickhouse`. Same for module names and other code identifiers. Commit/MR titles keep the bare `type(scope): component - what` form.

**Why:** the user corrected an MR: "<role> need to be `` remember that since it's a ansible role".

**How to apply:** check every MR description, runbook and log entry for bare role names before posting. See [[feedback-airy-format]], [[feedback-mr-description-short]].
