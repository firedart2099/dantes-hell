extends Node2D
## Test bench for the modules. SPACE spin, J golden spin, I inside Dante, R reset.
## Run with `-- shot` to save screenshots to user:// and quit (used for automated checks).

var t := 0.0
var log_premios: Array = []


func _ready() -> void:
	texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	Roleta.premio.connect(func(p): log_premios.push_front(p))
	if "shot" in OS.get_cmdline_user_args():
		_shots()


func _unhandled_input(e: InputEvent) -> void:
	if not e is InputEventKey or not e.pressed or e.echo:
		return
	match e.keycode:
		KEY_SPACE: Roleta.abrir()
		KEY_J: Roleta.abrir(2)
		KEY_I: TelaCorpo.alternar()
		KEY_R:
			Corpo.reset()
			log_premios.clear()


func _process(dt: float) -> void:
	t += dt
	queue_redraw()


func _draw() -> void:
	var vp := get_viewport_rect().size
	draw_texture_rect(Px.tex("floor"), Rect2(Vector2.ZERO, vp), true, Color("7a2614"))
	var c := Vector2(150, 140)
	var sc := 5
	Px.spr(self, "dante", int(t * 4) % 2, c + Vector2(0, sin(t * 3) * 2).round(), 16, sc)
	Corpo.desenhar_visual(self, (c + Vector2(0, sin(t * 3) * 2).round()) - Vector2(8, 8) * sc, sc)
	Px.text(self, "BANCADA DE TESTE DOS MÓDULOS", Vector2(vp.x / 2, 10), Px.PAL.g, 2, true)
	Px.text(self, "ESPAÇO: GIRAR   J: GIRO DE OURO   I: DENTRO DE DANTE   R: RESETAR", Vector2(vp.x / 2, vp.y - 14), Px.PAL.w, 1, true)
	var b := Corpo.bonus()
	var y := 40
	for k in b:
		Px.text(self, "%s: %s" % [k, str(snappedf(b[k], 0.01))], Vector2(290, y), Px.PAL.q)
		y += 9
	Px.text(self, "CAMINHO: " + Corpo.caminho(), Vector2(40, 40), Px.PAL.p if Corpo.caminho() == "PARASITA" else Px.PAL.r)
	for i in mini(log_premios.size(), 6):
		Px.text(self, log_premios[i].name, Vector2(40, 200 + i * 9), Data.TAG_COL[log_premios[i].kind])


func _shots() -> void:
	var dir := OS.get_cmdline_user_args()[-1]
	await get_tree().create_timer(0.3).timeout
	Roleta.abrir(2)
	await get_tree().create_timer(0.5).timeout
	await _save(dir + "/1_roleta.png")
	Roleta.vel = 16.0
	Roleta.estado = "girando"
	while Roleta.estado != "resultado":
		await get_tree().process_frame
	await get_tree().create_timer(0.4).timeout
	await _save(dir + "/2_resultado.png")
	Roleta._proximo()
	for p in Data.PRIZES.slice(9, 13) + Data.PRIZES.slice(0, 5):
		Corpo.adicionar(p)
	await get_tree().create_timer(0.3).timeout
	await _save(dir + "/3_demo.png")
	TelaCorpo.alternar()
	await get_tree().create_timer(0.5).timeout
	await _save(dir + "/4_corpo.png")
	get_tree().quit()


func _save(path: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(path)
