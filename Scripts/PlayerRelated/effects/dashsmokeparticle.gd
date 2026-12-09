extends ParticlesManager
var exist:=true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	begin(self)
	while exist:
		global_position.y -= 0.5
		await get_tree().create_timer(0.01).timeout
