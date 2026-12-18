extends CanvasLayer
## Autoload "Roleta": the casino level-up. Pauses the game, the player spins, the prize goes into Corpo.
##
## Game side:  Roleta.abrir()      -> one spin (call on level up; calls stack up)
##             Roleta.abrir(2)     -> golden spin with 2 JACKPOT slices (bosses, elites)
## Signals:    premio(p) for every prize won (JACKPOT = 3), fechou when no spins are left.

signal premio(p: Dictionary)
signal fechou

var jackpots_extra := 0  # permanent bonus (Crypt upgrade)
var pendentes: Array[int] = []
var estado := "fechada"  # fechada, pronta, girando, resultado
var fatias: Array = []
var ganhos: Array = []
var ang := 0.0
var vel := 0.0
var t := 0.0
var ultimo := -1
var parts: Array = []
var shake := 0.0
var flash := 0.0
var tela := Node2D.new()
var _sons := {}
var _players: Array = []


func _ready() -> void:
	layer = 50
	process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(tela)
	tela.draw.connect(_desenhar)
	for i in 4:
		var a := AudioStreamPlayer.new()
		add_child(a)
		_players.append(a)
	visible = false


func som(n: String, pitch := 1.0) -> void:
	if not _sons.has(n):
		_sons[n] = load("res://assets/%s.wav" % n)
	var a: AudioStreamPlayer = _players.pop_front()
	_players.append(a)
	a.stream = _sons[n]
	a.pitch_scale = pitch
	a.play()


func abrir(jackpots := 1) -> void:
	pendentes.append(jackpots)
	if estado == "fechada":
		_montar()


func _montar() -> void:
	estado = "pronta"
	visible = true
	get_tree().paused = true
	t = 0.0
	var pool := Data.PRIZES.filter(func(p): return not p.get("rare", false) or (Corpo.qtd(p.id) == 0 and randf() < 0.3))
	pool.shuffle()
	fatias = []
	for i in 8:
		var f: Dictionary = pool[i % pool.size()].duplicate()
		f.col = Data.TAG_COL[f.kind]
		fatias.append(f)
	var nj := clampi(pendentes[0] + jackpots_extra, 1, 4)
	for j in nj:
		fatias[j * (8 / nj)] = {kind = "JACKPOT", short = "JACKPOT!", name = "JACKPOT", col = Data.TAG_COL.JACKPOT}
	ang = randf() * TAU
	som("levelup")


func _idx() -> int:
	var seg := TAU / fatias.size()
	return int(fposmod(-PI / 2 - ang, TAU) / seg) % fatias.size()


func _input(e: InputEvent) -> void:
	if estado == "fechada":
		return
	var go: bool = e.is_action_pressed("ui_accept") or (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT)
	if not go:
		return
	get_viewport().set_input_as_handled()
	if estado == "pronta":
		vel = randf_range(15.0, 20.0)
		estado = "girando"
		som("shoot", 0.6)
	elif estado == "resultado" and t > 0.7:
		_proximo()


func _process(dt: float) -> void:
	if estado == "fechada":
		return
	t += dt
	shake = maxf(0.0, shake - dt * 25.0)
	flash = maxf(0.0, flash - dt * 2.0)
	if estado == "girando":
		ang += vel * dt
		vel = maxf(0.0, vel - dt * (vel * 0.45 + 1.0))
		var i := _idx()
		if i != ultimo:
			ultimo = i
			som("tick", 1.0 + clampf((20.0 - vel) / 20.0, 0.0, 1.0) * 0.8)  # pitch climbs as it slows
		if vel <= 0.0:
			_resultado()
	for p in parts:
		p.v.y += 160.0 * dt
		p.pos += p.v * dt
		p.t -= dt
	parts = parts.filter(func(p): return p.t > 0.0)
	tela.queue_redraw()


func _resultado() -> void:
	estado = "resultado"
	t = 0.0
	var f: Dictionary = fatias[_idx()]
	if f.kind == "JACKPOT":
		var pool := Data.PRIZES.filter(func(p): return not p.get("rare", false))
		pool.shuffle()
		ganhos = pool.slice(0, 3)
		som("jackpot")
		shake = 10.0
		flash = 1.0
		_chuva(90)
	else:
		ganhos = [f]
		som("buy")
		shake = 3.0
		flash = 0.4
		_chuva(20)
	for p in ganhos:
		Corpo.adicionar(p)
		premio.emit(p)


func _proximo() -> void:
	pendentes.pop_front()
	if not pendentes.is_empty():
		_montar()
		return
	estado = "fechada"
	visible = false
	parts.clear()
	get_tree().paused = false
	fechou.emit()


func _chuva(n: int) -> void:
	var vp := tela.get_viewport_rect().size
	for i in n:
		parts.append({pos = Vector2(randf() * vp.x, randf_range(-60.0, -8.0)), v = Vector2(randf_range(-30, 30), randf_range(0, 60)), t = 3.0, f = randi() % 2})


func _desenhar() -> void:
	var vp := tela.get_viewport_rect().size
	tela.draw_rect(Rect2(Vector2.ZERO, vp), Color(0.05, 0.02, 0.08, 0.85))
	var c := Vector2(vp.x * 0.3, vp.y * 0.55) + Vector2(randf_range(-1, 1), randf_range(-1, 1)) * shake
	for i in 12:  # light rays behind the wheel
		var a := t * 0.4 + i * TAU / 12
		tela.draw_colored_polygon(PackedVector2Array([c, c + Vector2.from_angle(a - 0.12) * 260, c + Vector2.from_angle(a + 0.12) * 260]), Color(1, 0.8, 0.3, 0.05))
	Px.wheel(tela, c, 84, fatias, ang, t)

	var x := vp.x * 0.6
	Px.text(tela, "ROLETA DO INFERNO", Vector2(x, 24), Px.PAL.g, 2)
	if pendentes.size() > 1:
		Px.text(tela, "+%d GIROS NA FILA" % (pendentes.size() - 1), Vector2(x, 40), Px.PAL.y)
	match estado:
		"pronta":
			var y := 64
			for k in [["ORGAO", "ÓRGÃO: FRACO AGORA, CRESCE COM VOCÊ"], ["PARASITA", "PARASITA: FORTE AGORA. O HÓSPEDE COBRA"],
					["ARMA", "ARMA: MELHORA ADAGA E ESTILINGUE"], ["JACKPOT", "JACKPOT: 3 PRÊMIOS DE UMA VEZ"]]:
				tela.draw_rect(Rect2(x, y - 1, 7, 7), Px.PAL.k)
				tela.draw_rect(Rect2(x + 1, y, 5, 5), Data.TAG_COL[k[0]])
				for j in Px.wrap(k[1], 38).size():
					Px.text(tela, Px.wrap(k[1], 38)[j], Vector2(x + 11, y + j * 9), Px.PAL.w)
				y += 22
			if int(t * 2.5) % 2 == 0:
				Px.text(tela, "ESPAÇO OU CLIQUE PARA GIRAR", Vector2(x, vp.y - 40), Px.PAL.y)
		"girando":
			Px.text(tela, "RIEN NE VA PLUS..." if vel < 6.0 else "GIRANDO...", Vector2(x, 70), Px.PAL.w, 2)
		"resultado":
			var y := 64
			if ganhos.size() > 1:
				var cols := [Px.PAL.g, Px.PAL.r, Px.PAL.y, Px.PAL.p]
				Px.text(tela, "JACKPOT!!!", Vector2(x + 60, y + sin(t * 12.0) * 2), cols[int(t * 10) % 4], 3, true)
				y += 30
			for p in ganhos:
				Px.text(tela, p.name, Vector2(x, y), Data.TAG_COL[p.kind], 2 if ganhos.size() == 1 else 1)
				y += 18 if ganhos.size() == 1 else 10
				for line in Px.wrap(p.desc, 40):
					Px.text(tela, line, Vector2(x, y), Px.PAL.q)
					y += 9
				y += 6
			if t > 0.7 and int(t * 2.5) % 2 == 0:
				Px.text(tela, "ESPAÇO PARA CONTINUAR", Vector2(x, vp.y - 40), Px.PAL.y)
	for p in parts:
		Px.spr(tela, "coin", (p.f + int(p.t * 8)) % 2, p.pos, 8)
	if flash > 0.0:
		tela.draw_rect(Rect2(Vector2.ZERO, vp), Color(1, 0.95, 0.7, flash * 0.5))
