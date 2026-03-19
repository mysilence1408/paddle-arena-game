extends Node

var score: int = 0
var level: int = 1
var lives: int = 3
var high_score: int = 0

var is_game_over: bool = false
var is_level_complete: bool = false
var is_paused: bool = false

var powerup_active: bool = false

@onready var score_label: Label = $CanvasLayer/ScoreLabel
@onready var level_label: Label = $CanvasLayer/LevelLabel
@onready var lives_label: Label = $CanvasLayer/LivesLabel
@onready var message_label: Label = $CanvasLayer/MessageLabel


@onready var high_score_label: Label = get_node_or_null("CanvasLayer/HighScoreLabel")

@onready var music_player: AudioStreamPlayer2D = get_node_or_null("Music")
@onready var sfx_brick: AudioStreamPlayer = get_node_or_null("SfxBrick")
@onready var sfx_level: AudioStreamPlayer = get_node_or_null("SfxLevel")
@onready var sfx_power: AudioStreamPlayer = get_node_or_null("SfxPower")
@onready var sfx_shoot: AudioStreamPlayer = get_node_or_null("SfxShoot")

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	load_high_score()
	
	_update_ui()
	_show_message("")
	
	if music_player and music_player.stream:
		music_player.play()

func _process(_delta: float) -> void:
	_update_ui()

func _input(event) -> void:


	if (event.is_action_pressed("restart") or event.is_action_pressed("ui_accept")):
		
		if is_game_over:
			_show_message("")
			get_tree().paused = false
			is_game_over = false
			score = 0
			level = 1
			lives = 3
			get_tree().reload_current_scene()
			return

		if is_level_complete:
			_show_message("")
			get_tree().paused = false
			is_level_complete = false
			level += 1
			get_tree().reload_current_scene()
			return

	if event.is_action_pressed("ui_cancel") and not is_game_over and not is_level_complete:
		_toggle_pause()


func addPoints(points: int) -> void:
	score += points
	

	if score > high_score:
		high_score = score
		save_high_score()


func play_brick_sfx() -> void:
	if sfx_brick and sfx_brick.stream:
		sfx_brick.play()
		
func play_power_sfx() -> void:
	if sfx_power and sfx_power.stream:
		sfx_power.play()

func play_enemy_shoot_sfx() -> void:
	if sfx_shoot and sfx_shoot.stream:
		sfx_shoot.play()


func lose_life() -> void:
	if is_game_over or is_level_complete:
		return

	lives -= 1

	if lives <= 0:
		game_over()
	else:
		_show_message("Life lost! Get ready...")
		_reset_ball()
		await get_tree().create_timer(0.8).timeout
		_show_message("")


func level_complete() -> void:
	if is_game_over:
		return

	is_level_complete = true
	get_tree().paused = true
	_show_message("LEVEL COMPLETE!\nPress R or Enter to continue")

	if sfx_level and sfx_level.stream:
		sfx_level.play()


func game_over() -> void:
	is_game_over = true
	get_tree().paused = true
	_show_message("GAME OVER\nPress R or Enter to restart")


func _toggle_pause() -> void:
	is_paused = !is_paused
	get_tree().paused = is_paused
	_show_message("PAUSED\nPress Esc to resume" if is_paused else "")


func _reset_ball() -> void:
	var ball = get_tree().get_first_node_in_group("Ball")
	if ball and ball.has_method("reset_ball"):
		ball.reset_ball()


func _update_ui() -> void:
	if score_label:
		score_label.text = str(score)
		
	if level_label:
		level_label.text = "Level: " + str(level)
		
	if lives_label:
		lives_label.text = "Lives: " + str(lives)
		
	if high_score_label:
		high_score_label.text = "High Score: " + str(high_score)


func _show_message(text: String) -> void:
	if message_label:
		message_label.text = text
		message_label.visible = text.strip_edges() != ""


func activate_powerup():


	if powerup_active:
		print("Power-up ignored (already active)")
		return

	play_power_sfx()

	var paddle = get_tree().get_first_node_in_group("Paddle")

	if paddle == null:
		print("Paddle not found!")
		return

	powerup_active = true
	print("Power-up activated!")

	var original_scale = paddle.scale

	
	paddle.scale.x = original_scale.x * 1.5

	await get_tree().create_timer(8.0).timeout

	
	paddle.scale = original_scale

	powerup_active = false



func save_high_score():
	var file = FileAccess.open("user://save_data.save", FileAccess.WRITE)
	if file:
		file.store_var(high_score)


func load_high_score():
	if FileAccess.file_exists("user://save_data.save"):
		var file = FileAccess.open("user://save_data.save", FileAccess.READ)
		if file:
			high_score = file.get_var()
