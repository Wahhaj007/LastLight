extends Node2D

@export var light_radius: float = 300.0
@export var decay_per_wave: float = 20.0

var current_radius: float

func _ready() -> void:
	current_radius = light_radius
	_update_light_shape()

func _update_light_shape() -> void:
	var area = $Area2D
	var shape = area.get_node("CollisionShape2D").shape
	if shape is CircleShape2D:
		shape.radius = current_radius

func decay() -> void:
	current_radius = max(50.0, current_radius - decay_per_wave)
	_update_light_shape()

func feed_beacon(amount: float) -> void:
	current_radius += amount
	_update_light_shape()
