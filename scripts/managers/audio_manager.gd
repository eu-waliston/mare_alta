extends Node
## Música e efeitos sonoros originais do protótipo.

const MUSIC := {
    "day": preload("res://assets/audio/music/lake_ambient.wav"),
    "night": preload("res://assets/audio/music/night_ambient.wav")
}
const WATER_AMBIENCE: AudioStreamWAV = preload("res://assets/audio/ambience/water_loop.wav")
const SFX := {
    "cast": preload("res://assets/audio/sfx/cast.wav"),
    "bite": preload("res://assets/audio/sfx/bite.wav"),
    "hook": preload("res://assets/audio/sfx/hook.wav"),
    "catch": preload("res://assets/audio/sfx/catch.wav"),
    "escape": preload("res://assets/audio/sfx/escape.wav")
}

var _music_players: Array[AudioStreamPlayer] = []
var _active_music_index: int = 0
var _current_track: String = ""
var _ambience_player: AudioStreamPlayer
var _crossfade: Tween

func _ready() -> void:
    for i in 2:
        var player := AudioStreamPlayer.new()
        player.name = "MusicPlayer%d" % i
        player.volume_db = -42.0
        add_child(player)
        _music_players.append(player)

    _ambience_player = AudioStreamPlayer.new()
    _ambience_player.name = "WaterAmbience"
    _ambience_player.stream = WATER_AMBIENCE
    _ambience_player.volume_db = -31.0
    add_child(_ambience_player)
    _enable_loop(_ambience_player.stream)
    _ambience_player.play()

func play_music(track: String) -> void:
    if track == _current_track:
        return
    var stream := MUSIC["night"] as AudioStream
    if MUSIC.has(track):
        stream = MUSIC[track] as AudioStream
    var next_index := 1 - _active_music_index
    var next_player := _music_players[next_index]
    var old_player := _music_players[_active_music_index]

    if _crossfade != null and _crossfade.is_running():
        _crossfade.kill()

    next_player.stop()
    next_player.stream = stream
    _enable_loop(stream)
    next_player.volume_db = -32.0 if old_player.playing else -17.0
    next_player.play()

    if old_player.playing:
        _crossfade = create_tween()
        _crossfade.set_parallel(true)
        _crossfade.tween_property(old_player, "volume_db", -36.0, 1.5)
        _crossfade.tween_property(next_player, "volume_db", -17.0, 1.5)
        _crossfade.set_parallel(false)
        _crossfade.tween_callback(old_player.stop)
    else:
        next_player.volume_db = -17.0

    _active_music_index = next_index
    _current_track = track

func play_sfx(effect: String) -> void:
    if not SFX.has(effect):
        return
    var player := AudioStreamPlayer.new()
    player.stream = SFX[effect] as AudioStream
    player.volume_db = -11.0
    add_child(player)
    player.finished.connect(player.queue_free)
    player.play()

func set_music_volume(value: float) -> void:
    for player in _music_players:
        if player.playing:
            player.volume_db = linear_to_db(clampf(value, 0.0, 1.0))

func set_ambience_volume(value: float) -> void:
    _ambience_player.volume_db = linear_to_db(clampf(value, 0.0, 1.0))

func _enable_loop(stream: AudioStream) -> void:
    if stream is AudioStreamWAV:
        stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
