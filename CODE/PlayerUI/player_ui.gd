extends PanelContainer
class_name PlayerUI
 
var main 

@onready var score_ui: Label = $VBox/ScoreUI
@onready var player_lives_ui: HBoxContainer = $VBox/ScoreUI/PlayerLivesUI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
