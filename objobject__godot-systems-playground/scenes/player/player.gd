extends CharacterBody3D

const SPEED = 5.0
const CAM_DISTANCE = 2.75

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	$CameraMarker.position.x = self.position.x
	$CameraMarker.position.z = self.position.z + CAM_DISTANCE

func _physics_process(delta: float) -> void:
	move_and_slide()
