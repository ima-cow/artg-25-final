extends Control

func _ready() -> void:
	await  Global.interact

	$PanelContainer/CenterContainer/MorningLabel.hide()
	$PanelContainer/CenterContainer/IntroLabel.show()

	await Global.interact

	$PanelContainer/CenterContainer/IntroLabel.hide()
	$Panel.show()
	$AspectRatioContainer.show()
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.play()

	await $AspectRatioContainer/PanelContainer/VideoStreamPlayer.finished

	$AspectRatioContainer.hide()
	$Panel.hide()
	$PanelContainer/CenterContainer/OutroLabel.show()

	await  Global.interact

	var next_scene := Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/DropHigschool.tscn")
	add_sibling(next_scene)
	queue_free()
