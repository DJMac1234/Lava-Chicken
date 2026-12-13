extends Control

signal restart_requested
signal back_to_menu_requested

@onready var _menu_btn: BaseButton = _find_button(["menuButton", "MenuButton", "back_to_menu"])
@onready var _restart_btn: BaseButton = _find_button(["backButton", "BackButton", "restartButton", "RestartButton"])

var _transitioning: bool = false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	mouse_filter = Control.MOUSE_FILTER_PASS

	var tex_rect: Control = get_node_or_null("TextureRect") as Control
	if tex_rect:
		tex_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE

	if _menu_btn:
		_menu_btn.process_mode = Node.PROCESS_MODE_ALWAYS
		if not _menu_btn.pressed.is_connected(_on_back_button_pressed):
			_menu_btn.pressed.connect(_on_back_button_pressed)

	if _restart_btn:
		_restart_btn.process_mode = Node.PROCESS_MODE_ALWAYS
		if not _restart_btn.pressed.is_connected(_on_restart_button_pressed):
			_restart_btn.pressed.connect(_on_restart_button_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if _transitioning or not is_visible_in_tree():
		return

	if event is InputEventKey and event.pressed and not event.echo:
		var key_event := event as InputEventKey
		if key_event.keycode == KEY_R:
			get_viewport().set_input_as_handled()
			_on_restart_button_pressed()
	elif event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_on_back_button_pressed()


func show_screen() -> void:
	_transitioning = false
	visible = true
	get_tree().paused = true


func hide_screen() -> void:
	visible = false
	get_tree().paused = false


func _on_back_button_pressed() -> void:
	if _transitioning:
		return
	_transitioning = true
	_reset_run_data()
	back_to_menu_requested.emit()

	await _wait_seconds(4.0)
	if not is_inside_tree() or get_tree() == null:
		return
	get_tree().paused = false

	_change_scene_from_candidates(
		["res://main_menu.tscn", "res://scenes/main_menu.tscn", "res://MainMenu.tscn", "res://scenes/MainMenu.tscn"],
		"Main menu scene not found."
	)


func _on_restart_button_pressed() -> void:
	if _transitioning:
		return
	_transitioning = true
	_reset_run_data()
	restart_requested.emit()

	await _wait_seconds(4.0)
	if not is_inside_tree() or get_tree() == null:
		return
	get_tree().paused = false

	_change_scene_from_candidates(
		["res://scenes/game.tscn", "res://game.tscn", "res://scenes/Game.tscn", "res://Game.tscn"],
		"Game scene not found."
	)


func _wait_seconds(seconds: float) -> void:
	var tree := get_tree()
	if tree:
		await tree.create_timer(seconds, true).timeout


func _change_scene_from_candidates(candidates: PackedStringArray, warning_text: String) -> void:
	for path: String in candidates:
		if ResourceLoader.exists(path):
			var err: Error = get_tree().change_scene_to_file(path)
			if err != OK:
				push_warning("Failed changing scene to %s (error %d)" % [path, err])
			return
	push_warning(warning_text)


func _reset_run_data() -> void:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and game_data.has_method("start_new_run"):
		game_data.call("start_new_run")


func _find_button(names: PackedStringArray) -> BaseButton:
	for node_name: String in names:
		var found: Node = find_child(node_name, true, false)
		if found is BaseButton:
			return found as BaseButton
	return null
