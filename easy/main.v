// Easy-mode hello world: one font file, one string, one bitmap.
//
// render_text runs the whole pipeline (normalization, bidi, joining,
// GSUB/GPOS, rasterization) behind a single call; layout_text and
// shape_text answer the same line as positioned and unpositioned glyphs.
// The PNG writer below is deliberately local: the standard library has zlib
// and a checksum but no image format, and a file is enough to look at.
module main

import os
import compress.zlib
import hash.crc32
import harfara.easy

// font_path finds Amiri-Regular.ttf: first the directory the caller names,
// then the usual side-by-side checkouts. An example that silently drew
// .notdef boxes would prove nothing, so a missing font is a loud error.
fn font_path() string {
	for d in [os.getenv('HARFARA_EXAMPLE_FONTS'), '../HarfAra/testdata/fonts',
		'../../vtext/testdata/fonts'] {
		if d == '' {
			continue
		}
		p := os.join_path(d, 'Amiri-Regular.ttf')
		if os.exists(p) {
			return p
		}
	}
	return ''
}

fn main() {
	fp := font_path()
	if fp == '' {
		eprintln('set HARFARA_EXAMPLE_FONTS to a directory holding Amiri-Regular.ttf')
		exit(1)
	}
	bm := easy.render_text(easy.RenderOptions{
		font_path: fp
		text:      'Hello سلام'
		size:      32
	}) or { panic('cannot render: ${err}') }
	println('bitmap ${bm.width}x${bm.height} ink=${bm.ink_sum()}')
	write_png('easy.png', bm.width, bm.height, bm.coverage)
	shaped := easy.shape_text(easy.RenderOptions{
		font_path: fp
		text:      'Hello سلام'
		size:      32
	}) or { panic('cannot shape: ${err}') }
	laid := easy.layout_text(easy.RenderOptions{
		font_path: fp
		text:      'Hello سلام'
		size:      32
	}) or { panic('cannot lay out: ${err}') }
	println('shaped ${shaped.len} glyphs, laid out ${laid.len} glyphs')
}

// write_png encodes 8-bit grey coverage as a PNG beside the program.
fn write_png(name string, w int, h int, px []u8) {
	mut out := [u8(137), 80, 78, 71, 13, 10, 26, 10]
	mut ihdr := []u8{}
	ihdr << be32(u32(w))
	ihdr << be32(u32(h))
	ihdr << u8(8)
	ihdr << u8(0)
	ihdr << u8(0)
	ihdr << u8(0)
	ihdr << u8(0)
	out << png_chunk('IHDR', ihdr)
	mut raw := []u8{cap: h * (1 + w)}
	for y in 0 .. h {
		raw << u8(0)
		raw << px[y * w..(y + 1) * w]
	}
	out << png_chunk('IDAT', zlib.compress(raw) or { panic('deflate failed') })
	out << png_chunk('IEND', []u8{})
	os.write_file(name, out.bytestr()) or { panic('cannot write ${name}: ${err}') }
	println('wrote ${name} (${w}x${h})')
}

// png_chunk wraps one piece of a PNG in its length, type and checksum. The
// checksum covers the type as well as the data, which is what a reader checks.
fn png_chunk(kind string, data []u8) []u8 {
	mut out := []u8{}
	out << be32(u32(data.len))
	mut body := []u8{}
	body << kind.bytes()
	body << data
	out << body
	out << be32(crc32.sum(body))
	return out
}

// be32 writes one number the way a PNG stores it.
fn be32(v u32) []u8 {
	return [u8(v >> 24), u8(v >> 16), u8(v >> 8), u8(v)]
}
