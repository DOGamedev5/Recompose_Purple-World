extends State

func enter():
	pass

func physics_process(delta: float) -> void:
	parent.animation.travel("NORMAL")
	var direction := Input.get_axis("ui_left", "ui_right")
	if sign(parent.velocity.x) == direction:
		parent.animationNormal.travel("WALK")
	else:
		parent.animationNormal.travel("STOPPING")
	
	parent.velocity.x = parent.accelerateBase(parent.velocity.x, direction, delta)
	parent.animationTree["parameters/NORMAL/WALK/TimeScale/scale"] = max(0.5, (abs(parent.velocity.x) / parent.MAXSPEED) * 3)

func state_process() -> String:
	if parent.canJump() and parent.shouldJump():
		return "JUMP"
		
	if parent.is_on_floor():
		if Input.is_action_pressed("ui_down") and abs(parent.velocity.x) >= parent.MAXSPEED:
			return "ROLL"
		
		if not Input.get_axis("ui_left", "ui_right"): return "IDLE"
	else:
		return "FALL"
	
	
	return ""

func exit():
	pass
