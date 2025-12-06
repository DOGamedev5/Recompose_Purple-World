extends State

func enter():
	parent.velocity.y = parent.JUMP_VELOCITY
	parent.jumping = true

func physics_process(delta: float) -> void:
	parent.animation.travel("NORMAL")
	parent.animationNormal.travel("JUMP")
	
	var direction := Input.get_axis("ui_left", "ui_right")

	parent.velocity.x = parent.accelerateBase(parent.velocity.x, direction, delta)
	if not Input.is_action_pressed("ui_accept") and parent.jumping:
		parent.velocity.y /= 2
		parent.jumping = false

func state_process() -> String:
	if parent.velocity.y > 0: return "FALL"
	
	if parent.is_on_floor():
		if Input.get_axis("ui_left", "ui_right"): return "WALK"
		else: return "IDLE"
	
	return ""

func exit():
	parent.jumping = false
	
