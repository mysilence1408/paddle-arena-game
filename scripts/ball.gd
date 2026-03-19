extends CharacterBody2D

var base_speed: int = 200
var speed: int = 200
var is_active: bool = true

var start_pos: Vector2
var start_vel: Vector2

func _ready() -> void:
	start_pos = global_position


	speed = base_speed + (20 * GameManager.level)

	start_vel = Vector2(-speed, speed)
	velocity = start_vel

	
	add_to_group("Ball")

func _physics_process(delta: float) -> void:
	if not is_active:
		return

	var collision = move_and_collide(velocity * delta)

	if collision:
		velocity = velocity.bounce(collision.get_normal())
		var col = collision.get_collider()
		if col and col.has_method("hit"):
			col.hit()
		
		if col and col.is_in_group("Paddle"):
			col.play_hit_animation()



	if velocity.y > 0 and velocity.y < 100:
		velocity.y = -speed
	if velocity.x == 0:
		velocity.x = -speed

func reset_ball() -> void:
	is_active = false
	global_position = start_pos
	velocity = Vector2.ZERO

	await get_tree().create_timer(0.2).timeout

	
	speed = base_speed + (20 * GameManager.level)
	velocity = Vector2(-speed, speed)
	is_active = true

func _on_deathzone_body_entered(body: Node2D) -> void:

	if body == self:
		is_active = false
		GameManager.lose_life()
