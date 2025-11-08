extends CharacterBody2D

@export var speed = 400

func get_input() -> void:
	var input_direction = Input.get_vector("left", "right", "up", "down")

	if input_direction.x == 0:
		velocity = input_direction * speed

func _physics_process(_delta: float) -> void:
	get_input()
	move_and_slide()
