class_name Data
## All game content: circles, enemies, organs, mutations, story text, shop.

const TAG_COL := {
	"ORGAO": Color("d6304a"), "PARASITA": Color("9b5de5"), "ARMA": Color("2a7fa8"),
	"JACKPOT": Color("f5c542"),
}

# Dante climbs from 9 to 1. floor = ground tint, obst = obstacle sprite, tint = obstacle tint.
const CIRCLES := [
	{num = 9, name = "TRAIÇÃO", sub = "O LAGO CONGELADO ONDE DORMEM OS TRAIDORES.", floor = Color("4a6d96"), obst = "cristal", tint = Color("cfe8ff"),
		enemies = ["diabinho", "morcego"], boss = {name = "GÉLIDA, A CAIXA", spr = "dama", tint = Color("cfe8ff"), pat = ["anel", "chuva"],
		intro = "NINGUÉM SAI DO FUNDO SEM PAGAR, VAMPIRINHO.", defeat = "ELE... SOBE? NINGUÉM SOBE..."}},
	{num = 8, name = "FRAUDE", sub = "SALÃO DOS ESPELHOS. AQUI ATÉ AS CARTAS MENTEM.", floor = Color("4a3670"), obst = "pilar", tint = Color("c9b8ff"),
		enemies = ["diabinho", "morcego", "dado"], boss = {name = "MÃO-LEVE, O TRAPACEIRO", spr = "demonio", tint = Color("c9a6ff"), pat = ["investida", "anel"],
		intro = "TODAS AS CARTAS SÃO MINHAS. ATÉ A SUA.", defeat = "UM BLEFE... QUE NÃO ERA BLEFE."}},
	{num = 7, name = "VIOLÊNCIA", sub = "O RIO DE SANGUE FERVENTE.", floor = Color("6e2030"), obst = "tumba", tint = Color("ffb3b3"),
		enemies = ["diabinho", "dado", "caveira"], boss = {name = "BRUTUS, O SEGURANÇA", spr = "demonio", tint = Color("ff9a9a"), pat = ["investida", "invocar"],
		intro = "TÁ NA LISTA? NÃO TÁ. VOLTA PRO BURACO.", defeat = "...TÁ NA LISTA AGORA."}},
	{num = 6, name = "HERESIA", sub = "CEMITÉRIO DE TÚMULOS EM CHAMAS.", floor = Color("6b3818"), obst = "tumba", tint = Color("ffc28a"),
		enemies = ["morcego", "caveira", "olho"], boss = {name = "A PREGADORA DE CINZAS", spr = "dama", tint = Color("ffb070"), pat = ["chuva", "anel"],
		intro = "UM VAMPIRO QUE NÃO MORDE? HERESIA. QUEIME.", defeat = "QUE HERESIA... LINDA..."}},
	{num = 5, name = "IRA", sub = "O PÂNTANO DE LAVA DO ESTIGE.", floor = Color("7a2614"), obst = "cristal", tint = Color("ff9a6a"),
		enemies = ["diabinho", "dado", "caveira", "olho"], boss = {name = "FÚRIA, O DADO VERMELHO", spr = "demonio", tint = Color("ff6b6b"), pat = ["anel", "investida", "chuva"],
		intro = "SEIS! SEIS! SEMPRE SEIS!", defeat = "...UM. TIREI UM."}},
	{num = 4, name = "AVAREZA", sub = "O SALÃO DE OURO. O CASSINO DE VERDADE.", floor = Color("1f6b35"), obst = "pilar", tint = Color("f5c542"),
		enemies = ["morcego", "dado", "caveira", "olho"], boss = {name = "MIDAS JR., O AGIOTA", spr = "demonio", tint = Color("f5d76e"), pat = ["invocar", "anel", "chuva"],
		intro = "SUA DÍVIDA É DE NOVE MIL ANOS. COM JUROS.", defeat = "FICA... COM O TROCO..."}},
	{num = 3, name = "GULA", sub = "O BANQUETE QUE NUNCA ACABA.", floor = Color("4b6b22"), obst = "tumba", tint = Color("d8f09a"),
		enemies = ["diabinho", "morcego", "caveira", "olho"], boss = {name = "BANQUETE, O BUFÊ ETERNO", spr = "demonio", tint = Color("b8e07a"), pat = ["invocar", "investida", "anel"],
		intro = "TEM SANGUE À VONTADE AQUI, DANTE. COME!", defeat = "SUCO... DE TOMATE?... QUE NOJO..."}},
	{num = 2, name = "LUXÚRIA", sub = "A TEMPESTADE DE VENTO ROSA.", floor = Color("7a3058"), obst = "pilar", tint = Color("ffc0e0"),
		enemies = ["morcego", "dado", "caveira", "olho"], boss = {name = "MADAME VÉRTIGO", spr = "dama", tint = Color("ff9ad0"), pat = ["anel", "chuva", "investida"],
		intro = "FICA, DANTE. AQUI NINGUÉM TE EXILA.", defeat = "VAI... A LUZ TE ESPERA."}},
	{num = 1, name = "LIMBO", sub = "O CASTELO CINZA DOS QUE ESPERAM.", floor = Color("4a4a5c"), obst = "pilar", tint = Color("dcdcec"),
		enemies = ["diabinho", "morcego", "dado", "caveira", "olho"], boss = {}},
]

# Final bosses (after circle 1), chosen by path.
const FINAL_TRUE := {name = "VALÉRIO, O CRUPIÊ", spr = "conde", tint = Color.WHITE, pat = ["anel", "investida", "chuva", "invocar"],
	intro = "VOCÊ NÃO DEVIA TER SUBIDO, SOBRINHO. A CASA SEMPRE GANHA.", defeat = "A ROLETA... PAROU NO ZERO..."}
const FINAL_BAD_1 := {name = "VIRGÍLIA DEVORADA", spr = "dama", tint = Color("b48cff"), pat = ["anel", "chuva", "investida"],
	intro = "DANTE... SOU EU... ELE TÁ AQUI DENTRO... NÃO PARA.", defeat = "OBRIGADA... POR NÃO PARAR..."}
const FINAL_BAD_2 := {name = "O HÓSPEDE, DONO DA CASA", spr = "demonio", tint = Color("9b5de5"), pat = ["anel", "investida", "chuva", "invocar"],
	intro = "VALÉRIO ERA SÓ UMA FICHA. VOCÊ TAMBÉM, PEQUENO.", defeat = "A CASA... SEMPRE... GA..."}

const ENEMIES := {
	"diabinho": {hp = 5.0, spd = 30.0, r = 5.0, xp = 1, blood = Color("d6304a")},
	"morcego": {hp = 3.0, spd = 50.0, r = 5.0, xp = 1, blood = Color("9b5de5")},
	"dado": {hp = 11.0, spd = 24.0, r = 6.0, xp = 2, blood = Color("f4f0e8")},
	"caveira": {hp = 20.0, spd = 20.0, r = 6.0, xp = 3, blood = Color("b8b0c8")},
	"olho": {hp = 8.0, spd = 22.0, r = 6.0, xp = 2, blood = Color("ff6b6b"), ranged = true},
}

# Roulette prizes. kind: ORGAO grows each circle; PARASITA is strong now and adds hunger.
# look = pixels drawn over Dante (offsets from his sprite top-left, 16x16).
const PRIZES := [
	{id = "coracao", kind = "ORGAO", short = "CORAÇÃO", name = "CORAÇÃO DE PEDRA", desc = "+1 VIDA MÁXIMA. CRESCE A CADA CÍRCULO.", slot = "CORAÇÃO"},
	{id = "pulmao", kind = "ORGAO", short = "PULMÕES", name = "PULMÕES DE FOLE", desc = "+10% VELOCIDADE, MORCEGO RECARREGA MAIS RÁPIDO.", slot = "PULMÕES"},
	{id = "estomago", kind = "ORGAO", short = "ESTÔMAGO", name = "ESTÔMAGO SEM FUNDO", desc = "SANGUE DRENA MAIS DEVAGAR. +SANGUE POR ABATE.", slot = "ESTÔMAGO"},
	{id = "figado", kind = "ORGAO", short = "FÍGADO", name = "FÍGADO NEGRO", desc = "10% DE CHANCE DE IGNORAR DANO.", slot = "FÍGADO"},
	{id = "olho", kind = "ORGAO", short = "OLHO", name = "OLHO DE CORVO", desc = "+8% CRÍTICO E MAIS ALCANCE.", slot = "OLHOS", look = [[7, 3, "r"], [8, 3, "r"]]},
	{id = "maos", kind = "ORGAO", short = "MÃOS", name = "MÃOS FIRMES", desc = "ESTILINGUE ATIRA 15% MAIS RÁPIDO.", slot = "MÃOS"},
	{id = "braco", kind = "ORGAO", short = "BRAÇO", name = "BRAÇO DE AÇO", desc = "ADAGA +20% DANO E ALCANCE.", slot = "BRAÇOS"},
	{id = "asas", kind = "ORGAO", short = "ASAS", name = "ASAS DE MORCEGO", desc = "MORCEGO DURA MAIS E MACHUCA.", slot = "ASAS",
		look = [[1, 10, "R"], [0, 9, "R"], [0, 11, "R"], [14, 10, "R"], [15, 9, "R"], [15, 11, "R"]]},
	{id = "presas", kind = "ORGAO", short = "PRESAS!", name = "PRESAS VERDADEIRAS", desc = "RARO. CURA MAIS RÁPIDO. PODE EXPULSAR O HÓSPEDE.", slot = "PRESAS", rare = true,
		look = [[6, 10, "w"], [9, 10, "w"]]},
	{id = "tentaculo", kind = "PARASITA", short = "TENTÁCULO", name = "TENTÁCULO", desc = "ADAGA +60% DANO. AGORA.", slot = "BRAÇOS",
		look = [[0, 12, "p"], [1, 11, "p"], [0, 13, "P"], [1, 14, "p"]]},
	{id = "olhos_h", kind = "PARASITA", short = "MIL OLHOS", name = "OLHOS DO HÓSPEDE", desc = "+2 PEDRAS POR TIRO.", slot = "OLHOS",
		look = [[4, 2, "p"], [11, 2, "p"], [3, 8, "p"], [12, 8, "p"]]},
	{id = "boca", kind = "PARASITA", short = "BOCA", name = "BOCA NO PEITO", desc = "ABATES DÃO O DOBRO DE SANGUE.", slot = "ESTÔMAGO",
		look = [[7, 12, "p"], [8, 12, "p"], [7, 13, "k"], [8, 13, "k"]]},
	{id = "espinhos", kind = "PARASITA", short = "ESPINHOS", name = "ESPINHOS", desc = "QUEM TE TOCA LEVA DANO. +1 VIDA.", slot = "PELE",
		look = [[2, 6, "q"], [13, 6, "q"], [1, 12, "q"], [14, 12, "q"]]},
	{id = "verme", kind = "PARASITA", short = "CORAÇÃO VERME", name = "CORAÇÃO VERME", desc = "+2 VIDA MÁXIMA. AGORA.", slot = "CORAÇÃO"},
	{id = "mosca", kind = "PARASITA", short = "ASAS DE MOSCA", name = "ASAS DE MOSCA", desc = "+25% VELOCIDADE.", slot = "ASAS",
		look = [[1, 9, "c"], [0, 8, "c"], [14, 9, "c"], [15, 8, "c"]]},
	{id = "adaga", kind = "ARMA", short = "AFIAR ADAGA", name = "AFIAR ADAGA", desc = "ADAGA +25% DANO.", slot = ""},
	{id = "elastico", kind = "ARMA", short = "ELÁSTICO", name = "ELÁSTICO NOVO", desc = "+1 PEDRA E +10% DANO NO ESTILINGUE.", slot = ""},
	{id = "ricochete", kind = "ARMA", short = "RICOCHETE", name = "RICOCHETE", desc = "PEDRAS QUICAM +1 VEZ.", slot = ""},
	{id = "orbita", kind = "ARMA", short = "DADOS", name = "DADOS ORBITAIS", desc = "+1 DADO GIRANDO EM VOLTA.", slot = ""},
]

const HOSPEDE_TALK := [
	"VIU COMO É BOM? EU CUIDO DE VOCÊ.",
	"MAIS UM PEDACINHO DE MIM, MAIS UM PEDACINHO DE VOCÊ.",
	"ESSA MORCEGUINHA FALA DEMAIS. NÃO ACHA?",
	"ÓRGÃOS DEMORAM. EU SOU AGORA.",
	"ESTOU COM FOME, DANTE. NÓS ESTAMOS.",
	"QUANDO CHEGARMOS LÁ EM CIMA... A CASA SERÁ NOSSA.",
]
const HOSPEDE_ORGAO := [
	"UM ÓRGÃO? QUE FOFO. VAI DEMORAR PRA CRESCER.",
	"VOCÊ ESTÁ FICANDO... FORTE DEMAIS. NÃO GOSTO.",
	"PARA COM ISSO. VOCÊ PRECISA DE MIM.",
]

const PROLOGUE := [
	"NA CORTE DA NOITE, TODO VAMPIRO NASCE COM PRESAS AFIADAS.",
	"DANTE NASCEU COM DUAS PRESINHAS DE LEITE. E UM CORAÇÃO MOLE DEMAIS.",
	"NA NOITE DA LUA VERMELHA, O REI LÚCIO, SEU PAI, CAIU ENVENENADO.",
	"O TIO VALÉRIO APONTOU PARA O MENINO: \"FOI ELE. O FRACO.\"",
	"SEM JULGAMENTO. SEM DESPEDIDA. DANTE FOI JOGADO NO POÇO SEM FUNDO.",
	"ELE CAIU NOVE CÍRCULOS. ATÉ O LAGO DE GELO NO FUNDO DO INFERNO.",
	"LÁ EMBAIXO, O INFERNO VIROU CASSINO. AS ALMAS SÃO FICHAS. A CASA SEMPRE GANHA.",
	"UMA MORCEGUINHA DE ALMA AZUL POUSOU NO OMBRO DELE: \"OI! EU SOU A VIRGÍLIA. VOCÊ TÁ PERDIDO?\"",
	"E DO GELO, UMA VOZ GENTIL DEMAIS: \"VOCÊ TEM FOME, PEQUENO. E NÃO CONSEGUE BEBER. EU POSSO AJUDAR.\"",
	"SEM PRESAS, DANTE NÃO SOBREVIVE. ELE ACEITOU O HÓSPEDE.",
	"AGORA ELE PRECISA SUBIR. NOVE CÍRCULOS ATÉ A LUZ. E TODA ROLETA PODE PARAR NO SEU NÚMERO.",
]
const LIMBO_TRUE := [
	"NO LIMBO, AS PRESAS VERDADEIRAS DE DANTE FINALMENTE CRESCERAM.",
	"\"NÃO! VOCÊ PRECISA DE MIM!\" GRITOU O HÓSPEDE.",
	"DANTE MORDEU O PRÓPRIO BRAÇO E ARRANCOU O PARASITA. DOEU. VIRGÍLIA SEGUROU A MÃO DELE.",
	"ENTRE AS FICHAS CINZAS, UMA BRILHAVA. ERA O REI LÚCIO.",
	"\"VOCÊ NUNCA FOI FRACO, FILHO. SÓ NUNCA QUIS MACHUCAR NINGUÉM.\"",
	"NA MESA ZERO, O CRUPIÊ TIROU A MÁSCARA. ERA O TIO VALÉRIO.",
]
const LIMBO_BAD := [
	"NO LIMBO, O HÓSPEDE JÁ ERA MAIOR QUE DANTE.",
	"\"OBRIGADO PELA CARONA, PEQUENO. MAS EU PRECISO DE UM CORPO NOVO.\"",
	"ELE PULOU PARA A MORCEGUINHA. VIRGÍLIA GRITOU. DEPOIS PAROU DE GRITAR.",
]
const ENDING_TRUE := [
	"A ROLETA PAROU NO ZERO. PELA PRIMEIRA VEZ EM SETECENTOS ANOS, A CASA PERDEU.",
	"DANTE, VIRGÍLIA E A ALMA DO REI SUBIRAM JUNTOS.",
	"LÁ EM CIMA, A LUA ESTAVA BRANCA DE NOVO.",
	"FIM. ... OU NÃO. A CASA NUNCA FECHA.",
]
const ENDING_BAD := [
	"DE DENTRO DE VIRGÍLIA SAIU O HÓSPEDE, GIGANTE, COM A COROA DE VALÉRIO NA BOCA.",
	"DANTE VENCEU. E SUBIU SOZINHO.",
	"O REI LÚCIO CONTINUA LÁ EMBAIXO, UMA FICHA CINZA ENTRE MILHÕES.",
	"A CASA SEMPRE GANHA.",
]

# Crypt (permanent, paid in souls). cost per level.
const CRYPT := [
	{id = "vida", name = "CORAÇÃO EXTRA", desc = "+1 VIDA INICIAL", cost = [40, 90, 160]},
	{id = "forca", name = "BRAÇO FORTE", desc = "+10% DANO", cost = [30, 60, 100, 150, 220]},
	{id = "frasco", name = "FRASCO DE SANGUE", desc = "CURA 20% MAIS RÁPIDO, SANGUE DRENA MENOS", cost = [50, 110, 190]},
	{id = "sorte", name = "FERRADURA", desc = "+1 JACKPOT NA ROLETA (CHANCE)", cost = [60, 140, 250]},
	{id = "bolso", name = "BOLSO FUNDO", desc = "+20 MOEDAS NO COMEÇO", cost = [25, 60, 120]},
	{id = "asa", name = "ASA LEVE", desc = "MORCEGO RECARREGA 15% MAIS RÁPIDO", cost = [40, 90, 160]},
]
