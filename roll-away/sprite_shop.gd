extends Control


@onready var player: CharacterBody2D = $"../../CharacterBody2D"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_purchace_seed_pressed() -> void:
	if Gamedata.coins >= 50:
		Gamedata.multiplier += 1
		Gamedata.coins -=50


func _on_purchace_cloud_pressed() -> void:
	pass # Replace with function body.


func _on_back_button_pressed() -> void:

	get_tree().paused = false
	queue_free()
