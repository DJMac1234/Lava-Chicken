extends Node

@onready var player: CharacterBody2D = $"../CharacterBody2D"

const LEVEL_CHUNK_SCENE: PackedScene = preload("res://levelInserts/LevelType1.tscn")
const TRIGGER_STEP_Y: float = -400.0
const BASE_SPAWN_Y: float = -464.0
const SPAWN_STEP_Y: float = -1248.0

var level_number: int = 0


func _process(_delta: float) -> void:
	if not player:
		return

	if player.global_position.y < TRIGGER_STEP_Y * float(level_number):
		var level := LEVEL_CHUNK_SCENE.instantiate()
		level.position = Vector2(0.0, BASE_SPAWN_Y + SPAWN_STEP_Y * float(level_number))
		add_child(level)
		level_number += 1
