extends Area2D

@export var initialRiseSpeed: float = 5.0
@export var speedMultiplier: float = 1.0
@export var count: int = 0
@export var direction_: int = 1
@export var death: bool = false
@export var time: float = 0.0
@export var speedtemp: float = 0.0

@onready var clouds: CanvasItem = get_node_or_null("clouds") as CanvasItem


func _ready() -> void:
	if clouds:
		clouds.visible = false


func _process(delta: float) -> void:
	if death:
		return

	speedMultiplier += 0.2 * delta

	if time > 0.0:
		time -= delta
		if clouds:
			clouds.visible = true
		if speedtemp == 0.0:
			speedtemp = speedMultiplier
			speedMultiplier = -20.0
	else:
		if clouds:
			clouds.visible = false
		if speedtemp != 0.0:
			speedMultiplier = speedtemp
			speedtemp = 0.0

	position.y -= (initialRiseSpeed + speedMultiplier) * delta

	if count < 500:
		position.x += 4.0 * delta * float(direction_)
		count += 1
	elif direction_ == 1:
		direction_ = -1
		count = 0
	else:
		direction_ = 1
		count = 0


func _on_body_entered(body: Node2D) -> void:
	print("LAVA BODY ENTERED: ", body.name, " | has die(): ", body.has_method("die"))
	if not (body is CharacterBody2D):
		return

	var game_data: Node = get_node_or_null("/root/GameData")
	var immune: bool = bool(game_data.call("has_lava_immunity")) if (game_data and game_data.has_method("has_lava_immunity")) else false
	if immune:
		return

	if body.has_method("die"):
		body.call("die")

	if "death" in body:
		body.set("death", true)
	if body.has_node("AnimatedSprite2D"):
		var sprite := body.get_node("AnimatedSprite2D")
		if sprite is AnimatedSprite2D and (sprite as AnimatedSprite2D).sprite_frames and (sprite as AnimatedSprite2D).sprite_frames.has_animation("burn"):
			(sprite as AnimatedSprite2D).play("burn")
