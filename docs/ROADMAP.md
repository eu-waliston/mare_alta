# Roadmap técnico

## Entrega 0.3.0 — Spritesheets e tileset do lago

- [x] Spritesheet do personagem em quatro direções.
- [x] Animações idle e caminhada construídas via `SpriteFrames`/`AtlasTexture`.
- [x] Tileset 16×16 do lago com grama, margem, água, píer e decoração.
- [x] `TileMapLayer` separado para terreno e objetos decorativos.
- [x] Folha de efeito de ondulação animada na água.
- [x] Ciclo dia/noite aplicado como modulação do terreno e decoração.
- [x] Documentação do layout dos atlas.

## Próximas entregas

### PR 03 — Colisões e exploração

- [ ] Colisões de margem, água, árvores e objetos.
- [ ] Movimento além do píer dentro do mapa inicial.
- [ ] Pontos de interação e pontos de pesca contextuais.
- [ ] Câmera e limites do mundo.

### PR 04 — Pesca contextual

- [ ] Direcionar o lançamento de acordo com a orientação do personagem.
- [ ] Definir pontos de pesca e tabelas de espécies por local.
- [ ] Adicionar iscas e primeiros atributos de equipamento.

### PR 05 — Catálogo e descobertas

- [ ] Expandir para pelo menos 10 espécies.
- [ ] Adicionar atributos de habitat, horário, raridade e aparência.
- [ ] Implementar enciclopédia de peixes.

### PR 06 — Inventário e economia

- [ ] Guardar, vender e consultar capturas.
- [ ] Comprar equipamentos e melhorias.
- [ ] Implementar progressão e desbloqueio de locais.

### PR 07 — Mundo e polimento

- [ ] Criar vila, floresta e novos pontos de pesca.
- [ ] Adicionar personagens, interações e eventos ambientais.
- [ ] Melhorar opções de áudio, acessibilidade e salvamento.

## Critério para avançar

A cena deve abrir sem erros na versão de Godot usada pelo projeto; o personagem precisa alternar corretamente entre as animações nas quatro direções; o `TileMapLayer` deve renderizar terreno e decoração; e o loop de pesca deve continuar funcional.
