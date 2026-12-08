extends Projectiles
@onready var _anim = $AnimatedSprite2D
@export var particles:PackedScene
var createpar = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startproj(_anim, null, 3, 10.0, GlobalVariables.playerGlobal.lastdirection, "default")
	createpars()
	await anim.animation_looped
	anim.play("default2")

func _process(delta: float) -> void:
	updatepos()

func createpars():
	while createpar:
		var a = particles.instantiate()
		var xs = randi_range(-10, 10)
		var ys = randi_range(-10, 10)
		get_tree().current_scene.add_child(a)
		a.global_position = Vector2((self.global_position.x+xs), (self.global_position.y+ys))
		await get_tree().create_timer(0.05).timeout

func _on_body_entered(body: Node2D) -> void:
	return
	if body.hasdamagefunction():
		body.damage()
		queue_free()
