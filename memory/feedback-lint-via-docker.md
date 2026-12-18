---
name: feedback-lint-via-docker
description: "Lint every edited .md with markdownlint, .yml/.yaml with yamllint and Ansible with the CI ansible-lint image, all through Docker, before committing"
metadata:
  type: feedback
---

Lint every file I edit or create before committing, through Docker (never install tools, never skip a lint because the tool is missing):

- Markdown: `docker run --rm -v <literal dir>:/data markdownlint/markdownlint /data/<file>`. Fix everything except MD013 line length on existing long lines/tables.
- YAML: `docker run --rm -v <repo>:/data -w /data cytopia/yamllint -c .yamllint.yml <relative paths>` (the repo's config, as CI uses it). Files must be under the mounted dir. New YAML files start with `---` (document-start rule).
- Ansible: `docker run --rm -v <repo>/ansible:/ansible -w /ansible --entrypoint ansible-lint pipelinecomponents/ansible-lint:<CI tag> --show-relpath --strict -c ./ansible-lint.yml`, same image and flags as the CI job (check its tag in the CI config first).

**Why:** CI yamllint failed on new YAML files created without `---` ("you trolled really?? ... also use yamlint in docker"); an ansible-lint `var-naming[no-role-prefix]` failure slipped to CI because the dev image has no ansible-lint; the user said "you can use docker for that" when a verify step skipped yamllint.

**How to apply:** run the matching linter on every .md/.yml/ansible file touched, right after editing and before any commit. Vars passed to another role's include_role/import_role must carry that role's prefix. Related: [[feedback-docs-style]], [[feedback-docker-env]].
