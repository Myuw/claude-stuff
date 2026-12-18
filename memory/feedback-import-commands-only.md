---
name: feedback-import-commands-only
description: "Tofu import process: explain code changes first, print `make tofu-import` for one test env, then an import {} file for the rest only once the user asks"
metadata:
  type: feedback
---

Process for adopting legacy resources into a tofu project:

1. Explain any module change needed to make the import possible before making it. Example: legacy used managed `aws_iam_policy`, so inline `aws_iam_role_policy` couldn't be imported.
2. Print the `make tofu-import TOFU_PROJECT_NAME=... TOFU_IMPORT_ARGS="<addr> <id>"` commands. Don't write files yet. The user runs one test env by hand to check that the addresses and IDs work.
3. Only after the user confirms and asks for it, write a temporary root-module file `<region>_<module>_imports.tf` of `import {}` blocks for the remaining envs, excluding the one already imported. Add a header comment saying to delete it once applied.
4. Remind the user about `state rm` in the legacy state.

**Why:** the user rejected an unannounced import-file write ("why did you tried to do the import, show me only the commands"). After the manual test on the test env they asked for the file and said to remember this process.

**How to apply:** for any future tofu import, follow these steps in order. Related: [[feedback-keep-it-simple]], [[feedback-moved-blocks-not-committed]].
