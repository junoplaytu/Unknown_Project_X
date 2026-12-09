extends AnimatedSprite2D
class_name ParticlesManager

var anim


# Called when the node enters the scene tree for the first time.
## [param arg1] Sets the Animation Node
## [param arg2] Name of the animation to be played
## [param arg3] Play Bonus Animation just in case
## [param arg4] Flips animation if true, only recommended for buster projectiles
func begin(arg1=self,arg4=false,arg2="default",arg3="continuation") -> void:
	anim=arg1
	anim.play(arg2)
	if arg4:
		if GlobalVariables.playerGlobal.cstat=="WALLSLIDE":
			flip_h = 0 > -GlobalVariables.playerGlobal.lastdirection
		else:
			flip_h = 0 > GlobalVariables.playerGlobal.lastdirection
	if arg3!="continuation":
		anim.play(arg3)
	await anim.animation_finished
	queue_free()
