extends Node

var score: int = 0
var player_health: int = 100
var current_level: int = 1
var unlocked_memories: Array[String] = []
var total_butterflies_caught: int = 0

func set_score(new_score: int):
    score = new_score

func add_score(points: int):
    score += points

func set_health(health: int):
    player_health = health

func add_memory(memory: String):
    if not memory in unlocked_memories:
        unlocked_memories.append(memory)
        add_score(500)  # Memory unlock bonus

func reset_game():
    score = 0
    player_health = 100
    current_level = 1
    unlocked_memories.clear()
    total_butterflies_caught = 0