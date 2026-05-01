extends Node

@export var physics_body_3d: PhysicsBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if not physics_body_3d.is_on_floor():
		physics_body_3d.velocity += physics_body_3d.get_gravity() * delta
