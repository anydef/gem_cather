extends Area2D

class_name Paddle

const MOVE_SPEED = 360.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _init() -> void:
	print("paddle::init")
func _enter_tree() -> void:
	print("paddle::enter")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var movement: float  = Input.get_axis("move_left", "move_right")
	position.x += delta * MOVE_SPEED * movement

	position.x = clampf(
		position.x,
		Game.get_vpr().position.x,
		Game.get_vpr().end.x
	)


func _on_area_entered(area: Area2D) -> void:
	print("Paddle collision detected")
