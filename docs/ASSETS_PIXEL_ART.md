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

O `player.gd` cria as animações `idle_*` e `walk_*` em `SpriteFrames`, recortando o atlas com `AtlasTexture`. O pivô do personagem fica no centro do quadro, com a colisão deslocada para a região dos pés.

## Tileset do lago

Arquivos:

- `assets/tilesets/lake_tileset.png`
- `assets/tilesets/lake_tileset.tres`

Dimensão: `128 × 128 px`; tile: `16 × 16 px`; grade: `8 × 8`.

| Coordenadas atlas (x, y) | Conteúdo |
|---|---|
| (0–3, 0) | Grama e variações |
| (4–6, 0) | Caminho, pedras e flor |
| (0–3, 1) | Água e variações |
| (0–4, 2) | Margem, água rasa e transição |
| (5, 2) | Pedras pequenas |
| (0–3, 3) | Tábuas e bordas do píer |
| (0–7, 4) | Rocha, junco, flora luminosa e objetos aquáticos |
| (0–3, 5) | Caminho, pedra, musgo e água luminosa |
| (0–7, 6–7) | Variações auxiliares de terreno e água |

A cena principal instancia duas `TileMapLayer`: `GroundTiles` para o terreno e `DecorTiles` para objetos com transparência. O primeiro mapa é montado em `world.gd` para facilitar ajustes de layout durante o protótipo.

## Vegetação e objetos do lago

Arquivo: `assets/environment/nature_spritesheet.png`  
Dimensão: `128 × 64 px`; quadro: `32 × 32 px`; grade: `4 colunas × 2 linhas`.

- Linha 0: quatro variações de árvores, incluindo uma árvore com detalhes bioluminescentes.
- Linha 1: arbusto, juncos luminosos, rochas e cogumelos luminosos.

O `World` instancia as árvores e os objetos por `AtlasTexture`, com alinhamento pelo ponto inferior central e modulação de cor durante o ciclo dia/noite.

## Efeito de água

Arquivo: `assets/vfx/water_ripple_sheet.png`  
Dimensão: `64 × 16 px`; quatro quadros de `16 × 16 px`.  
O `World` cria quatro instâncias de `AnimatedSprite2D` com velocidades ligeiramente diferentes.

## Regras de arte

- Usar filtragem nearest-neighbor.
- Não redimensionar os arquivos-fonte com interpolação bilinear.
- Manter contornos e detalhes alinhados à grade de pixels.
- Evitar excesso de brilho: ciano é reservado para pontos de interesse.
- Os spritesheets devem permanecer com fundo transparente.
