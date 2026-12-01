extends Control

func _ready() -> void:
	get_parent().call_deferred("move_child", self, 2)

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main-events/first_high.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
