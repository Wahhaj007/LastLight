extends Node2D

@export var enemy_scene: PackedScene
@export var corruption_rate: float = 10.0  # per second in darkness
@export var corruption_decay_near_beacon: float = 15.0

var wave: int = 1
var corruption: float = 0.0
var max_corruption: float = 100.0
var in_wave: bool = false

var player: Node2D
var beacon: Node2D

func _ready() -> void:
	player = $Player
	beacon = $Beacon
	start_wave()

func start_wave() -> void:
	in_wave = true
	_spawn_wave_enemies()

func end_wave() -> void:
	in_wave = false
	beacon.decay()
	_open_upgrade_phase()

func _process(delta: float) -> void:
	_update_corruption(delta)
	_check_end_conditions()

func _update_corruption(delta: float) -> void:
	var dist = player.global_position.distance_to(beacon.global_position)
	var safe_radius = beacon.current_radius

	if dist > safe_radius:
		corruption += corruption_rate * delta
	else:
		corruption -= corruption_decay_near_beacon * delta

	corruption = clamp(corruption, 0.0, max_corruption)

func _check_end_conditions() -> void:
	if corruption >= max_corruption:
		_game_over()
	elif in_wave and $EnemyContainer.get_child_count() == 0:
		wave += 1
		end_wave()

func _spawn_wave_enemies() -> void:
	var enemy_count = 3 + wave * 2
	var radius_from_beacon = beacon.current_radius + 100.0

	for i in enemy_count:
		var enemy = enemy_scene.instantiate()
		$EnemyContainer.add_child(enemy)

		# Spawn in a circle around the beacon
		var angle = randf() * TAU
		var spawn_pos = beacon.global_position + Vector2(cos(angle), sin(angle)) * radius_from_beacon
		enemy.global_position = spawn_pos
		enemy.target = player  # we’ll define this in enemy.gd

func _open_upgrade_phase() -> void:
	# Show a simple UI with 2 buttons: Feed Beacon / Upgrade Self
	# For now, you can just log something or trigger a placeholder
	print("Upgrade phase! (beacon vs self)")

func _game_over() -> void:
	print("Game Over")
	get_tree().reload_current_scene()
