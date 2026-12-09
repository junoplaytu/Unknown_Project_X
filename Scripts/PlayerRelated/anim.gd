extends Node2D
class_name AnimHandler

var isready = true

@export var baseframes : SpriteFrames
@export var shootframes : SpriteFrames
var currentframes
@onready var tar : AnimatedSprite2D = $anim

signal endanim

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	currentframes = tar.sprite_frames
	tar.animation_finished.connect(signalshandler)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !isready: 
		print("Anim Handler is off")
		return
	if !GlobalVariables.isCutscene:
		flip_axis()
		change_anims()
	
func signalshandler():
	endanim.emit()

func flip_axis():
		tar.flip_h = 0 > get_parent().lastdirection

func play(arg:StringName):
	tar.play(arg)
func setframe(arg1:int):
	tar.frame=arg1
func setanspeed(arg1:float):
	tar.speed_scale=arg1

func change_anims():
	if get_parent().isshooting:
		if currentframes != shootframes:
			var tf = tar.frame
			var tp = tar.frame_progress
			var ca = tar.animation
			currentframes = shootframes
			tar.sprite_frames = shootframes
			play(ca)
			tar.set_frame_and_progress(tf, tp)
	elif !get_parent().isshooting:
		if currentframes != baseframes:
			var tf = tar.frame
			var tp = tar.frame_progress
			var ca = tar.animation
			currentframes = baseframes
			tar.sprite_frames = baseframes
			play(ca)
			tar.set_frame_and_progress(tf, tp)
