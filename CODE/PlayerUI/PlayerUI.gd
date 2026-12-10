extends PanelContainer
class_name PlayerUI
 
var main
var lives: int = 0
var score: int = 3
var current_crocodile = Crocodile

@onready var score_ui: Label = $VBox/ScoreUI
@onready var player_lives_ui: HBoxContainer = $VBox/ScoreUI/PlayerLivesUI

#func update_score()
	#score += delta_score
	#score.ui_text = str(score)
#func update_lives()
# Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#update_score(1)
	#update_lives(3)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
