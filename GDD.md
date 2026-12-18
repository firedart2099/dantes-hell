# DANTE — Documento de Design

> Base: o briefing original do Luiz (diretor criativo e artista). Este GDD organiza esse briefing e soma só o que foi aprovado depois. Quando houver conflito, vale o briefing.

**Foco de produção:** fechar e polir o **loop principal** antes de qualquer final de história:
matar → sugar sangue → subir de nível → escolher mutação no corpo → enfrentar novos inimigos.

---

## 1. Identidade

- **Gênero:** bullet hell / survivor-like top-down 2D **infinito** (o vício e a escala de poder de *Vampire Survivors* e *20 Minutes Till Dawn*), com um **motor de sinergias estilo Balatro** dentro do corpo de Dante.
- **Visual:** pixel art fofinha contra terror visceral e muito sangue. Em momentos-chave (game over, morte de chefe), um **close hiper-realista grotesco** congela a tela por 1 segundo, como os close-ups bizarros do Bob Esponja. Só nesses momentos, para não cansar.
- **Arte final:** feita pelo Luiz. Os sprites gerados por código no repositório são placeholders.
- **Engine:** Godot 4, exportando também para web (dá para jogar no navegador).

---

## 2. História (vingança: *Hamlet* + *O Conde de Monte Cristo*)

> História completa, nível a nível e com os dois finais: [HISTORIA.md](HISTORIA.md).

- **Dante** é o príncipe herdeiro dos vampiros, mas ainda é criança: só tem **presas de leite** e não consegue sugar sangue direito.
- **Cláudio, o Tio**, usurpa o trono, mata os pais de Dante (**Rei Aurélio** e **Rainha Selene**) e joga o menino no fundo do Inferno para morrer.
- Para sobreviver, Dante faz um pacto com **o Hóspede**, um demônio parasita, que vive dentro dele e funciona como o seu estômago. É o parasita que suga o sangue que as presas de leite não conseguem.

### Regra da imortalidade (lore + gameplay)
- **Demônios não morrem no Inferno.** Esse é o motivo diegético do respawn infinito: o parasita reconstrói o corpo de Dante a cada morte.
- **Vampiros são imortais no Overworld.**

### Campanha futura e as duas rotas
Dante arrasta o Tio para o Inferno e depois escolhe:
- **Rota Vampiresca:** rejeitar as mutações e contar com os aliados **Horácio** e **Ofélia**. Dante arranca o parasita no Overworld e desperta as **presas reais**. É mais difícil no começo e mais tranquila quando você domina o jogo.
- **Rota do Demônio:** abraçar as mutações. Dante enfrenta **Horácio** e **Ofélia** no Inferno, e eles arriscam a própria imortalidade para tentar salvá-lo. É mais fácil no começo, e o preço vem no fim.

### NG+ infinito de verdade
Nenhum monstro imortal aparece para encerrar a run aos 30 minutos. O jogo escala de forma orgânica até o jogador morrer: no Overworld na Rota Vampiresca, no Inferno na Rota do Demônio.

---

## 3. Pilares obrigatórios

### 3.1 Diegese total (sem UI genérica)
- **Proibido** upgrade invisível de matemática pura ("+10% de dano").
- Upgrades são **mutações físicas e mecânicas** no corpo do parasita (Slots de Anatomia) ou **equipamentos físicos**.
- Os números do motor de sinergia aparecem **no mundo**: saem da boca do parasita, o sangue escorre na barra e o multiplicador estala em cima do Dante. Nada de painel de planilha.

### 3.2 Inimigos por mecânica (nunca reskin)
Proibido inimigo que só muda de cor ou ganha mais HP. Todo inimigo novo muda o controle de espaço da arena.

### 3.3 Vida visceral, mas legível
- **Objetivo:** feedback progressivo de 100% a 0%: respiração ofegante, dessaturação, vinheta fechando, batimento cardíaco, veias pretas do parasita pulsando na tela, *low-pass* no áudio, tinnitus, cambalear e visão de túnel.
- **Regra de legibilidade:** num bullet hell o jogador precisa saber na hora quanto falta para morrer. Por isso há também um indicador **dentro do mundo** que dá para ler num relance (o corpo de Dante rachando em estágios ou a barra do parasita). Ele não pode ser só atmosfera.

---

## 4. Estrutura do mundo

Dimensões empilhadas (estilo Minecraft): **7 Níveis do Inferno + Nível 8 (Overworld)**.

Cada nível tem:
- 1 **paleta de cor mestre**
- **3 biomas** (variações da paleta)
- **3 inimigos mecânicos por bioma**
- 1 **dungeon/arena especial**
- 1 **chefe temático de bullet hell**. Ao derrotá-lo, o parasita devora o núcleo do chefe e **arremessa Dante para o andar de cima**.

**Tema aprovado:** os 7 níveis são os **7 pecados capitais**, cada um com o seu Príncipe Demônio como chefe. A Avareza seria o **cassino do Inferno**, onde vive o tema de cassino e roleta.

| Nível | Pecado | Paleta mestre | Chefe |
|---|---|---|---|
| 1 | Ira: **obsidiana e lava** (já existe) | preto, laranja e vermelho | Satã, o Ferreiro de Brasa |
| 2 | Gula | verde podre e carne | Belzebu, a Mesa Posta |
| 3 | Avareza: o cassino | ouro e feltro verde | Mamom, o Crupiê |
| 4 | Preguiça | cinza, névoa e pântano | Belfegor, o Que Dorme |
| 5 | Inveja | verde-veneno e espelhos | Leviatã, o Reflexo |
| 6 | Luxúria | rosa e vento | Asmodeu, a Canção |
| 7 | Soberba: o trono do Tio no Inferno | branco, ouro e gelo | Lúcifer, o Guardião do Pacto |
| 8 | **Overworld** | a noite dos vampiros | o Mestre-Escanção, a Conselheira, o Capitão da Guarda e **Cláudio** |

> **Regra de produção:** fechar o Nível 1 inteiro (3 biomas, 9 inimigos, dungeon e chefe) antes de desenhar o Nível 2.

### Nível 1: Lava (bestiário inicial)
- **Zumbi de fogo** (já existe): enxame básico, com repulsão entre si.
- **Mergulhador:** fica submerso e invulnerável na lava e emerge com um bote rápido perto do jogador. Antes do bote, a lava borbulha como aviso.
- **Cuspidor:** sai da lava e cospe projéteis em arco (com sombra no chão mostrando onde cai), depois mergulha de volta.
- **Paredão:** escudo frontal. Só toma dano pelas costas, e o dash serve para contornar.
- **Armadilheiro:** espalha poças que travam o dash.

---

## 5. Jogador (já implementado em `player.gd`)

- Movimento livre com WASD e mira independente no mouse.
- **Estilingue/bodoque (clique esquerdo):** arco de gravidade falsa (eixo Z), recuo visual, deformação elástica e checagem anti-perfuração.
- **Dash:** movimento rápido com *i-frames*. Mirando num inimigo, causa dano.
- **Sucção do Parasita (clique direito segurado):** puxa pedaços de corpos desmembrados para a boca do Dante, cura vida e enche a barra do parasita. Soltar devolve o controle em 0 ms.
- **Game feel já presente:** hit flash, flinch, hitstop (0,065 s), knockback pesado, partículas de sangue e shader de líquido (slosh) na barra do parasita.

---

## 6. Motor de sinergia (o "Balatro" do Dante)

A mecânica vem do Balatro: pontuação multiplicativa e regras que mudam. A cara é toda do Dante: nada de baralho ou coringa.

### Sangue × Fome
- Cada sucção rende **Sangue** (base, um por pedaço sugado) **× Fome** (o multiplicador).
- O resultado enche a barra do parasita. Barra cheia dispara o **level up** (o jogo pausa e abre o Açougue).
- O número explode na tela de forma física (seção 3.1).

### Slots de Anatomia (os "coringas")
- O corpo tem slots: **Olhos, Boca, Coração, Veias, Estômago, Garras/Mãos, Pele**.
- Cada órgão **muda uma regra**, sem dar porcentagem.
- Os órgãos **disparam em ordem** dentro do corpo (olhos → coração → veias → estômago), e alguns reagem ao vizinho. Trocar a ordem muda a build.
- O número de slots é **limitado**, e é isso que força escolhas.

Exemplos de órgãos:
| Órgão | Slot | Regra |
|---|---|---|
| Olho Extra | Olhos | A cada 3º tiro do estilingue, a Fome dobra até a próxima sucção. |
| Estômago Duplo | Estômago | Cada pedaço sugado conta duas vezes. |
| Veia Negra | Veias | +1 de Fome por mancha de sangue no chão perto do Dante. Recompensa lutar sempre no mesmo lugar. |
| Coração de Mergulhador | Coração | O dash dentro da lava não queima e soma Fome. |
| Língua de Sapo | Boca | A sucção alcança o dobro da distância, mas só puxa um pedaço por vez. |
| Pedra-Rim | Estômago | O estilingue atira o que o parasita engoliu (pedaços de inimigo com o efeito do inimigo). |
| **Estômago-Roleta** (raro) | Estômago | Cada sucção gira um multiplicador aleatório (x0, x1, x2, x5 ou x20). É a homenagem ao cassino. |
| Olho do Parasita | Olhos | O estilingue persegue o alvo. A cada uso, o parasita ganha voz (Rota do Demônio). |

### Órgão ou mutação (as rotas no gameplay)
- **Mutações do parasita:** fortes agora, com regras simples. Puxam para a Rota do Demônio.
- **Órgãos vampíricos:** fracos no começo, crescem a cada nível e têm sinergias mais profundas. Puxam para a Rota Vampiresca.

### O Açougue (loja diegética)
- Uma `CanvasLayer` com `Process Mode = Always`, aberta pelo sinal `level_up` com o jogo pausado.
- É a tela **"Dentro de Dante"**: o corpo aberto mostrando os slots, e o parasita oferecendo os órgãos.
- Ações: escolher um entre 3 órgãos, **trocar de slot ou de ordem**, **vender** (o parasita come o órgão e devolve sangue) e **re-oferta** (custa sangue).
- Equipamentos físicos (munições e acessórios do estilingue) aparecem como itens limpos, não como órgãos.

---

## 7. Ideias aprovadas para depois (fora do loop principal)

- **Subida em plataforma (experimento):** entre um nível e outro, quando o parasita arremessa Dante para cima, 1 a 2 minutos de plataforma vertical fugindo da lava que sobe. Fazer só **um protótipo** depois que o loop estiver fechado. Se for divertido, vale considerar o Overworld em visão lateral.
- **Sala de Espera (estilo Hotline Miami):** a cada morte, enquanto o parasita reconstrói o corpo, Dante fica numa sala estranha com figuras mascaradas que comentam a run e fazem perguntas incômodas.
- **Lore em fragmentos (estilo Hollow Knight):** objetos raros nos mapas com frases gravadas que, juntas, contam a noite em que os pais morreram.
- **Personalização (Espelho):** capa, cabelo, olhos, tatuagens e acessórios por troca de paleta e pixels sobrepostos. Só estética, desbloqueada por progresso e pelas rotas.
- **Jogar no trabalho:** versão web (GitHub Pages), ESC pausa, M tira o som.

---

## 8. Próximos passos (do briefing)

1. **Level up + Açougue:** a barra do parasita cheia emite `level_up`, pausa o jogo (`get_tree().paused = true`), zera a barra e abre a `CanvasLayer` do Açougue.
2. **Arquitetura de upgrades:** `PlayerStats.gd` (ou equivalente) e os Slots de Anatomia, com órgãos que **mudam comportamento** do estilingue, do dash e do parasita, disparam em ordem e suportam troca e sinergia.
3. **Bestiário de lava:** o **Mergulhador** primeiro, misturado ao spawner atual.

### Estado do repositório
- `modulos/roleta.gd`, `modulos/corpo.gd` e `modulos/tela_corpo.gd` são o protótipo desse fluxo: pausa, CanvasLayer em modo Always e a tela do corpo. Eles precisam ser **refeitos** para seguir este GDD: Açougue no lugar da roleta, órgãos com regras no lugar de porcentagem, ordem de disparo e Sangue × Fome.
- Para ligar tudo no `player.gd` e no spawner, falta o **projeto de casa** no repositório.
