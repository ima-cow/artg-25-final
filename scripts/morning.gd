extends Control

var greetings := ["Rise and shine", "Look alive", "Wakey, wakey, eggs and bakey", "Wake up, sunshine", "Buenos dias", "Bonjour", "Early bird gets the worm",
	"Top of the morning", "Good day",]

func _ready() -> void:
	$Panel/Control/Label.text = greetings.pick_random() + "."
