extends Node2D

@onready var interactable: Area2D = $interactable
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var UI = load("res://scenes/computer_ui.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interactable.interact = _on_interact

func _on_interact():
	if interactable.isInteractable:
		var instance = UI.instantiate()
		add_child(instance)
		interactable.isInteractable = false
		print("computer interacted")
