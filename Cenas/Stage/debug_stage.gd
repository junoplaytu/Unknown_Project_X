extends Node2D
@onready var followthis = $Megaman_X
@onready var cam = $Camera2D
@onready var theme = $main_theme

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	theme.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	cam.global_position = followthis.global_position
