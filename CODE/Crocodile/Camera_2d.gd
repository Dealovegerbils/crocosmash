extends Camera2D
@onready var crocodile: Crocodile = $".."
@onready var camera_2d: Camera2D = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#position.x= crocodile.position.x 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
