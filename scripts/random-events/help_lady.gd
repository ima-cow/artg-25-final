extends Control


var next_scene: PackedScene

func _on_scroll_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/OneLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/OneButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TwoButton.hide()

	await Global.interact

	$CenterContainer/VBoxContainer/OneLabel.hide()
	$CenterContainer/VideoStreamPlayer.stream = preload("res://assets/videos/sample.ogv")
	$CenterContainer/VideoStreamPlayer.play()

	await $CenterContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()

func _on_study_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/TwoLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/OneButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TwoButton.hide()

	await Global.interact

	$CenterContainer/VBoxContainer/TwoLabel.hide()
	$CenterContainer/VideoStreamPlayer.stream = preload("res://assets/videos/sample.ogv")
	$CenterContainer/VideoStreamPlayer.play()

	await $CenterContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()
