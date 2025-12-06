extends State

func enter():
	
	pass

func physics_process(delta: float) -> void:
	parent.animation.travel("NORMAL")
	if abs(parent.velocity.x) <= 1:
		parent.animationNormal.travel("IDLE")
	else:
		parent.animationNormal.travel("STOPPING")
	#parent.velocity.x = move_toward(parent.velocity.x, 0, parent.SPEED*delta)
	parent.velocity.x = parent.desaccelerate(parent.velocity.x, delta)

func state_process() -> String:
	if parent.canJump() and parent.shouldJump():
		return "JUMP"
	
	if parent.is_on_floor():
		if Input.get_axis("ui_left", "ui_right"): return "WALK"
	else:
		return "FALL"
	
	return ""

func exit():
	pass
