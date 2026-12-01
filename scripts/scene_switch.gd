extends Control

func _ready() -> void:
	z_index = 1
	$VBoxContainer/LineEdit.editing_toggled.connect(func(): pass)

func _process(_delta: float) -> void:
	var text_raw := DirAccess.get_files_at("res://scenes/main-events/")
	var text := ""
	var text_processed := []
	
	for i in range(text_raw.size()):
		var text_piece := text_raw[i]
		if text_piece.contains($VBoxContainer/LineEdit.text):
			text += text_piece+"\n"
			text_processed.append(text_piece)
			
	$VBoxContainer/Label.text = text
	
	if Input.is_action_just_pressed("scene_change"):
		if $VBoxContainer/Label.visible:
			$VBoxContainer/Label.hide()
			$VBoxContainer/LineEdit.hide()
			$Label.hide()
		else:
			$VBoxContainer/LineEdit.edit()
			$VBoxContainer/Label.show()
			$VBoxContainer/LineEdit.show()
			await $VBoxContainer/LineEdit.text_changed
			$Label.show()
	elif Input.is_action_just_pressed("interact") and $VBoxContainer/Label.visible:
		if not text == "":
			get_parent().get_child(2).queue_free()
			add_sibling(load("res://scenes/main-events/"+text_processed[0]).instantiate())
			
			$VBoxContainer/Label.hide()
			$VBoxContainer/LineEdit.hide()
			$Label.hide()
