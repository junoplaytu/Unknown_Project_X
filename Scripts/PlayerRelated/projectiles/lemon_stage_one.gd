extends Area2D
@onready var anim = $bul
@onready var sfx = $x_shot

var dir
var dmg = 1

func _ready() -> void:
	anim.play("default")
	sfx.play()
	if GlobalVariables.playerGlobal.cstat=="WALLSLIDE":
		anim.flip_h = 0 > -GlobalVariables.playerGlobal.lastdirection
		dir = -GlobalVariables.playerGlobal.lastdirection
	else:
		anim.flip_h = 0 > GlobalVariables.playerGlobal.lastdirection
		dir = GlobalVariables.playerGlobal.lastdirection
	await get_tree().create_timer(10.0).timeout
	queue_free()

func _process(_delta: float) -> void:
	global_position.x += (4*dir)

func _on_body_entered(body: Node2D) -> void:
	return
	if body.hasdamagefunction():
		body.damage(dmg)
		queue_free()
