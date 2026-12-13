extends Node

@export var music_stream: AudioStream

var _music_player: AudioStreamPlayer


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_music_player = AudioStreamPlayer.new()
	_music_player.name = "MusicPlayer"
	_music_player.bus = "Master"
	_music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_music_player)

	if music_stream:
		play_music(music_stream)


func play_music(stream: AudioStream, from_pos: float = 0.0) -> void:
	if stream == null or _music_player == null:
		return
	if _music_player.stream != stream:
		_music_player.stream = stream
	if not _music_player.playing:
		_music_player.play(from_pos)
