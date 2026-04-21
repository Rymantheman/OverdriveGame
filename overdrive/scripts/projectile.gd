extends CharacterBody2D

var team = "null"
var damage = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if move_and_slide():
		queue_free()

func _on_projectile_hitbox_area_entered(area: Area2D) -> void:
	if not area.get_parent().is_in_group("projectile"):
		if area.get_parent().is_in_group("enemies"):
			area.get_parent().health -= damage
			queue_free()
