extends State

func enter():
	pass

func physics_process(delta: float) -> void:
	parent.animation.travel("NORMAL")
	parent.animationNormal.travel("FALL")
	
	var direction := Input.get_axis("ui_left", "ui_right")

	parent.velocity.x = parent.accelerateBase(parent.velocity.x, direction, delta)

func state_process() -> String:
	if parent.canJump() and parent.shouldJump():
		return "JUMP"
	
	if parent.is_on_floor():
		if Input.get_axis("ui_left", "ui_right"): return "WALK"
		else: return "IDLE"
	
	return ""

func exit():
	pass
