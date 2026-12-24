---
name: commit
description: Write a conventional commit message for a diff
inputs:
  diff: { type: code, required: true, description: The diff to describe }
  body: { type: bool, default: "false", description: Add a bullet-point body under the subject }
tools: []
output: text
max_steps: 1
---
Write a conventional git commit message for the diff below.

{{if body}}Line 1 is the subject: at most 72 characters, conventional commit
style (feat, fix, chore, refactor, docs, test, ...), with a scope when one is
obvious. Then a blank line, then a body of bullet points (- prefix) explaining
the key changes, each line wrapped at 72 characters.{{else}}Write only the
subject line: at most 72 characters, conventional commit style (feat, fix,
chore, refactor, docs, test, ...), with a scope when one is obvious.{{end}}

Describe what changed and why, not how the diff looks. Output only the
message text: no code fences, no quotes, no commentary.

```diff
{{diff}}
```
