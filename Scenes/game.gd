extends Node

@onready var ui: CanvasLayer = $UI
@onready var ball: CharacterBody2D = $Ball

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
	
func game_over() -> void:
	if ui.score_p1 >= 21 or ui.score_p2 >= 21:
		$UI/StartButton.show()
	
func _on_ui_pause_game() -> void:
	get_tree().paused = true
