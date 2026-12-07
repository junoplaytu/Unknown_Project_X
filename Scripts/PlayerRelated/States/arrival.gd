extends STATE

func enter():
	an.play("ARRIVE")
	an.setframe(0)
	an.setanspeed(0.0)
	GlobalVariables.countdown=0
	GlobalVariables.canArrive=false
	while GlobalVariables.countdown<4:
		GlobalVariables.countdown+=1
		await get_tree().create_timer(0.5).timeout
	while !GlobalVariables.canArrive:
		await get_tree().create_timer(0.01).timeout
	an.setanspeed(1.0)
	await an.endanim
	GlobalVariables.isCutscene=false
	plr.ch.start()
	sh.changestate("IDLE")
	
func update(_d):
	if plr.is_on_floor() and GlobalVariables.canArrive == false:
		GlobalVariables.canArrive=true
		print(GlobalVariables.canArrive)
	if GlobalVariables.countdown>3:
		plr.applygrav(1.0, _d)
