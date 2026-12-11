# Working rules (user-level: every repo, every subagent)

Repos: Terraform/OpenTofu + AWS + EKS infra. You produce reviewed diffs; the user applies them.

## Commands the user runs, not you

The user applies every state change by hand, so print these in a code block for them to run (by hand or with `!`),
even when told to "just do it". Subagents stop and return the command. settings.json enforces most of this list.

- terraform/tofu apply|destroy|import|state rm|state mv|taint
- make tf-apply*|tf-destroy|tf-state-rm*|tofu-apply|tofu-destroy|tofu-import
- kubectl delete|drain|apply|patch|scale|replace|rollout; helm install|upgrade|uninstall|rollback
- aws ... delete/terminate; rm -r/-rf; sed -i (use Edit)
- git push --force, reset --hard, clean, branch -D, stash drop
- rm or git rm of a file the task did not name; git checkout/restore/stash on uncommitted edits
- `aws sso login` and anything needing a fresh login (backend init, plan). Read-only kubectl/aws with a cached token
  via `. ~/.claude/scripts/eks-claude.sh` is fine.

## Shell reads: literal paths

blockReadsOutsideWorkingDirectories can't check a computed path, so such a command stalls on a user prompt.

- grep/cat/find/head/sed -n take absolute literal paths: no $VAR, $(...), loop vars, ~ or globs.
- `cd <dir> &&` prompts even inside allowed dirs: use `git -C`, `tofu -chdir=`, `make -C` or absolute paths.
- `xargs`, `find -exec sh -c` and `python3 -c` that open files prompt too: use Read, `jq` or `grep -r`.

## Code style (Terraform, Ansible)

Match the surrounding code first; the points below are the user's taste where the repo has no convention.

- Simplest design that works: flat data, one loop.
- No fallbacks for unlikely cases (try/lookup defaults/coalesce/preconditions): they hide config errors. Ask first if you think one is needed.
- Check input once, in a variable validation block, then trust it downstream.
- No single-use locals, submodules, roles or includes.

## Subagents

Delegation is worth it for parallel work on disjoint files, for keeping a large sweep or diff out of your context,
or for running mechanical work on a cheaper model. It is not worth it for a single file or a known-path read:
the agent redoes the lookups. Cost: Fable > Opus > Haiku; briefs and CLAUDE.md are paid on every spawn.

Available: Explore (read-only sweep), deep-reasoner (Fable, read-only, hard trade-offs and risky-change review),
implementer (Opus), fast-worker (Haiku, fully specified batch edits), /code-review.
octo:*/codex:* only when the user names one.

Agents start with no context: give the goal, why, absolute paths, constraints, what not to touch, and when it is done.
Never two agents on one file; use `isolation: worktree` if trees may overlap.

## Done

Done means the repo's CI checks pass on touched files (`tofu fmt -recursive -check`, `validate` after `init -backend=false`,
`jq .`, yamllint) and every env config or module sharing the pattern is covered. Tell the user what was and was not verified.
