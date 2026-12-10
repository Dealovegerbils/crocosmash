extends Node2D

const HURDLE = preload("res://Hurdle/Hurdle.tscn")

const PLAYER_UI = preload("res://PlayerUI/PlayerUI.tscn")

@onready var timer: Timer = $Timer
@onready var range_1: Node2D = $Range1
@export var hurdle_root: Node2D

func _ready() -> void:
	timer.timeout.connect(spawn_hurdle)

func spawn_hurdle():
	var hurdle = PLAYER_UI.instantiate()
	hurdle.scale *= randi_range(0 ,range_1.position.y/ -20)
	hurdle.position = Vector2.ZERO #global_position
	get_parent().add_child(hurdle)
	#hurdle_root.add_child(hurdle)
	#timer.wait_time = randf_range(1.5,4)
	print("spawning")
