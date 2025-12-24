@tool 
extends StaticBody2D

@onready var particle := preload("res://objects/destrutiveBlocks/particles.tscn")

@export var resistent := false:
	set(value):
		resistent = value
		if true:
			$Block.frame = 1
		else:
			$Block.frame = 0

func _on_hitbox_area_hurted(damage: Variant) -> void:
	if damage.damage > 100 or (damage.damage > 50 and not resistent):
		var par := particle.instantiate()
		par.position = position
		if resistent: par.resistence = 2
		get_parent().add_child(par)
		queue_free()
				
		
