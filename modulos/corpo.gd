extends Node
## Autoload "Corpo": what lives inside Dante.
## Organs (ORGAO) start weak and grow every cleared circle. Mutations (PARASITA) are strong now
## and feed the Hóspede's hunger. The mix decides the ending.
##
## Game side: call Corpo.circulo_vencido() when a circle is cleared, read Corpo.bonus() to apply
## stats, draw Corpo.desenhar_visual(canvas, dante_top_left, scale) over Dante's sprite.

signal mudou
signal hospede_fala(texto: String)

var itens: Array = []
var fome := 0
var circulos := 0


func reset() -> void:
	itens.clear()
	fome = 0
	circulos = 0
	mudou.emit()


func adicionar(p: Dictionary) -> void:
	itens.append(p)
	if p.kind == "PARASITA":
		fome += 1
		hospede_fala.emit(Data.HOSPEDE_TALK[mini(fome - 1, Data.HOSPEDE_TALK.size() - 1)])
	elif p.kind == "ORGAO" and randf() < 0.5:
		hospede_fala.emit(Data.HOSPEDE_ORGAO.pick_random())
	mudou.emit()


func circulo_vencido() -> void:
	circulos += 1
	mudou.emit()


func crescimento() -> float:
	return 1.0 + 0.15 * circulos


func contar(kind: String) -> int:
	return itens.filter(func(p): return p.kind == kind).size()


func qtd(id: String) -> int:
	return itens.filter(func(p): return p.id == id).size()


## "VERDADEIRO" needs the true fangs and at least as many organs as mutations.
func caminho() -> String:
	return "VERDADEIRO" if qtd("presas") > 0 and contar("ORGAO") >= contar("PARASITA") else "PARASITA"


## Summed stat bonuses. Multipliers start at 1.0, additive values at 0.
func bonus() -> Dictionary:
	var g := crescimento()
	var b := {
		vida_max = 0, velocidade = 1.0, dano_adaga = 1.0, dano_estilingue = 1.0, cadencia = 1.0,
		pedras_extra = 0, critico = 0.0, alcance = 1.0, esquiva = 0.0, sangue_abate = 1.0,
		dreno_sangue = 1.0, cura_vel = 1.0, morcego_recarga = 1.0, morcego_dano = 0.0,
		espinhos = 0.0, quiques = 0, dados = 0,
	}
	for p in itens:
		match p.id:
			"coracao": b.vida_max += 1 + int(circulos / 3)
			"pulmao":
				b.velocidade += 0.10 * g
				b.morcego_recarga *= 1.0 - 0.12 * g
			"estomago":
				b.dreno_sangue *= 1.0 - 0.2 * g
				b.sangue_abate += 0.3 * g
			"figado": b.esquiva += 0.10 * g
			"olho":
				b.critico += 0.08 * g
				b.alcance += 0.1 * g
			"maos": b.cadencia += 0.15 * g
			"braco": b.dano_adaga += 0.2 * g
			"asas": b.morcego_dano += 3.0 * g
			"presas": b.cura_vel += 0.5
			"tentaculo": b.dano_adaga += 0.6
			"olhos_h": b.pedras_extra += 2
			"boca": b.sangue_abate += 1.0
			"espinhos":
				b.espinhos += 4.0
				b.vida_max += 1
			"verme": b.vida_max += 2
			"mosca": b.velocidade += 0.25
			"adaga": b.dano_adaga += 0.25
			"elastico":
				b.pedras_extra += 1
				b.dano_estilingue += 0.1
			"ricochete": b.quiques += 1
			"orbita": b.dados += 1
	b.esquiva = minf(b.esquiva, 0.5)
	b.morcego_recarga = maxf(b.morcego_recarga, 0.3)
	return b


## Isaac-style look: every item with `look` pixels changes Dante. tl = sprite top-left.
func desenhar_visual(ci: CanvasItem, tl: Vector2, sc := 1, flip := false) -> void:
	for p in itens:
		if not p.has("look"):
			continue
		for px in p.look:
			var x: int = 15 - px[0] if flip else px[0]
			ci.draw_rect(Rect2(tl + Vector2(x, px[1]) * sc, Vector2(sc, sc)), Px.PAL[px[2]])
	if fome >= 3:  # purple veins creep over the face
		for v in [[5, 5], [10, 6], [4, 8]].slice(0, mini(fome - 2, 3)):
			ci.draw_rect(Rect2(tl + Vector2(15 - v[0] if flip else v[0], v[1]) * sc, Vector2(sc, sc)), Px.PAL.p)
