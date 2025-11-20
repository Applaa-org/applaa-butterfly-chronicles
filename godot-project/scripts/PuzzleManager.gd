extends Node

var is_solved = false
var puzzle_type: String = ""

func _ready():
    puzzle_type = get_puzzle_type()

func get_puzzle_type() -> String:
    match Global.current_level:
        2: return "fog"
        3: return "color"
        4: return "lantern"
        5: return "crystal"
    return "none"

func solve_puzzle():
    # Play sound
    AudioManager.play_sfx("puzzle_solve")
    is_solved = true
    # Artistic effect: Screen flash or particles
    var tween = create_tween()
    get_tree().root.modulate = Color(1,1,1,0.5)
    tween.tween_property(get_tree().root, "modulate", Color(1,1,1,1), 0.5)

# Example for fog puzzle (level 2)
func reveal_fog_areas(player_pos: Vector2):
    if puzzle_type == "fog":
        # Disable fog in radius
        var fog_nodes = get_tree().get_nodes_in_group("fog_areas")
        for fog in fog_nodes:
            if player_pos.distance_to(fog.position) < 150:
                fog.modulate.a = 0.2  # Fade fog
        if all_fog_revealed():
            solve_puzzle()

# Similar for other puzzles...
func check_color_sequence(sequence: Array[Color]):
    if puzzle_type ==```gdscript
    if puzzle_type == "color":
        var correct_sequence = [Color.YELLOW, Color.CYAN, Color.MAGENTA, Color.RED]  # Example rainbow sequence
        if sequence == correct_sequence:
            solve_puzzle()

func toggle_lantern_areas(player_light_pos: Vector2):
    if puzzle_type == "lantern":
        # Reveal safe areas in light radius
        var dark_areas = get_tree().get_nodes_in_group("dark_hazards")
        for area in dark_areas:
            if player_light_pos.distance_to(area.position) < 200:
                area.visible = false  # Or modulate to transparent
        if all_dark_revealed():
            solve_puzzle()

func all_dark_revealed() -> bool:
    var remaining = get_tree().get_nodes_in_group("dark_hazards").filter(func(n): return n.visible)
    return remaining.size() == 0

func check_crystal_sequence(activated_crystals: Array[int]):
    if puzzle_type == "crystal":
        var correct_order = [1, 3, 2, 5, 4]  # Example sequence for platforms
        if activated_crystals == correct_order:
            solve_puzzle()

func all_fog_revealed() -> bool:
    var fog_nodes = get_tree().get_nodes_in_group("fog_areas")
    return fog_nodes.all(func(fog): return fog.modulate.a < 0.3)

func is_solved() -> bool:
    return is_solved

# Signal connections or input handling can be added here if needed
# For example, connect to player interact signals in _ready()