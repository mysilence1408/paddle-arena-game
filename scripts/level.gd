extends Node2D

@onready var brickObject = preload("res://scenes/brick.tscn")

var columns: int = 32
var rows: int = 7
var margin: int = 50


const ENEMY_LANE_HEIGHT := 160   
const BRICK_CELL := 34           

func _ready() -> void:
	setupLevel()

func setupLevel() -> void:
	
	rows = 2 + GameManager.level


	var viewport_h := get_viewport_rect().size.y
	var usable_height := viewport_h - ENEMY_LANE_HEIGHT - margin
	var max_rows_by_space := int(usable_height / BRICK_CELL)


	rows = min(rows, max_rows_by_space)


	rows = max(rows, 3)

	var colors = getColors()
	colors.shuffle()

	for r in range(rows):
		for c in range(columns):
			var randomNumber = randi_range(0, 2)
			if randomNumber > 0:
				var newBrick = brickObject.instantiate()
				add_child(newBrick)

				
				newBrick.position = Vector2(
					margin + (BRICK_CELL * c),
					ENEMY_LANE_HEIGHT + margin + (BRICK_CELL * r)
				)

			
				var sprite = newBrick.get_node_or_null("Sprite2D")
				if sprite:
					if r <= 9:
						sprite.modulate = colors[0]
					if r < 6:
						sprite.modulate = colors[1]
					if r < 3:
						sprite.modulate = colors[2]

func getColors():
	return [
		Color(0, 1, 1, 1),
		Color(0.54, 0.17, 0.89, 1),
		Color(0.68, 1, 0.18, 1),
		Color(1, 1, 1, 1)
	]
func check_level_complete():

	await get_tree().process_frame

	var bricks_left = get_tree().get_nodes_in_group("Brick").size()
	if bricks_left == 0:
		var gm = get_tree().get_first_node_in_group("GameManager")
		if gm:
			gm.level_complete()
