extends Node

@onready var player: CharacterBody2D = $"../CharacterBody2D"

var level
const LEVEL_CHUNK_SCENE1: PackedScene = preload("res://levelInserts/LevelType1.tscn")
const LEVEL_CHUNK_SCENE2: PackedScene = preload("res://levelInserts/LevelType3.tscn")
const LEVEL_CHUNK_SCENE3: PackedScene = preload("res://levelInserts/LevelType4.tscn")
const LEVEL_CHUNK_SCENE4: PackedScene = preload("res://levelInserts/LevelType1.tscn")
const LEVEL_CHUNK_SCENE5: PackedScene = preload("res://levelInserts/LevelType1.tscn")
const LEVEL_CHUNK_SCENE6: PackedScene = preload("res://levelInserts/LevelType1.tscn")
const TRIGGER_STEP_Y: float = -400.0
const BASE_SPAWN_Y: float = -464.0
const SPAWN_STEP_Y: float = -1248.0

var level_number: int = 0


func _process(_delta: float) -> void:
	if not player:
		return
	
	if player.global_position.y < TRIGGER_STEP_Y * float(level_number):
		var random = randi_range(1, 6)
		if random == 1:level = LEVEL_CHUNK_SCENE1.instantiate()
		if random == 2:level = LEVEL_CHUNK_SCENE2.instantiate()
		if random == 3:level = LEVEL_CHUNK_SCENE3.instantiate()
		if random == 4:level = LEVEL_CHUNK_SCENE4.instantiate()
		if random == 5:level = LEVEL_CHUNK_SCENE5.instantiate()
		if random == 6:level = LEVEL_CHUNK_SCENE6.instantiate()
		level.position = Vector2(0.0, BASE_SPAWN_Y + SPAWN_STEP_Y * float(level_number))
		add_child(level)
		level_number += 1
