---
description: One component per file; styles use theme + sibling *.style.dart
alwaysApply: true
---

# Component files and styling layout

## 1. One component per file

- Every `StatelessComponent` / `StatefulComponent` (and its `State` class) must live in its **own** Dart file.
- Do **not** nest additional public or private page sections/components in the same file as another component (e.g. no `_HeroSection` beside `Home` in `home.dart` long-term — extract to `hero_section.dart`).
- File name matches the component in `snake_case` (e.g. `Header` → `header.dart`).
- Pages under `lib/pages/`, shared UI under `lib/components/`.

## 2. Theme first; custom CSS in `*.style.dart`

- Prefer tokens from `lib/constants/theme.dart` (`Space`, `TypeSize`, `TypeLeading`, `Breakpoints`, `ControlSize`, colors, `focusOutlinePrimary`, etc.).
- Add new shared values to the theme instead of hard-coding rem/px/colors in many places.
- Component-specific style rules must **not** sit inline in the component file as large `@css` blocks.
- Put them in a sibling file named like the component/page with a `.style.dart` suffix:

```
lib/components/header.dart
lib/components/header.style.dart

lib/pages/home.dart
lib/pages/home.style.dart
```

- The component file may keep a thin `@css` getter that only forwards to the style module:

```dart
@css
static List<StyleRule> get styles => headerStyles;
```

- Style modules export a top-level `List<StyleRule> get <name>Styles` (e.g. `headerStyles`, `footerStyles`, `homeStyles`).

## Bad

- Multiple section components defined in one page file
- Large nested `css(...)` trees inside the component class
- Magic `Color('#333')` / `1.25.rem` duplicated when a theme token exists or should

## Good

- `founders_section.dart` + styles via theme tokens in `founders_section.style.dart` (or page-level `home.style.dart` if tightly coupled to that page only)
