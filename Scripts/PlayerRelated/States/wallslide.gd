extends STATE

func enter():
	plr.velocity.y=0
	an.play("WALLSLIDE")
	#an.flip_h = !an.flip_h

func update():
	plr.applygrav(0.3)
	plr.set_horizontal_speed()
	if !plr.is_on_wall() and !plr.is_on_floor():
		sh.changestate("FALL")
		return
	if plr.is_on_floor() and plr.is_on_wall():
		sh.changestate("IDLE")
		return
	if plr.is_on_floor():
		sh.changestate("IDLE")
		return
	if plr.get_direction()==0:
		sh.changestate("FALL")
		return
	if plr.is_on_wall() and Input.is_action_just_pressed("ui_accept"):
		sh.changestate("WALLJUMP")
		return

func exit():
	pass
	#an.flip_h = !an.flip_h
