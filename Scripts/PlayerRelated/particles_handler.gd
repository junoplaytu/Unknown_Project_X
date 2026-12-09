extends Node2D

@onready var dashparloc = $emithere

func createpar(arg1, arg2=dashparloc, _arg3 = Vector2(global_position.x, global_position.y)):
	var b = arg1.instantiate()
	b.flip_h = 0 > GlobalVariables.playerGlobal.lastdirection
	get_tree().current_scene.add_child(b)
	b.global_position = arg2.global_position

func _process(_delta: float) -> void:
	if GlobalVariables.playerGlobal.lastdirection == 1:
		dashparloc.position = Vector2(-23.0, 17.0)
	elif GlobalVariables.playerGlobal.lastdirection == -1:
		dashparloc.position = Vector2(23.0, 17.0)
