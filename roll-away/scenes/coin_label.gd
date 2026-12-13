extends Control

@export var prefix: String = ""
@onready var target_label: Label = get_node_or_null("coins/CounterLabel") as Label


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_refresh_coins()


func _process(_delta: float) -> void:
	_refresh_coins()


func _refresh_coins() -> void:
	if not is_instance_valid(target_label):
		return
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and "coins" in game_data:
		var next_text: String = prefix + str(int(game_data.get("coins")))
		if target_label.text != next_text:
			target_label.text = next_text
