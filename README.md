# Dante's Hell — A Roleta dos Nove Círculos

Roguelite de hordas em pixel art (Godot 4). Dante, um vampirinho exilado com caninos de leite, sobe os nove círculos de um Inferno que virou cassino.

- Design completo: [GDD.md](GDD.md)
- Arte e sons gerados por código: `python tools/gen_assets.py` (saída em `assets/`)
- Conteúdo do jogo (círculos, chefes, órgãos, mutações, história): `scripts/data.gd`

## Módulos (plugar no projeto de casa)
Copie `modulos/` e `assets/` para o seu projeto e registre os autoloads em Projeto > Configurações > Autoload:

| Autoload | Arquivo | Uso |
|---|---|---|
| `Corpo` | `modulos/corpo.gd` | Órgãos x parasita. `Corpo.bonus()` devolve os stats; `Corpo.desenhar_visual(canvas, topo_esq, escala)` desenha a mudança de aparência por cima do Dante; `Corpo.circulo_vencido()` faz os órgãos crescerem. |
| `Roleta` | `modulos/roleta.gd` | `Roleta.abrir()` no level up, `Roleta.abrir(2)` para o giro de ouro. Pausa o jogo. Sinais: `premio(p)`, `fechou`. |
| `TelaCorpo` | `modulos/tela_corpo.gd` | `TelaCorpo.alternar()` abre a tela "Dentro de Dante". |

`modulos/data.gd` e `modulos/px.gd` são classes (`Data`, `Px`), sem precisar de autoload.

Para testar sozinho: abra este projeto no Godot 4.8 e rode. A cena `demo/demo.tscn` é a bancada de teste.
