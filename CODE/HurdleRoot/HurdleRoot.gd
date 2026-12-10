extends Node2D
class_name HurdleRoot

var max_speed = -150
var current_speed = -3
var acceleration= -1

func _process(delta: float) -> void:
	current_speed += acceleration
	#if speed > max_speed:
		#speed = max_speed
	position.x += current_speed * delta
	#print(current_speed)
	
