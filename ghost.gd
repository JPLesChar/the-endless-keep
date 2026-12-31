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


func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.global_position = Vector2(100, 480)
		body.velocity = Vector2.ZERO
