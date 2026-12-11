extends Area2D

@onready var pickup_sound = $PickupSound

func _on_body_entered(body):
		if body is CharacterBody2D:
				body.add_coin()     
				pickup_sound.play()
				$AnimatedSprite2D.visible = false
				$CollisionShape2D.set_deferred("disabled", true)
				await get_tree().create_timer(0.3).timeout
				queue_free()
				
