extends Control

@onready var counter_label: Label = $CounterLabel
@onready var player: CharacterBody2D = get_tree().current_scene.find_child("CharacterBody2D", true, false)

var initial_height: float = 0.0
var current_height: float = 0.0
var height_diff: int = 0
var highest_diff: int = 0

var score: int = 0


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if player:
		initial_height = -1.0 * player.global_position.y
		current_height = initial_height
	_refresh_hud()


func _process(_delta: float) -> void:
	_refresh_hud()
	if not player:
		return

	current_height = -1.0 * player.global_position.y
	height_diff = int(current_height - initial_height)

	if height_diff > highest_diff and player.is_on_floor():
		highest_diff = height_diff

	score = int(float(highest_diff) / 16.0)


func _get_coins() -> int:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and "coins" in game_data:
		return int(game_data.get("coins"))
	if player and "coin_count" in player:
		return int(player.get("coin_count"))
	return 0


func _get_multiplier() -> int:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and "multiplier" in game_data:
		return int(game_data.get("multiplier"))
	if player and "multiplier" in player:
		return int(player.get("multiplier"))
	return 1


func _refresh_hud() -> void:
	var coins: int = _get_coins()
	if counter_label:
		var next_text: String = str(coins)
		if counter_label.text != next_text:
			counter_label.text = next_text
