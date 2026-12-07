extends Node
class_name STATE
var plr:Hero
var sh:StateMachine
var an: AnimHandler

func init(_plr, _sh, _an):
	plr=_plr
	sh=_sh
	an=_an
func enter():
	pass
func update(delta):
	pass
func exit():
	pass
