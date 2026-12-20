# Agent guide: courses extension

Quarto extension with the filters and shared settings for course books. All filters run at `pre-ast`.
Courses use `project: type: courses` in `_quarto.yml` (shared settings in `_extension.yml` under
`contributes.project`), or only `filters: - courses`.
Change shared settings in `_extension.yml`, not in each course; course-specific values (title, chapters,
poster, analytics) stay in the course. The stylesheet `courses.css` is attached by `boxes.lua`.

## Boxes

- `::: {.rigor title="..."}` (`boxes.lua`): the more rigorous tier (precise definitions, derivations, proofs,
  edge cases, error bounds). A collapsed callout with a purple Σ icon. The icon marks the tier, so the title
  names only the topic.
- `::: {.history title="..."}` (`boxes.lua`): optional historical notes. A collapsed callout with a clock icon.
- Titles are capitalised by the filter; `collapse` defaults to `true`.
- Put a box right after the statement it backs up. Theorem statements stay outside it.

## Author notes

- `(XXX, ...)` is removed from the rendered pages by `notes.lua`. A note starts with `(XXX` and ends at the
  matching `)` in the same paragraph, so keep each note within one paragraph.

## Video boxes

- `::: {#video-name title="..."}`, then the video content (for example the `cfvideo` shortcode), then `:::`.
  One video per box (`video-box.lua`).
- The `video-` id prefix plus a title makes it a video box; no `.video` class is needed. Without a title the
  div is left to Quarto as a plain float.
- The title is written once: it is the box heading and the caption of the numbered float.
- Videos have their own counter. Add this to `_quarto.yml`, and cite videos as `@video-name`:

  ```yaml
  crossref:
    custom:
      - kind: float
        key: video
        reference-prefix: Video
  ```

- Add `optional="true"` for optional videos.

## Solutions

- Solutions are `.callout-note` boxes whose title (or first header) starts with "Solution".
- `solutions.lua` removes them from chapters after `lastSolutionChapter: "PP-CC"` in `_variables.yml`.
  A chapter is identified by the `PP-CC` prefix of its file name; files without one (index, appendices) keep
  their solutions. The build fails if the key is missing, so solutions are never published by accident.

## Changing the extension

- Keep one concept per filter. Bump `version` in `_extension.yml`, tag a release, and update the version in the
  project's `quarto-extensions.txt`.
