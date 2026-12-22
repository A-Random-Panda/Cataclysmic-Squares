extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -800.0
const friction = 0.01
var max_jumps = 1
var jumps = max_jumps


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * 1.5 * delta
	
	if is_on_wall():
		print("hello")
		velocity * friction
	# Handle jump.
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jumps = 0
	if Input.is_action_just_pressed("jump") and jumps < max_jumps:
		velocity.y = JUMP_VELOCITY
		print(jumps)
		jumps += 1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if Input.is_action_pressed("rotate"):
		print("rotating!")
		rotate_lock(delta)
		
		
	move_and_slide()
	out_of_bounds()


func rotate_lock(delta: float) -> void:
	var direction = get_global_mouse_position() - global_position
	var rot = rad_to_deg(global_rotation)
	rot = fposmod(rot, 360.0)
	if rot >= 80 and rot <= 100 and is_on_floor():
		global_rotation = PI/2
	elif rot >= 170 and rot <= 190 and is_on_floor():
		global_rotation = PI

	elif (rot >= 350 or rot <= 10) and is_on_floor():
		global_rotation = 2 * PI
	elif rot >= 260 and rot <= 280 and is_on_floor():
		global_rotation = 3* PI / 2
	else:
		global_rotation = rotate_toward(global_rotation, direction.angle(), 5 * get_physics_process_delta_time())
	
func out_of_bounds()-> void:
	if position[1] > 300:
		position = Vector2(0, -400)
		velocity = Vector2(0,0)
	
