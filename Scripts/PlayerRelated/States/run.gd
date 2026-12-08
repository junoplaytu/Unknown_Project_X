extends STATE

func enter():
	an.play("RUN")

func update(_d):
	plr.set_horizontal_speed(_d)
	if plr.get_direction() == 0 and plr.is_on_floor():
		sh.changestate("IDLE")
		return
	if Input.is_action_just_pressed("ui_accept") and plr.is_on_floor():
		sh.changestate("JUMP")
		return
	if !plr.is_on_floor():
		sh.changestate("FALL")
		return
	if plr.is_on_floor()and Input.is_action_just_pressed("dash"):
		sh.changestate("DASH")
		return
