---
name: glab-token-and-head
description: "glab uses GITLAB_TOKEN from .envrc over its own login; source .envrc in the same command, and pass --head for another repo"
metadata:
  type: reference
---

- glab prefers the `GITLAB_TOKEN` env var over `~/.config/glab-cli/config.yml`. The Claude shell keeps the value from session start, so after the user updates `.envrc`, run `. <repo>/.envrc >/dev/null 2>&1; glab ...` in the same command. A 403 insufficient_scope means a read_api-only token: `env -u GITLAB_TOKEN glab mr create ...` then uses glab's own login, which has `api`.
- `glab auth status` can say "Invalid token provided" even when `glab mr create` works: test the real call.
- `glab mr create -R <group>/<repo>` run from another repo's directory still posts from the current dir's project: add `--head <group>/<repo>`.
