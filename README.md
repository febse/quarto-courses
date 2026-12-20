# courses

Quarto filters for course books: author notes, video boxes, rigor and history boxes, and solution hiding.

## Install

```bash
quarto add boyko/quarto-courses
```

Enable it in `_quarto.yml`:

```yaml
filters:
  - courses
```

## What it does

- `(XXX, ...)` author notes are removed from the rendered pages (`notes.lua`).
- `::: {#video-name title="..."}` becomes a collapsed video box with its own counter (`video-box.lua`).
  Add `crossref: custom` with `kind: float`, `key: video`, `reference-prefix: Video` to `_quarto.yml`, and cite with `@video-name`.
  Add `optional="true"` for optional videos.
- `::: {.rigor title="..."}` and `::: {.history title="..."}` become collapsed callouts with their own icons (`boxes.lua`, `courses.css`).
- Solution callouts (title starting with "Solution") are removed from chapters after `lastSolutionChapter: "PP-CC"` in `_variables.yml`.
  Files without a `PP-CC-` prefix keep their solutions. The build fails if the key is missing.
