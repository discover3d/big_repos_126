extends Node

@export var attack_collision_area_3d: CollisionShape3D
@export var attack_speed = 1
@export var attack_damage = 1

var isAttacking = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	stopAttacking()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	attack_collision_area_3d.disabled = !isAttacking

func attack() -> void:
	isAttacking = true

func stopAttacking() -> void:
	isAttacking = false
	
