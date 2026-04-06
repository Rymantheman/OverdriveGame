extends Node2D

var enemy_timer = 1.0

var enemy = preload("res://enemies/base_enemy.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	enemy_timer -= delta
	if enemy_timer <= 0.0:
		enemy_timer = 3.0
		var tmpEnemy = enemy.instantiate()
		tmpEnemy.position = Vector2(randi_range(48, 528), randi_range(48, 276))
		tmpEnemy.player_ref = get_node("Player")
		add_child(tmpEnemy)
