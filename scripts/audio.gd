extends AudioStreamPlayer

func _enter_tree() -> void:
	get_tree().node_added.connect(_check_button)

func _check_button(node: Node) -> void:
	
	if node is Button:
		node.pressed.connect(func(): play())
