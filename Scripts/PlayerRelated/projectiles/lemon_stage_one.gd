extends Projectiles
@onready var _anim = $bul
@onready var _sfx = $x_shot

func _ready() -> void:
	startproj(_anim, null, 1, 10.0, GlobalVariables.playerGlobal.lastdirection, "default", _sfx)

func _process(_delta: float) -> void:
	updatepos()

func _on_body_entered(body: Node2D) -> void:
	checkanddamage(body)
