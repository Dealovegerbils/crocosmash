extends Node2D

const HURDLE = preload("res://Hurdle/Hurdle.tscn")
@onready var timer: Timer = $Timer
@onready var range_1: Node2D = $Range1
@export var hurdle_root: HurdleRoot


func spawn_hurdle():
	var hurdle = HURDLE.instantiate()
	hurdle.scale *= randi_range(0 ,range_1.position.y/ -20)
	hurdle.global_position = global_position
	hurdle_root.add_child(hurdle)
	timer.wait_time = randf_range(1.5,4)
	


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		timer.timeout.connect(spawn_hurdle)
