# Roadmap técnico

## Entrega 0.4.0 — integração de assets e exploração inicial

- [x] Integrar as texturas de grama e água 64×64 em um atlas com variantes.
- [x] Preservar o tileset de 16×16 para margem, píer e acabamento.
- [x] Reutilizar o spritesheet de natureza já existente para árvores e objetos ambientais básicos.
- [x] Preservar a licença dos pacotes SpriteLab recebidos.
- [ ] Reexportar e validar os novos sprites de árvores, casas, troncos e animais em atlas compatível com Godot.
- [x] Liberar movimentação pela margem e pelo píer.
- [x] Bloquear água e objetos sólidos com colisões físicas.
- [x] Preservar o ciclo dia/noite, água animada e sistema de pesca.

## Próximas entregas

### PR 04 — Pesca contextual

- [ ] Direcionar o lançamento de acordo com a orientação do personagem.
- [ ] Definir pontos de pesca e tabelas de espécies por local.
- [ ] Criar feedback visual para áreas com atividade de peixes.
- [ ] Adicionar iscas e primeiros atributos de equipamento.

### PR 05 — Catálogo e descobertas

- [ ] Expandir para pelo menos 10 espécies de água doce.
- [ ] Adicionar atributos de habitat, horário, raridade e aparência.
- [ ] Criar sprites e animações para as espécies.
- [ ] Implementar enciclopédia de peixes.

### PR 06 — Inventário e economia

- [ ] Guardar, vender e consultar capturas.
- [ ] Comprar equipamentos e melhorias.
- [ ] Implementar progressão e desbloqueio de locais.

### PR 07 — Mundo e polimento

- [ ] Criar novas regiões, incluindo uma área de água salgada.
- [ ] Adicionar personagens, interações e eventos ambientais.
- [ ] Integrar fauna marinha e vegetação de biomas específicos.
- [ ] Melhorar opções de áudio, acessibilidade e salvamento.

## Critério para avançar

A cena deve abrir sem erros na versão de Godot usada pelo projeto; o personagem precisa caminhar pela margem e pelo píer sem atravessar água ou objetos sólidos; os dois `TileMapLayer` devem renderizar suas respectivas escalas; os assets ambientais devem estar alinhados pelo ponto inferior; e o loop de pesca precisa continuar funcional.
