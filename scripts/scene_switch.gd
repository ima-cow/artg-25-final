extends Control

var text_raw: Array[String] = ["res://scenes/main-events/come_home.tscn", "res://scenes/main-events/drop_college.tscn", "res://scenes/main-events/drop_grad.tscn", "res://scenes/main-events/drop_high.tscn", "res://scenes/main-events/drop_trade.tscn", "res://scenes/main-events/first_college.tscn", "res://scenes/main-events/first_grad.tscn", "res://scenes/main-events/first_high.tscn", "res://scenes/main-events/first_trade.tscn", "res://scenes/main-events/grad_college.tscn", "res://scenes/main-events/grad_grad.tscn", "res://scenes/main-events/grad_high.tscn", "res://scenes/main-events/grad_or_work.tscn", "res://scenes/main-events/grad_trade.tscn", "res://scenes/main-events/trade_or_work.tscn", "res://scenes/main-events/trade_work_or_college.tscn", "res://scenes/main-events/work.tscn"]
var text := ""
var text_processed := []

func _ready() -> void:
	z_index = 1
	#$VBoxContainer/LineEdit.editing_toggled.connect()
	$VBoxContainer/LineEdit.text_submitted.connect(change)

func _process(_delta: float) -> void:
	text = ""
	text_processed = []
	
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

func change(text: String) -> void:
	if not text == "":
			get_parent().get_child(3).queue_free()
			print(text_processed[0])
			add_sibling(load(text_processed[0]).instantiate())
			
			$VBoxContainer/Label.hide()
			$VBoxContainer/LineEdit.hide()
			$Label.hide()
