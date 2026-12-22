extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	rotate_lock()

func rotate_lock() -> void:
	var direction = get_global_mouse_position() - global_position
	var rot = rad_to_deg(direction.angle())
	rot = fposmod(rot, 360.0)
	if rot >= 80 and rot <= 100:
		global_rotation = PI/2
		print("this works")
	elif rot >= 170 and rot <= 190:
		global_rotation = PI
		print("this works1")
	elif rot >= 350 or rot <= 10:
		global_rotation = 2 * PI
		print("this works2")
	elif rot >= 260 and rot <= 280:
		global_rotation = 3 * PI / 2
		print("this works 4")
	else:
		global_rotation = direction.angle()
	
