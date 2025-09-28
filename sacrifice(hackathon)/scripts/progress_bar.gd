extends ProgressBar

var parent
var max_value_amount
var min_value_amount
var display_value := 0.0  # for smooth animation
@export var lerp_speed := 5.0  # higher = faster animation

func _ready():
	parent = get_parent()
	max_value_amount = parent.health_max
	min_value_amount = parent.health_min
	self.max_value = max_value_amount
	self.min_value = min_value_amount
	display_value = float(parent.health)
	self.value = display_value
	self.visible = parent.health < max_value_amount

func _process(delta):
	# Smoothly interpolate toward the actual health
	display_value = lerp(display_value, float(parent.health), lerp_speed * delta)
	self.value = display_value

	# Visibility logic
	if parent.health <= min_value_amount:
		self.visible = false
	elif parent.health < max_value_amount:
		self.visible = true
	else:
		self.visible = true
		
	display_value = lerp(display_value, float(parent.health), lerp_speed * delta)
	self.value = display_value
