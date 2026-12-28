# Spritesheets e tilesets — Maré Alta

## Personagem

Arquivo: `assets/characters/player_spritesheet.png`  
Dimensão: `96 × 96 px`  
Quadro: `24 × 24 px`  
Grade: `4 colunas × 4 linhas`.

| Linha | Direção | Colunas |
|---|---|---|
| 0 | Frente / baixo | Idle A, Idle B, caminhada A, caminhada B |
| 1 | Costas / cima | Idle A, Idle B, caminhada A, caminhada B |
| 2 | Esquerda | Idle A, Idle B, caminhada A, caminhada B |
| 3 | Direita | Idle A, Idle B, caminhada A, caminhada B |

O `player.gd` cria as animações `idle_*` e `walk_*` em `SpriteFrames`, recortando o atlas com `AtlasTexture`. O pivô visual fica no centro do quadro, com a colisão deslocada para a região dos pés.

## Texturas do terreno — versão 0.4.0

Arquivos:

- `assets/tilesets/ground_textures_atlas.png`
- `assets/tilesets/ground_textures_tileset.tres`

Dimensão do atlas: `256 × 128 px`; tile: `64 × 64 px`; grade: `4 colunas × 2 linhas`.

| Linha | Conteúdo |
|---|---|
| 0 | Quatro variações da textura de grama enviada |
| 1 | Quatro variações da textura de água enviada |

As variações são obtidas por espelhamento/rotação e ajustes tonais discretos. O mapa escolhe variantes de forma determinística por coordenada para reduzir a repetição visual. Os arquivos-fonte `grass_64x64_s7.png` e `water_64x64_s7.png` foram enviados pelo responsável pelo projeto; a licença original não veio anexada e está registrada em `docs/ASSET_SOURCES.md`.

## Tileset de detalhe do lago

Arquivos:

- `assets/tilesets/lake_tileset.png`
- `assets/tilesets/lake_tileset.tres`

Dimensão: `128 × 128 px`; tile: `16 × 16 px`; grade: `8 × 8`.

Este atlas continua responsável pela faixa de margem, tábuas do píer e pequenos detalhes. Ele é utilizado pela camada `DecorTiles`, sobre o terreno de 64 px em `GroundTiles`.

## Vegetação e objetos do lago

Arquivo: `assets/environment/nature_spritesheet.png`  
Dimensão: `128 × 64 px`; quadro: `32 × 32 px`; grade: `4 × 2`.

- Linha 0: quatro variações de árvores.
- Linha 1: arbusto, juncos, rocha e cogumelos luminosos.

O `World` instancia os oito elementos por `AtlasTexture`, com âncora inferior central. Colisões são adicionadas às árvores, arbusto e rocha.

Os pacotes adicionais recebidos ficam documentados em `docs/ASSET_SOURCES.md` e serão integrados somente após a validação do atlas exportado no Godot.

## Efeito de água

Arquivo: `assets/vfx/water_ripple_sheet.png`  
Dimensão: `64 × 16 px`; quatro quadros de `16 × 16 px`.  
O `World` cria instâncias de `AnimatedSprite2D` com velocidades ligeiramente diferentes.

## Regras de arte

- Usar filtragem nearest-neighbor.
- Não redimensionar arquivos-fonte com interpolação bilinear.
- Escalar sprites por fatores inteiros quando possível.
- Manter contornos e detalhes alinhados à grade de pixels.
- Evitar excesso de brilho: ciano é reservado para pontos de interesse.
- Preservar transparência nos sprites de objetos.
