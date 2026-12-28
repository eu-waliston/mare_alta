# Changelog

## 0.4.1 — correção de importação e estabilidade

### Corrigido
- Remove o atlas ambiental PNG que falhava na importação do Godot 4.8.
- Reutiliza o spritesheet de natureza 128×64 já existente e reimportado corretamente.
- Mantém a movimentação pela margem e píer, com colisões em objetos do cenário.

## 0.4.0 — integração de assets e exploração inicial

### Adicionado
- Atlas de terreno 256×128 com quatro variantes de grama e quatro de água, baseado nas texturas 64×64 fornecidas para o projeto.
- TileSet 64×64 independente para o chão, mantendo a camada de detalhe 16×16 para margem e píer.
- Reutiliza o spritesheet ambiental 128×64 já presente no projeto, com quatro árvores e quatro elementos de vegetação/rocha.
- Registra os pacotes SpriteLab recebidos e a licença correspondente para incorporação futura, após validação do atlas exportado.
- Colisões físicas para a água e para os objetos ambientais que possuem colisores (árvores, arbusto e rocha).
- Movimentação do personagem pela margem e pelo píer.
- Teste automatizado para verificar dimensões e carregamento dos novos atlas/TileSets.

### Alterado
- `world.gd` agora monta o chão usando tiles de 64×64 e mantém o atlas antigo como camada de acabamento.
- `player.gd` deixa de restringir o personagem ao retângulo do píer.
- `player.tscn` passa a detectar colisões do mundo (`collision_mask = 1`).
- README, documentação de assets e roadmap atualizados para a versão 0.4.0.

### Preservado
- Controlador e máquina de estados da pesca.
- Dados de Lambari, Traíra e Dourado.
- HUD, áudio, ciclo ambiental, ondulações e efeitos existentes.

### Observações
- Os pacotes de cactos e criaturas marinhas foram reservados para biomas futuros.
- O modelo 3D de vara foi deixado fora do projeto 2D nesta etapa.
- A validação foi estática; é necessário executar os testes na engine Godot para confirmar o comportamento em runtime.

## 0.3.0 — Spritesheets e tileset do lago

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
