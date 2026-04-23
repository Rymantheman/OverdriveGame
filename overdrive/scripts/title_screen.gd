extends Control
@onready var options: Control = %OptionsMenu
@onready var buttons: VBoxContainer = $Buttons

func _on_continue_pressed() -> void:
	get_tree().paused = false
	self.visible = false

func _on_new_game_pressed() -> void:
	get_tree().paused = false
	self.visible = false

func _on_options_pressed() -> void:
	options.visible = true
	buttons.hide() # Disables buttons
