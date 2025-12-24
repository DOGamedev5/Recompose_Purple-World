extends PlayerBase

@onready var stateMachine = $StateMachine
@onready var hurtboxes := [
	$rollArea
]
@onready var collision := $CollisionShape2D
@onready var hitboxShape := [
	$HitboxArea/down,
	$HitboxArea/up
]
@onready var hitbox := $HitboxArea
@onready var insideDetect := $inside

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var running := false
var isRolling := false

@onready var animationTree := $AnimationTree
@onready var animation
@onready var animationNormal

const onFLoorMaxTimer := 0.2
@onready var onFloorTimer := onFLoorMaxTimer
const jumpMaxBuffer := 0.1
@onready var jumpBuffer := 0.0

func _ready() -> void:
	animation = $AnimationTree.get("parameters/playback")
	animationNormal = animationTree["parameters/NORMAL/playback"]
	#stateMachine.init("IDLE")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	stateMachine.process(delta)
	animationTree["parameters/NORMAL/WALK/TimeScale/scale"] = abs(velocity.x) / MAXSPEED * 2
	jumpBuffer -= delta
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		if onFloorTimer > 0: onFloorTimer -= delta
	else:
		onFloorTimer = onFLoorMaxTimer

	$sprite.flip_h = fliped
	var flipMultiply = 1 - (2*int(fliped))
	hurtboxes[0].position.x = flipMultiply * 16

	move_and_slide()
	
	$debug.text = str(jumping)
	#var rotationTarget = get_floor_normal().angle() + PI/2 if is_on_floor() else 0.0 
	rotateSprite(delta)
	#$sprite.rotation = lerp_angle($sprite.rotation, rotationTarget, delta*20)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		jumpBuffer = jumpMaxBuffer

func _getRotateNormal():
	var floorNormal : Vector2 = super._getRotateNormal()
	
	if not is_on_floor() and (running or isRolling):
		floorNormal = Vector2(sin(velocity.angle()), cos(velocity.angle()))
	
	return floorNormal

func rotateSprite(delta):
	if lockRotate:
		$sprite.rotation = 0
		return
	
	var floorNormal : Vector2 = _getRotateNormal()
	var weight := 20

	var angle : float = max(min(atan2(float(floorNormal.x), -float(floorNormal.y)), deg_to_rad(45)), deg_to_rad(-45))
	if not is_on_floor():
		
		
		weight = 7
	
		if running or isRolling:
			angle = velocity.angle()
			if velocity.x < 0:
				angle += PI
	
	$sprite.rotation = lerp_angle($sprite.rotation, angle, weight * delta)

func shouldJump():
	return (Input.is_action_just_pressed("ui_accept") or jumpBuffer > 0) and not insideDetect.is_colliding()

func canJump() -> bool:
	return onFloorTimer > 0
	
