extends STATE


func enter():
	an.play("FALL")
	if !sh.last_state=="JUMP" or !sh.last_state=="WALLJUMP":
		an.setframe(3)

func update():
	plr.applygrav(1.0)
	plr.set_horizontal_speed()
	if plr.is_on_floor():
		sh.changestate("IDLE")
		return
	if plr.get_direction() !=0 and plr.is_on_wall() and sh.current_state==self:
		sh.changestate("WALLSLIDE")
		return
