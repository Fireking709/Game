extends CharacterBody2D

var health: int = 100
var health_max: int = 100
var health_min: int = 0

const SPEED: float = 150.0
const JUMP_VELOCITY: float = -300.0

func _physics_process(delta: float) -> void:
	# Get input direction (-1 left, 1 right)
	var direction := Input.get_axis("ui_left", "ui_right")

	# Horizontal movement
	velocity.x = direction * SPEED

	# Apply gravity automatically
	if not is_on_floor():
		velocity.y += ProjectSettings.get_setting("physics/2d/default_gravity") * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Move
	move_and_slide()
