extends Control

@onready var title_label: Label = $VBoxContainer/Title
@onready var instructions_label: Label = $VBoxContainer/Instructions
@onready var start_button: Button = $VBoxContainer/StartButton
@onready var background: ColorRect = $Background

var score: int = 0  # Global score starts at 0

func _ready():
    # Set evocative art style: gradient background for magical feel
    background.color = Color(0.1, 0.2, 0.4, 1.0)  # Deep blue-purple
    var gradient = Gradient.new()
    gradient.colors = [Color(0.2, 0.3, 0.6), Color(0.4, 0.1, 0.6)]
    # Simulate gradient with modulate or shader if needed, but basic for now
    
    title_label.text = "Whispers of the Winged Memories"
    title_label.add_theme_font_override("font", load("res://assets/fonts/artistic_font.tres"))  # Assume artistic font
    title_label.add_theme_color_override("font_color", Color(1.0, 0.8, 0.4))  # Golden text
    
    instructions_label.text = """How to Play:
- Use W/A/S/D to explore the magical lands
- Press SPACEBAR to swing your net and catch butterflies
- Left Mouse Click to aim and interact with puzzles
- Capture butterflies to unlock ancient memories
- Solve map-based puzzles to progress
- Score points by catching butterflies and solving puzzles
- Avoid corrupted butterflies in later levels"""
    instructions_label.add_theme_color_override("font_color", Color(0.9, 0.9, 0.9))
    
    start_button.text = "Begin Journey"
    start_button.pressed.connect(_on_start_pressed)

func _on_start_pressed():
    # Load Level 1 and pass initial score
    get_tree().change_scene_to_file("res://scenes/levels/Level1_SunValley.tscn")
    Global.set_score(score)  # Assume Global singleton for score