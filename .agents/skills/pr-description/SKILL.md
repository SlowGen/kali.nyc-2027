---
name: pr-description
description: Draft pull request titles and descriptions for this site from branch commits and diffs. Put the PR title outside the copy/paste box and always emit the PR body inside a single markdown fenced code block for easy copy/paste. Use when the user asks for a PR description, pull request body, PR summary, or help opening a PR.
---

# PR Description (kali.nyc)

## When to use

Use this skill whenever the user asks for a PR description, PR body, PR summary, or help writing copy for a pull request.

## Output rule (CRITICAL)

1. Put the **PR title outside** the copy/paste box (plain text / chat markdown). It is separate from the pasteable body.
2. Put the **PR body** inside **one** fenced markdown code block (opening ` ```markdown ` and closing ` ``` `) for easy copy/paste into GitHub.
3. Do not put the PR body only as rendered chat markdown outside that fence.
4. A short sentence before or after the fence is fine (for example “Copy this into GitHub:”), but the pasteable body itself must live inside the fence.

## Workflow

1. Inspect the branch:
   - Current branch name
   - `git --no-pager log --oneline <base>..HEAD` (default base: `main`)
   - `git --no-pager diff --stat <base>..HEAD`
2. Note any GitHub Issues the commits mention.
3. Draft a title and body using the template below.
4. Emit the **title outside** the fence, then the **body inside** a fenced `markdown` copy/paste block.

## Template

Present results like this (adapt section depth to the size of the change; omit empty body sections only when they truly do not apply):

**Title:** `<concise title>`

Copy this into GitHub:

````markdown
## Summary
<1–3 sentences: what this PR does and why it exists>

## What Changed
### <area>
- ...

## Why
- ...

## Issue Links (only if there are any)
- Refs #<n> / Fixes #<n>

## Notes
- ...
````

## Writing guidance

- Lead with outcome and intent, not a raw file list.
- Group changes by theme (scaffolding, docs, process, implementation).
- Keep setup/prep PRs explicit about what is intentionally deferred.
- Prefer concrete paths over vague “misc cleanup” language.

## Related references

- Agent guide: [`AGENTS.md`](../../../AGENTS.md)
