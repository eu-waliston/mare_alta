extends Node
class_name FishingController
## Máquina de estados da pesca. Não conhece UI nem desenho.

signal state_changed(state: int)

enum State { IDLE, CASTING, WAITING_BITE, BITE, HOOKED, REELING, CAUGHT, ESCAPED }

const TRANSICOES := {
	State.IDLE: [State.CASTING],
	State.CASTING: [State.WAITING_BITE],
	State.WAITING_BITE: [State.BITE, State.ESCAPED],
	State.BITE: [State.HOOKED, State.ESCAPED],
	State.HOOKED: [State.REELING],
	State.REELING: [State.CAUGHT, State.ESCAPED],
	State.CAUGHT: [State.IDLE],
	State.ESCAPED: [State.IDLE],
}

## Ajustes de balanceamento (editáveis no Inspetor).
@export var intervalo_mordida := 1.0
@export_range(0.0, 1.0) var chance_mordida := 0.35
@export var bonus_vara := 0.05
@export var folga_maxima := 2.5
@export var fish_list: Array[Resource] = [
	preload("res://data/fish/lambari.tres"),
	preload("res://data/fish/traira.tres"),
	preload("res://data/fish/dourado.tres"),
]

var state: int = State.IDLE
var rng := RandomNumberGenerator.new()
var segurando := false
var carregando := false
var forca := 0.0
var tensao := 0.0
var progresso := 0.0
var fish: FishData
var peso := 0.0
var dificuldade := 0.0
var arrancando := false
var motivo := ""
var tempo := 0.0
var _relogio := 0.0
var _folga := 0.0

func _ready() -> void:
	rng.randomize()

func press() -> void:
	segurando = true
	match state:
		State.IDLE:
			carregando = true
			forca = 0.0
			tempo = 0.0
		State.WAITING_BITE:
			_escapar("Você puxou cedo demais.")
		State.BITE:
			_mudar(State.HOOKED)
		State.CAUGHT, State.ESCAPED:
			if tempo > 0.6:
				_mudar(State.IDLE)
				carregando = true
				forca = 0.0

func release() -> void:
	segurando = false
	if state == State.IDLE and carregando:
		carregando = false
		_mudar(State.CASTING)

func update(delta: float) -> void:
	tempo += delta
	match state:
		State.IDLE:
			if carregando:
				forca = pingpong(tempo * 0.9, 1.0)
		State.CASTING:
			if tempo >= 0.7:
				_mudar(State.WAITING_BITE)
		State.WAITING_BITE:
			_relogio += delta
			if _relogio >= intervalo_mordida:
				_relogio = 0.0
				if rng.randf() < chance_mordida:
					_sortear_peixe()
					_mudar(State.BITE)
		State.BITE:
			if tempo > janela_fisgada():
				_escapar("Demorou para fisgar.")
		State.HOOKED:
			if tempo >= 0.4:
				tensao = 0.3
				progresso = 0.1
				_folga = 0.0
				_mudar(State.REELING)
		State.REELING:
			_recolher(delta)

func janela_fisgada() -> float:
	return 1.3 - dificuldade * 0.6

func _recolher(delta: float) -> void:
	# O peixe alterna entre calmo e arrancada.
	_relogio -= delta
	if _relogio <= 0.0:
		arrancando = not arrancando and rng.randf() < 0.4 + dificuldade * 0.5
		_relogio = rng.randf_range(0.6, 1.4)
	var puxao := 1.0 if arrancando else 0.0
	if segurando:
		tensao += (0.2 + dificuldade * 0.25 + puxao * dificuldade * 0.6) * delta
		progresso += (0.26 - dificuldade * 0.12) * (1.0 - puxao * 0.6) * delta
	else:
		tensao -= 0.55 * delta
		progresso -= dificuldade * (0.03 + puxao * 0.07) * delta
	tensao = clampf(tensao, 0.0, 1.0)
	progresso = clampf(progresso, 0.0, 1.0)
	_folga = _folga + delta if tensao <= 0.02 else 0.0
	if tensao >= 1.0:
		_escapar("A linha arrebentou!")
	elif progresso >= 1.0:
		_mudar(State.CAUGHT)
	elif _folga >= folga_maxima:
		_escapar("Linha frouxa: o peixe se soltou.")

func _sortear_peixe() -> void:
	# Lançamentos longos favorecem os peixes mais raros.
	var pesos: Array[float] = []
	var total := 0.0
	for resource in fish_list:
		var especie: FishData = resource as FishData
		var p: float = especie.chance
		if especie.raridade != "Comum":
			p *= 0.4 + forca * 1.2
		pesos.append(p)
		total += p
	var r := rng.randf() * total
	var peixe_escolhido: Resource = fish_list.back()
	for i in fish_list.size():
		r -= pesos[i]
		if r <= 0.0:
			peixe_escolhido = fish_list[i]
			break
	fish = peixe_escolhido as FishData
	peso = rng.randf_range(fish.peso_min, fish.peso_max)
	dificuldade = clampf(fish.resistencia - bonus_vara + rng.randf_range(-0.07, 0.07), 0.05, 1.0)

func valor() -> int:
	return maxi(1, roundi(peso * fish.valor_por_kg))

func _escapar(texto: String) -> void:
	motivo = texto
	_mudar(State.ESCAPED)

func _mudar(novo: int) -> void:
	if not novo in TRANSICOES[state]:
		push_error("Transição inválida: %d -> %d" % [state, novo])
		return
	state = novo
	tempo = 0.0
	_relogio = 0.0
	arrancando = false
	state_changed.emit(state)
