extends Node2D

var enemy_timer = 1.0

var enemy = preload("res://scenes/base_enemy.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	enemy_timer -= delta
	if enemy_timer <= 0.0:
		enemy_timer = 5.0
		var tmpEnemy = enemy.instantiate()
		tmpEnemy.position = Vector2(get_node("Player").position[0] + randi_range(-528, 528), get_node("Player").position[1] + randi_range(-276, 276))
		#tmpEnemy.player_ref = get_node("Player")
		get_node("Enemies").add_child(tmpEnemy)
