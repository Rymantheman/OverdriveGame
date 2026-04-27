extends CharacterBody2D

var health = 100
var max_health = 100
var speed = 150
var bullet_speed = 400
var fire_rate = 5 #TODO: Implement firerate

var fire_cd = 0.0

var num_powerups_active: int = 0

var temp_health = 0

### POWERUP TIMERS ###
@onready var overdrive_timer: Timer = $OverdriveTimer
@onready var invincible_timer: Timer = $InvincibleTimer
@onready var firerate_timer: Timer = $FirerateTimer
@onready var nuke_timer: Timer = $NukeTimer

### PROGRESS BARS ###
@onready var healthbar: TextureProgressBar = %HealthBar
@onready var overdrive_bar: TextureProgressBar = %OverdriveBar
@onready var invincible_bar: TextureProgressBar = %InvincibleBar
@onready var firerate_bar: TextureProgressBar = %FirerateBar

@onready var nuke_warning: Label = %NukeWarning

@onready var title_screen: Control = %TitleScreen


### AUDIO ###
@onready var nuke_siren: AudioStreamPlayer = $SFX/NukeSiren
@onready var bg_music: AudioStreamPlayer = $"SFX/BGMusic"
@onready var inv_sound: AudioStreamPlayer = $SFX/INV
@onready var od_sound: AudioStreamPlayer = $SFX/OD
@onready var fr_sound: AudioStreamPlayer = $SFX/FR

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
	"invincible": 6.0,
	"firerate": 6.0,
	"nuke": 8.0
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
	
	# Show title screen
	title_screen.visible = true
	get_tree().paused = true
	bg_music.play()
	
	
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	fire_cd -= delta
	healthbar.value = float(health) / float(max_health)
	handle_powerup_bars()
	if Input.is_action_pressed("Click") and fire_cd <= 0.0:
		# TODO: Use different bullet sprite
		# TODO: Implement a shooting cooldown
		fire_cd = 1.0 / fire_rate
		var tmpBullet = bullet.instantiate()
		tmpBullet.position = position
		tmpBullet.rotation = position.angle_to_point(get_global_mouse_position())
		tmpBullet.velocity = Vector2(1, 0).rotated(position.angle_to_point(get_global_mouse_position())) * bullet_speed
		tmpBullet.team = team
		tmpBullet.damage = 5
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
				speed *= 1.25
				overdrive_timer.start()
				print("OVERDRIVE ACTIVE: speed increased to ", speed)
				num_powerups_active += 1
				od_sound.play()
			else:
				# Restarts the timer
				overdrive_timer.start()
		"invincible":
			if not active_powerups["invincible"]:
				active_powerups["invincible"] = true
				# Apply effects
				temp_health = health # Hold what health was before going invincible
				health = 100000
				invincible_timer.start()
				print("INVINCIBLE ACTIVE: health increased to ", health)
				num_powerups_active += 1
				inv_sound.play()
			else:
				# Restarts the timer
				invincible_timer.start()
		"firerate":
			if not active_powerups["firerate"]:
				active_powerups["firerate"] = true
				firerate_timer.start()
				fire_rate += fire_rate
				print("FIRERATE ACTIVE: Firerate increased to ", fire_rate)
				num_powerups_active += 1
				fr_sound.play()
			else:
				# Restarts the timer
				firerate_timer.start()
		"nuke":
			if not active_powerups["nuke"]:
				active_powerups["nuke"] = true
				nuke_timer.start()
				show_nuke_warning()
				print("NUKE DEPLOYED: Everyone will soon be dead.")
				num_powerups_active += 1
				nuke_siren.play()
			else:
				# Cannot reactivate a nuke
				print("Nuke already active")
		_: # default
			assert(false, "powerup type: %s is not implemented" % powerup_type.to_upper())
			
# Timers for powerups length
func _on_overdrive_timer_timeout() -> void:
	active_powerups["overdrive"] = false
	speed = speed / 1.25
	print("OVERDRIVE DEACTIVATED: Speed reduced to ", speed)
	num_powerups_active -= 1

func _on_invincible_timer_timeout() -> void:
	active_powerups["invincible"] = false
	health = temp_health
	print("INVINCIBLE DEACTIVATED: Health reduced to ", temp_health)
	num_powerups_active -= 1

func _on_firerate_timer_timeout() -> void:
	active_powerups["firerate"] = false
	fire_rate /= 2
	print("FIRERATE DEACTIVATED")
	num_powerups_active -= 1

func _on_nuke_timer_timeout() -> void:
	active_powerups["nuke"] = false
	var enemies = get_parent().get_node("Enemies").get_children()
	for enemy in enemies: # TODO: Add sick ass countdown and siren
		enemy.die_fire()
	print("NUKE DEACTIVATED")
	num_powerups_active -= 1
	
# Flashes nuke warning
func show_nuke_warning():
	for num in range(0,8):
		nuke_warning.visible = not nuke_warning.visible
		await get_tree().create_timer(1).timeout

# TODO: Make 3 different powerup_bars to represent each powerup
# Dictionary with position 1,2,3 with coordinate locations
# Import the sprites from the spawner script
func handle_powerup_bars():
	overdrive_bar.value = (overdrive_timer.time_left / overdrive_timer.wait_time)
	invincible_bar.value = (invincible_timer.time_left / invincible_timer.wait_time)
	firerate_bar.value = (firerate_timer.time_left / firerate_timer.wait_time)
