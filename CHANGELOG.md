# Changelog

## 0.3.0 — Pixel art e tileset do lago

### Adicionado
- Spritesheet do personagem (96×96, quadros 24×24) com quatro direções e quatro poses por direção.
- Animações `idle_*` e `walk_*` geradas por `SpriteFrames` e `AtlasTexture`.
- Tileset de lago 128×128 com tiles 16×16 para grama, água, margem, píer e objetos decorativos.
- Spritesheet ambiental 128×64 com quatro árvores e quatro objetos de vegetação/rocha, instanciados via `AtlasTexture`.
- Duas camadas `TileMapLayer` para terreno e decoração.
- Efeitos de ondulação animados a partir de spritesheet 64×16.
- Modulação visual do terreno conforme o ciclo dia/noite.
- Documentação dos atlas em `docs/ASSETS_PIXEL_ART.md`.

### Preservado
- Controlador e máquina de estados da pesca.
- Dados de Lambari, Traíra e Dourado.
- HUD, áudio, ciclo ambiental e efeitos existentes.

### Observações
- O personagem continua limitado ao píer no protótipo; colisões e exploração livre serão a próxima etapa.
- O projeto usa `TileMapLayer`, portanto requer Godot 4.3 ou superior.
- O projeto foi validado estaticamente nesta entrega; ainda precisa ser aberto e executado no editor Godot para confirmar importação e comportamento em runtime.

## 0.2.0 — Vertical Slice retrofuturista

### Adicionado
- Direção visual top-down em pixel art com paleta noturna.
- Lago, margem, píer, árvores, plantas luminosas e vaga-lumes desenhados proceduralmente.
- Reflexos, ondulações e detalhes bioluminescentes na água.
- Ciclo acelerado de dia/noite com sinal de mudança de período.
- Personagem top-down com movimentação WASD/setas limitada ao píer.
- AudioManager como autoload, com crossfade entre trilhas diurna e noturna.
- Música ambiente, ambiência aquática e efeitos sonoros originais em WAV.
- HUD com identidade retrofuturista.
- Documentação de direção artística e roadmap.
