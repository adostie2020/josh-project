extends AnimatedSprite2D

var direction = "right"
func _ready() -> void:
	%AnimatedSprite2D.play("Idle")
	%AnimatedSprite2D.animation_finished.connect(_on_animation_finished)


func _process(delta: float) -> void:
	#if Input.is_action_just_pressed("Attack"):
	#	play("Attack")
	
	if Input.is_action_pressed("Down"):
		play("move_down")
		direction = "down"
	if Input.is_action_pressed("Right"):
		play("move_right")		
		direction = "right"
	if Input.is_action_pressed("Left"): 
		play("move_left")
		direction = "left"
	if Input.is_action_pressed("Up"):
		play("move_up")
		direction = "up"
	else:
		stop()
		
func _on_animation_finished():
	play("idle_right" )
		
