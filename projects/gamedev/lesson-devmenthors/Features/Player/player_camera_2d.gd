extends Camera2D

var goal_zoom : float = 1
const SPEED = 2

func _process(delta):
	if Input.is_key_pressed(KEY_1):
		goal_zoom = 1
	
	if Input.is_key_pressed(KEY_2):
		goal_zoom = 0.75
	
	if Input.is_key_pressed(KEY_3):
		goal_zoom = 0.5
	
	zoom = Vector2(move_toward(zoom.x, goal_zoom, delta * SPEED), move_toward(zoom.x, goal_zoom, delta * SPEED))
