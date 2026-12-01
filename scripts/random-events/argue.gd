extends Control

var next_scene: PackedScene

func _on_break_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/BreakLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/BreakButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/StayButton.hide()

	await Global.interact

	$CenterContainer/VBoxContainer/BreakLabel.hide()
	$Panel.show()
	$AspectRatioContainer.show()
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.stream = preload("res://assets/videos/break_up.ogv")
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.play()

	await $AspectRatioContainer/PanelContainer/VideoStreamPlayer.finished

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
	$Panel.show()
	$AspectRatioContainer.show()
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.stream = preload("res://assets/videos/stay_together.ogv")
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.play()

	await $AspectRatioContainer/PanelContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()
