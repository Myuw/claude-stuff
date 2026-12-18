---
name: feedback-mr-description-short
description: MR description section is 2-3 lines max, one short line per change; no versions, file counts, reasons or design details
metadata:
  type: feedback
---

MR Description = 2-3 lines max: the problem and the fix, nothing more. No edge-case warnings, formula details or extra plan-output notes.
One short line per change, named not explained: no versions, counts, resource names, "since/because" asides or defaults recaps. Only keep a caveat the applier must act on, folded into a line (e.g. "apply with the `moved.tf` below").

Good (accepted on an EKS cluster MR):
> Adds `eks.deletion_protection` (default `true`) on the EKS cluster and its RDS instance.
> Drops the OIDC thumbprint lookup and 4 redundant SG rules, and loops the IAM policy attachments: apply with the `moved.tf` below.

**Why:** the user said "keep the desc short as usual you overdo it", and again "too long, make it shorter with only required infos 2-4 lines max".

**How to apply:** when filling the create-mr template, write the description at this length on the first draft, before showing it; put caveats in the chat, not the MR. See [[feedback-mr-deploy-section]].
