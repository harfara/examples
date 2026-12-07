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

## Prerequisites

- V built from source, the way HarfAra's CI installs it (shallow `vlang/v`
  clone plus `make` / `makev.bat`).
- A HarfAra checkout (the library) and a `ui2` checkout (the UI framework
  the gallery builds on). Check the three out side by side so the directory
  names on the module path read `harfara`, `ui2`, and this repo — e.g.
  `Projects/{harfara,ui2,examples}` with `VMODULES` pointing at `Projects`.
  `import corpus` and `import gallery.glyph_edit` resolve inside this repo;
  `harfara.*` and `ui2` resolve to the sibling checkouts.
- Fonts: gallery pages name committed corpus faces. They resolve through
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

## Test

There is no test runner here yet. The gallery is exercised interactively;
the corpus helper's pins (`corpus` resolution order) and the headless glyph
editor pins (`glyph_editor_test.v`) currently run in the main repository's
suite and move here with the migration that also removes them there.

## License

MIT — see [LICENSE](LICENSE). The fonts the pages open are found, not
shipped: SIL OFL faces from a HarfAra checkout or fonts installed on the
host.
