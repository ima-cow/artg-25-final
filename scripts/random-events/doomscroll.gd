extends Control


var next_scene: PackedScene

func _on_scroll_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/ScrollLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/ScrollButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/StudyButton.hide()
	Global.doomscrolled = true

	await Global.interact

	$CenterContainer/VBoxContainer/ScrollLabel.hide()
	$CenterContainer/VideoStreamPlayer.stream = preload("res://assets/videos/sample.ogv")
	$CenterContainer/VideoStreamPlayer.play()

	await $CenterContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()

func _on_study_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/StudyLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/ScrollButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/StudyButton.hide()
	Global.doomscrolled = false

	await Global.interact

	$CenterContainer/VBoxContainer/StudyLabel.hide()
	$CenterContainer/VideoStreamPlayer.stream = preload("res://assets/videos/sample.ogv")
	$CenterContainer/VideoStreamPlayer.play()

	await $CenterContainer/VideoStreamPlayer.finished

	add_sibling(next_scene.instantiate())
	queue_free()
