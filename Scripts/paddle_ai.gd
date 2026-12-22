extends CharacterBody2D

@onready var ball: CharacterBody2D = $"../Ball"

var speed = 0.0

#move perfectly to the target
#func _physics_process(delta: float) -> void:
	## get the ball's global position
	#var direction = global_position.direction_to(ball.global_position) 
	#velocity.y = direction.y * speed #change the y velocity to go in direction of the ball
#
	#move_and_slide()

#Add random timer to the perfect movement, causing to move with a delay sometimes
func _physics_process(delta: float) -> void:
	# get the ball's global position
	var direction = global_position.direction_to(ball.global_position)
	await get_tree().create_timer(randi_range(0.0, 0.5)).timeout
	velocity.y = direction.y * speed #change the y velocity to go in direction of the ball

	move_and_slide()
