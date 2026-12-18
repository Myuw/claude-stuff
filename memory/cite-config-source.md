---
name: cite-config-source
description: Every config key/value added to an env must be traceable to a release/source file line; show the source up front
metadata:
  type: feedback
---

Any key, value or image tag written into an env config must come from the release's own files (config template, release k8s manifests, CHANGELOG) or from the env itself, and the summary/MR table must cite the source (file + line).

**Why:** the user saw new keys in an env upgrade and suspected they were invented. They were real (template and CHANGELOG lines), but nothing in my summary showed it. They asked for a guardrail.

**How to apply:** check provenance before summarising; put `template L<n>` / `CHANGELOG` / `env` in the "Why" column; when challenged, answer with file:line evidence, not memory.
