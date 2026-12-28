extends Resource
class_name FishData
## Dados de uma espécie. Crie novos .tres em data/fish/ para adicionar peixes.

@export var id: String = ""
@export var nome: String = ""
@export var raridade: String = "Comum"
## Peso relativo no sorteio (maior = aparece mais).
@export var chance: float = 1.0
@export var peso_min: float = 0.1
@export var peso_max: float = 1.0
@export var valor_por_kg: int = 10
@export_range(0.0, 1.0) var resistencia: float = 0.3
