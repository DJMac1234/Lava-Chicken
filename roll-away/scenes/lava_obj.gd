extends Area2D
var initialRiseSpeed = 5
var speedMultiplier = 1
var count = 0
var direction_ = 1
var death = false
var time = 0
var speedtemp = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if death:
		return
	speedMultiplier += 0.2 * delta

	if time > 0:
		time -= 1 * delta
		$clouds.visible = true
		if speedtemp == 0:
			speedtemp = speedMultiplier
			speedMultiplier = -20
	else:
		$clouds.visible = false
		if speedtemp != 0:
			speedMultiplier = speedtemp
			speedtemp = 0
		
		
	position.y -= (initialRiseSpeed + speedMultiplier) * delta

	if count < 500:
		position.x += 4 * delta * direction_
		count +=1
	elif direction_ == 1:
		direction_ = -1
		count = 0
	else:
		direction_ = 1
		count = 0
	


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("TOUCHED LAVA")
		body.death = true
		body.get_node("AnimatedSprite2D").play("burn")
