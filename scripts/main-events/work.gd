extends Control


func _ready() -> void:
	if Global.college_grad:
		if randf() > 0.3:
			$AspectRatioContainer/PanelContainer/VideoStreamPlayer.stream = preload("res://assets/videos/work_exel.ogv")
	elif Global.trade_grad:
		if randf() > 0.2:
			$AspectRatioContainer/PanelContainer/VideoStreamPlayer.stream = preload("res://assets/videos/work_bike.ogv")
	
	add_child(preload("res://scenes/morning.tscn").instantiate())
	get_child(0).hide()
	get_child(1).hide()

	await  Global.interact

	get_child(4).get_child(1).reparent(self)
	get_child(4).queue_free()
	get_child(0).show()
	get_child(1).show()
	await Global.interact

	$CenterContainer/IntroLabel.hide()
	$Panel.show()
	$AspectRatioContainer.show()
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.play()

	await $AspectRatioContainer/PanelContainer/VideoStreamPlayer.finished

	$Panel.hide()
	$AspectRatioContainer.hide()
	$CenterContainer/OutroLabel.show()

	await  Global.interact

	var next_scene:Node = Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/come_home.tscn")
	add_sibling(next_scene)
	queue_free()
