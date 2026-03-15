extends CharacterBody2D

enum States {IDLE, JUMPING, RUNNING, FALLING}

const SPEED = 120.0
const JUMP_VELOCITY = -350.0
const FAST_FALL = 250.0
const RUN_VELOCITY = 2
const DASH_VELOCITY = 600
const GRAVITY = 1000

func _physics_process(delta: float) -> void:
	
	#Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	
	#Variable height jump
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	if Input.is_action_just_released("Jump"):
		velocity.y = max(velocity.y, JUMP_VELOCITY/4)
		
	#Fast fall
	if Input.is_action_just_pressed("Down") and not is_on_floor():
		velocity.y = FAST_FALL
	
	#Horizontal movement (Walk/Run)
	var direction := Input.get_axis("Left", "Right")
	if direction and Input.is_action_pressed("Run") and is_on_floor():
		velocity.x = (direction * SPEED) * RUN_VELOCITY
	elif direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if Input.is_action_just_pressed("Dash"):
		velocity.x = direction * DASH_VELOCITY

	move_and_slide()
