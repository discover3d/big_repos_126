extends Node

@export var animated_sprite_3d: AnimatedSprite3D
@export var body_3d: CharacterBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_3d.play("idle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	print("Processing animations %f" % delta)
	var direction = Input.get_axis("move_left", "move_right")
	if (direction != 0):
		animated_sprite_3d.flip_h = direction == -1
	
	if (body_3d.velocity.x == 0 && body_3d.velocity.z == 0):
		animated_sprite_3d.play("idle")
	else:
		animated_sprite_3d.play("move")
