# Easy Mode hello world

Renders one mixed line (`Hello سلام`) through `harfara.easy.render_text`:
one font path, one string, one bitmap. `layout_text` and `shape_text`
answer the same line as positioned and unpositioned glyphs; the program
prints all three answers, then writes the pixels.

## Run

From this directory, with `harfara` on the module path and a corpus
visible through `HARFARA_EXAMPLE_FONTS`:

```sh
# PowerShell
$env:VMODULES='C:\Users\MR\Projects'   # the directory holding the checkouts
$env:HARFARA_EXAMPLE_FONTS='C:\Users\MR\Projects\vtext\testdata\fonts'
v run .
```

Without arguments the program looks for `Amiri-Regular.ttf` in
`$HARFARA_EXAMPLE_FONTS`, then in a `HarfAra` or `vtext` checkout beside
this repo, and refuses loudly when none answers.

## Expected output

```
bitmap 176x76 ink=292191
wrote easy.png (176x76)
shaped 9 glyphs, laid out 9 glyphs
```

(numbers move with the font; what matters is positive ink and a box the
size of the line). `easy.png` is the render itself: mixed-direction text,
shaped, laid out and rasterized in three calls.
