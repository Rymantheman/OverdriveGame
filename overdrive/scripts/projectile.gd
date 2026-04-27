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
		await get_tree().create_timer(0.02).timeout
		queue_free()

func _on_projectile_hitbox_area_entered(area: Area2D) -> void:
	#BUG: Some shots do not apply damage even when they hit, I believe because of get_parent() being an inefficient function
	#TODO: Apply damage in another way
	if area.get_parent().is_in_group("enemy") and team != "enemy":
		area.get_parent().take_damage(5)
		#print(area.get_parent().current_health)
		queue_free()
	if area.get_parent().is_in_group("player") and team != "player":
		area.get_parent().health -= 5
		#print(area.get_parent().current_health)
		queue_free()
