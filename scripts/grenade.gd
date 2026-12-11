class_name Grenade
extends RigidBody3D
# Grenada aruncata: explodeaza dupa ~2 secunde.

var arena
var thrower
var t := 2.0

func _ready() -> void:
	collision_layer = 0
	collision_mask = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var ss := SphereShape3D.new()
	ss.radius = 0.15
	cs.shape = ss
	add_child(cs)
	var pm := PhysicsMaterial.new()
	pm.bounce = 0.4
	pm.friction = 0.8
	physics_material_override = pm
	CharacterBuilder.sphere(self, 0.15, Color("3f6212"), Vector3.ZERO)
	CharacterBuilder.cyl(self, 0.04, 0.1, Color("94a3b8"), Vector3(0, 0.16, 0))

func _physics_process(delta: float) -> void:
	t -= delta
	if t <= 0.0:
		arena._explode(global_position + Vector3(0, 0.3, 0), 6.0, 90.0, thrower)
		queue_free()
