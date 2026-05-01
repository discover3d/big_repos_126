extends Node

const SPEED = 5.0

@export var character_body_3d: CharacterBody3D;

var direction: Vector3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	direction = (character_body_3d.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		character_body_3d.velocity.x = direction.x * SPEED
		character_body_3d.velocity.z = direction.z * SPEED
	else:
		character_body_3d.velocity.x = move_toward(character_body_3d.velocity.x, 0, SPEED)
		character_body_3d.velocity.z = move_toward(character_body_3d.velocity.z, 0, SPEED)
