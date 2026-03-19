extends RigidBody2D

@export var points: int = 1
@export var hits_required: int = 1

var hits_left: int


func _ready() -> void:
	hits_left = hits_required
	add_to_group("Brick")


func hit() -> void:
	hits_left -= 1

	
	if hits_left > 0:
		return

	
	var gm = get_tree().get_first_node_in_group("GameManager")
	if gm:
		gm.addPoints(points)
		gm.play_brick_sfx()

	

	var chance = randi_range(1, 5)
	if chance == 1:
		spawn_powerup()

	
	var cam = get_tree().get_first_node_in_group("CameraShake")
	if cam:
		cam.start_shake()

	
	await play_destroy_animation()


	queue_free()

	
	var level_node = get_parent()
	if level_node and level_node.has_method("check_level_complete"):
		level_node.call_deferred("check_level_complete")


func play_destroy_animation():

	var tween = create_tween()

	
	tween.tween_property(self, "scale", Vector2(1.8,1.8), 0.08)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.15)
	tween.parallel().tween_property(self, "rotation_degrees", 90, 0.15)

	await tween.finished


func spawn_powerup():
	var powerup_scene = preload("res://scenes/power_up.tscn")
	var powerup = powerup_scene.instantiate()
	get_parent().add_child(powerup)
	powerup.global_position = global_position
