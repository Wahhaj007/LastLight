extends CharacterBody2D

@export var move_speed: float = 80.0
@export var max_hp: int = 3

var hp: int
var target: Node2D

func _ready() -> void:
	hp = max_hp

func _physics_process(delta: float) -> void:
	if target:
		var dir = (target.global_position - global_position).normalized()
		velocity = dir * move_speed
		move_and_slide()

func take_damage(amount: int) -> void:
	hp -= amount
	if hp <= 0:
		_die()

func _die() -> void:
	# TODO: drop essence
	queue_free()
