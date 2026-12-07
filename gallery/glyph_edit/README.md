# glyph_edit — headless half of the gallery's glyph editor

This module holds no window and no ui2 state. It reads a glyph's points
through the shape API, applies pure edits to a copied outline, and writes
the result back into a fresh sfnt with `font.Builder`:

- `open(font, gid)` decodes one glyph into an `Outline` (points in contour
  order with per-contour ends, design units; `on_curve` is the TrueType flag).
- `moved(outline, index, dx, dy)`, `toggled(outline, index)` and
  `clone(outline)` edit the copy and return it; the source font is never
  touched.
- `rebuild(source, outline)` splices the edited `glyf`/`loca` back into a
  copy of every other table byte-for-byte, recomputes the directory
  checksums and `head.checkSumAdjustment`, and returns file bytes that load
  with `shape.load_font_bytes` and sum to `0xB1B0AFBA`.
- `whole_file_sum(data)` is the checksum helper the rebuild is pinned
  against.

The editor page in the gallery calls these functions directly; the headless
pins (`glyph_editor_test.v`) currently run in the main HarfAra repository's
suite and move here with the migration that also removes them there.
