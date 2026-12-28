extends SceneTree
## godot --headless --path . -s tests/test_world_assets.gd

const GROUND_TEXTURE := preload("res://assets/tilesets/ground_textures_atlas.png")
const NATURE_SHEET := preload("res://assets/environment/nature_spritesheet.png")
const GROUND_TILESET := preload("res://assets/tilesets/ground_textures_tileset.tres")
const DECOR_TILESET := preload("res://assets/tilesets/lake_tileset.tres")

func _initialize() -> void:
    var failures := 0
    if GROUND_TEXTURE.get_width() != 256 or GROUND_TEXTURE.get_height() != 128:
        push_error("Ground atlas must be 256x128.")
        failures += 1
    if NATURE_SHEET.get_width() != 128 or NATURE_SHEET.get_height() != 64:
        push_error("Nature spritesheet must be 128x64.")
        failures += 1
    if GROUND_TILESET.tile_size != Vector2i(64, 64):
        push_error("Ground TileSet must use 64x64 tiles.")
        failures += 1
    if DECOR_TILESET.tile_size != Vector2i(16, 16):
        push_error("Decor TileSet must preserve 16x16 tiles.")
        failures += 1
    if not GROUND_TILESET.has_source(0):
        push_error("Ground TileSet is missing atlas source 0.")
        failures += 1
    print("OK: world asset checks" if failures == 0 else "FAILED: %d checks" % failures)
    quit(failures)
