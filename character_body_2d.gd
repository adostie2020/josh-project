extends CharacterBody2D

const MAX_SPEED := 200
@export var direction := Vector2.ZERO

 
func _physics_process(delta: float) -> void:
	direction.x = Input.get_axis("Left", "Right")
	direction.y = Input.get_axis("Up", "Down")
	var target_vel = direction.normalized() * MAX_SPEED
	velocity += (target_vel - velocity)*delta 
	if velocity != Vector2.ZERO:
		rotation = velocity.angle()
		print(rotation)
	if direction.x < 0:
		%AnimatedSprite2D.flip_v = true
	else:
		%AnimatedSprite2D.flip_v = false
	
	move_and_slide()
