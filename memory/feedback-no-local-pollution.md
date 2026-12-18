---
name: feedback-no-local-pollution
description: Never pollute the local env; all installs/builds/locks stay inside Docker
metadata:
  type: feedback
---

Never run install commands or generate artifacts (node_modules, lockfiles, dist, venv) on the local filesystem. Everything stays inside Docker containers and build layers.

**Why:** the user uses Docker specifically for isolation. Running `bun install` with a bind mount created root-owned node_modules locally; the user was not happy.

**How to apply:** Dockerfiles do `bun install` from `COPY package.json` only. No `--frozen-lockfile` referencing local locks. No bind-mount installs to generate lockfiles. Lockfiles are gitignored. The only allowed local bind mount is for data the user explicitly wants to share (e.g. `./data`). Related: [[feedback-docker-env]].
