extends Control

func _on_stay_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/StayLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/DropButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/StayButton.hide()
	Global.in_school = true

	await Global.interact

	var next_scene := Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/Grad highschool.tscn")
	add_sibling(next_scene)
	queue_free()


func _on_drop_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/DropLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/DropButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/StayButton.hide()
	Global.in_school = false

	await Global.interact

	var next_scene := Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/Trade or work.tscn")
	add_sibling(next_scene)
	queue_free()
