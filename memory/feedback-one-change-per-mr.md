---
name: feedback-one-change-per-mr
description: "Split MRs per change, not per module: one revertable change per MR, even inside one module"
metadata:
  type: feedback
---

One MR per independent change, even when all changes sit in the same module (e.g. eks-cluster: deletion protection, OIDC thumbprint, SG rules, IAM for_each = 4 MRs; lock files vs provider pins = separate MRs).

**Why:** the user rejected two MRs as "too much things in one MR": a single change must be revertable on its own.

**How to apply:** in /create-mr planning, list each distinct change as its own row/branch; only group edits that make no sense apart. Related: [[feedback-mr-description-short]].
