---
name: feedback-docs-style
description: "Always create/update the related docs with every change; docs are short, airy runbooks with copy-paste commands, following existing conventions"
metadata:
  type: feedback
---

Every task that changes behavior also creates or edits the related docs, without being asked: an existing runbook, a README, role/module docs, index links. Find the doc that covers the area first and update it; create a new one only when nothing covers it.

Write docs as a short runbook: what to give to whom, how to test, how to operate/rotate/revoke, with `make ...` commands. No background explanations, tables of resources, "not covered yet" lists or architecture recaps. Keep them human readable and airy (short blocks, blank lines), see [[feedback-airy-format]].

**Why:** the user rejected a long project doc as "ai dogshit with unlimited context"; they want "something simple to use and exploit if needed", and asked to "always create and edit the related docs when working on something". A ~70-line runbook (conf snippet, table with a reason per file, check section) was "too long, you explain too much, reduce to the strict minimum"; the accepted version was ~20 lines: "copy `<example env>` file/folder to `<path>`", one line per gotcha, a link to the existing runbook for shared steps, the make command.

**How to apply:** prefer pointing at a real env to copy over pasting snippets or tables. Include the doc edit in the same change/MR and list it in the summary. Follow the existing doc's structure, naming and size; only add a project page when the user asks for one.
