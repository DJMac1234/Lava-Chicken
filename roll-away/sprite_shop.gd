extends Control
var cloudStatus = false
var speedtemp = 0
var time = 10

@onready var player: CharacterBody2D = $"../../CharacterBody2D"
@onready var lava: Area2D = get_tree().current_scene.find_child("lavaObj", true, false)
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
	if Gamedata.coins >= 200:
		if lava:
			lava.time +=5
			Gamedata.coins -= 200
	


func _on_back_button_pressed() -> void:

	get_tree().paused = false
	queue_free()
