extends StaticBody2D
class_name Hurdle

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var speed = -70 * delta  #per sec
	position.x += speed 
	if position.x < 0 :
		queue_free()
