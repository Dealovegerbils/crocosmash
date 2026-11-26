extends Node
class_name Main
const HURDLE = preload("uid://bhf8i1kdwp8cc")
@onready var timer: Timer = $Timer

func spawn_hurdle():
	var hurdle = HURDLE.instantiate()
	hurdle.position = get_viewport().size
	add_child(hurdle)
	
func _ready() -> void: 
	timer.timeout.connect(spawn_hurdle)
