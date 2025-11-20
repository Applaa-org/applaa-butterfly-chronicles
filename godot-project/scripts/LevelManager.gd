extends Node

var current_level_scene: PackedScene
var level_time: float = 0.0
var level_duration: float = 300.0  # From spec

@onready var player = $Player
@onready var ui = $UIManager
@onready var puzzle_manager = $PuzzleManager
@onready var audio_player = $AudioStreamPlayer2D

func _ready():
    load_level(Global.current_level)

func load_level(level_id: int):
    match level_id:
        1:
            current_level_scene = load("res://scenes/levels/Level1_SunValley.tscn")
            level_duration = 300
            audio_player.stream = load("res://assets/music/sun_valley.ogg")
        2:
            current_level_scene = load("res://scenes/levels/Level2_MistyRuins.tscn")
            level_duration = 400
            audio_player.stream = load("res://assets/music/misty_ruins.ogg")
        3:
            current_level_scene = load("res://scenes/levels/Level3_RainbowFalls.tscn")
            level_duration = 450
            audio_player.stream = load("res://assets/music/rainbow_falls.ogg")
        4:
            current_level_scene = load("res://scenes/levels/Level4_DarkHollow.tscn")
            level_duration = 500
            audio_player.stream = load("res://assets/music/dark_hollow.ogg")
            player.get_node("LanternLight").enabled = true
        5:
            current_level_scene = load("res://scenes/levels/Level5_CrystalSkylands.tscn")
            level_duration = 600
            audio_player.stream = load("res://assets/music/crystal_skylands.ogg")
    get_tree().current_scene = current_level_scene.instantiate()
    audio_player.play()
    ui.update_score(Global.score)
    ui.update_health(Global.player_health)
    ui.start_timer(level_duration)

func _process(delta):
    level_time += delta
    ui.update_timer(level_duration - level_time)
    if level_time >= level_duration:
        # Time out defeat
        get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")
    
    # Check win: all butterflies caught and puzzle solved
    if Global.total_butterflies_caught >= get_required_catches() and puzzle_manager.is_solved():
        Global.add_score(1000)  # Level complete
        if Global.current_level < 5:
            Global.current_level += 1
            load_level(Global.current_level)
        else:
            get_tree().change_scene_to_file("res://scenes/VictoryScreen.tscn")

func get_required_catches() -> int:
    match Global.current_level:
        1: return 5
        2: return 7
        3: return 8
        4: return 6
        5: return 1
    return 0