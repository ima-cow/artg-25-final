extends Node

var in_school := true
var has_partner := false
var doomscrolled := false
signal interact


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		interact.emit()

func get_random_scene() -> PackedScene:
	return preload("res://scenes/main-events/come_home.tscn")
	#var scene_options := [preload("res://scenes/random-events/single-choice/Book.tscn"),
		#preload("res://scenes/random-events/single-choice/Dinner.tscn"),
		#preload("res://scenes/random-events/single-choice/Door.tscn"),
		#preload("res://scenes/random-events/single-choice/Party.tscn"),
		#preload("res://scenes/random-events/single-choice/Spill Coffee.tscn"),
		#preload("res://scenes/random-events/double-choice/Help Lady.tscn")
	#]
#
	#if in_school:
		#scene_options.append(preload("res://scenes/random-events/single-choice/Bad Exam.tscn"))
		#scene_options.append(preload("res://scenes/random-events/single-choice/Good Exam.tscn"))
		#scene_options.append(preload("res://scenes/random-events/double-choice/Note.tscn"))
		#scene_options.append(preload("res://scenes/random-events/double-choice/Doomscroll.tscn"))
#
		#if doomscrolled:
			#scene_options.append(preload("res://scenes/random-events/single-choice/Bad Exam.tscn"))
#
	#if has_partner:
		#scene_options.append(preload("res://scenes/random-events/double-choice/Argue.tscn"))
#
	#return scene_options[randi_range(0, scene_options.size() - 1)]
