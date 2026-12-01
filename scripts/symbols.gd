extends Node2D

var textures := [preload("res://assets/symbols/dead_smile.png"),
	preload("res://assets/symbols/dollar.png"),
	preload("res://assets/symbols/money_sad.png"),
	preload("res://assets/symbols/spiral.png"),
	preload("res://assets/symbols/squares.png"),
	preload("res://assets/symbols/touge_out.png"),]

func _ready() -> void:
	for sprite in get_children():
		var texture = textures.pick_random()
		textures.erase(texture)

		sprite.texture = texture
