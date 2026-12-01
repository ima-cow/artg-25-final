extends Control


func _on_trade_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/TradeLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TradeButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/WorkButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/CollegeButton.hide()
	Global.in_school = true

	await Global.interact

	var next_scene := Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/first_trade.tscn")
	add_sibling(next_scene)
	queue_free()


func _on_work_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	get_node("CenterContainer/VBoxContainer/Workabel").show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TradeButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/WorkButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/CollegeButton.hide()
	Global.in_school = false

	await Global.interact

	var next_scene := Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/work.tscn")
	add_sibling(next_scene)
	queue_free()


func _on_college_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/CollegeLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TradeButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/WorkButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/CollegeButton.hide()
	Global.in_school = true

	await Global.interact

	var next_scene := Global.get_random_scene().instantiate()
	next_scene.next_scene = preload("res://scenes/main-events/first_college.tscn")
	add_sibling(next_scene)
	queue_free()
