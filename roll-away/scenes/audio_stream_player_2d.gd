extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameData.multiplier == 4:
		$AudioStreamPlayer2D.stream = preload("res://Assets/Audio/Gameplay Theme x6 speed.wav")
	elif GameData.multiplier == 8:
		$AudioStreamPlayer2D.stream = preload("res://Assets/Audio/Gameplay Theme x8 speed.wav")
	elif GameData.multiplier == 11:
		$AudioStreamPlayer2D.stream = preload("res://Assets/Audio/Gameplay Theme x11 speed.wav")
