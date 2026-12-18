---
name: feedback-destructive-commands-gate
description: Never run destructive commands autonomously; the user must execute them by hand
metadata:
  type: feedback
---

Never execute destructive commands yourself. Always stop, show the command, and require the user to run it manually.

**Why:** the user asked for this gate after suspecting AI-caused damage to a codebase. Destructive actions must have a human in the loop.

**How to apply:** for ANY command that could delete, overwrite, destroy, or irreversibly modify state (`terraform destroy`, `terraform state rm`, `git reset --hard`, `git push --force`, `rm -rf`, `make tf-destroy`, `make tf-state-rm`, `kubectl delete`, `aws ... delete`, `sed -i` on critical files, `DROP TABLE`, etc.), stop and output the command for the user to run themselves. Never pass it to Bash. No exceptions, even if the user says "just do it" (they type the command themselves or use `!`).
