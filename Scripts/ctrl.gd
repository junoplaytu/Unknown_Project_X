extends Node

#Press
var right = Input.is_action_pressed("ui_right")
var left = Input.is_action_pressed("ui_left")
var jump = Input.is_action_just_pressed("jump")
var shoot = Input.is_action_just_pressed("shoot")
var dash = Input.is_action_just_pressed("dash")
var enter = Input.is_action_just_pressed("confirm")

#Release
var rright = Input.is_action_just_released("ui_right")
var rleft = Input.is_action_just_released("ui_left")
var rjump = Input.is_action_just_released("jump")
var rshoot = Input.is_action_just_released("shoot")
var rdash = Input.is_action_just_released("dash")
var renter = Input.is_action_just_released("confirm")

func _process(_delta: float) -> void:
	handleInputs()


func handleInputs():
	right = Input.is_action_just_pressed("ui_right")
	left = Input.is_action_just_pressed("ui_left")
	jump = Input.is_action_just_pressed("jump")
	shoot = Input.is_action_just_pressed("shoot")
	dash = Input.is_action_just_pressed("dash")
	enter = Input.is_action_just_pressed("confirm")
	
	rright = Input.is_action_just_released("ui_right")
	rleft = Input.is_action_just_released("ui_left")
	rjump = Input.is_action_just_released("jump")
	rshoot = Input.is_action_just_released("shoot")
	rdash = Input.is_action_just_released("dash")
	renter = Input.is_action_just_released("confirm")
