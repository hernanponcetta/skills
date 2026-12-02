---
name: mock
description: Generates and updates self-contained UI mocks using HTML and Tailwind CSS. Use when mocking UIs for desktop, mobile, or web apps.
disable-model-invocation: true
---

# Mock UI

Create UI mocks using self-contained HTML and Tailwind CSS files.

- One file per design view (each file must contain one and only one screen/page).
- Don't use external JavaScript frameworks or interactive logic.
- Don't create real interactivity.
- Don't use separate external CSS files; embed all styles directly within inline `<style>` tags.
- Use Tailwind v4 Play CDN for styling.
- Only override theme colors; use Tailwind defaults for everything else.

## Setup

Every mock must include the Tailwind v4 Play CDN and the Iconify web component CDN in the `<head>`:

```html
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>...</title>
  <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
  <script src="https://cdn.jsdelivr.net/npm/iconify-icon@latest/dist/iconify-icon.min.js"></script>
  <style type="text/tailwindcss">
    @theme {
      --color-crust: #181825;
      --color-base: #1e1e2e;
      --color-surface0: #313244;
      --color-surface1: #45475a;
      --color-overlay0: #6c7086;
      --color-text: #cdd6f4;
      --color-subtext: #a6adc8;
      --color-accent: #f38ba8;
      --color-green: #a6e3a1;
    }
  </style>
  <style>
    body {
      background: radial-gradient(circle at 50% 30%, #414559 0%, #232634 70%);
    }
  </style>
</head>
```

## Background and Theme

Use a gradient for the viewport background. Apply the gradient via a small inline `<style>` block since Tailwind utilities cannot express radial gradients:

```css
body {
  background: radial-gradient(circle at 50% 30%, #414559 0%, #232634 70%);
}
```

Use Tailwind utilities for the body layout:

```html
<body class="m-0 min-h-screen flex items-center justify-center p-8 font-sans">
```

Background colors must strictly follow any requested theme colors.

## Device Frame

Use minimalistic styling for the device frame with Tailwind utilities. Use `ring` for the border and `shadow` for the drop shadow:

```html
<div class="w-80 bg-crust rounded-3xl overflow-hidden flex flex-col shadow-2xl ring-1 ring-surface1">
  <div class="flex-1 bg-base flex flex-col p-6">...</div>
</div>
```

Prefer Tailwind defaults and avoid arbitrary values (`[]`) when a default utility exists.

## Icons

Use the Iconify web component CDN for icons:

```html
<script src="https://cdn.jsdelivr.net/npm/iconify-icon@latest/dist/iconify-icon.min.js"></script>
```

Reference icons with the `icon` attribute using the `lucide:` prefix:

```html
<iconify-icon icon="lucide:play" width="unset" class="w-6 h-6"></iconify-icon>
```

Add `width="unset"` (or `height="unset"`) when sizing icons with Tailwind classes. Without it, the web component defaults to `1em` and ignores CSS width/height.

No initialization script is needed — Iconify renders icons automatically.

## Gotchas

- **Inspect Before Editing**: Always read the current HTML file first to analyze existing layout structures, utility classes, and recent user changes.
- **Files are the source of truth.** The current content of an existing HTML file always takes precedence over your memory of it or a previous version you wrote.
- **Read before creating variants.** When the user asks for a new version "based on" an existing file, always read that source file first and copy its exact current structure, classes, and styles. Do not recreate it from memory.
- **Retain user changes.** If a file differs from what you expect, assume the user intentionally changed it. Preserve those differences in any related files you create or update; do not silently "fix" or revert them.
- **Keep variants in sync.** When editing one view in a project, check whether related views need matching updates so the set stays consistent.
- **Preserve User Modifications**: Respect manual inline edits or style adjustments made by the user during the session. Do not overwrite user-added elements or reset visual themes unless explicitly instructed.
- **Verify Constraints**: After applying changes, confirm the file remains a single, self-contained view with inline `<style>` tags and valid Iconify icon initialization.
