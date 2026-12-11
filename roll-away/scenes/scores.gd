extends CanvasLayer
@onready var counterLabel: Label = $CounterLabel
@onready var player: CharacterBody2D = $"../CharacterBody2D"


var initialHeight: float = 0.0
var currentHeight: float = 0.0
var heightDiff: int = 0
var heighestDiff: int = 0

var score: int = 0
var coinCount = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialHeight = -1*player.global_position.y
	currentHeight = -1*player.global_position.y
	counterLabel.text = "score: "+str(score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	currentHeight = -1*player.global_position.y
	heightDiff = currentHeight - initialHeight
	if  heightDiff > heighestDiff and player.is_on_floor():
		heighestDiff = heightDiff
	score = int(heighestDiff/16)
	
	counterLabel.text = "Score: "+str(score)+"\nCoins: "+str(coinCount)
