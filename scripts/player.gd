extends CharacterBody2D

@export var move_speed: float = 200.0
@export var bullet_scene: PackedScene

func _physics_process(delta: float) -> void:
	var input_vector = Vector2.ZERO
	input_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	input_vector = input_vector.normalized()
	velocity = input_vector * move_speed
	move_and_slide()

	_aim_at_mouse()
	if Input.is_action_pressed("fire"):
		_try_shoot()

func _aim_at_mouse() -> void:
	var mouse_pos = get_global_mouse_position()
	var dir = (mouse_pos - global_position).angle()
	rotation = dir

func _try_shoot() -> void:
	# For now: just spawn bullets with no cooldown
	if bullet_scene == null:
		return
	var bullet = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	bullet.rotation = rotation
