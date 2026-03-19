extends Control

var tree
var base_position

func _ready():

	tree = get_tree()
	base_position = position

	var full_text = $Title.text
	$Title.visible_characters = 0

	for i in range(full_text.length()):
		$Title.visible_characters = i + 1
		await tree.create_timer(0.09).timeout


	await tree.create_timer(0.5).timeout


	# --- STAR FLOATING ---
	var start_y = $Star.position.y

	var star_tween = create_tween()
	star_tween.set_loops()
	star_tween.set_trans(Tween.TRANS_SINE)
	star_tween.set_ease(Tween.EASE_IN_OUT)

	star_tween.tween_property($Star,"position:y", start_y - 20, 2)
	star_tween.tween_property($Star,"position:y", start_y + 20, 2)

	animate_film()


	await tree.create_timer(3).timeout
	tree.change_scene_to_file("res://scenes/main_menu.tscn")


func animate_film():

	while true:

		position = base_position + Vector2(
			randf_range(-12, 12),
			randf_range(-12, 12)
		)

		await tree.create_timer(0.03).timeout
