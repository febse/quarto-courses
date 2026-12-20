# courses

Quarto filters for course books: author notes, video boxes, rigor and history boxes, and solution hiding.

## Install

```bash
quarto add febse/quarto-courses
```

Install `boyko/quarto-cfvideo` too, and use the project type in `_quarto.yml`:

```yaml
project:
  type: courses
  resources:
    - posters

book:
  title: "..."
  author: "..."
  chapters:
    - index.qmd

videos-poster-default: posters/default.svg
```

The project type is a book with the settings shared by the courses: theme, math, code folding, sidebar,
bibliography `references.bib`, the video counter (`crossref`), the filters of this extension and
`cfvideo`, and `videos-url`. Anything in the course's `_quarto.yml` is merged over them.
Cookie consent, analytics and `execute` (whether notebooks are re-run) are course-specific and are not part of it.

Without the project type, enable only the filters with `filters: - courses` and add the `crossref` entry yourself.

## What it does

- `(XXX, ...)` author notes are removed from the rendered pages (`notes.lua`).
- `::: {#video-name title="..."}` becomes a collapsed video box with its own counter (`video-box.lua`).
  The `courses` project type sets the counter; without it add `crossref: custom` with `kind: float`, `key: video`,
  `reference-prefix: Video`. Cite with `@video-name`.
  Add `optional="true"` for optional videos.
- `::: {.rigor title="..."}` and `::: {.history title="..."}` become collapsed callouts with their own icons (`boxes.lua`, `courses.css`).
- Solution callouts (title starting with "Solution") are removed from chapters after `lastSolutionChapter: "PP-CC"` in `_variables.yml`.
  Files without a `PP-CC-` prefix keep their solutions. The build fails if the key is missing.
