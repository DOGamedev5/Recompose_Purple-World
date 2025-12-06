extends State


func enter():
	var direction := Input.get_axis("ui_left", "ui_right")
	if not direction: direction = 1 - 2 * int(parent.fliped)
	parent.velocity.x = parent.MAXSPEED * direction

func physics_process(delta: float) -> void:
	parent.animation.travel("NORMAL")
	parent.animationNormal.travel("ROLL")
	
	

func state_process() -> String:
	if parent.is_on_wall(): return "IDLE"
	if parent.canJump() and parent.shouldJump():
		return "JUMP"
	elif Input.is_action_just_pressed("ui_accept"):
		if parent.is_on_floor(): 
			if Input.get_axis("ui_left", "ui_right"): return "WALK"
			else: return "IDLE"
		else:
			return "FALL"
	return ""

func exit():
	pass
