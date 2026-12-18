extends CanvasLayer
## Autoload "TelaCorpo": the sinister "inside Dante" screen. TelaCorpo.alternar() opens/closes (pauses the game).

const SLOTS_ESQ := ["OLHOS", "PRESAS", "PULMÕES", "BRAÇOS", "PELE"]
const SLOTS_DIR := ["CORAÇÃO", "ESTÔMAGO", "FÍGADO", "MÃOS", "ASAS"]
# point inside the 16x16 Dante sprite for each slot
const PONTO := {
	"OLHOS": Vector2(7.5, 7), "PRESAS": Vector2(7.5, 9.5), "PULMÕES": Vector2(6, 11.5), "BRAÇOS": Vector2(2.5, 12),
	"PELE": Vector2(3.5, 6), "CORAÇÃO": Vector2(9, 11.5), "ESTÔMAGO": Vector2(7.5, 12.8), "FÍGADO": Vector2(9.5, 13),
	"MÃOS": Vector2(12.5, 13), "ASAS": Vector2(14, 10.5),
}

var aberta := false
var t := 0.0
var fala := "VOCÊ NÃO CONSEGUE BEBER SOZINHO, PEQUENO. EU BEBO POR NÓS."
var hover_x := false
var x_rect := Rect2()
var tela := Node2D.new()


func _ready() -> void:
	layer = 40
	process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(tela)
	tela.draw.connect(_desenhar)
	visible = false
	Corpo.hospede_fala.connect(func(s): fala = s)


func alternar() -> void:
	aberta = not aberta
	visible = aberta
	get_tree().paused = aberta


func _input(e: InputEvent) -> void:
	if not aberta:
		return
	if e is InputEventMouseMotion:
		hover_x = x_rect.has_point(e.position)
	var clicou_x: bool = e is InputEventMouseButton and e.pressed and x_rect.has_point(e.position)
	if e.is_action_pressed("ui_cancel") or clicou_x:
		alternar()
		get_viewport().set_input_as_handled()


func _process(dt: float) -> void:
	if aberta:
		t += dt
		tela.queue_redraw()


func _desenhar() -> void:
	var vp := tela.get_viewport_rect().size
	var beat := pow(maxf(0.0, sin(t * 5.0)), 8.0)  # heartbeat pulse
	tela.draw_rect(Rect2(Vector2.ZERO, vp), Color("1c060c").lerp(Color("2e0a14"), beat))
	var rng := RandomNumberGenerator.new()
	rng.seed = 42
	for i in 14:  # veins crawling in from the edges
		var p := Vector2(rng.randf() * vp.x, 0 if i % 2 else vp.y)
		for k in 10:
			var q := p + Vector2(rng.randf_range(-18, 18), rng.randf_range(10, 22) * (1 if i % 2 else -1))
			tela.draw_line(p, q, Color(0.55, 0.08, 0.16, 0.35 + beat * 0.3), 1.0)
			p = q

	var sc := 9
	var c := Vector2(vp.x / 2, vp.y / 2 + 10)
	var tl := c - Vector2(8, 8) * sc
	Px.spr(tela, "dante", 0, c, 16, sc, true, Color("4a0c1a").lerp(Color("6e1426"), beat))
	Corpo.desenhar_visual(tela, tl, sc)

	# the Hóspede: a purple worm coiled in the belly, longer with hunger
	var seg := 3 + Corpo.fome * 3
	for i in seg:
		var a := t * 3.0 + i * 0.5
		var p: Vector2 = tl + PONTO["ESTÔMAGO"] * sc + Vector2(cos(a) * (6 + i * 1.6), sin(a * 1.3) * 5 + i * 0.6)
		tela.draw_circle(p, 3.2 - i * 0.05, Px.PAL.P)
		tela.draw_circle(p, 2.2 - i * 0.05, Px.PAL.p)
	tela.draw_circle(tl + PONTO["CORAÇÃO"] * sc, 5 + beat * 3, Px.PAL.r)

	for lado in 2:
		var lista: Array = SLOTS_ESQ if lado == 0 else SLOTS_DIR
		for i in lista.size():
			var slot: String = lista[i]
			var y := 52 + i * 38
			var x := 12 if lado == 0 else int(vp.x) - 128
			var itens := Corpo.itens.filter(func(p): return p.get("slot", "") == slot)
			var ponto: Vector2 = tl + PONTO[slot] * sc
			var cor: Color = Data.TAG_COL[itens[-1].kind] if itens else Px.PAL.b
			tela.draw_line(Vector2(x + (116 if lado == 0 else 0), y + 3), ponto, Color(cor, 0.6), 1.0)
			tela.draw_circle(ponto, 2.5 + beat, cor)
			Px.text(tela, slot, Vector2(x, y), Px.PAL.q)
			if itens.is_empty():
				Px.text(tela, "VAZIO", Vector2(x, y + 10), Px.PAL.b)
			for j in mini(itens.size(), 2):
				Px.text(tela, itens[-1 - j].name, Vector2(x, y + 10 + j * 9), Data.TAG_COL[itens[-1 - j].kind])

	Px.text(tela, "DENTRO DE DANTE", Vector2(vp.x / 2, 8), Px.PAL.m, 2, true)
	var o := Corpo.contar("ORGAO")
	var pa := Corpo.contar("PARASITA")
	Px.text(tela, "ÓRGÃOS %d   PARASITA %d   FOME %d   CRESCIMENTO X%.2f" % [o, pa, Corpo.fome, Corpo.crescimento()], Vector2(vp.x / 2, 26), Px.PAL.w, 1, true)
	for i in Px.wrap("O HÓSPEDE: \"%s\"" % fala, 70).size():
		Px.text(tela, Px.wrap("O HÓSPEDE: \"%s\"" % fala, 70)[i], Vector2(vp.x / 2, vp.y - 26 + i * 9), Px.PAL.p, 1, true)
	x_rect = Px.close_button(tela, vp, hover_x)
