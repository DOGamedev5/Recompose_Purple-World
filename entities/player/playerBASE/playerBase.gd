class_name PlayerBase extends CharacterBody2D

@export var MAXSPEED := 300
@export var MAXFALL := 400
@export var JUMPSPEED := -400.0
@export var GRAVITYMULTIPLIER := 1
@export var ACCELERATION := 300
@export var DESACCELERATION := 700
var fliped = false
var lockRotate := false
var jumping := false

func _process(_delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction:
		fliped = direction < 0
	elif velocity.x:
		fliped = velocity.x < 0
	

func _getRotateNormal():
	var floorNormal : Vector2 = get_floor_normal()
	
	if not is_on_floor():
		floorNormal.x = clamp((velocity.x / (MAXSPEED)), -0.2, 0.2)
		floorNormal.y = -(1 - abs(floorNormal.x))
		if velocity.y > 0: floorNormal.x *= -1
	
	return floorNormal
	
func accelerateBase(motion, dir, delta):
	motion = desaccelerate(motion, delta, dir)
	
	#if not moving: return
	
	if dir > 0:
		if motion < MAXSPEED:
			motion += ACCELERATION * delta
			if sign(motion) >= 0:
				motion = max(motion, 100)
		elif motion > MAXSPEED:
			
			motion -= DESACCELERATION * delta
			if motion < MAXSPEED: motion = MAXSPEED

	elif dir < 0:
		if motion >= -MAXSPEED:
			motion -= ACCELERATION * delta
			if sign(motion) <= 0:
				motion = min(motion, -100)
		elif motion < -MAXSPEED:
			
			motion += DESACCELERATION * delta
			if motion > -MAXSPEED: motion = -MAXSPEED
	
	return motion

func desaccelerate(motion : float, delta, dir := .0):
	
	if sign(motion) != dir:
		var saveSign = sign(motion)
		motion -=  DESACCELERATION * saveSign * delta
		if (motion != 0 and sign(motion) != saveSign) and dir == 0:
			motion = 0
	
	return motion
