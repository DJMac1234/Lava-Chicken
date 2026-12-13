extends Node

signal coins_changed(new_coins: int, total: int)

var coins: int = 500000
var total_coins: int = 0
var multiplier: int = 1


func start_new_run() -> void:
	coins = 0
	multiplier = 1
	coins_changed.emit(coins, total_coins)


func add_coin(amount: int = 25) -> void:
	coins += amount
	total_coins += amount
	coins_changed.emit(coins, total_coins)


func has_lava_immunity() -> bool:
	return multiplier >= 11
