class_name HurtboxArea extends Area2D

@export var active := false:
	set(value):
		active = value
		_updateChildren()

@export var damageInfo : DamageInfo

func _ready() -> void:
	_updateChildren()

func _updateChildren():
	for col in get_children():
		col.disabled = not active
