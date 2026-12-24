---
name: pr
description: Draft a pull request description from a branch's commits and diff
inputs:
  log: { type: string, required: true, description: The branch's commit subjects and bodies }
  diff: { type: code, required: true, description: The branch's diff against its base }
tools: []
output: text
max_steps: 1
---
Draft a pull request description for the branch below, in GitHub Markdown.

Start with a title line (no heading marker, at most 72 characters). Then a
"## Summary" section of one to three sentences on what the change does and
why, and a "## Changes" section of short bullet points. Add a "## Testing"
section only when the diff adds or changes tests. Do not invent context the
commits and diff do not show. Output only the description.

Commits:

{{log}}

```diff
{{diff}}
```
