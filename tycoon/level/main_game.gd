extends Node2D
@onready var banana_spawner = $BananaSpawner
@onready var label = $RichTextLabel

func _ready() -> void:
	banana_spawner.banana_spawned.connect(_on_banana_spawned)
	label.text = "Bananas: 0"

func _on_banana_spawned(total: int) -> void:
	label.text = "Bananas: " + str(total)
