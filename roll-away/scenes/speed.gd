extends Control

@onready var counter_label: Label = $CounterLabel


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_refresh_speed()


func _process(_delta: float) -> void:
	_refresh_speed()


func _refresh_speed() -> void:
	if not is_instance_valid(counter_label):
		return
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and "multiplier" in game_data:
		var next_text: String = str(int(game_data.get("multiplier")))
		if counter_label.text != next_text:
			counter_label.text = next_text
