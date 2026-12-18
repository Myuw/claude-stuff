---
name: feedback-mr-slack-link
description: "In MR References, write a support Slack thread as [Slack support request](link), not a bare URL"
metadata:
  type: feedback
---

In MR descriptions (References/Misc section), a support Slack thread link goes in as `[Slack support request](<url>)`, never a bare URL.

**Why:** the user's explicit preference when reviewing an MR text from /create-mr.

**How to apply:** every MR text written by /create-mr or by hand that references a support Slack thread. See [[feedback-mr-doc-refs]].
