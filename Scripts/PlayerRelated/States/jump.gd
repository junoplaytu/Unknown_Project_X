extends STATE
var jumphold:float = 0.0

func enter():
	an.play("JUMP")

func update():
	plr.set_horizontal_speed()
	plr.set_vertical_speed()
	jumphold+=0.1
	if Input.is_action_just_released("ui_accept") or jumphold>2.0:
		sh.changestate("FALL")
		return
	if plr.get_direction() !=0 and plr.is_on_wall() and sh.current_state==self:
		sh.changestate("WALLSLIDE")
		return

func exit():
	jumphold=0.0
