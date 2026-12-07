extends STATE


func enter():
	var twen = create_tween().tween_property(plr, "velocity:y", 60, 0.1)
	an.play("FALL")
	if !sh.last_state=="JUMP":
		an.setframe(3)
	if !sh.last_state=="WALLJUMP":
		an.setframe(3)

func update(_d):
	plr.applygrav(1.0, _d)
	plr.set_horizontal_speed(_d)
	if plr.is_on_floor():
		sh.changestate("IDLE")
		return
	if plr.get_direction() !=0 and plr.is_on_wall() and sh.current_state==self:
		sh.changestate("WALLSLIDE")
		return
