extends CharacterBody2D

var direction: Vector2

var ball_speed = 80

func start():
	await get_tree().create_timer(0.8).timeout
	position = get_viewport_rect().size / 2
	var random_direction = randf()
	if random_direction < 0.5:
		direction.x = 1.0
	else:
		direction.x = -1.0
	direction.y = randf_range(-0.5, 0.5)
	velocity = Vector2(direction.x, direction.y).normalized() * ball_speed                                
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if position.x >= 178 or position.x <= 77:
		velocity = Vector2(0, 0)
		start()
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())

func _on_acceleration_zone_body_entered(body: Node2D) -> void:
	if body.name == "paddle1" or body.name == "paddle2":
		velocity *= 1.05
