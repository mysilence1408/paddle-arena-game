extends Area2D

var fall_speed = 150

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	position.y += fall_speed * delta
	
	if position.y > 900:
		queue_free()

func _on_body_entered(body):
	if body.is_in_group("Paddle"):
		apply_powerup()
		queue_free()

func apply_powerup():
	var gm = get_tree().get_first_node_in_group("GameManager")
	if gm:
		print("Power-up activated!")
		gm.activate_powerup()
	else:
		print("GameManager not found!")
