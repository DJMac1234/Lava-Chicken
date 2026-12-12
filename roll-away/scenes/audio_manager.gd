extends Node

var is_muted: bool = false
var _death_player: AudioStreamPlayer


func _ready() -> void:
	_death_player = AudioStreamPlayer.new()
	_death_player.bus = "Master"
	if ResourceLoader.exists("res://temp assets/sounds/explosion.wav"):
		_death_player.stream = load("res://temp assets/sounds/explosion.wav")
	add_child(_death_player)

	var master_idx: int = AudioServer.get_bus_index("Master")
	if master_idx >= 0:
		is_muted = AudioServer.is_bus_mute(master_idx)


func set_muted(muted: bool) -> void:
	is_muted = muted
	var master_idx: int = AudioServer.get_bus_index("Master")
	if master_idx >= 0:
		AudioServer.set_bus_mute(master_idx, muted)


func toggle_mute() -> void:
	set_muted(not is_muted)


func is_audio_muted() -> bool:
	return is_muted


func play_death() -> void:
	if is_muted or _death_player == null:
		return
	if _death_player.stream != null:
		_death_player.play()
