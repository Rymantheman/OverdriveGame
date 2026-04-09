extends CharacterBody2D

var health = 100
var max_health = 100
var speed = 150
var bullet_speed = 400
var fire_rate = 10 #TODO: Implement firerate

# References to timer nodes
@onready var overdrive_timer: Timer = $OverdriveTimer
@onready var invincible_timer: Timer = $InvincibleTimer
@onready var firerate_timer: Timer = $FirerateTimer
@onready var nuke_timer: Timer = $NukeTimer
var bullet = preload("res://scenes/projectile.tscn")

# Mapping which powerups are active
var active_powerups = {
	"overdrive": false,
	"invincible": false,
	"firerate": false,
	"nuke": false
}

# Mapping the time each powerup is active
var powerup_wait_times = {
	"overdrive": 10.0,
	"invincible": 10.0,
	"firerate": 10.0,
	"nuke": 10.0
}

var team = "player"
var nuke_launched: bool = false

# Not Implemented Yet
var rock_speed = 0.05
var max_rock = 0.2
var cur_rock = 0.0
var rock_dir = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	overdrive_timer.wait_time = powerup_wait_times["overdrive"]
	invincible_timer.wait_time = powerup_wait_times["invincible"]
	firerate_timer.wait_time = powerup_wait_times["firerate"]
	nuke_timer.wait_time = powerup_wait_times["nuke"]

func _process(delta: float) -> void:
	pass
	
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Click"):
		# TODO: Use different bullet sprite
		# TODO: Implement a shooting cooldown
		var tmpBullet = bullet.instantiate()
		tmpBullet.position = position
		tmpBullet.rotation = position.angle_to_point(get_global_mouse_position())
		tmpBullet.velocity = Vector2(1, 0).rotated(position.angle_to_point(get_global_mouse_position())) * bullet_speed
		tmpBullet.team = team
		tmpBullet.damage = 10
		get_parent().add_child(tmpBullet)
	
	if health <= 0:
		get_tree().quit()
	
	var vel = Vector2(0, 0)
	if Input.is_action_pressed("Up"):
		vel[1] -= 1
	if Input.is_action_pressed("Down"):
		vel[1] += 1
	if Input.is_action_pressed("Left"):
		vel[0] -= 1
	if Input.is_action_pressed("Right"):
		vel[0] += 1
	velocity = Vector2(vel.normalized()[0] * speed, vel.normalized()[1] * speed)
	move_and_slide()

# Starts the timer, sets powerup to true
func apply_powerup(powerup_type: String):
	match powerup_type:
		"overdrive":
			if not active_powerups["overdrive"]:
				active_powerups["overdrive"] = true
				speed = speed * 1.5
				overdrive_timer.start()
				print("OVERDRIVE ACTIVE: speed increased to ", speed)
			else:
				# Restarts the timer
				overdrive_timer.start()
		"invincible":
			if not active_powerups["invincible"]:
				active_powerups["invincible"] = true
				invincible_timer.start()
				print("INVINCIBLE ACTIVE: health incrased to ", health)
			else:
				# Restarts the timer
				invincible_timer.start()
		"firerate":
			if not active_powerups["firerate"]:
				active_powerups["firerate"] = true
				firerate_timer.start()
				print("FIRERATE ACTIVE: Firerate incrassed to ", fire_rate)
			else:
				# Restarts the timer
				firerate_timer.start()
		"nuke":
			if not active_powerups["nuke"]:
				active_powerups["nuke"] = true
				nuke_timer.start()
				print("NUKE DEPLOYED: Everyone is dead.")
			else:
				# TODO: Make it impossible for nuke to spawn while another is active
				# Restarts the timer
				nuke_timer.start()
		_: # default
			assert(false, "powerup type: %s is not implemented" % powerup_type.to_upper())
			
# Timers for powerups length
func _on_overdrive_timer_timeout() -> void:
	active_powerups["overdrive"] = false
	speed = speed / 1.5
	print("OVERDRIVE DEACTIVATED: Speed reduced to ", speed)

func _on_invincible_timer_timeout() -> void:
	active_powerups["invincible"] = false
	print("INVINCIBLE DEACTIVATED")

func _on_firerate_timer_timeout() -> void:
	active_powerups["firerate"] = false
	print("FIRERATE DEACTIVATED")

func _on_nuke_timer_timeout() -> void:
	active_powerups["nuke"] = false
	print("NUKE DEACTIVATED")
