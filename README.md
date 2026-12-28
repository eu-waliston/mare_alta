# Maré Alta

**Versão 0.4.0 — exploração inicial com pixel art e atmosfera retrofuturista.**

Maré Alta combina a tranquilidade de um pequeno refúgio à beira de um lago com uma identidade sonora eletrônica e detalhes bioluminescentes. O projeto está em fase de protótipo/vertical slice e ainda não representa o jogo completo.

## Requisitos

- Godot Engine 4.3 ou superior (usa `TileMapLayer`).
- Nenhuma dependência externa obrigatória.
- Áudio original do protótipo incluído em `assets/audio/`.

## Executar

1. Abra `project.godot` no Godot 4.
2. Aguarde a importação dos arquivos de áudio e imagens.
3. Pressione `F6` ou `F5` para executar a cena principal.

## Controles

| Ação | Controle |
|---|---|
| Caminhar pela margem e pelo píer | WASD ou setas |
| Preparar lançamento | Segurar Espaço ou botão esquerdo do mouse |
| Lançar | Soltar Espaço ou mouse |
| Fisgar | Pressionar no momento da mordida |
| Recolher | Segurar Espaço ou mouse durante a disputa |
| Aliviar tensão | Soltar durante a disputa |
| Tentar novamente | Pressionar depois de uma captura ou fuga |

## O que já existe nesta versão

- Cena principal organizada em mundo, personagem, controlador de pesca e HUD.
- Terreno com texturas 64×64 enviadas para grama e água, com variantes espelhadas para reduzir repetição visual.
- Tileset de 16×16 mantido como camada de acabamento para margem, píer e detalhes menores.
- Píer conectado à área de grama, com navegação livre pela margem.
- Colisões físicas para impedir que o personagem caminhe sobre o lago e atravesse árvores, arbustos e rochas.
- Spritesheet de natureza existente com árvores, arbusto, juncos, rocha e cogumelos.
- Ciclo ambiental de dia/noite com transição de paleta.
- Água com reflexos, ondulações e pequenos pontos de bioluminescência.
- Personagem com spritesheet próprio, animações idle/caminhada nas quatro direções.
- Mecânica de lançamento, mordida, fisgada, tensão e captura preservada.
- HUD retrofuturista, trilha ambiente, ambiência aquática e efeitos sonoros.
- Três espécies iniciais: Lambari, Traíra e Dourado.

## Estrutura

```text
res://
├── assets/
│   ├── audio/              # Música, ambiência e efeitos originais
│   ├── characters/         # Spritesheets do personagem
│   ├── environment/        # Atlas de objetos do mundo e natureza
│   ├── external/spritelab/ # Licença dos sprites externos utilizados
│   ├── tilesets/           # Texturas de terreno, atlas e TileSets
│   └── vfx/                # Spritesheets de efeitos visuais
├── data/fish/              # Recursos de espécies (.tres)
├── docs/                   # Direção artística, assets, fontes e roadmap
├── scenes/
├── scripts/
└── tests/
```

## Testes

```bash
godot --headless --path . -s tests/test_fishing.gd
godot --headless --path . -s tests/test_world_assets.gd
```

## Documentação

- `docs/DIRECAO_ARTISTICA.md`: visão visual e sonora.
- `docs/ASSETS_PIXEL_ART.md`: dimensões, grade e organização dos atlas.
- `docs/ASSET_SOURCES.md`: fontes e situação de licença dos assets recebidos.
- `docs/ROADMAP.md`: sequência sugerida de evolução.
- `CHANGELOG.md`: alterações desta entrega.

## Observações técnicas

- O projeto usa `TileMapLayer`, portanto requer Godot 4.3 ou superior.
- O chão usa tiles de 64×64 px. A camada de detalhe preserva o atlas anterior de 16×16 px para transições e píer.
- O atlas ambiental possui células de 64×64 px; os objetos são alinhados pelo centro inferior.
- Colisões do lago e dos objetos são criadas em runtime pelo `World`; o personagem usa `collision_mask = 1`.
- O ciclo de dia/noite permanece acelerado para prototipagem.
- A lógica de pesca e o catálogo inicial de três espécies foram preservados.
- A entrega foi validada estaticamente; execute os comandos de teste no Godot para confirmar a importação e o comportamento em runtime.
