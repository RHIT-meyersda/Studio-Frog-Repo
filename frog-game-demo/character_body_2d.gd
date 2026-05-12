extends CharacterBody2D


const SPEED = 300.0
const ACCEL = 100.0
const JUMP_VELOCITY = -600.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if(direction):
		if not is_on_floor():
			velocity.x += direction * ACCEL
		else:
			velocity.x += direction * ACCEL
	else:
		if is_on_floor():
			velocity.x = move_toward(velocity.x, 0, 10)
	if abs(velocity.x) > SPEED:
		velocity.x = SPEED * direction
	if Input.is_action_just_pressed("dash_input"):
		velocity.x = 500*direction;
	move_and_slide()
