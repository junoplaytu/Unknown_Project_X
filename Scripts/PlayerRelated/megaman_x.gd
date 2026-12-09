extends CharacterBody2D
class_name Hero

var cstat:String

@onready var sh = $StateHandler
@onready var ch = $CombatHandler
@onready var anh = $AnimHandler
@onready var sfx = $SFX
@onready var ph = $ParticlesHandler

var movespeed = 110.0
var jumpforce = -250.0
var gravforce = 600.0
const maxfallspd = 350.0
var bonusspeed = 0.0
var direction = 0
var lastdirection = 1
var isshooting:=false
var sounds = {}

#debugging
var debuglogs = true

func _ready() -> void:
	GlobalVariables.playerGlobal=self
	sh.start()
	for i in sfx.get_children():
		sounds[i.name] = i

func _physics_process(_delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var newpos = get_global_mouse_position()
		self.global_position = newpos
	if Input.is_action_just_pressed("ui_cancel"):
		#get_tree().reload_current_scene()
		isshooting = !isshooting
	get_direction()
	move_and_slide()

func get_direction():
	direction = Input.get_axis("ui_left", "ui_right")
	if Input.is_action_just_pressed("ui_left"):
		lastdirection = -1
	elif Input.is_action_just_pressed("ui_right"):
		lastdirection = 1
	return direction

func set_horizontal_speed(_arg1):
	velocity.x = (movespeed + bonusspeed) * direction

func force_horizontal_speed(_arg1):
	velocity.x = (movespeed + bonusspeed) * lastdirection

func set_vertical_speed(_arg1):
	velocity.y+=jumpforce 

func applygrav(arg1:float, arg2):
	if velocity.y>=maxfallspd and sh.current_state!=sh.states["WALLSLIDE"]:
		velocity.y=(maxfallspd*arg1)
	elif sh.current_state==sh.states["WALLSLIDE"]:
		velocity.y=gravforce*arg1
	else:
		velocity.y+=gravforce*arg1 * arg2

func playsfx(namesfx:String, arg2 = 0.0):
		sounds[namesfx].play(arg2)

func turnonandoffforscenes():
	sh.isready = !sh.isready
	ch.isready = !ch.isready
	anh.isready = !anh.isready
