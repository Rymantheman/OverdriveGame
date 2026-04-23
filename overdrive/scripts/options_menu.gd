extends Control
@onready var about_screen = %AboutScreen
@onready var p_up_screen = %PGuideScreen

func _on_about_pressed() -> void:
	about_screen.visible = true
	
func _on_powerup_guide_pressed() -> void:
	p_up_screen.visible = true

func _on_back_pressed() -> void:
	self.visible=false
	get_parent().get_node("Buttons").visible = true
