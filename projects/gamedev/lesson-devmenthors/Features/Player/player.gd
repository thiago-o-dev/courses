extends CharacterBody2D
class_name PlayerBody

const SPEED : float = 300.0
const ACCELERATION : float = 4
var latest_direction : Vector2 = Vector2.ZERO

func _physics_process(delta):
	latest_direction = get_movement_input()
	var desired_velocity = latest_direction * SPEED
	
	# INSTANTANEA
	velocity = desired_velocity
	
	# COM ACELERAÇÃO
	#velocity = velocity.move_toward(desired_velocity, delta * SPEED * ACCELERATION)

	move_and_slide()

func get_movement_input() -> Vector2:
	var direction = Vector2(Input.get_axis("ui_left", "ui_right"), Input.get_axis("ui_up", "ui_down")).normalized()
	#print(direction)
	return direction
