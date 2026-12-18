---
name: feedback-mr-doc-refs
description: "MR References: one doc per line as `Notion :: [title](url)`, then the bare ticket key, no Jira link"
metadata:
  type: feedback
---

In MR References, put one doc link per line, prefixed by its source: `Notion :: [Doc title](url)`. End each line but the last with a trailing `\` (markdown line break) so they don't merge into one paragraph. Then the bare `PROJ-NNNN` line, never a Jira URL.

**Why:** the user prefers one source-prefixed doc per line; the ticket key alone is explicit enough.

**How to apply:** any /create-mr or MR description with doc links. See also [[feedback-mr-slack-link]] for the Slack thread format.
