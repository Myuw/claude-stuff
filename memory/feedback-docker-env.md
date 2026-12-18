---
name: feedback-docker-env
description: "Use Docker for installing dependencies: no venv, no system pip"
metadata:
  type: feedback
---

Use Docker (Dockerfile + docker compose) for any project that needs dependencies installed. Do not use pip/pip3 directly or try to create venvs: the system doesn't have python3-venv installed.

**Why:** the user explicitly prefers Docker for isolation, and doesn't want to install system packages with sudo.

**How to apply:** always containerize projects. Use docker compose for local dev. When reading data files that need Python libraries, use `docker run --rm -v ...` one-liners. Related: [[feedback-no-local-pollution]].
