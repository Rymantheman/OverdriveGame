extends Area2D

var powerup_type:String

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		queue_free()
		body.apply_powerup(powerup_type)
	elif body.is_in_group("enemy"):
		print("Enemy passed through")
		pass
	elif body.is_in_group("projectile"):
		print("Projectile passed through")
