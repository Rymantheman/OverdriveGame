extends Area2D

var powerup_type:String

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		queue_free()
		body.apply_powerup(powerup_type)
	elif body.is_in_group("enemy"):
		pass
	elif body.is_in_group("projectile"):
		pass
	elif body.is_in_group("tiles"):
		print("Body moved from tile")
		self.position = body.get_parent().get_node("Spawner").rand_location()
