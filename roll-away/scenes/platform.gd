extends StaticBody2D
var move_offset: Vector2 = Vector2(200, 0)
var duration: int = randi_range(2, 10)

func _ready() -> void:
	var tween = create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	
	var startPos = position
	var endPos = position + move_offset
	tween.tween_property(self, "position", endPos, duration)
	tween.tween_property(self, "position", startPos, duration)
	
