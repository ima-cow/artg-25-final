extends Control


func _ready() -> void:
	if Global.has_partner:
		$AspectRatioContainer/PanelContainer/VideoStreamPlayer.stream = preload("res://assets/videos/home_partner.MOV.ogv")
	
	await Global.interact

	$CenterContainer/IntroLabel.hide()
	$CenterContainer/VideoStreamPlayer.play()

	await $CenterContainer/VideoStreamPlayer.finished

	$CenterContainer/VideoStreamPlayer.hide()
	$CenterContainer/OutroLabel.show()

	await  Global.interact

	get_tree().change_scene_to_file("res://scenes/Main Menu.tscn")
	queue_free()
