extends Control


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_on_back_button_pressed()


func _on_back_button_pressed() -> void:
	var candidates: PackedStringArray = [
		"res://main_menu.tscn",
		"res://scenes/main_menu.tscn",
		"res://MainMenu.tscn",
		"res://scenes/MainMenu.tscn"
	]
	for path: String in candidates:
		if ResourceLoader.exists(path):
			get_tree().change_scene_to_file(path)
			return
	push_warning("Main menu scene not found. Check FileSystem and update the path in settings_menu.gd.")
