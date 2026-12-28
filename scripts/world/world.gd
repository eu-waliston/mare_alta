extends Node2D
class_name MareAltaWorld
## Cenário top-down retrofuturista montado com TileMapLayers e efeitos em pixel art.

signal period_changed(period: String)

const FishingState = preload("res://scripts/systems/fishing_controller.gd").State

@export var day_length_seconds: float = 240.0
var controller: FishingController
var player: MareAltaPlayer
var elapsed: float = 0.0
var time_of_day: float = 0.43
var night_amount: float = 0.92
var current_period: String = "night"

const LAKE_TILESET: TileSet = preload("res://assets/tilesets/lake_tileset.tres")
const WATER_RIPPLE_SHEET: Texture2D = preload("res://assets/vfx/water_ripple_sheet.png")
const NATURE_SHEET: Texture2D = preload("res://assets/environment/nature_spritesheet.png")

@onready var ground_tiles: TileMapLayer = $GroundTiles
@onready var decor_tiles: TileMapLayer = $DecorTiles
var nature_sprites: Array[Sprite2D] = []

func _ready() -> void:
    texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
    _build_lake_tiles()
    _create_nature_sprites()
    _create_water_ripples()

func _process(delta: float) -> void:
    elapsed += delta
    time_of_day = fposmod(time_of_day + delta / maxf(day_length_seconds, 30.0), 1.0)
    night_amount = clampf(0.5 - 0.5 * cos(time_of_day * TAU), 0.0, 1.0)
    var terrain_tint := Color(1.0, 1.0, 1.0).lerp(Color(0.58, 0.70, 0.88), night_amount * 0.58)
    ground_tiles.modulate = terrain_tint
    decor_tiles.modulate = Color(1.0, 1.0, 1.0).lerp(Color(0.72, 0.84, 1.0), night_amount * 0.36)
    var nature_tint := Color(1.0, 1.0, 1.0).lerp(Color(0.66, 0.80, 0.96), night_amount * 0.42)
    for nature_sprite in nature_sprites:
        nature_sprite.modulate = nature_tint

    var next_period := "night" if time_of_day >= 0.28 and time_of_day <= 0.78 else "day"
    if next_period != current_period:
        current_period = next_period
        period_changed.emit(current_period)
    queue_redraw()

func _draw() -> void:
    # O terreno, a margem e o píer agora vêm do TileSet real.
    # Este desenho contém apenas detalhes dinâmicos e elementos de cenário.
    _draw_grass_details(night_amount)
    _draw_water(night_amount)
    _draw_dock_lights(night_amount)
    _draw_fireflies(night_amount)
    _draw_fishing()

func _build_lake_tiles() -> void:
    ground_tiles.tile_set = LAKE_TILESET
    decor_tiles.tile_set = LAKE_TILESET
    ground_tiles.clear()
    decor_tiles.clear()

    for y in range(23):
        var shoreline_x := 15 + int(round(sin(float(y) * 0.31) * 1.2))
        for x in range(40):
            var atlas := Vector2i(0, 0)
            if x >= shoreline_x:
                var water_variant := posmod(x * 19 + y * 31 + x * y * 3 + (x % 3) * (y % 5), 4)
                atlas = Vector2i(water_variant, 1)
            elif x == shoreline_x - 1:
                atlas = Vector2i(0, 2)
            else:
                var grass_variant := posmod(x * 7 + y * 17 + x * y, 4)
                atlas = Vector2i(grass_variant, 0)

            # O píer cruza a margem e vira o principal espaço de circulação do MVP.
            if x >= 9 and x <= 23 and y >= 10 and y <= 13:
                var plank_variant := posmod(x + y, 2)
                atlas = Vector2i(plank_variant, 3)
                if y == 10 or y == 13:
                    atlas = Vector2i(2, 3)

            ground_tiles.set_cell(Vector2i(x, y), 0, atlas)

    # Objetos de cenário usam tiles transparentes em uma camada separada.
    var decorations: Array[Dictionary] = [
        {"cell": Vector2i(5, 5), "atlas": Vector2i(0, 4)},
        {"cell": Vector2i(12, 4), "atlas": Vector2i(1, 4)},
        {"cell": Vector2i(18, 5), "atlas": Vector2i(2, 4)},
        {"cell": Vector2i(30, 17), "atlas": Vector2i(2, 4)},
        {"cell": Vector2i(35, 7), "atlas": Vector2i(2, 4)},
        {"cell": Vector2i(25, 13), "atlas": Vector2i(7, 4)},
        {"cell": Vector2i(7, 18), "atlas": Vector2i(0, 4)},
        {"cell": Vector2i(11, 20), "atlas": Vector2i(4, 4)},
        {"cell": Vector2i(3, 15), "atlas": Vector2i(5, 4)},
    ]
    for decoration in decorations:
        decor_tiles.set_cell(decoration["cell"], 0, decoration["atlas"])


func _create_nature_sprites() -> void:
    var props: Array[Dictionary] = [
        {"cell": Vector2i(0, 0), "anchor": Vector2(43, 54)},
        {"cell": Vector2i(1, 0), "anchor": Vector2(105, 47)},
        {"cell": Vector2i(2, 0), "anchor": Vector2(37, 305)},
        {"cell": Vector2i(0, 0), "anchor": Vector2(110, 337)},
        {"cell": Vector2i(3, 0), "anchor": Vector2(195, 63)},
        {"cell": Vector2i(1, 0), "anchor": Vector2(73, 145)},
        {"cell": Vector2i(0, 1), "anchor": Vector2(151, 305)},
        {"cell": Vector2i(1, 1), "anchor": Vector2(232, 113)},
        {"cell": Vector2i(2, 1), "anchor": Vector2(211, 273)},
        {"cell": Vector2i(3, 1), "anchor": Vector2(128, 270)},
    ]
    for prop in props:
        var cell: Vector2i = prop["cell"]
        var atlas_frame := AtlasTexture.new()
        atlas_frame.atlas = NATURE_SHEET
        atlas_frame.region = Rect2(cell.x * 32, cell.y * 32, 32, 32)

        var prop_sprite := Sprite2D.new()
        prop_sprite.texture = atlas_frame
        prop_sprite.centered = false
        prop_sprite.position = prop["anchor"] - Vector2(16, 32)
        prop_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
        prop_sprite.z_index = 2
        add_child(prop_sprite)
        nature_sprites.append(prop_sprite)

func _create_water_ripples() -> void:
    var frames := SpriteFrames.new()
    if frames.has_animation("default"):
        frames.remove_animation("default")
    frames.add_animation("ripple")
    frames.set_animation_speed("ripple", 4.0)
    frames.set_animation_loop("ripple", true)
    for frame_index in range(4):
        var atlas_frame := AtlasTexture.new()
        atlas_frame.atlas = WATER_RIPPLE_SHEET
        atlas_frame.region = Rect2(frame_index * 16, 0, 16, 16)
        frames.add_frame("ripple", atlas_frame)

    var positions: Array[Vector2] = [Vector2(320, 92), Vector2(445, 152), Vector2(552, 265), Vector2(390, 306)]
    for index in range(positions.size()):
        var ripple := AnimatedSprite2D.new()
        ripple.sprite_frames = frames
        ripple.animation = "ripple"
        ripple.position = positions[index]
        ripple.speed_scale = 0.65 + float(index) * 0.08
        ripple.modulate = Color(0.72, 1.0, 0.96, 0.62)
        ripple.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
        ripple.z_index = 1
        add_child(ripple)
        ripple.play("ripple")

func _draw_dock_lights(night: float) -> void:
    var alpha := 0.35 + night * 0.65
    var glow := Color(0.43, 0.96, 0.88, alpha)
    draw_rect(Rect2(151, 166, 3, 3), glow)
    draw_rect(Rect2(372, 166, 3, 3), glow)
    draw_rect(Rect2(151, 218, 3, 3), glow)
    draw_rect(Rect2(372, 218, 3, 3), glow)

func _draw_grass_details(night: float) -> void:
    var tuft_color := Color("789568").lerp(Color("34556a"), night * 0.75)
    var dark_tuft := Color("1c3a37").lerp(Color("0c1c31"), night * 0.8)
    for y in range(10, 360, 24):
        for x in range(8, 224, 24):
            var seed := (x * 17 + y * 31) % 11
            if seed < 5:
                draw_rect(Rect2(x + seed, y + (seed % 3) * 2, 3, 2), tuft_color)
                draw_rect(Rect2(x + seed + 4, y + 3, 2, 2), dark_tuft)
    for i in range(26):
        var x := 20 + (i * 47) % 220
        var y := 16 + (i * 73) % 330
        draw_rect(Rect2(x, y, 2, 2), Color("d0c77d").lerp(Color("4c9d9e"), night * 0.7))

func _draw_water(night: float) -> void:
    # Correntes e reflexos em pequenos traços, evitando gradientes realistas.
    for i in range(34):
        var x := 270.0 + fposmod(float(i * 83) + elapsed * (5.0 + float(i % 4) * 1.8), 360.0)
        var y := float((i * 47) % 342) + 8.0
        var alpha := 0.10 + 0.10 * (0.5 + 0.5 * sin(elapsed * 1.7 + float(i)))
        var glint := Color(0.35, 0.88, 0.91, alpha + night * 0.10)
        draw_rect(Rect2(roundf(x), roundf(y), 10 + (i % 4) * 3, 1), glint)
        if i % 3 == 0:
            draw_rect(Rect2(roundf(x + 4), roundf(y + 2), 3, 1), Color(0.62, 0.91, 0.91, alpha * 0.7))

    # Pequenas manchas de bioluminescência sob a superfície.
    for i in range(7):
        var px := 315.0 + float((i * 61) % 285)
        var py := 28.0 + float((i * 43) % 300)
        var pulse := 0.5 + 0.5 * sin(elapsed * 0.8 + float(i) * 1.3)
        var glow := Color(0.10, 0.86, 0.83, (0.06 + pulse * 0.06) * night)
        draw_rect(Rect2(px, py, 16, 2), glow)
        draw_rect(Rect2(px + 5, py - 3, 5, 8), Color(glow.r, glow.g, glow.b, glow.a * 0.55))

func _draw_fireflies(night: float) -> void:
    if night < 0.25:
        return
    for i in range(15):
        var x := 18.0 + float((i * 53) % 230) + sin(elapsed * 0.9 + float(i)) * 4.0
        var y := 20.0 + float((i * 71) % 318) + cos(elapsed * 0.7 + float(i)) * 3.0
        var pulse := 0.25 + 0.75 * (0.5 + 0.5 * sin(elapsed * 2.2 + float(i) * 1.7))
        draw_rect(Rect2(roundf(x), roundf(y), 2, 2), Color(0.55, 0.95, 0.78, pulse * night * 0.8))

func _draw_fishing() -> void:
    if player == null:
        return
    var origin: Vector2 = player.position + Vector2(6, -5)
    var rod_tip := origin + Vector2(27, -21)
    draw_line(origin, rod_tip, Color("d6b78a"), 2.0)
    draw_rect(Rect2(origin.x - 2, origin.y - 1, 4, 3), Color("263f50"))

    if controller == null or controller.state == FishingState.IDLE or controller.state == FishingState.CAUGHT or controller.state == FishingState.ESCAPED:
        return

    var target := Vector2(
        clampf(player.position.x + 105.0 + controller.forca * 140.0, 286.0, 615.0),
        clampf(player.position.y - 18.0, 35.0, 320.0)
    )
    var bobber := target
    match controller.state:
        FishingState.CASTING:
            var k: float = clampf(controller.tempo / 0.7, 0.0, 1.0)
            bobber = rod_tip.lerp(target, k) + Vector2(0, -sin(k * PI) * 43.0)
        FishingState.WAITING_BITE:
            bobber.y += sin(elapsed * 3.0) * 2.0
        FishingState.BITE:
            bobber.y += 5.0 + sin(elapsed * 30.0) * 3.0
            draw_rect(Rect2(target.x - 2, target.y - 23, 5, 9), Color("f6d77a"))
        FishingState.HOOKED, FishingState.REELING:
            bobber = target.lerp(rod_tip + Vector2(15, 20), controller.progresso)
            if controller.arrancando:
                bobber += Vector2(sin(elapsed * 25.0) * 7.0, 4.0)

    draw_line(rod_tip, bobber, Color(0.78, 0.93, 0.92, 0.78), 1.0)
    draw_rect(Rect2(roundf(bobber.x - 4), roundf(bobber.y - 4), 9, 9), Color(0.04, 0.16, 0.25, 0.35))
    draw_rect(Rect2(roundf(bobber.x - 2), roundf(bobber.y - 3), 5, 6), Color("75f4e7"))
    draw_rect(Rect2(roundf(bobber.x - 1), roundf(bobber.y - 4), 3, 2), Color("e8fff2"))
