extends Area2D

var speed = 350
var direction = Vector2.ZERO


func _process(delta):
	position += direction * speed * delta

	
	if position.y > get_viewport_rect().size.y + 100:
		queue_free()


func _on_body_entered(body):

	
	if body.is_in_group("Brick"):
		return


	if body.is_in_group("Paddle"):
		if body.has_method("slow_paddle"):
			body.slow_paddle()

		queue_free()
