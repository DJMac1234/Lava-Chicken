extends AudioStreamPlayer2D

var music = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameData.multiplier >= 11:
		if music != 1:
			stream = preload("res://Assets/Audio/Gameplay Theme x11 speed.wav")
			play()
			music = 1
	elif GameData.multiplier >= 8:
		if music != 2:
			stream = preload("res://Assets/Audio/Gameplay Theme x8 speed.wav")
			play()
			music = 2
	elif GameData.multiplier >= 4:
		if music != 3:
			stream = preload("res://Assets/Audio/Gameplay Theme x6 speed.wav")
			play()
			music = 3
