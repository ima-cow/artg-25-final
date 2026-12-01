extends Control

var next_scene: PackedScene

func _on_break_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/BreakLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/BreakButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/StayButton.hide()

	await Global.interact

	$CenterContainer/VBoxContainer/BreakLabel.hide()
	$CenterContainer/VideoStreamPlayer.stream = preload("res://assets/videos/sample.ogv")
	$CenterContainer/VideoStreamPlayer.play()

	await $CenterContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()

func _on_stay_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/StayLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/BreakButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/StayButton.hide()
	Global.has_partner = false

	await Global.interact

	$CenterContainer/VBoxContainer/StayLabel.hide()
	$CenterContainer/VideoStreamPlayer.stream = preload("res://assets/videos/sample.ogv")
	$CenterContainer/VideoStreamPlayer.play()

	await $CenterContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()
