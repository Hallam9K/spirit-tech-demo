extends CharacterBody2D

const ACC_RATE = 10.0
const DEACC_RATE = 0.9
const MAX_SPEED = 100.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var floatTimer = 0.0

func _physics_process(delta: float) -> void:
	
	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("move_left", "move_right")
	
	# Flip sprite
	if (direction > 0):
		animated_sprite.flip_h = true
	elif (direction < 0):
		animated_sprite.flip_h = false
	
	# Move left or right
	if direction:
		velocity.x += direction * ACC_RATE
	else:
		velocity.x *= DEACC_RATE
	
	# Move up or down
	var direction2 := Input.get_axis("move_up", "move_down")
	if direction2:
		velocity.y += direction2 * ACC_RATE
	else:
		velocity.y *= DEACC_RATE
	
	velocity.x = clamp(velocity.x, -MAX_SPEED, MAX_SPEED)
	velocity.y = clamp(velocity.y, -MAX_SPEED, MAX_SPEED)
	
	# Rotate by velocity
	animated_sprite.rotation_degrees = velocity.x / 8.0
	# Randomize opacity
	animated_sprite.self_modulate.a += randf_range(-10.0 / 255.0, 11.0 / 255.0)
	animated_sprite.self_modulate.a = clamp(animated_sprite.self_modulate.a, 120.0 / 255.0, 180.0 / 255.0)

	
	# Float up and down
	floatTimer += 1.0
	position.y += sin(floatTimer / 20.0) / 3
	

	move_and_slide()
