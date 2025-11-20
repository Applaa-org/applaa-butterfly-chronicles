extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var health_bar = $HealthBar
@onready var timer_label = $TimerLabel
@onready var memories_label = $MemoriesLabel

func _ready():
    # Evocative style: Semi-transparent background
    visible = true

func update_score(new_score: int):
    score_label.text = "Memories Captured: " + str(new_score)

func update_health(health: int):
    health_bar.value = float(health) / 100.0 * 100

func update_timer(time_left: float):
    timer_label.text = "Time: " + str(int(time_left))

func update_memories(count: int):
    memories_label.text = "Unlocked: " + str(count) + "/5"

func start_timer(duration: float):
    # Create timer node if needed
    var timer = Timer.new()
    timer.wait_time = duration
    timer.one_shot = true
    timer.timeout.connect(_on_time_out)
    add_child(timer)
    timer.start()

func _on_time_out():
    get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")