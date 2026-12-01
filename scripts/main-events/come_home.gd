extends Control

func _ready() -> void:
	if Global.has_partner:
		$AspectRatioContainer/PanelContainer/VideoStreamPlayer.stream = preload("res://assets/videos/home_partner.ogv")
	
	await Global.interact

	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$Panel.show()
	$AspectRatioContainer.show()
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.play()
	await $AspectRatioContainer/PanelContainer/VideoStreamPlayer.finished

	$Panel.hide()

	$CenterContainer/VBoxContainer/MoneyLabel.show()
	$AspectRatioContainer.hide()
	$CenterContainer/VBoxContainer/OutroLabel.show()

	await  Global.interact

	get_tree().change_scene_to_file("res://scenes/Main Menu.tscn")
	queue_free()



func _process(_delta: float) -> void:
	get_tree().create_timer(0.2)
	$CenterContainer/VBoxContainer/MoneyLabel.text = "Your salary is: $"+str(randi_range(100,300))+","+str(randi_range(100,1000))
	
