extends Area2D

@export var type: String = "beginner"  # beginner, hidden, color, corrupted, legendary
@export var points: int = 100
@export var memory_text: String = "A ancient memory..."
var speed = 50.0
var caught = false

@onready var sprite = $Sprite2D
@onready var particles = $CPUParticles2D  # For artistic trail

func _ready():
    add_to_group("butterflies")
    # Evocative style based on type
    match type:
        "beginner":
            sprite.modulate = Color(1, 1, 0.5)  # Sunny yellow
            speed = 50.0
        "hidden":
            sprite.modulate = Color(0.6, 0.6, 0.8)  # Misty blue
            speed = 30.0
        "color":
            sprite.modulate = Color(1, 0.3, 0.8)  # Rainbow pink
            speed = 60.0
        "corrupted":
            sprite.modulate = Color(0.4, 0.2, 0.6)  # Dark purple
            speed = 80.0
        "legendary":
            sprite.modulate = Color(0.8, 0.8, 1.0)  # Crystal white
            speed = 40.0
    particles.emitting = true  # Artistic trail

func _process(delta):
    if not caught:
        # Flutter movement: random sinusoidal
        position += Vector2(randf_range(-1,1), randf_range(-1,1)).normalized() * speed * delta
        # Boundary check or level-specific

func catch(player: Node):
    caught = true
    Global.add_score(points)
    Global.total_butterflies_caught += 1
    Global.add_memory(memory_text)
    # Play catch sound
    AudioManager.play_sfx("catch_butterfly")  # Assume AudioManager
    # Artistic effect: fade out with particles
    var tween = create_tween()
    tween.tween_property(self, "modulate:a", 0, 0.5)
    await tween.finished
    queue_free()
    
    # Check level completion
    if Global.total_butterflies_caught >= get_level_required():
        get_tree().change_scene_to_file("res://scenes/VictoryScreen.tscn")

# Override for corrupted
func on_contact(player: Node):
    if type == "corrupted":
        player.take_damage(20)
        # Evade instead of catch
        position += (position - player.global_position).normalized() * 100

func get_level_required() -> int:
    # From spec, e.g., level 1: 5
    return 5  # Placeholder, use LevelManager