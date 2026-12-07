extends STATE
var jumphold:float = 0.0
var rdv

func enter():
	an.play("JUMP")
	plr.playsfx("x_jump", 0.29)
	plr.set_vertical_speed(rdv)

func update(_d):
	plr.set_horizontal_speed(_d)
	rdv = _d
	jumphold+=0.1
	if Input.is_action_just_released("ui_accept") or jumphold>1.6:
		sh.changestate("FALL")
		return
	if plr.get_direction() !=0 and plr.is_on_wall() and sh.current_state==self:
		sh.changestate("WALLSLIDE")
		return

func exit():
	jumphold=0.0
