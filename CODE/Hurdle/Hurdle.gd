extends Area2D
class_name Hurdle
var speed: float 

 
func _ready() -> void:
	body_entered.connect(on_body_entered)

## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#position.x += speed * delta
	#if position.x < 0 :
		#queue_free()

	
func on_body_entered(other_body):
	if other_body is Crocodile: 
		other_body.die()
		print("dead")
