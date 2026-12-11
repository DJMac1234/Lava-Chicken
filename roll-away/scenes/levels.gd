extends Node

@onready var player = $"../CharacterBody2D"
var levelNumber = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.global_position.y < (-400*levelNumber):
		var level = preload("res://levelInserts/LevelType1.tscn").instantiate()
		level.position = Vector2(0, (-464+(-1248*levelNumber)))
		add_child(level)
		levelNumber += 1 
