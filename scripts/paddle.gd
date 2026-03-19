extends CharacterBody2D

var speed = 1000.0

var base_scale_x: float
var fixed_y

@onready var horn_left = $HornLeft
@onready var horn_right = $HornRight
@onready var paddle_sprite = $Sprite2D


func _ready() -> void:

	fixed_y = position.y

	if has_node("Sprite2D"):
		base_scale_x = paddle_sprite.scale.x

		if GameManager.level >= 4:
			paddle_sprite.scale.x = base_scale_x * 0.85
		if GameManager.level >= 5:
			paddle_sprite.scale.x = base_scale_x * 0.75

	
	horn_left.visible = false
	horn_right.visible = false


func _physics_process(_delta: float) -> void:

	var direction := Input.get_axis("ui_left", "ui_right")

	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()


	position.y = fixed_y


	rotation = 0


func slow_paddle():

	var original_speed = speed

	speed = speed * 0.5

	print("Paddle slowed!")

	await get_tree().create_timer(10.0).timeout

	speed = original_speed

	print("Paddle speed restored")


func play_hit_animation():

	
	$AnimationPlayer.play("hit_flash")


	var half_width = paddle_sprite.texture.get_width() * paddle_sprite.scale.x * 0.5
	var offset = 15
	
	horn_left.position = Vector2(-half_width + offset, -12)
	horn_right.position = Vector2(half_width - offset, -12)

	horn_left.visible = true
	horn_right.visible = true

	var tween = create_tween()

	tween.tween_property(horn_left, "scale", Vector2(0.12, 0.12), 0.08)
	tween.parallel().tween_property(horn_right, "scale", Vector2(0.12, 0.12), 0.08)

	await get_tree().create_timer(0.15).timeout

	horn_left.visible = false
	horn_right.visible = false

	horn_left.scale = Vector2(0.08, 0.08)
	horn_right.scale = Vector2(0.08, 0.08)
