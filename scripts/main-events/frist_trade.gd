extends Control

func _ready() -> void:
	add_child(preload("res://scenes/morning.tscn").instantiate())
	get_child(0).hide()
	get_child(1).hide()

	await  Global.interact
	add_child(preload("res://scenes/morning.tscn").instantiate())
	get_child(0).hide()
	get_child(1).hide()

	await  Global.interact

	get_child(4).get_child(1).reparent($".")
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

	var next_scene := Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/Drop trade.tscn")
	add_sibling(next_scene)
	queue_free()
