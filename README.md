# HarfAra examples

Runnable example apps for [HarfAra](https://github.com/harfara/HarfAra), the
pure-V font and text package. They live here — outside the library — so they
can evolve without touching it, and the library stays lean: it never imports
an example.

## What is here

- `gallery/` — the interactive feature gallery: one window, a live page for
  each of fourteen HarfAra features, including the glyph editor (see
  [`gallery/`](gallery/) and [`gallery/glyph_edit`](gallery/glyph_edit/)).
- `corpus/` — the tiny font-resolution helper the gallery uses to find fonts.
  It is a module the gallery imports, not a program.
- `hello/`, `bidi/`, `fallback/`, `kerning/`, `features/`, `glyph_grid/`,
  `line_break/`, `rtl_line/`, `spacing/`, `caret/`, `mark_stack/` — small
  corpus-only programs: shape something, draw a PNG beside the program, quit.
  Each keeps its own copy of the drawing helper (`paint.v`) on purpose, so a
  program never depends on a sibling directory to save a few hundred lines.
- `easy/` — the same hello-world idea through the `harfara.easy` one-call
  layer, with its output committed as the single preview (`easy/easy.png` is
  force-added; every other `*.png` is gitignored output).

## Prerequisites

- V built from source, the way HarfAra's CI installs it (shallow `vlang/v`
  clone plus `make` / `makev.bat`).
- A HarfAra checkout (the library) and, for the gallery only, a `ui2` checkout
  (the UI framework the gallery builds on). Check them out side by side so the
  directory names on the module path read `harfara`, `ui2`, and this repo — e.g.
  `Projects/{harfara,ui2,examples}` with `VMODULES` pointing at `Projects`.
  `import corpus` and `import gallery.glyph_edit` resolve inside this repo;
  `harfara.*` and `ui2` resolve to the sibling checkouts.
- Fonts: the programs name committed corpus faces. They resolve through
  `corpus.font()` in this order: `$HARFARA_EXAMPLE_FONTS` (a directory you
  name — point it at a HarfAra checkout's `testdata/fonts`), then the
  platform font directory (Windows only). The committed-corpus middle leg
  applies only inside the main repository.

## Run

From this directory:

```sh
v run ./gallery
```

Or from inside `gallery/`:

```sh
cd gallery
v run .
```

The custom gg renderer (same text, no native controls) builds with ui2's
custom-rendering define — this is also the cross-platform path, since the
native backend is Windows-only:

```sh
v -d ui2_custom_rendering run ./gallery
```

A program importing both `gg` and `harfara` does not build (two
`STB_TRUETYPE_IMPLEMENTATION`s in one C unit), so any viewer stays a
separate program that knows nothing about text.

## The small programs

Each one runs the same way, from its own directory:

```sh
cd hello && v run .
```

which shapes its text, writes the PNG beside the program (`hello.png`), and
prints the path. Renders are output, not source: `*.png` is gitignored, so a
run that draws looks the same as a run that changed what it draws unless you
look at the picture. They find fonts through `corpus.font()`, so point
`HARFARA_EXAMPLE_FONTS` at a HarfAra checkout's `testdata/fonts` first (the
platform font directory is the Windows-only fallback).

## Test

The gallery is exercised interactively. The headless half has pins:
`glyph_editor_test.v` at the root drives the pure edit/rebuild path with no
window and no ui2; the `corpus` helper's own pins live beside it
(`corpus/corpus_test.v`, resolution order). Both need a corpus face —
point `HARFARA_EXAMPLE_FONTS` at a HarfAra checkout's `testdata/fonts`
first, then:

```sh
v test glyph_editor_test.v
cd corpus && v test .
```

Without a findable font the gallery test skips aloud instead of failing.

## License

MIT — see [LICENSE](LICENSE). The fonts the pages open are found, not
shipped: SIL OFL faces from a HarfAra checkout or fonts installed on the
host.
