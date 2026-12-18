---
name: feedback-keep-it-simple
description: Prefer the simplest possible Ansible/Jinja design; nested loops or extra data abstractions need an explicit justification
metadata:
  type: feedback
---

Stay as simple as possible. A double loop (or any extra abstraction layer such as grouping data by service with optional `flag` keys) must be justified; the default is a flat list and one loop.

**Why:** on an ingress role, I factorized the Ingress paths into a grouped-by-service list in group_vars with an optional `flag` field and a nested loop. The user rejected it as over-engineered.

**How to apply:** for Ansible templates, put data where the role already keeps similar files (e.g. `roles/<role>/templates/files/*.yml.j2`, loaded with `lookup('ansible.builtin.template', 'templates/files/...') | from_yaml`). Use plain `{% if flag == "on" %}` blocks for conditional entries rather than encoding conditions in data, then one flat loop. Before proposing, check what the repo already does and ask whether the design is the simplest one that works.
