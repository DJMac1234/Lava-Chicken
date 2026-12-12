extends Control

var volumeState = true
func _ready() -> void:
	_sync_audio_buttons()


func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	var game_data: Node = get_node_or_null("/root/GameData")
	if game_data and game_data.has_method("start_new_run"):
		game_data.call("start_new_run")
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_settings_button_pressed() -> void:
	var candidates: PackedStringArray = [
		"res://settings_menu.tscn",
		"res://scenes/settings_menu.tscn",
		"res://settings.tscn",
		"res://scenes/settings.tscn"
	]
	for path: String in candidates:
		if ResourceLoader.exists(path):
			get_tree().change_scene_to_file(path)
			return
	push_warning("Settings scene not found. Create res://settings_menu.tscn or update the path.")



func _on_volume_enabled_pressed() -> void:
	print("sound Toggled")
	if volumeState == true:
		
		_set_muted(true)
		$TextureRectMute.z_index = 1
		volumeState = false
	elif volumeState == false:
		
		_set_muted(false)
		$TextureRectMute.z_index = -1
		volumeState = true
	


func _set_muted(muted: bool) -> void:
	var audio_mgr: Node = get_node_or_null("/root/AudioManager")
	if audio_mgr:
		if audio_mgr.has_method("set_muted"):
			audio_mgr.call("set_muted", muted)
		elif "is_muted" in audio_mgr:
			audio_mgr.set("is_muted", muted)

	var bus_idx: int = AudioServer.get_bus_index("Master")
	if bus_idx >= 0:
		AudioServer.set_bus_mute(bus_idx, muted)

	_sync_audio_buttons()


func _is_muted() -> bool:
	var audio_mgr: Node = get_node_or_null("/root/AudioManager")
	if audio_mgr:
		if audio_mgr.has_method("is_audio_muted"):
			return bool(audio_mgr.call("is_audio_muted"))
		if "is_muted" in audio_mgr:
			return bool(audio_mgr.get("is_muted"))

	var bus_idx: int = AudioServer.get_bus_index("Master")
	return AudioServer.is_bus_mute(bus_idx) if bus_idx >= 0 else false


func _sync_audio_buttons() -> void:
	var muted: bool = _is_muted()
	var enabled_btn: Node = get_node_or_null("volumeEnabled")
	var disabled_btn: Node = get_node_or_null("volumeDisabled")
	if enabled_btn and enabled_btn is CanvasItem:
		(enabled_btn as CanvasItem).visible = not muted
	if disabled_btn and disabled_btn is CanvasItem:
		(disabled_btn as CanvasItem).visible = muted
