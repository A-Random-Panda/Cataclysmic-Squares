extends ProgressBar

const MAX_HEALTH = 5
var health = MAX_HEALTH

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".max_value = MAX_HEALTH
	
func set_health() -> void:
	$".".value = health
func damage() -> void:
	if Input.is_action_just_pressed("jump"):
		health -= 1
		set_health()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	damage()
