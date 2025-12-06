class_name StateMachine extends Node

@export var parent : Node
@export var currentState : State

func _ready():
	for child in get_children():
		child.parent = parent
	
	currentState.enter()
	
func process(delta):
	currentState.physics_process(delta)
	var newState : String = currentState.state_process()
	
	if newState: 
		currentState.exit()
		currentState = get_node(newState)
		currentState.enter()
