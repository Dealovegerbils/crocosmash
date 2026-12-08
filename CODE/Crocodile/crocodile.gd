extends CharacterBody2D
class_name Crocodile


const SPEED = 300
const JUMP_VELOCITY = -500
#@onready var camera: Camera2D = $Camera2D
var can_double_jump


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		can_double_jump = true
		velocity.y = JUMP_VELOCITY
	elif Input.is_action_just_pressed("ui_accept") and not is_on_floor() and can_double_jump:
		can_double_jump = false
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	#if position.x < camera.limit_left and direction < 0 :
		#move_and_slide()
		#return
	#elif position.x > camera.limit_right and direction > 0:
		#return
	move_and_slide()
	

func die():
	queue_free.call_deferred()
