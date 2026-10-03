extends CanvasLayer

signal start_game
signal pause_game
signal unpause_game
var score_p1: int = 0
var score_p2: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_p_2_scores_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		score_p2 += 1
	update_score("p2", score_p2)

func _on_p_1_scores_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		score_p1 += 1
	update_score("p1", score_p1)

func update_score(paddle, score):
	if paddle == "p1":
		$ScoreP1Number.text = str(score)
	if paddle == "p2":
		$ScoreP2Number.text = str(score)


func _on_start_button_pressed() -> void:
	start_game.emit()
	update_score("p1", score_p1)
	update_score("p2", score_p2)


func _on_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		pause_game.emit()
	else:
		unpause_game.emit()
