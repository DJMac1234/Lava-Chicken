extends CharacterBody2D

@export var base_speed: float = 130.0
@export var speed_per_clock: float = 12.0
@export var max_speed: float = 250.0
@export var jump_velocity: float = -300.0
@export var restart_screen_path: NodePath = NodePath("../restart_screen")

var death: bool = false


func _physics_process(delta: float) -> void:
	if death:
		return

	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	var game_data: Node = get_node_or_null("/root/GameData")
	var mult: int = int(game_data.get("multiplier")) if (game_data and "multiplier" in game_data) else 1
	var current_speed: float = minf(
		base_speed + float(mult - 1) * speed_per_clock,
		max_speed
	)
	$AnimatedSprite2D.speed_scale = current_speed/base_speed
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0.0:
		velocity.x = direction * current_speed
		$AnimatedSprite2D.flip_h = direction > 0.0
	else:
		velocity.x = move_toward(velocity.x, 0.0, current_speed)
	move_and_slide()
	if not is_on_floor():
		$AnimatedSprite2D.play("jumpUp")
	elif direction != 0.0:
		$AnimatedSprite2D.play("Run")
	else:
		$AnimatedSprite2D.play("idle")

	


func add_coin(amount: int = 25) -> void:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data:
		game_data.call("add_coin", amount)


const RESTART_SCENE_PATH: String = "res://scenes/restart_screen.tscn"


func die() -> void:
	print("DIE ENTERED | death=", death)
	var game_data: Node = get_node_or_null("/root/GameData")
	var immune: bool = bool(game_data.call("has_lava_immunity")) if (game_data and game_data.has_method("has_lava_immunity")) else false
	if death or immune:
		return

	death = true
	velocity = Vector2.ZERO

	var audio_mgr: Node = get_node_or_null("/root/AudioManager")
	if audio_mgr and audio_mgr.has_method("play_death"):
		audio_mgr.call("play_death")

	if has_node("AnimatedSprite2D") and $AnimatedSprite2D.sprite_frames and $AnimatedSprite2D.sprite_frames.has_animation("burn"):
		$AnimatedSprite2D.play("burn")

	await get_tree().create_timer(2.6, true).timeout
	if not is_inside_tree() or get_tree() == null:
		return

	var screen: Node = _find_restart_screen()
	print("Found existing restart screen node: ", screen)

	if screen == null:
		print("Exists at RESTART_SCENE_PATH? ", ResourceLoader.exists(RESTART_SCENE_PATH))
		if ResourceLoader.exists(RESTART_SCENE_PATH):
			var packed: PackedScene = load(RESTART_SCENE_PATH) as PackedScene
			if packed:
				var layer := CanvasLayer.new()
				layer.name = "RestartScreenLayer"
				layer.layer = 50
				layer.process_mode = Node.PROCESS_MODE_ALWAYS
				get_tree().current_scene.add_child(layer)

				screen = packed.instantiate()
				layer.add_child(screen)

	if screen and screen.has_method("show_screen"):
		print("Calling show_screen() on: ", screen.name, " visible before: ", screen.visible)
		screen.call("show_screen")
	else:
		push_warning("Could not find or load restart_screen at: " + RESTART_SCENE_PATH)


func _find_restart_screen() -> Node:
	if not restart_screen_path.is_empty():
		var direct: Node = get_node_or_null(restart_screen_path)
		if direct:
			return direct

	for candidate_path: String in ["../restart_screen", "../RestartScreen", "../restartscreen", "../../restart_screen", "../../RestartScreen"]:
		var found: Node = get_node_or_null(candidate_path)
		if found:
			return found

	var root_scene: Node = get_tree().current_scene
	if root_scene:
		for node_name: String in ["restart_screen", "RestartScreen", "restartscreen"]:
			var by_name: Node = root_scene.find_child(node_name, true, false)
			if by_name:
				return by_name

	return null
