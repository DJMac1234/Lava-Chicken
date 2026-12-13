
extends Control

var cloudStatus = false
var speedtemp = 0
var time = 10

@onready var player: CharacterBody2D = $"../../CharacterBody2D"
@onready var lava: Area2D = get_tree().current_scene.find_child("lavaObj", true, false)
@onready var coin_label: Label = $CoinLabel


func _ready() -> void:
	get_tree().paused = true
	_refresh_coins()


func _process(_delta: float) -> void:
	_refresh_coins()


func _refresh_coins() -> void:
	coin_label.text = "Coins: " + str(GameData.coins)


func _on_purchace_seed_pressed() -> void:
	if GameData.coins >= 50:
		GameData.multiplier += 1
		GameData.coins -= 50
		_refresh_coins()


func _on_purchace_cloud_pressed() -> void:
	if GameData.coins >= 200:
		if lava:
			lava.time += 5
			GameData.coins -= 200
			_refresh_coins()


func _on_back_button_pressed() -> void:
	get_tree().paused = false
	queue_free()
