extends Area2D
class_name Hurdle

func _ready() -> void:
	body_entered.connect(on_body_entered)
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var speed = -100* delta  #per sec
	position.x += speed 
	if position.x < 0 :
		queue_free()

func on_body_entered(other_body):
	if other_body is Crocodile: 
		other_body.die()
		print("dead")
