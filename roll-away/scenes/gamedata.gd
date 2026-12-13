extends Node

var coins: int = 500000
var total_coins: int = 0
var multiplier: int = 1


func start_new_run() -> void:
	coins = 0
	multiplier = 1


func add_coin(amount: int = 1) -> void:
	coins += amount
	total_coins += amount


func has_lava_immunity() -> bool:
	return multiplier >= 11
