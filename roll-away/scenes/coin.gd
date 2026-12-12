extends Area2D

@onready var pickup_sound: AudioStreamPlayer2D = $PickupSound


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		if body.has_method("add_coin"):
			body.add_coin()
		elif has_node("/root/Gamedata") and Gamedata.has_method("add_coin"):
			Gamedata.add_coin()

		if pickup_sound:
			pickup_sound.play()

		if has_node("AnimatedSprite2D"):
			$AnimatedSprite2D.visible = false
		if has_node("CollisionShape2D"):
			$CollisionShape2D.set_deferred("disabled", true)

		await get_tree().create_timer(0.3).timeout
		if is_inside_tree():
			queue_free()
