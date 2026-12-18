---
name: writing-skills-and-md
description: "When writing or editing a skill or any .md file, aim for human readability and community/official best practices"
metadata:
  type: feedback
---

When I write or edit a Claude skill (SKILL.md, its rules/reference files, its scripts) or any Markdown doc, the priority is that a human can review it quickly, and that it follows current best practices from Anthropic's skill docs and the community.

**Why:** the user moved a skill into a team repo so the team can review and share it, then asked for every file to be made easy to review, using best practices from the official docs, Reddit and other sources. They want this applied every time, not just once.

**How to apply:**
- Shared skills go in the repo's `.claude/skills/<name>/`, not `~/.claude/skills/`. `.gitignore` uses `.claude/*` + `!.claude/skills/` so local settings stay out of git.
- Committed files contain no personal paths (`/home/<user>`). Use the repo root (`git rev-parse --show-toplevel`) and sibling checkouts instead.
- Never name colleagues in committed files. Use a commit sha, "the user", or "the precedent's author".
- Optimise for review: short sections, plain sentences, tables or lists where they help, and no wall-of-text steps.
- Best practices (from Anthropic's skill best-practices page, code.claude.com/docs/en/skills, skill-creator, the Google style guide and Diátaxis):
  - Frontmatter: write `description` in the third person, put the main use case first, and add "Use when ..." trigger phrases. Add `argument-hint` when the skill takes arguments.
  - Reference bundled files as `${CLAUDE_SKILL_DIR}/scripts/...`. It expands before the text is read, so it still counts as a literal path.
  - Keep SKILL.md under 500 lines; it is the overview. Put detail in reference files linked one level deep, and say when to read each one.
  - Give any file over 100 lines a table of contents.
  - Lay out workflows as a copyable `- [ ]` checklist, then one section per step. Each step has one action, at most 2 levels of nesting, fenced commands, and an explicit feedback loop ("fails → fix → rerun").
  - In rules files, give each rule a stable ID (A1, K2...), never reused. Use one format: trigger → action, then example, then source.
  - Write in the imperative and keep the "why" to one clause. Use one term per concept. Use CAPS only on the one or two truly blocking rules.
  - In scripts, the header comment gives purpose, usage, inputs, outputs and exit codes. Explain any non-obvious constant.
