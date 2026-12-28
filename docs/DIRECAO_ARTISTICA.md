# Direção artística e sonora — Maré Alta

## Conceito

**Cozy retro-futurism:** um jogo de pesca 2D top-down que combina espaços tranquilos, pixel art e uma atmosfera eletrônica discreta. A ficção científica aparece na luz, na água, nos sons e em algumas espécies, sem transformar o jogo em uma experiência de ação.

## Princípios visuais

1. **Pixel art legível:** formas simples, contraste controlado e detalhes em blocos.
2. **Paleta noturna:** azul profundo, azul-petróleo, roxo discreto, ciano e verde luminoso.
3. **Luz com propósito:** bioluminescência e pequenos indicadores luminosos devem destacar pontos de interesse.
4. **Ambientes acolhedores:** píer, margem, vegetação e água precisam transmitir segurança e contemplação.
5. **Movimento sutil:** ondulações, reflexos, plantas e partículas dão vida ao cenário sem competir com a pesca.

## Princípios sonoros

- Música eletrônica ambiental, lenta e contemplativa.
- Pads e sintetizadores com notas espaçadas.
- Ambiência aquática discreta em segundo plano.
- Efeitos curtos e reconhecíveis para lançamento, mordida, fisgada, captura e fuga.
- Transições graduais entre as faixas de dia e noite.

## Experiência pretendida

O jogador deve sentir vontade de permanecer no cenário mesmo quando não está pescando. O mundo é calmo, mas sugere que existem espécies e lugares que ainda não foram descobertos.

## Implementação visual — versão 0.3.0

- Personagem com spritesheet transparente de 96×96 px, organizado em quatro direções e quatro quadros de 24×24 px por direção.
- Animações `idle` e `walk` construídas com `SpriteFrames` e `AtlasTexture`.
- Tileset do lago de 128×128 px, com tiles de 16×16 px para grama, água, margem, píer e elementos decorativos.
- Spritesheet de natureza 128×64 px com quatro árvores e quatro props de vegetação/rochas.
- Terreno e decoração separados em `TileMapLayer` distintos.
- Spritesheet de ondulação de água com quatro quadros de 16×16 px.
- Árvores e alguns efeitos ambientais continuam desenhados proceduralmente enquanto a arte de cenário é refinada.

## Limites desta etapa

O mapa inicial é montado por código para acelerar a composição da primeira área. A movimentação continua limitada ao píer; colisões, navegação livre, novos biomas e sprites de NPCs/peixes fazem parte de entregas posteriores.
