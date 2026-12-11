---
name: sharpen
description: Rewrite a rough prompt into one paste-ready block: goal, starting files, method, done criterion, optional expert additions. User-invoked only.
argument-hint: <rough prompt>
disable-model-invocation: true
---
Rough prompt: $ARGUMENTS

Rewrite this prompt; don't do the task or choose its design. Ground it with read-only lookups (files, a quick grep, a read-only tool call); no writes, no agents.

Reply with one code block, nothing else: the user pastes the whole reply as the next prompt. Sections, 1-3 flat bullets each:

- Goal: what the rough prompt asks, sharper, with no ask dropped or reversed.
- Start from: what you checked (files, docs, logs, tickets), named in full.
- Method: commands and patterns specific to this task.
- Done when: what proves the result, and what the user must run by hand.
- "(optional)" lines: what an expert on this task would add or do differently, and why. Only what changes the outcome.
- Not checked: what you assumed.

No blanks to fill in, and nothing CLAUDE.md already says. Stop and wait.
