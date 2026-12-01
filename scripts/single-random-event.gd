extends Control

var next_scene: PackedScene

func _ready() -> void:
	add_child(preload("res://scenes/morning.tscn").instantiate())
	get_child(0).hide()
	get_child(1).hide()

	await  Global.interact

	get_node("Morning").get_child(1).reparent($".")
	get_node("Morning").queue_free()
	get_child(0).show()
	get_child(1).show()

	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.finished.connect(_on_video_stream_player_finished)
	$AspectRatioContainer/PanelContainer/VideoStreamPlayer.play()

func _on_video_stream_player_finished() -> void:
	add_sibling(next_scene.instantiate())
	queue_free()
