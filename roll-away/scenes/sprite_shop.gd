extends Control

var cloudStatus = false
var speedtemp = 0
var time = 10

@onready var player: CharacterBody2D = get_tree().current_scene.find_child("CharacterBody2D", true, false)
@onready var lava: Area2D = get_tree().current_scene.find_child("lavaObj", true, false)
@onready var coin_label: Label = get_node_or_null("coins/CounterLabel") as Label


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true
	_refresh_coins()


func _process(_delta: float) -> void:
	_refresh_coins()


func _refresh_coins() -> void:
	if not is_instance_valid(coin_label):
		return
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and "coins" in game_data:
		var next_text: String = str(int(game_data.get("coins")))
		if coin_label.text != next_text:
			coin_label.text = next_text


func _on_purchace_seed_pressed() -> void:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and int(game_data.get("coins")) >= 50:
		game_data.set("multiplier", int(game_data.get("multiplier")) + 1)
		game_data.set("coins", int(game_data.get("coins")) - 50)
		_refresh_coins()


func _on_purchace_cloud_pressed() -> void:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and int(game_data.get("coins")) >= 200:
		if lava:
			lava.time += 5
		game_data.set("coins", int(game_data.get("coins")) - 200)
		_refresh_coins()


func _on_back_button_pressed() -> void:
	get_tree().paused = false
	queue_free()
