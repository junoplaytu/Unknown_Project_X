extends Node2D

#IMPORTARVAR
var isready:bool=false

var plr : Hero
@onready var busterpos = $bulletpos
@onready var timer = $bors

#bulletsandintros
@export var bulone:PackedScene
@export var buloneintro:PackedScene
@export var bulthree:PackedScene
@export var bulthreeintro:PackedScene

#random vars
var holdshoot:float=0.0

var positions : Dictionary

func start():
	isready=true
	plr = get_parent()


func _process(_delta: float) -> void:
	if !isready: 
		return
	elif isready:
		if !GlobalVariables.isCutscene:
			updatebusterpos()
			combat()

func updatebusterpos():
	positions = {
	"IDLE" = Vector2((13.0*plr.lastdirection), 1.0),
	"RUN" = Vector2((20*plr.lastdirection), -1.0),
	"JUMP" = Vector2((21*plr.lastdirection), 0.0),
	"FALL" = Vector2((21*plr.lastdirection), 0.0),
	"WALLSLIDE" = Vector2((-19.0*plr.lastdirection), 0.0),
	"DASH" = Vector2((27.0*plr.lastdirection), 6.0),
	}
	if positions.has(plr.cstat):
		busterpos.position = positions[plr.cstat]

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
	if Input.is_action_just_released("shoot") and holdshoot>5.0:
		plr.isshooting=true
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


func _on_bors_timeout() -> void:
	plr.isshooting=false
