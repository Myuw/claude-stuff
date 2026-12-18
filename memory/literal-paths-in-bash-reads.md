---
name: literal-paths-in-bash-reads
description: "Bash read commands (grep/cat/find/head/sed -n) must use literal absolute paths: no $VAR, $(...), loop vars, ~ or globs"
metadata:
  type: feedback
---

In Bash commands that read files, write every path as a literal absolute path. No `$VAR`, `$(...)`, `for f in ...; do ... "$f"`, `~`, or shell-expanded globs in path arguments. Prefer the Read tool for a known file.

**Why:** the user's global settings have `permissions.blockReadsOutsideWorkingDirectories: true`. A path computed at run time can't be checked against the working directories, so Claude Code stops for a permission prompt. The user chose to keep the guard and have Claude adapt, not loosen it.

**How to apply:** list multiple files explicitly (`grep -n foo /abs/a /abs/b`) instead of looping; spell out the home path instead of `~`; split into separate commands if needed. Never prefix with `cd <dir> &&` (even an allowed dir): use `git -C`, `tofu -chdir=`, `make -C` or absolute paths. A transcript audit found ~45% of permission prompts were read-only commands starting with `cd X &&`. Subagents don't see memory: add one line with this rule to any brief for an agent that runs shell reads.
