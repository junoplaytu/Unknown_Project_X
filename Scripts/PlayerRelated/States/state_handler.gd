extends Node
class_name StateMachine

var isready=true

var current_state : STATE
var last_state : StringName
var states = {}
var plr
var an

func start():
	plr = get_parent()
	an = plr.find_child("AnimHandler")
	for i in get_children():
		if i is STATE:
			states[i.name] = i
			i.init(plr, self, an)
			if get_parent().debuglogs:
				print("STATE SUCCESFULLY ADDED "+i.name)
	current_state = states["ARRIVAL"]
	current_state.enter()

func _physics_process(delta: float) -> void:
	if !isready: 
		print("States Handler is off")
		return
	if current_state != null and !GlobalVariables.isCutscene:
		current_state.update(delta)
	elif current_state==states["ARRIVAL"] and GlobalVariables.isCutscene:
		current_state.update(delta)

func changestate(newstate:StringName):
	if !states.has(newstate):
		if plr.debuglogs:
			print("STATE DOESNT EXIST")
		return
	if states.has(newstate):
		if current_state == states[newstate]:
			if plr.debuglogs:
				print("ATTEMPTED TO GO INTO THE SAME STATE??")
			return
		current_state.exit()
		last_state = current_state.name
		current_state=states[newstate]
		plr.cstat=current_state.name
		current_state.enter()
	
