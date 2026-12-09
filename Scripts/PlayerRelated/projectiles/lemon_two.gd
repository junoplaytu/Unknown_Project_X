extends Projectiles
@onready var _anim = $anim

func _ready() -> void:
	startproj(_anim, null, 2, 10.0, GlobalVariables.playerGlobal.lastdirection, "default")

func _process(_delta: float) -> void:
	updatepos()
