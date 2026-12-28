# Maré Alta

**Versão 0.3.0 — protótipo 2D de pesca cozy com pixel art e atmosfera retrofuturista.**

Maré Alta combina a tranquilidade de um pequeno refúgio à beira de um lago com uma identidade sonora eletrônica e detalhes bioluminescentes. O projeto está em fase de protótipo/vertical slice e ainda não representa o jogo completo.

## Requisitos

- Godot Engine 4.3 ou superior (usa `TileMapLayer`).
- Nenhuma dependência externa obrigatória.
- Áudio original do protótipo incluído em `assets/audio/`.

## Executar

1. Abra `project.godot` no Godot 4.
2. Aguarde a importação dos arquivos de áudio.
3. Pressione `F6` ou `F5` para executar a cena principal.

## Controles

| Ação | Controle |
|---|---|
| Caminhar pelo píer | WASD ou setas |
| Preparar lançamento | Segurar Espaço ou botão esquerdo do mouse |
| Lançar | Soltar Espaço ou mouse |
| Fisgar | Pressionar no momento da mordida |
| Recolher | Segurar Espaço ou mouse durante a disputa |
| Aliviar tensão | Soltar durante a disputa |
| Tentar novamente | Pressionar depois de uma captura ou fuga |

## O que já existe nesta versão

- Cena principal organizada em mundo, personagem, controlador de pesca e HUD.
- Cenário top-down construído com `TileMapLayer` e atlas pixel art modular.
- Tileset 16×16 com lago, margem, grama, píer e objetos decorativos.
- Ciclo ambiental de dia/noite com transição de paleta.
- Água com reflexos, ondulações e pequenos pontos de bioluminescência.
- Personagem com spritesheet próprio, animações idle/caminhada nas quatro direções e movimentação limitada ao píer.
- Efeitos de ondulação da água animados a partir de spritesheet.
- Mecânica existente de lançamento, mordida, fisgada, tensão e captura preservada.
- HUD redesenhado com painéis escuros e acentos ciano.
- Trilha ambiente original com variações diurna/noturna, ambiência de água e efeitos sonoros.
- Três espécies iniciais: Lambari, Traíra e Dourado.

## Estrutura

```text
res://
├── assets/
│   ├── audio/            # Música, ambiência e efeitos originais
│   ├── characters/      # Spritesheets do personagem
│   ├── environment/     # Árvores e objetos do lago
│   ├── tilesets/        # Atlas e TileSet do lago
│   └── vfx/             # Spritesheets de efeitos visuais
├── data/fish/            # Recursos de espécies (.tres)
├── scenes/
│   ├── main.tscn
│   └── player/player.tscn
├── scripts/
│   ├── data/             # Resources de dados
│   ├── managers/         # AudioManager
│   ├── player/           # Movimento e animações do personagem
│   ├── systems/          # Regras da pesca
│   ├── ui/               # HUD
│   ├── world/            # Ambiente e ciclo de horário
│   └── main.gd
├── tests/
└── docs/
```

## Testes

O teste automatizado existente para a lógica de pesca pode ser executado com:

```bash
godot --headless --path . -s tests/test_fishing.gd
```

## Documentação

- `docs/DIRECAO_ARTISTICA.md`: visão visual e sonora.
- `docs/ASSETS_PIXEL_ART.md`: dimensões, grade e organização dos spritesheets/tilesets.
- `docs/ROADMAP.md`: sequência sugerida de evolução.
- `CHANGELOG.md`: alterações desta entrega.

## Observações técnicas

- O personagem usa spritesheet 24×24 e animações criadas em runtime com `AtlasTexture`.
- O terreno e a decoração do primeiro lago usam um TileSet atlas 16×16 em camadas separadas.
- Os arquivos WAV foram gerados especificamente para este protótipo. Não foram incorporadas músicas comerciais ou faixas de terceiros.
- O ciclo de dia/noite é acelerado para prototipagem. O valor pode ser ajustado no Inspetor da cena `World`.
- A movimentação está restrita ao píer de propósito; colisões e exploração livre fazem parte de uma etapa posterior.
