class_name Px
## Pixel helpers shared by the modules: bitmap font, sprites, roulette wheel.

const PAL := {
	"k": Color("1a1020"), "n": Color("2b1830"), "w": Color("f4f0e8"), "q": Color("b8b0c8"), "v": Color("e8dcef"),
	"r": Color("d6304a"), "R": Color("8a1a30"), "m": Color("ff6b6b"), "g": Color("f5c542"), "G": Color("b07a1e"),
	"y": Color("fff6a0"), "o": Color("f08a24"), "c": Color("6ad1e3"), "C": Color("2a7fa8"), "p": Color("9b5de5"),
	"P": Color("5a2a8a"), "e": Color("3fa34d"), "b": Color("3a3a5c"),
}
const GLYPHS := "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ !?.:%+-/'(),\"><=*ÁÀÂÃÉÊÍÓÔÕÚÇ"
static var _tex := {}


static func tex(name: String) -> Texture2D:
	if not _tex.has(name):
		_tex[name] = load("res://assets/%s.png" % name)
	return _tex[name]


static func text_w(s: String, sc := 1) -> int:
	return s.length() * 4 * sc - sc


## Draws text with the 3x5 pixel font. p = top-left of capital letters.
static func text(ci: CanvasItem, s: String, p: Vector2, col := Color.WHITE, sc := 1, center := false, shadow := true) -> void:
	var font := tex("font")
	s = s.to_upper()
	if center:
		p.x -= text_w(s, sc) / 2.0
	p = p.round()
	for i in s.length():
		var gi := GLYPHS.find(s[i])
		if gi < 0:
			continue
		var src := Rect2(gi * 4, 0, 3, 8)
		var dst := Rect2(p.x + i * 4 * sc, p.y - 2 * sc, 3 * sc, 8 * sc)
		if shadow:
			ci.draw_texture_rect_region(font, Rect2(dst.position + Vector2(sc, sc), dst.size), src, Color(0.06, 0.02, 0.08, col.a))
		ci.draw_texture_rect_region(font, dst, src, col)


static func wrap(s: String, n: int) -> PackedStringArray:
	var out := PackedStringArray()
	var line := ""
	for w in s.split(" "):
		if line != "" and line.length() + w.length() + 1 > n:
			out.append(line)
			line = w
		else:
			line = w if line == "" else line + " " + w
	if line != "":
		out.append(line)
	return out


## Sprite sheets: frames side by side, row 1 = white flash version.
static func spr(ci: CanvasItem, name: String, frame: int, center: Vector2, size: int, sc := 1, flash := false, mod := Color.WHITE) -> void:
	var src := Rect2(frame * size, size if flash else 0, size, size)
	var s := size * sc
	ci.draw_texture_rect_region(tex(name), Rect2((center - Vector2(s, s) / 2).round(), Vector2(s, s)), src, mod)


## Pixel "X" close button. Returns its rect so callers can hit-test clicks.
static func close_button(ci: CanvasItem, vp: Vector2, hover: bool) -> Rect2:
	var r := Rect2(vp.x - 17, 4, 13, 13)
	ci.draw_rect(r, PAL.k)
	ci.draw_rect(r.grow(-1), PAL.r if hover else PAL.R)
	for i in 7:
		ci.draw_rect(Rect2(r.position + Vector2(3 + i, 3 + i), Vector2.ONE), PAL.w)
		ci.draw_rect(Rect2(r.position + Vector2(9 - i, 3 + i), Vector2.ONE), PAL.w)
	return r


## Roulette wheel. slices: [{col: Color, short: String}], ang = rotation, t = time (blinking bulbs).
static func wheel(ci: CanvasItem, c: Vector2, r: float, slices: Array, ang: float, t: float, labels := true) -> void:
	var n := slices.size()
	var seg := TAU / n
	ci.draw_circle(c, r + 6, PAL.k)
	for i in n:
		var a0 := ang + i * seg
		var pts := PackedVector2Array([c])
		for k in 9:
			pts.append(c + Vector2.from_angle(a0 + seg * k / 8.0) * r)
		var col: Color = slices[i].col
		ci.draw_colored_polygon(pts, col.darkened(0.18) if i % 2 else col)
		ci.draw_line(c, c + Vector2.from_angle(a0) * r, PAL.k, 1.0)
	ci.draw_arc(c, r + 2, 0, TAU, 64, PAL.G, 3.0)
	for j in 20:
		var on := (int(t * 8) + j) % 2 == 0
		ci.draw_circle(c + Vector2.from_angle(j * TAU / 20) * (r + 2), 1.6, PAL.y if on else PAL.G)
	if labels:
		for i in n:
			ci.draw_set_transform(c, ang + (i + 0.5) * seg, Vector2.ONE)
			text(ci, slices[i].short, Vector2(r * 0.28, -2), PAL.w)
		ci.draw_set_transform(Vector2.ZERO, 0, Vector2.ONE)
	ci.draw_circle(c, 9, PAL.k)
	ci.draw_circle(c, 7, PAL.g)
	ci.draw_circle(c, 3, PAL.G)
	# pointer on top
	ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-6, -r - 9), c + Vector2(6, -r - 9), c + Vector2(0, -r + 3)]), PAL.k)
	ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-4, -r - 8), c + Vector2(4, -r - 8), c + Vector2(0, -r + 1)]), PAL.w)
