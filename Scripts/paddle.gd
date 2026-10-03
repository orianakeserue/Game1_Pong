extends CharacterBody2D


const SPEED = 150.0


func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction: int
	if Input.is_action_pressed("ui_down_p1"):
		direction = 1
	elif Input.is_action_pressed("ui_up_p1"):
		direction = -1
	if direction != 0:
		velocity.y = direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
