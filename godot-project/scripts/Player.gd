extends CharacterBody2D

const SPEED = 150.0
var health = 100
var max_health = 100
var net_range = 100.0
var is_catching = false

@onready var sprite = $Sprite2D
@onready var net_area = $NetArea2D  # Area2D for catching
@onready var lantern_light = $LanternLight  # PointLight2D for level 4
@onready var animation_player = $AnimationPlayer

func _ready():
    # Evocative art: Modulate sprite for magical glow
    sprite.modulate = Color(0.8, 0.9, 1.0)  # Soft blue tint
    lantern_light.enabled = false  # Enable in dark levels

func _physics_process(delta):
    # Standard controls: WASD movement
    var direction = Vector2.ZERO
    if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):
        direction.y -= 1
    if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):
        direction.y += 1
    if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):
        direction.x -= 1
    if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
        direction.x += 1
    
    velocity = direction.normalized() * SPEED
    move_and_slide()
    
    # Face movement direction for artistic flow
    if direction != Vector2.ZERO:
        sprite.look_at(global_position + direction)
        animation_player.play("walk")  # Assume walking animation
    else:
        animation_player.play("idle")
    
    # Spacebar to catch butterfly (interact)
    if Input.is_action_just_pressed("ui_accept") and not is_catching:  # Space
        attempt_catch()
    
    # Mouse left click to aim/interact (e.g., lantern or puzzle)
    if Input.is_action_just_pressed("ui_select"):  # Left mouse
        var mouse_pos = get_global_mouse_position()
        aim_net(mouse_pos)
        # Additional: Toggle lantern if available
        if lantern_light.enabled:
            lantern_light.position = mouse_pos - global_position

func attempt_catch():
    is_catching = true
    # Raycast or check overlapping areas for butterflies
    var space_state = get_world_2d().direct_space_state
    var query = PhysicsRayQueryParameters2D.create(global_position, global_position + (get_global_mouse_position() - global_position).normalized() * net_range)
    var result = space_state.intersect_ray(query)
    if result and result.collider.is_in_group("butterflies"):
        result.collider.catch(self)
    await get_tree().create_timer(0.5).timeout
    is_catching = false

func aim_net(target_pos: Vector2):
    # Rotate net sprite towards mouse
    $NetSprite.look_at(target_pos)
    # Play swing animation
    animation_player.play("net_swing")

func take_damage(amount: int):
    health -= amount
    Global.set_health(health)
    if health <= 0:
        get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")

func heal(amount: int):
    health = min(health + amount, max_health)
    Global.set_health(health)