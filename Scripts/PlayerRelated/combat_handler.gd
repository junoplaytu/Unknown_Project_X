extends Node2D

#IMPORTARVAR
var isready:bool=false

var plr : Hero
@onready var busterpos = $bulletpos
@onready var timer = $bors

#bulletsandintros
@export var bulone:PackedScene
@export var buloneintro:PackedScene
@export var bultwo:PackedScene
@export var bultwointro:PackedScene
@export var bulthree:PackedScene
@export var bulthreeintro:PackedScene

#visualfx
@onready var fxone:AnimatedSprite2D = $lv_one
@onready var fxtwo:AnimatedSprite2D = $lv_two

#random vars
var holdshoot:float=0.0

var positions : Dictionary

func start():
	isready=true
	plr = get_parent()
	positions = {
	"IDLE" = Vector2(13.0, 1.0),
	"RUN" = Vector2(20, -1.0),
	"JUMP" = Vector2(21, 0.0),
	"FALL" = Vector2(21, 0.0),
	"WALLSLIDE" = Vector2(-19.0, 0.0),
	"DASH" = Vector2(27.0, 6.0),
	}


func _process(_delta: float) -> void:
	if !isready: 
		return
	elif isready:
		if !GlobalVariables.isCutscene:
			updatebusterpos()
			combat()
			handlechargefx()

func updatebusterpos():
	if positions.has(plr.cstat):
		busterpos.position = positions[plr.cstat]
		busterpos.position.x *= plr.lastdirection

#COMBAT FROM HERE
func combat():
	if Input.is_action_just_pressed("shoot"):
		plr.isshooting=true
		timer.start(0.5)
		var a = bulone.instantiate()
		var b = buloneintro.instantiate()
		addchild(a)
		addchild(b)
	if Input.is_action_pressed("shoot"):
		holdshoot+=0.1
	if Input.is_action_just_released("shoot") and holdshoot>4.0 and holdshoot < 10.0:
		plr.isshooting=true
		plr.playsfx("x_chargedshot")
		timer.start(1.0)
		var a = bultwo.instantiate()
		addchild(a)
	if Input.is_action_just_released("shoot") and holdshoot>10.0:
		plr.isshooting=true
		plr.playsfx("x_chargedshot")
		timer.start(1.0)
		var a = bulthree.instantiate()
		var b = bulthreeintro.instantiate()
		addchild(a)
		addchild(b)
	if Input.is_action_just_released("shoot"):
		holdshoot=0.0

func addchild(arg1):
	get_tree().current_scene.add_child(arg1)
	arg1.global_position = busterpos.global_position

func handlechargefx():
	if holdshoot > 4.0 and holdshoot < 10.0:
		fxone.visible = true
		fxone.play("default")
	elif holdshoot >= 10.0:
		fxone.visible = false
		fxtwo.visible = true
		fxtwo.play("default")
	else:
		fxone.visible = false
		fxtwo.visible = false
		fxone.stop()
		fxtwo.stop()

func _on_bors_timeout() -> void:
	plr.isshooting=false
