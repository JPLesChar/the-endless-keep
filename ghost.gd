extends CharacterBody2D

const SPEED = 60.0
const PATROL_DISTANCE = 60.0

var start_x: float
var direction = 1

func _ready() -> void:
	start_x = position.x

func _process(delta: float) -> void:
	position.x += direction * SPEED * delta

	if position.x >= start_x + PATROL_DISTANCE:
		direction = -1
	elif position.x <= start_x - PATROL_DISTANCE:
		direction = 1
