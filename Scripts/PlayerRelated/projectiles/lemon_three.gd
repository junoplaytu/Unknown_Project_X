extends Area2D
@onready var anim = $AnimatedSprite2D
@export var particles:PackedScene
var dir = GlobalVariables.playerGlobal.lastdirection
var createpar = true
var dmg=10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play("default")
	if GlobalVariables.playerGlobal.cstat=="WALLSLIDE":
		anim.flip_h = 0 > -GlobalVariables.playerGlobal.lastdirection
		dir = -GlobalVariables.playerGlobal.lastdirection
	else:
		anim.flip_h = 0 > GlobalVariables.playerGlobal.lastdirection
		dir = GlobalVariables.playerGlobal.lastdirection
	createpars()
	beready()
	await anim.animation_looped
	anim.play("default2")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	global_position.x += (7*dir)

func beready():
	await get_tree().create_timer(10.0).timeout
	queue_free()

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
		body.damage(dmg)
		queue_free()
