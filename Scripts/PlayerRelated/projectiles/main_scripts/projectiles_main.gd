extends Area2D
class_name Projectiles

var colone:PackedScene = preload("res://Cenas/PlayerRelated/Projectiles/Contact/lemon_one_contact.tscn")
var colthree:PackedScene
var lvl
var anim
var selfcol
var dir
var speed
var sfx
var dict = {
	1:colone,
	2:colone,
	3:colthree,
}
var defaultprojvars={
	1:{"dmg":2, "speed":5},
	2:{"dmg":5, "speed":5},
	3:{"dmg":10, "speed":7}
}

# Called when the node enters the scene tree for the first time.
func startproj(arg1:AnimatedSprite2D, arg2:CollisionShape2D,arg3:int,arg4:float,arg5:=0, arg6:StringName="default", arg7 = null) -> void:
	anim=arg1
	selfcol=arg2
	dir=arg5
	lvl=arg3
	anim.play(arg6.to_lower())
	if GlobalVariables.playerGlobal.cstat=="WALLSLIDE":
		anim.flip_h = 0 > -GlobalVariables.playerGlobal.lastdirection
		dir = -GlobalVariables.playerGlobal.lastdirection
	else:
		anim.flip_h = 0 > GlobalVariables.playerGlobal.lastdirection
		dir = GlobalVariables.playerGlobal.lastdirection
	if arg7!=null:
		arg7.play()
	timeout(arg4)
	self.body_entered.connect(checkanddamage)
	area_entered.connect(checkanddamage)

func timeout(arg):
	await get_tree().create_timer(arg).timeout
	queue_free()

func checkanddamage(target):
	if target:
		if target.is_in_group("ground_or_walls"):
			var a = dict[lvl].instantiate()
			get_tree().current_scene.add_child(a)
			a.global_position = global_position
			queue_free()
		elif target.is_in_group("enemies"):
			pass
			

func updatepos():
	global_position.x += dir * defaultprojvars[lvl]["speed"]
