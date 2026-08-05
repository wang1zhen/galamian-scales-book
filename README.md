# Galamian Scales

An ElegantBook/LilyPond edition of Galamian scale and arpeggio exercises for
violin, viola, and cello. The front matter includes Ivan Galamian and Frederick
Neumann's original English preface with its bowing and rhythm examples.

This is a work-in-progress version 0.2. The Preface and Chapter 3 for violin,
viola, and cello are currently engraved; the remaining chapters are
placeholders.

The completed three-octave scales use the scale-degree form
`132123456712 | 345671234567 | 176543217654 | 321765432132`, without an
additional final tonic.

## Requirements

- LilyPond 2.24.x; the sources target LilyPond 2.24.4.
- LuaLaTeX and `latexmk` for the complete book.
- A local checkout of `lilypond-workbench`, including its uv-managed Python
  environment.

`elegantbook.cls` is vendored from ElegantBook 4.7, so no system-wide
ElegantBook installation is required. Its LPPL license is preserved as
`LICENSE.elegantbook`.

## Build

Set `WORKBENCH_DIR` to the `lilypond-workbench` checkout, then run all Python
commands through uv:

```sh
WORKBENCH_DIR=../lilypond-workbench

uv run --project "$WORKBENCH_DIR" python \
  "$WORKBENCH_DIR/scripts/workbench.py" build-document \
  galamian-scales.lytex --output-dir build/book
```

The finished book is written to `build/book/galamian-scales.pdf`.

## Continuous PDF release

Every push to `main` runs the complete LilyPond/LuaLaTeX build on GitHub
Actions. A successful build replaces `Galamian-Scales.pdf` in the rolling
`continuous` prerelease. The workflow can also be started manually from the
Actions tab.

## Sources

- `ly/00-frontmatter/`: Preface snippets, numbered by first appearance.
- `ly/01-violin/`, `ly/02-viola/`, `ly/03-cello/`: instrument snippets,
  grouped and numbered by chapter.
- `ly/shared/`: shared engraving defaults used by Preface and instrument chapters.
- `lytex/`: Preface and instrument chapter sources, including the current TBD
  placeholders, ordered by Part and Chapter.
- `galamian-scales.lytex`: the ElegantBook/LilyPond-book entry point and
  document-wide configuration.
