extends STATE
var dashhold :float = 0.0
@export var dashpar:PackedScene
@export var smokepar:PackedScene

func enter():
	an.play("DASH")
	plr.playsfx("x_dash", 0.31)
	plr.bonusspeed = 100.0
	plr.ph.createpar(dashpar)
	while plr.bonusspeed > 0:
		if plr.cstat == "DASH":
			plr.ph.createpar(smokepar)
		await get_tree().create_timer(0.05).timeout

func update(_d):
	plr.force_horizontal_speed(_d)
	dashhold+=0.1
	if dashhold>3.0 or Input.is_action_just_released("dash"):
		sh.changestate("IDLE")
		return
	if Input.is_action_just_pressed("ui_accept") and plr.is_on_floor():
		sh.changestate("JUMP")
		return
	if !plr.is_on_floor():
		sh.changestate("FALL")
		return

func exit():
	dashhold=0.0
