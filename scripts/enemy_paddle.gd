extends CharacterBody2D

@export var speed := 400.0
var direction := 1

var shoot_timer := 0.0
var next_shot_time := 0.0
var fixed_y


func _ready():
	fixed_y = position.y
	
	if GameManager.level > 3:
		speed = 600


	next_shot_time = randf_range(10, 20)


func _physics_process(delta: float) -> void:
	position.y = fixed_y
	rotation = 0
	velocity.x = direction * speed
	move_and_slide()

	var screen_w := get_viewport_rect().size.x

	var half_w := 40.0
	var sprite := get_node_or_null("Sprite2D") as Sprite2D
	if sprite and sprite.texture:
		half_w = sprite.texture.get_width() * sprite.scale.x * 0.5

	if position.x >= screen_w - half_w:
		position.x = screen_w - half_w
		direction = -1
	elif position.x <= half_w:
		position.x = half_w
		direction = 1

	shoot_timer += delta

	if shoot_timer >= next_shot_time:
		shoot()
		shoot_timer = 0
		next_shot_time = randf_range(10, 20)
	
	
	
	 
func shoot():
	
	var gm = get_tree().get_first_node_in_group("GameManager")
	if gm:
		gm.play_enemy_shoot_sfx()
	
	var bullet_scene = preload("res://scenes/enemy_bullet.tscn")

	var bullet = bullet_scene.instantiate()

	get_parent().add_child(bullet)

	bullet.global_position = global_position + Vector2(0, 20)

	
	var player = get_tree().get_first_node_in_group("Paddle")

	if player:
		var dir = (player.global_position - global_position).normalized()
		bullet.direction = dir
