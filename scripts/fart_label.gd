extends Label

func _ready() -> void:
	await Global.interact
	await get_tree().create_timer(1.5).timeout
	show()
	await get_tree().create_timer(0.5).timeout
	hide()
