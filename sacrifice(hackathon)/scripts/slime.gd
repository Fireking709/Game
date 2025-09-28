extends CharacterBody2D
	
var health = 100
var health_max = 100
var health_min = 0


@export var speed: float = 120.0
@export var gravity: float = 800.0
@export var jump_force: float = -400.0
@export var damage: int = 10
@export var attack_cooldown: float = 1.0

var player: CharacterBody2D = null
var attack_timer: float = 0.0

func _ready():
	# Find the player in the scene
	player = get_tree().current_scene.get_node("Player")

func _physics_process(delta: float) -> void:
	attack_timer -= delta
	velocity.y += gravity * delta

	if player:
		var to_player = player.global_position - global_position
		# Move toward player
		velocity.x = sign(to_player.x) * speed
		# Jump if player is higher
		if to_player.y < -16 and is_on_floor():
			velocity.y = jump_force

	move_and_slide()
