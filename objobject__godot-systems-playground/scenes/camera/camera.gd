extends Camera3D

@export var target_node_path: NodePath;

var target_node
var lerp_speed: float = 0.05

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	target_node = get_node("%s/CameraMarker" % target_node_path)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.position = lerp(self.position, target_node.position, lerp_speed)
