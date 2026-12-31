---
name: code-review-good-bad-ugly
description: Perform code reviews tailored for this Jaspr static site that write Good/Bad/Ugly assessments to review-notes.md in the project root. Replaces traditional unit testing with mandatory gates affirming both mobile and desktop responsive layout accommodation and adherence to accessibility (a11y) best practices, alongside Jaspr/Dart best practices, zero-warning static analysis, and documentation indexing. Use when the user asks for a code review, PR review, or feedback on code changes, or mentions review-notes.md or a Good/Bad/Ugly review.
---

# Good/Bad/Ugly Code Review (kali.nyc)

## When to use this skill

Use this skill whenever:
- The user asks for a code review, PR review, or feedback on code changes.
- The user mentions `review-notes.md` or asks for a Good/Bad/Ugly style review.
- You are reviewing changes on a branch before finalizing work in this repository.

Assume the current working directory is the repository root unless stated otherwise.

**Priority note:** This project skill overrides the personal `code-review-good-bad-ugly` skill. Do **not** apply unit/integration testing gates or task-tracking gates from the personal skill.

---

## Core Philosophy

1. **Testing is not a gate**:
   This is a static site. Traditional unit/integration tests are omitted by project policy. Do not FAIL a review for missing tests.
2. **Mandatory Responsive Layout Gate (CRITICAL)**:
   Reviews must explicitly affirm that **both mobile and desktop layouts** are accommodated every time. Fixed desktop-only layouts or broken mobile experiences are unacceptable.
3. **Mandatory Accessibility (a11y) Gate (CRITICAL)**:
   Reviews must verify adherence to accessibility best practices (semantic HTML, heading hierarchy, tap targets, keyboard navigation, color contrast, and alt text).
4. **Mandatory Jaspr & Dart Best Practices Gate (CRITICAL)**:
   Reviews must verify Jaspr static conventions, typed HTML components, `dart:js_interop`-only interop, and idiomatic Dart.
5. **Zero Lint Warnings Gate (CRITICAL)**:
   All code must pass `dart analyze` cleanly with zero errors and zero warnings.

---

## Review Workflow

Follow this workflow for every review:

1. **Determine the Scope**
   - Base the review on **all committed changes on the current branch** against `main`.
   - Run `git --no-pager log --oneline main..HEAD` and `git --no-pager diff main..HEAD --stat`.
   - Identify which files, components, and pages are modified.

2. **Assess Responsive Design: Mobile & Desktop (CRITICAL GATE)**
   - Affirm that **every UI change** accommodates both mobile (< 768px) and desktop (>= 768px / 1024px) viewports.
   - Check CSS/styling: Flexbox, CSS Grid, media queries, fluid units (`rem`, `em`, `%`, `vw`/`vh` where appropriate), and max-width containers.
   - Look for mobile hazards: fixed pixel widths, horizontal overflow, unreadable small text, crowded touch targets, stacked content that never reflows.
   - Prefer reviewing styles in Jaspr `Styles(...)` / `css()` blocks and `web/styles.css` alongside component markup.
   - **Automatic FAIL**: Any page or component that fails to accommodate both mobile and desktop viewports.

3. **Assess Accessibility (a11y) Best Practices (CRITICAL GATE)**
   - **Landmarks & Semantics**: Appropriate use of `header`, `nav`, `main`, `section`, `footer`.
   - **Headings Outline**: Logical `h1` → `h2` → `h3` hierarchy without skipped levels.
   - **Buttons vs Links**: Actions use `button`; navigation destinations use `a`.
   - **Tap Targets**: Interactive elements meet ~44×44px minimum touch targets on mobile.
   - **Images & Media**: Informative `alt` text, or empty `alt=""` for decorative imagery.
   - **Contrast & Focus**: Readable text contrast; focusable controls remain operable via keyboard.
   - **Automatic FAIL**: Neglected or violated accessibility best practices.

4. **Assess Jaspr & Dart Best Practices (CRITICAL GATE)**
   - **Static mode**: Apps remain oriented around `mode: static`; client JS only where hydration/`@client` is justified.
   - **HTML components**: Prefer Jaspr built-ins (`div`, `header`, `section`, `nav`, `p`, `a`, `button`, etc.) over redundant custom wrappers for plain tags.
   - **Component structure**: Large trees broken into focused component files; children passed last; styles kept organized via typed `Styles(...)`.
   - **JS interop**: Only `dart:js_interop` (never `dart:html`, `package:js`, or `package:js_util`).
   - **Dart hygiene**: Clear naming, no ignored analyzer issues, public APIs documented with `///`, files end with exactly one trailing newline.
   - Cross-check `AGENTS.md` when unsure.
   - **Automatic FAIL**: Deprecated interop, non-static misuse that bloats client bundles without cause, or clear violations of Jaspr/Dart conventions.

5. **Run Static Analysis (CRITICAL GATE)**
   - Run `dart analyze` from the repository root.
   - **Automatic FAIL**: Any errors or warnings from `dart analyze`.

6. **Assess Documentation & Indexing**
   - Check whether new features, architecture decisions, or configuration updates belong in `AGENTS.md` or `README.md`.
   - Prefer FAIL when user-visible architecture or workflow changes lack discoverable docs.

7. **Verify Git Hygiene**
   - Confirm only local commits are created (`git commit`).
   - Confirm **no remote pushes** (`git push`) or PR creation (`gh pr create`) — pushing is reserved for the user.

8. **Summarize Findings as Good / Bad / Ugly**
   - **Good**: Clean responsive layout, solid a11y, elegant Jaspr components, idiomatic Dart, thorough docs.
   - **Bad**: Minor style inconsistencies, non-breaking markup nits, slightly tight mobile spacing, small doc gaps.
   - **Ugly**: Missing mobile/desktop accommodation, inaccessible interactive elements, deprecated JS interop, lint warnings, or broken builds.

9. **Determine Review Status**
    - **PASS**: Mobile & desktop layouts accommodated, a11y standards met, Jaspr/Dart practices followed, zero lint warnings, docs updated & indexed where warranted, git permissions respected.
    - **FAIL**: Any critical-gate failure (responsive, a11y, Jaspr/Dart, or `dart analyze`).

10. **Write `review-notes.md`**
    - Write or overwrite `review-notes.md` at the repository root using the template below.
    - `review-notes.md` is **gitignored** — do not commit it.

---

## Output Template: `review-notes.md`

```markdown
# Code Review Notes

**Review status**: PASS | FAIL

## Good
- ...

## Bad
- ...

## Ugly
- ...

## Responsive Design (Mobile & Desktop)
- Mobile layout accommodation:
  - ...
- Desktop layout accommodation:
  - ...
- Breakpoints, flexbox, grid, and fluid styling:
  - ...

## Accessibility (a11y) Best Practices
- Semantic HTML and landmarks:
  - ...
- Headings hierarchy & document outline:
  - ...
- Interactive elements, tap targets & keyboard navigation:
  - ...
- Visual contrast & media alternatives (alt text):
  - ...

## Jaspr & Dart Best Practices
- Static mode / hydration discipline:
  - ...
- HTML components & component structure:
  - ...
- JavaScript interop (`dart:js_interop` only):
  - ...
- Dart hygiene (docs, naming, trailing newline):
  - ...

## Static Analysis
- `dart analyze` results (zero warnings/errors):
  - ...

## Documentation & Git Hygiene
- Documentation updates (`AGENTS.md`, `README.md`):
  - ...
- Git hygiene (local commits verified, no unauthorized pushes):
  - ...
```

---

## Reviewer Checklist (quick gate)

Before finalizing PASS/FAIL, confirm:

- [ ] Scope is based on committed branch changes vs `main`, not just one file/snippet.
- [ ] Every UI change accommodates **both mobile and desktop**.
- [ ] Accessibility best practices were checked (semantics, headings, targets, alt, contrast/focus).
- [ ] Jaspr/Dart conventions were checked (static mode, HTML components, `dart:js_interop`, hygiene).
- [ ] `dart analyze` reports zero errors and zero warnings.
- [ ] `AGENTS.md`/`README.md` updated where warranted.
- [ ] `review-notes.md` written at the repository root.
- [ ] Testing gaps were **not** used as a FAIL reason.

---

## Related References

- Agent guide: [`AGENTS.md`](../../../AGENTS.md)
- Jaspr skills under [`.agents/skills/`](../): `jaspr-fundamentals`, `jaspr-styling`, `jaspr-js-interop`, `jaspr-pre-rendering-and-hydration`
