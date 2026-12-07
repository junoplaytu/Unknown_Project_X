extends Area2D
@onready var anim = $bul

var dir = GlobalVariables.playerGlobal.lastdirection
var dmg = 1

func _ready() -> void:
	anim.play("default")
	anim.flip_h = 0 > GlobalVariables.playerGlobal.lastdirection
	await get_tree().create_timer(10.0).timeout
	queue_free()

func _process(_delta: float) -> void:
	global_position.x += (4*dir)

func _on_body_entered(body: Node2D) -> void:
	return
	if body.hasdamagefunction():
		body.damage(dmg)
		queue_free()
