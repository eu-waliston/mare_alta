extends Node

const FishingState = preload("res://scripts/systems/fishing_controller.gd").State

@onready var controller: FishingController = $FishingController
@onready var world: MareAltaWorld = $World
@onready var player: MareAltaPlayer = $Player
@onready var hud: MareAltaHUD = $HUD

func _ready() -> void:
    world.controller = controller
    world.player = player
    hud.controller = controller
    hud.world = world

    controller.state_changed.connect(hud.on_state_changed)
    controller.state_changed.connect(_on_fishing_state_changed)
    world.period_changed.connect(_on_period_changed)

    AudioManager.play_music("night")

func _process(delta: float) -> void:
    controller.update(delta)

func _physics_process(_delta: float) -> void:
    # O personagem pode caminhar pelo píer, mas a pesca assume o controle
    # enquanto a linha está sendo lançada, fisgada ou recolhida.
    player.input_locked = controller.state != FishingState.IDLE or controller.carregando

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventKey and event.keycode == KEY_SPACE and not event.echo:
        if event.pressed:
            controller.press()
        else:
            controller.release()
    elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
        if event.pressed:
            controller.press()
        else:
            controller.release()

func _on_fishing_state_changed(state: int) -> void:
    match state:
        FishingState.CASTING:
            AudioManager.play_sfx("cast")
        FishingState.BITE:
            AudioManager.play_sfx("bite")
        FishingState.HOOKED:
            AudioManager.play_sfx("hook")
        FishingState.CAUGHT:
            AudioManager.play_sfx("catch")
        FishingState.ESCAPED:
            AudioManager.play_sfx("escape")

func _on_period_changed(period: String) -> void:
    AudioManager.play_music(period)

func _notification(what: int) -> void:
    # Evita manter o botão de pesca pressionado ao trocar de janela.
    if what == NOTIFICATION_APPLICATION_FOCUS_OUT and is_instance_valid(controller):
        controller.segurando = false
