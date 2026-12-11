extends STATE
var dashhold :float = 0.0
@export var dashpar:PackedScene
@export var smokepar:PackedScene

func enter():
	an.play("DASH")
	plr.playsfx("x_dash", 0.31)
	plr.bonusspeed = 100.0
	plr.ph.createpar(dashpar)

func update(_d):
	plr.force_horizontal_speed(_d)
	dashhold+=0.1
	if dashhold>0.1:
		plr.ph.createpar(smokepar)
	if dashhold>3.0 or Ctrl.rdash:
		sh.changestate("IDLE")
		return
	if Ctrl.jump and plr.is_on_floor():
		sh.changestate("JUMP")
		return
	if !plr.is_on_floor():
		sh.changestate("FALL")
		return

func exit():
	dashhold=0.0
