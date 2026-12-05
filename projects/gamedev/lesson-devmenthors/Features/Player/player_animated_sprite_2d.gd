extends AnimatedSprite2D

@export var player_body : PlayerBody

var processed_direction : Vector2 = Vector2.ZERO
var latest_processed_direction : Vector2 = Vector2.ZERO

func _physics_process(_delta):
	if processed_direction == player_body.latest_direction:
		return
	
	processed_direction = player_body.latest_direction
	
	# BLEND TREE
	if processed_direction != Vector2.ZERO:
		latest_processed_direction = processed_direction
		var animations = [&"walk_down", &"walk_up", &"walk_left", &"walk_right"]
		
		if latest_processed_direction.y != 0:
			play(animations[0] if latest_processed_direction.y > 0 else animations[1])
		else:
			play(animations[2] if latest_processed_direction.x < 0 else animations[3])
	else:
		var animations = [&"idle_down", &"idle_up", &"idle_left", &"idle_right"]
		
		if latest_processed_direction.y != 0:
			play(animations[0] if latest_processed_direction.y > 0 else animations[1])
		else:
			play(animations[2] if latest_processed_direction.x < 0 else animations[3])
