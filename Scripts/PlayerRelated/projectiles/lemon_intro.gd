extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play("default")
	if GlobalVariables.playerGlobal.cstat=="WALLSLIDE":
		flip_h = 0 > -GlobalVariables.playerGlobal.lastdirection
	else:
		flip_h = 0 > GlobalVariables.playerGlobal.lastdirection
	animation_finished.connect(destroy)


func destroy():
	queue_free()
