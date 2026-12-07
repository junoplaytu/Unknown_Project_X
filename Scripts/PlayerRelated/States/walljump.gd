extends STATE


func enter():
	plr.velocity=Vector2(0,0)
	an.play("WALLJUMP")
	plr.playsfx("x_jump", 0.29)
	plr.velocity += Vector2((95.0 * -plr.lastdirection), -220.0)
	await an.endanim
	sh.changestate("FALL")
	return
