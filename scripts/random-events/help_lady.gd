extends Control


var next_scene: PackedScene

func _on_one_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/OneLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/OneButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TwoButton.hide()
	Global.has_partner = true

	await Global.interact

	$CenterContainer/VBoxContainer/OneLabel.hide()
	$AspectRatioContainer.show()
	$Panel.show()
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.stream = preload("res://assets/videos/help.ogv")
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.play()

	await $AspectRatioContainer/PanelContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()

func _on_two_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/TwoLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/OneButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TwoButton.hide()
	Global.has_partner = false

	await Global.interact

	$CenterContainer/VBoxContainer/OneLabel.hide()
	$AspectRatioContainer.show()
	$Panel.show()
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.stream = preload("res://assets/videos/dont_help.ogv")
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.play()

	await $AspectRatioContainer/PanelContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()
