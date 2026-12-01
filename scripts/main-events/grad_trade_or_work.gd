extends Control

func _on_trade_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/TradeLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TradeButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/WorkButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/CollegeButton.hide()
	Global.in_school = true

	await Global.interact

	var next_scene := preload("res://scenes/main-events/first_trade.tscn").instantiate()
	add_sibling(next_scene)
	queue_free()


func _on_work_button_pressed() -> void:
	$CenterContainer/VBoxContainer/IntroLabel.hide()
	$CenterContainer/VBoxContainer/WorkLabel.show()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/TradeButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/WorkButton.hide()
	$CenterContainer/VBoxContainer/CenterContainer/HBoxContainer/CollegeButton.hide()
	Global.in_school = true

	await Global.interact

	var next_scene := preload("res://scenes/main-events/work.tscn").instantiate()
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

	var next_scene := preload("res://scenes/main-events/first_college.tscn").instantiate()
	add_sibling(next_scene)
	queue_free()
