extends CharacterBody2D

var direction: Vector2

var ball_speed = 80

func start():
	velocity = Vector2(0, 0)
	position = get_viewport_rect().size / 2
	play_start_sound()
	await get_tree().create_timer(1.2).timeout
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
	if position.x >= 180 or position.x <= 75:
		start()
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		$CollisionSound.playing = true

func _on_acceleration_zone_body_entered(body: Node2D) -> void:
	if body.name == "paddle1" or body.name == "paddle2":
		velocity *= 1.05

func play_start_sound():
	$StartSound.playing = true
