
extends Area2D

var collected: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if collected:
		return

	if not body.has_method("add_coin"):
		return

	collected = true
	body.call("add_coin", 25)

	var data: Node = get_node_or_null("/root/GameData")

	print("GameData found: ", data != null)

	if data != null:
		print("RUN COINS: ", data.get("coins"))
		print("TOTAL COINS: ", data.get("total_coins"))

	queue_free()
