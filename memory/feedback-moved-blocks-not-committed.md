---
name: feedback-moved-blocks-not-committed
description: "tofu moved {} blocks are not committed; they go in the MR description (details block), user applies with a local moved.tf then deletes it"
metadata:
  type: feedback
---

Address refactors (count -> for_each, renames) get a `moved.tf` that stays untracked: put its content in the MR "How do you test it?" section as a `<details><summary>moved.tf</summary>` hcl block, same as import files of migrations.

**Why:** the user's choice on an EKS cluster MR: "i have it in local, apply it then delete the file". The user runs every apply themselves with the file in place.

**How to apply:** don't `git add` moved.tf in /create-mr; still write it and flag in chat that applying without it destroys/recreates the resources. See [[feedback-import-commands-only]], [[feedback-mr-description-short]].
