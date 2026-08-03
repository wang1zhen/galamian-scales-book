# Galamian Scales

Three-octave C-major scale studies for violin, viola, and cello, using a
Galamian-style `1–3–2–1` turn. The three LilyPond scores are assembled into an
ElegantBook document with `lilypond-book` and LuaLaTeX. The front matter also
includes Ivan Galamian and Frederick Neumann's original English preface with
its bowing and rhythm examples.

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
  "$WORKBENCH_DIR/scripts/workbench.py" batch-render . \
  --pattern '*.ly' --jobs 3 --output-dir build/scores

uv run --project "$WORKBENCH_DIR" python \
  "$WORKBENCH_DIR/scripts/workbench.py" build-document \
  galamian-scales.lytex --output-dir build/book
```

The finished book is written to `build/book/galamian-scales.pdf`. Individual
score PDFs and MIDI files are written to `build/scores/`.

## Sources

- `violin.ly`: C4–C7, treble clef.
- `viola.ly`: C3–C6, alto and treble clefs.
- `cello.ly`: C2–C5, bass and tenor clefs.
- `ly/`: the 16 LilyPond snippets and shared engraving defaults used by the
  preface.
- `chapters/`: the Preface, Violin, Viola, and Cello document sections.
- `galamian-scales.lytex`: the ElegantBook/LilyPond-book entry point and
  document-wide configuration.
