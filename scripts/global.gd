extends Node

var in_school := true
var has_partner := false
var doomscrolled := false
signal interact

var trade_grad := false
var college_grad := false


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		interact.emit()

func get_random_scene() -> PackedScene:
	var scene_options := [preload("res://scenes/random-events/single-choice/fart.tscn"),
		preload("res://scenes/random-events/single-choice/walk_person.tscn"),
		preload("res://scenes/random-events/single-choice/bad_tat.tscn"),
		preload("res://scenes/random-events/single-choice/scroll.tscn"),
		preload("res://scenes/random-events/single-choice/wave.tscn"),
		preload("res://scenes/random-events/single-choice/book.tscn"),
		preload("res://scenes/random-events/single-choice/fire.tscn"),
		preload("res://scenes/random-events/double-choice/Help Lady.tscn"),
		preload("res://scenes/random-events/single-choice/spill.tscn"),
		preload("res://scenes/random-events/single-choice/wave.tscn")
	]

	if in_school:
		scene_options.append(preload("res://scenes/random-events/single-choice/Bad Exam.tscn"))
		scene_options.append(preload("res://scenes/random-events/single-choice/good_exam.tscn"))
		scene_options.append(preload("res://scenes/random-events/double-choice/Note.tscn"))
		scene_options.append(preload("res://scenes/random-events/double-choice/Doomscroll.tscn"))

		if doomscrolled:
			scene_options.append(preload("res://scenes/random-events/single-choice/Bad Exam.tscn"))

	if has_partner:
		scene_options.append(preload("res://scenes/random-events/double-choice/Argue.tscn"))

	return scene_options[randi_range(0, scene_options.size() - 1)]
