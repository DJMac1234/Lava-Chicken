
extends CanvasLayer

@onready var counter_label: Label = $CounterLabel
@onready var player: CharacterBody2D = $"../CharacterBody2D"

var initial_height: float = 0.0
var current_height: float = 0.0
var height_diff: int = 0
var highest_diff: int = 0
var score: int = 0

var game_data: Node


func _ready() -> void:
	game_data = get_node_or_null("/root/GameData")

	if game_data == null:
		push_error("GameData autoload not found! Check Project Settings > Autoload.")
	else:
		if game_data.has_signal("coins_changed"):
			game_data.coins_changed.connect(_on_coins_changed)

	if player:
		initial_height = -player.global_position.y
		current_height = initial_height

	_refresh_hud()


func _process(_delta: float) -> void:
	if not is_instance_valid(player):
		return

	current_height = -player.global_position.y
	height_diff = int(current_height - initial_height)

	if height_diff > highest_diff and player.is_on_floor():
		highest_diff = height_diff

	score = int(float(highest_diff) / 16.0)
	_refresh_hud()


func _on_coins_changed(_new_coins: int, _total: int) -> void:
	_refresh_hud()


func _get_coins() -> int:
	if is_instance_valid(game_data):
		return int(game_data.get("coins"))

	return 0


func _get_multiplier() -> int:
	if is_instance_valid(game_data):
		return int(game_data.get("multiplier"))

	return 1


func _refresh_hud() -> void:
	if not is_instance_valid(counter_label):
		return

	var coins: int = _get_coins()
	var mult: int = _get_multiplier()

	counter_label.text = "Score: %d\nCoins: %d\nx%d" % [
		score,
		coins,
		mult
	]
