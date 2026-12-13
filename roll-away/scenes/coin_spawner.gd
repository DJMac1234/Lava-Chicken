
extends Node2D

@export var coin_scene: PackedScene
@export var target: Node2D
@export var target_path: NodePath

@export var spawn_area: Rect2 = Rect2(Vector2(-180, -260), Vector2(360, 140))
@export var follow_horizontal: bool = false
@export var follow_vertical: bool = false

@export var spawn_interval: float = 1.0
@export var max_active_coins: int = 15

@export var check_overlap: bool = true
@export var min_clearance_radius: float = 12.0
@export var min_spawn_distance: float = 110.0
@export var despawn_distance: float = 5000.0

var _timer: float = 0.0
var _active_coins: Array[Node2D] = []


func _ready() -> void:
	randomize()

	if target == null and not target_path.is_empty():
		target = get_node_or_null(target_path) as Node2D

	if target == null:
		target = _find_player_node()

	if coin_scene == null:
		push_warning("CoinSpawner: Assign coin_scene in the Inspector.")


func _process(delta: float) -> void:
	if target == null or not is_instance_valid(target):
		target = _find_player_node()

	if target != null and is_instance_valid(target):
		var next_pos: Vector2 = global_position

		if follow_horizontal:
			next_pos.x = target.global_position.x

		if follow_vertical:
			next_pos.y = target.global_position.y

		global_position = next_pos

	_cleanup_coins()

	if coin_scene == null:
		return

	if _active_coins.size() >= max_active_coins:
		return

	_timer += delta

	if _timer >= spawn_interval:
		_timer = 0.0
		_try_spawn_coin()


func _try_spawn_coin() -> void:
	for attempt in range(12):
		var local_pos: Vector2 = Vector2(
			randf_range(
				spawn_area.position.x,
				spawn_area.position.x + spawn_area.size.x
			),
			randf_range(
				spawn_area.position.y,
				spawn_area.position.y + spawn_area.size.y
			)
		)

		var world_pos: Vector2 = global_position + local_pos

		if target != null and is_instance_valid(target):
			if world_pos.distance_to(target.global_position) < min_spawn_distance:
				continue

		if check_overlap and not _is_position_clear(world_pos):
			continue

		var coin: Node2D = coin_scene.instantiate() as Node2D

		if coin == null:
			push_warning("CoinSpawner: Coin scene root must be Node2D.")
			return

		var scene_root: Node = get_tree().current_scene

		if scene_root == null:
			coin.free()
			return

		# Add coin to the level, NOT to the moving spawner.
		scene_root.add_child(coin)

		# Set its world position after adding it.
		coin.global_position = world_pos

		_active_coins.append(coin)

		print("Coin spawned at: ", world_pos)
		return


func _is_position_clear(world_pos: Vector2) -> bool:
	var space_state: PhysicsDirectSpaceState2D = get_world_2d().direct_space_state

	var shape: CircleShape2D = CircleShape2D.new()
	shape.radius = min_clearance_radius

	var query: PhysicsShapeQueryParameters2D = PhysicsShapeQueryParameters2D.new()
	query.shape = shape
	query.transform = Transform2D(0.0, world_pos)
	query.collide_with_bodies = true
	query.collide_with_areas = false

	var hits: Array[Dictionary] = space_state.intersect_shape(query, 4)

	return hits.is_empty()


func _cleanup_coins() -> void:
	for i in range(_active_coins.size() - 1, -1, -1):
		var coin: Node2D = _active_coins[i]

		if not is_instance_valid(coin) or not coin.is_inside_tree():
			_active_coins.remove_at(i)
			continue

		if target != null and is_instance_valid(target):
			var distance: float = coin.global_position.distance_to(
				target.global_position
			)

			if distance > despawn_distance:
				coin.queue_free()
				_active_coins.remove_at(i)


func _find_player_node() -> Node2D:
	var scene_root: Node = get_tree().current_scene

	if scene_root == null:
		return null

	for candidate_name in ["Player", "player", "CharacterBody2D"]:
		var found: Node = scene_root.find_child(candidate_name, true, false)

		if found is Node2D:
			return found as Node2D

	return null
