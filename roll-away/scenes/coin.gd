extends Area2D

@export var coin_value: int = 10

var _collected: bool = false


func _ready() -> void:
	monitoring = true
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	print("Coin body_entered: ", body.name, " (", body.get_class(), ")")
	if _collected or not (body is CharacterBody2D):
		return

	_collected = true

	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and game_data.has_method("add_coin"):
		game_data.call("add_coin", coin_value)
	elif game_data and "coins" in game_data:
		game_data.set("coins", int(game_data.get("coins")) + coin_value)
	
	$AudioStreamPlayer2D.play()
	
	if has_node("AnimationPlayer") and $AnimationPlayer.has_animation("pickup"):
		$AnimationPlayer.play("pickup")
		await $AnimationPlayer.animation_finished
	else:
		visible = false
		set_deferred("monitoring", false)
	
	if $AudioStreamPlayer2D.playing:
		await $AudioStreamPlayer2D.finished
	queue_free()
