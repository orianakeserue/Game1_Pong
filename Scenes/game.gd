extends Node

@onready var ui: CanvasLayer = $UI
@onready var ball: CharacterBody2D = $Ball
@onready var paddle_1: CharacterBody2D = $Paddle1
@onready var paddle_2: CharacterBody2D = $paddle2
@onready var paddle_ai: CharacterBody2D = $PaddleAI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	game_over()

func _on_ui_start_game() -> void:
	ui.score_p1 = 0
	ui.score_p2 = 0
	ball.start()
	paddle_1.speed = 100.0
	paddle_2.speed = 100.0
	paddle_ai.speed = 100.0
	
func game_over() -> void:
	if ui.score_p1 >= 21 or ui.score_p2 >= 21:
		$UI/StartButton.show()
	
func _on_ui_pause_game() -> void:
	get_tree().paused = true

func _on_ui_unpause_game() -> void:
	get_tree().paused = false


func _on_ui_playing_mode(mode: Variant) -> void:
	if mode == "single":
		paddle_ai.show()
		paddle_2.hide()
		paddle_2.set_collision_layer_value(2, false)
		paddle_2.set_collision_mask_value(1, false)
		paddle_ai.set_collision_layer_value(2, true)
		paddle_ai.set_collision_mask_value(1, true)
	elif mode == "multi":
		paddle_ai.hide()
		paddle_2.show()
		paddle_2.set_collision_layer_value(2, true)
		paddle_2.set_collision_mask_value(1, true)
		paddle_ai.set_collision_layer_value(2, false)
		paddle_ai.set_collision_mask_value(1, false)
		
