#code for base enemy
#subclasses listed -
#walker - slow, tanky, basic pathing
#charger - lunge attacks
#swarm - group of weak enemies that... swarm
#elite - high hp phase change miniboss esque
class_name BaseEnemy extends CharacterBody2D

@export var max_health: float = 10.0
@export var move_speed: float = 60.0
@export var damage: float = 5.0
@export var xp_value: int = 1

var fire_cd: float = 2.0

var current_health: float
var player: CharacterBody2D
var knockback_velocity: Vector2 = Vector2.ZERO

@onready var sprite: AnimatedSprite2D = $EnemySprite

var bullet = preload("res://scenes/projectile.tscn")

func _ready() -> void:
	current_health = max_health
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	knockback_velocity = knockback_velocity.move_toward(Vector2.ZERO, 400 * delta)
	velocity = _get_move_velocity() + knockback_velocity
	move_and_slide()
	fire_cd -= delta
	if fire_cd <= 0.0:
		fire_cd = 2.5
		var tmpBullet = bullet.instantiate()
		tmpBullet.position = position
		tmpBullet.rotation = position.angle_to_point(player.position)
		tmpBullet.velocity = Vector2(1, 0).rotated(position.angle_to_point(player.position)) * 100
		tmpBullet.damage = 5
		tmpBullet.team = "enemy"
		get_parent().add_child(tmpBullet)

func _get_move_velocity() -> Vector2:
	if not player:
		return Vector2.ZERO
	return position.direction_to(player.position) * move_speed

func take_damage(amount: float, knockback_dir: Vector2 = Vector2.ZERO) -> void:
	current_health -= amount
	apply_knockback(knockback_dir * 180.0)
	flash_on_damage()
	if current_health <= 0:
		die()

func apply_knockback(impulse: Vector2) -> void:
	knockback_velocity = impulse

func flash_on_damage() -> void:
	sprite.modulate = Color.WHITE * 3.0
	await get_tree().create_timer(0.15).timeout
	sprite.modulate = Color.WHITE

func die() -> void: #TODO: Add death animation - blood splattering?? 
	# drop_xp()
	queue_free()
	
func die_fire() -> void: # TODO: Add firey death animation
	sprite.modulate = Color.RED
	await get_tree().create_timer(0.5).timeout
	queue_free()

#func drop_xp() -> void:
	##for xp drop stuff
	#SignalBus.xp_dropped.emit(global_position, xp_value)
