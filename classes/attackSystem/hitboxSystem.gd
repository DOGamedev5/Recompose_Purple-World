class_name HitboxArea extends Area2D

signal hurted(damage)

@export var active := true:
	set(value):
		active = value
		_updateChildren()

func _init() -> void:
	area_entered.connect(_entered)

func _ready() -> void:
	_updateChildren()

func _entered(area):
	if area is HurtboxArea:
		if area.active: hurted.emit(area.damageInfo)

func _updateChildren():
	for col in get_children():
		col.disabled = not active
