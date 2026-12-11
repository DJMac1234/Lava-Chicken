extends CharacterBody2D


var multiplier = 1
var SPEED = 130.0 * multiplier 
const JUMP_VELOCITY = -300.0
var death = false
var coin_count = 0


		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if death:
		return
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		$AnimatedSprite2D.play("Run")
		velocity.x = direction * SPEED
		
	else:
		
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if velocity.x > 0:
		$AnimatedSprite2D.flip_h = true
	elif velocity.x < 0:
		$AnimatedSprite2D.flip_h = false
			
	if velocity.y != 0:
		$AnimatedSprite2D.play("jumpUp")
	elif direction:
		$AnimatedSprite2D.play("Run")
	else:
		$AnimatedSprite2D.play("idle")
	
	move_and_slide()
	
func add_coin():
	coin_count += 1
	print("Coins: ", coin_count)
