extends STATE

func enter():
	plr.velocity.x=0
	plr.bonusspeed = 0.0
	an.play("IDLE")

func update(_d):
	if Input.get_axis("ui_left", "ui_right")!=0:
		sh.changestate("RUN")
		return
	if Ctrl.jump and plr.is_on_floor():
		sh.changestate("JUMP")
		return
	if !plr.is_on_floor():
		sh.changestate("FALL")
		return
	if plr.is_on_floor() and Ctrl.dash:
		sh.changestate("DASH")
		return
