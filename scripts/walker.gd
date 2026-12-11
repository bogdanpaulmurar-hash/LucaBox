class_name Walker
extends Node3D
# Pieton care merge pe trotuar (decor, nu poate fi lovit).

var arena
var dir := Vector3(1, 0, 0)
var model: Node3D
var speed := 1.6
var _t := 0.0

func _ready() -> void:
	var r := RandomNumberGenerator.new()
	r.randomize()
	model = CharacterBuilder.build(CharacterBuilder.random_look(r))
	add_child(model)
	model.get_node("ArmL").rotation.x = 0.0
	model.get_node("ArmR").rotation.x = 0.0
	speed = r.randf_range(1.2, 2.0)
	_t = r.randf() * 10.0

func _process(delta: float) -> void:
	_t += delta * speed * 3.2
	global_position += dir * speed * delta
	rotation.y = atan2(-dir.x, -dir.z)
	model.get_node("LegL").rotation.x = sin(_t) * 0.5
	model.get_node("LegR").rotation.x = -sin(_t) * 0.5
	if absf(global_position.x) > 64.0 or absf(global_position.z) > 64.0:
		dir = -dir
