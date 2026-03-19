extends Camera2D

var shake_strength = 8
var shake_time = 0.15
var shake_timer = 0.0

var original_position = Vector2.ZERO

func _ready():
	original_position = position

func start_shake():
	shake_timer = shake_time

func _process(delta):

	if shake_timer > 0:
		shake_timer -= delta

		position = original_position + Vector2(
			randf_range(-shake_strength, shake_strength),
			randf_range(-shake_strength, shake_strength)
		)

	else:
		position = original_position
