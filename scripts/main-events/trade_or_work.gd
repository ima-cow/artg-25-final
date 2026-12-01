extends Control


func _on_accept_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/AcceptLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/AcceptButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/RejectButton.hide()
	Global.in_school = true

	await Global.interact

	var next_scene := preload("res://scenes/main-events/first_trade.tscn").instantiate()
	add_sibling(next_scene)
	queue_free()

func _on_reject_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/RejectLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/AcceptButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/RejectButton.hide()
	Global.in_school = false

	await Global.interact

	var next_scene := Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/work.tscn")
	add_sibling(next_scene)
	queue_free()
