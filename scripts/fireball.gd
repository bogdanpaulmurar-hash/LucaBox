class_name Fireball
extends Node3D
# Bila de foc scuipata de dragoni.

var arena
var vel := Vector3.ZERO
var ttl := 5.0

func _ready() -> void:
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.45
	sm.height = 0.9
	mi.mesh = sm
	var m := StandardMaterial3D.new()
	m.albedo_color = Color("f97316")
	m.emission_enabled = true
	m.emission = Color("fb923c")
	m.emission_energy_multiplier = 3.0
	mi.material_override = m
	add_child(mi)
	var core := MeshInstance3D.new()
	var cm := SphereMesh.new()
	cm.radius = 0.25
	cm.height = 0.5
	core.mesh = cm
	var m2 := StandardMaterial3D.new()
	m2.albedo_color = Color("fde047")
	m2.emission_enabled = true
	m2.emission = Color("fde047")
	core.material_override = m2
	add_child(core)
	var l := OmniLight3D.new()
	l.light_color = Color("fb923c")
	l.omni_range = 8.0
	l.shadow_enabled = false
	add_child(l)

func _physics_process(delta: float) -> void:
	global_position += vel * delta
	ttl -= delta
	var p = arena.player if arena != null else null
	if p != null and p.alive:
		if global_position.distance_to(p.global_position + Vector3(0, 1.0, 0)) < 1.5:
			p.take_damage(18.0, null)
			queue_free()
			return
	if ttl <= 0.0 or global_position.y < 0.1:
		queue_free()
