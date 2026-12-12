extends CharacterBody2D

@export var base_speed: float = 130.0
@export var speed_per_clock: float = 12.0
@export var max_speed: float = 250.0
@export var jump_velocity: float = -300.0

var death: bool = false


func _physics_process(delta: float) -> void:
	if death:
		return

	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	var current_speed: float = minf(
		base_speed + float(Gamedata.multiplier - 1) * speed_per_clock,
		max_speed
	)

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0.0:
		velocity.x = direction * current_speed
		$AnimatedSprite2D.flip_h = direction > 0.0
	else:
		velocity.x = move_toward(velocity.x, 0.0, current_speed)

	if not is_on_floor():
		$AnimatedSprite2D.play("jumpUp")
	elif direction != 0.0:
		$AnimatedSprite2D.play("Run")
	else:
		$AnimatedSprite2D.play("idle")

	move_and_slide()


func add_coin() -> void:
	Gamedata.add_coin()


func die() -> void:
	if death or Gamedata.has_lava_immunity():
		return

	death = true
	velocity = Vector2.ZERO
	AudioManager.play_death()
	$AnimatedSprite2D.play("burn")
