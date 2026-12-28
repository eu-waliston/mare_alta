extends CharacterBody2D
class_name MareAltaPlayer
## Personagem animado em pixel art. A movimentação acontece pela margem e pelo píer.

const PLAYER_SHEET: Texture2D = preload("res://assets/characters/player_spritesheet.png")

@export var speed: float = 74.0
@export var movement_bounds := Rect2(16.0, 16.0, 608.0, 352.0)

var input_locked: bool = false
var facing: String = "down"

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
    texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
    motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
    _ensure_action("move_up", KEY_W, KEY_UP)
    _ensure_action("move_down", KEY_S, KEY_DOWN)
    _ensure_action("move_left", KEY_A, KEY_LEFT)
    _ensure_action("move_right", KEY_D, KEY_RIGHT)
    sprite.sprite_frames = _build_sprite_frames()
    sprite.play("idle_down")

func _physics_process(_delta: float) -> void:
    var direction := Vector2.ZERO
    if not input_locked:
        direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")

    if direction.length_squared() > 0.01:
        facing = _direction_name(direction)
        _play_animation("walk_" + facing)
        velocity = direction * speed
    else:
        velocity = Vector2.ZERO
        _play_animation("idle_" + facing)

    move_and_slide()
    position.x = clampf(position.x, movement_bounds.position.x, movement_bounds.end.x)
    position.y = clampf(position.y, movement_bounds.position.y, movement_bounds.end.y)

func _direction_name(direction: Vector2) -> String:
    if absf(direction.x) > absf(direction.y):
        return "right" if direction.x > 0.0 else "left"
    return "down" if direction.y > 0.0 else "up"

func _play_animation(animation_name: String) -> void:
    if sprite.animation != StringName(animation_name) or not sprite.is_playing():
        sprite.play(animation_name)

func _build_sprite_frames() -> SpriteFrames:
    var frames := SpriteFrames.new()
    if frames.has_animation("default"):
        frames.remove_animation("default")

    var directions := ["down", "up", "left", "right"]
    for row in range(directions.size()):
        var direction: String = directions[row]
        var idle_name := "idle_" + direction
        frames.add_animation(idle_name)
        frames.set_animation_loop(idle_name, true)
        frames.set_animation_speed(idle_name, 2.0)
        frames.add_frame(idle_name, _atlas_frame(0, row))
        frames.add_frame(idle_name, _atlas_frame(1, row), 0.8)

        var walk_name := "walk_" + direction
        frames.add_animation(walk_name)
        frames.set_animation_loop(walk_name, true)
        frames.set_animation_speed(walk_name, 7.0)
        for column in [2, 3]:
            frames.add_frame(walk_name, _atlas_frame(column, row))

    return frames

func _atlas_frame(column: int, row: int) -> AtlasTexture:
    var frame := AtlasTexture.new()
    frame.atlas = PLAYER_SHEET
    frame.region = Rect2(column * 24, row * 24, 24, 24)
    return frame

func _ensure_action(action: String, primary: int, secondary: int) -> void:
    if not InputMap.has_action(action):
        InputMap.add_action(action)
    _add_key_if_missing(action, primary)
    _add_key_if_missing(action, secondary)

func _add_key_if_missing(action: String, key: int) -> void:
    for existing in InputMap.action_get_events(action):
        if existing is InputEventKey and existing.physical_keycode == key:
            return
    var event := InputEventKey.new()
    event.physical_keycode = key
    InputMap.action_add_event(action, event)
