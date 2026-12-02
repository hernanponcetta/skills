---
name: mock
description: Self-contained HTML and Tailwind CSS UI mocks.
disable-model-invocation: true
---

# Mock UI

One self-contained HTML file per **view**, static HTML and CSS only, with inline `<style>` tags and Tailwind v4 Play CDN. Use `@theme` for color overrides and Tailwind's built-in scale utilities for everything else.

## Workflow

- **New view**: Start from the [HTML skeleton](#html-skeleton), substituting requested theme colors if given and wrapping mobile views in a [device frame](#device-frame).
- **Edit or variant**: Read the existing HTML file first—the file on disk is the **source of truth**. Copy its current structure, classes, and styles when creating a variant, preserve all manual user edits, and update sibling views when needed to keep the set in sync.
- **Verify**: Confirm each view is a single self-contained HTML file with inline `<style>` tags only, Tailwind v4 and Iconify CDN tags in `<head>`, and `width="unset"` (or `height="unset"`) on every `<iconify-icon>` sized with Tailwind classes.

## Reference

### HTML skeleton

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>...</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <script src="https://cdn.jsdelivr.net/npm/iconify-icon@latest/dist/iconify-icon.min.js"></script>
    <style type="text/tailwindcss">
      /* Default dark palette; replace with requested theme colors */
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
  <body class="m-0 min-h-screen flex items-center justify-center p-8 font-sans">
    ...
  </body>
</html>
```

Keep the viewport radial gradient in a plain inline `<style>` block, matching the active theme colors.

### Device frame

For mobile or bounded device views, wrap the content with `ring` for the border and `shadow` for elevation:

```html
<div class="w-80 bg-crust rounded-3xl overflow-hidden flex flex-col shadow-2xl ring-1 ring-surface1">
  <div class="flex-1 bg-base flex flex-col p-6">...</div>
</div>
```

### Icons

Iconify renders `<iconify-icon>` elements automatically from the CDN `<script>` tag. Reference icons with the `lucide:` prefix, and add `width="unset"` (or `height="unset"`) whenever sizing with Tailwind classes so CSS width and height apply:

```html
<iconify-icon icon="lucide:play" width="unset" class="w-6 h-6"></iconify-icon>
```
