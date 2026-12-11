extends Node2D

var fakebullet = preload("res://Cenas/PlayerRelated/Projectiles/Lemon/lemon_three.tscn")
var nextscene = preload("res://Cenas/Stage/debug_stage.tscn")
var lastdirection = 2
var cstat = "notwallslide"
var selected = false
@onready var xf = $fakex
@onready var xfsfx = $fakexshoot
@onready var theme = $themesong

var count = 0


func _ready() -> void:
	GlobalVariables.playerGlobal=self

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Ctrl.enter and !selected:
		selected=true
		theme.stop()
		xf.play("shootandreturn")
		xfsfx.play(0.15)
		var a = fakebullet.instantiate()
		add_child(a)
		a.scale = Vector2(2.0, 2.0)
		a.global_position = xf.global_position
		for i in get_children():
			get_tree().create_tween().tween_property(i, "self_modulate:a", 0.0, 1.0)
		while count < 10:
			count+=1
			await get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_packed(nextscene)
