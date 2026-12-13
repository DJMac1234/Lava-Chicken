extends Area2D

var used = 0
const SHOP_SCENE = preload("res://scenes/sprite_shop.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	used -= 1 * delta

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and used <= 0:
		print("SHOPPING TIME!")
		get_tree().paused = true
		var shop_instance = SHOP_SCENE.instantiate()
		shop_instance.add_to_group("shop_ui")
		get_tree().current_scene.get_node("Scores").add_child(shop_instance)
		used = 2
