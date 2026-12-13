extends Control

var cloudStatus = false
var speedtemp = 0
var time = 10

@onready var player: CharacterBody2D = $"../../CharacterBody2D"
@onready var lava: Area2D = get_tree().current_scene.find_child("lavaObj", true, false)

var _coin_labels: Array[Node] = []


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_collect_coin_labels()
	get_tree().paused = true
	_refresh_ui()


func _process(_delta: float) -> void:
	_refresh_ui()


func _collect_coin_labels() -> void:
	_coin_labels.clear()
	for candidate: String in ["CoinLabel", "coin_label", "CoinsLabel", "coins_label", "CoinCount", "coin_count"]:
		var found: Node = find_child(candidate, true, false)
		if found and (found is Label or found is RichTextLabel):
			_coin_labels.append(found)

	if _coin_labels.is_empty():
		for child: Node in find_children("*", "", true, false):
			if child is Label:
				var lbl := child as Label
				if lbl.text.strip_edges() == "0" or "coin" in lbl.name.to_lower():
					_coin_labels.append(lbl)
			elif child is RichTextLabel:
				var rtl := child as RichTextLabel
				if rtl.text.strip_edges() == "0" or "coin" in rtl.name.to_lower():
					_coin_labels.append(rtl)


func _refresh_ui() -> void:
	var game_data: Node = get_node_or_null("/root/GameData")
	var current_coins: int = int(game_data.get("coins")) if (game_data and "coins" in game_data) else 0
	var next_str: String = str(current_coins)

	for node: Node in _coin_labels:
		if not is_instance_valid(node):
			continue
		if node is Label:
			var lbl := node as Label
			if lbl.text != next_str:
				lbl.text = next_str
		elif node is RichTextLabel:
			var rtl := node as RichTextLabel
			if rtl.text != next_str:
				rtl.text = next_str


func _on_purchace_seed_pressed() -> void:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and int(game_data.get("coins")) >= 50:
		game_data.set("multiplier", int(game_data.get("multiplier")) + 1)
		game_data.set("coins", int(game_data.get("coins")) - 50)
		_refresh_ui()


func _on_purchace_cloud_pressed() -> void:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and int(game_data.get("coins")) >= 200:
		if lava:
			lava.time += 5
		game_data.set("coins", int(game_data.get("coins")) - 200)
		_refresh_ui()


func _on_back_button_pressed() -> void:
	get_tree().paused = false
	queue_free()
