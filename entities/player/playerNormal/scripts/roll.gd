extends State


func enter():
	var direction := Input.get_axis("ui_left", "ui_right")
	if not direction: direction = 1 - 2 * int(parent.fliped)
	parent.velocity.x = parent.MAXSPEED * direction
	parent.hurtboxes[0].active = true
	parent.hitboxShape[1].disabled = true
	parent.collision.disabled = true

func physics_process(_delta: float) -> void:
	parent.animation.travel("NORMAL")
	parent.animationNormal.travel("ROLL")

func state_process() -> String:
	if parent.is_on_wall() and not parent.insideDetect.is_colliding(): return "IDLE"
	if parent.canJump() and parent.shouldJump():
		return "JUMP"
	elif Input.is_action_just_pressed("ui_accept"):
		if parent.is_on_floor() and not parent.insideDetect.is_colliding(): 
			if Input.get_axis("ui_left", "ui_right"): return "WALK"
			else: return "IDLE"
		elif not parent.is_on_floor():
			return "FALL"
	return ""

func exit():
	parent.hurtboxes[0].active = false
	parent.hitboxShape[1].disabled = false
	parent.collision.disabled = false
