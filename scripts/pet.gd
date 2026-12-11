class_name Pet
extends Node3D
# Animal de companie (Kenney CC0): te urmeaza peste tot.

var arena
var kind := "dog"
var anim: AnimationPlayer
var cur := ""
var vy := 0.0

func _ready() -> void:
	var ps = load("res://assets/kenney/pets/animal-%s.glb" % kind)
	if ps == null:
		return
	var n: Node3D = ps.instantiate()
	n.scale = Vector3.ONE * 0.9
	n.rotation.y = PI
	add_child(n)
	var ap := n.find_child("AnimationPlayer", true, false)
	if ap is AnimationPlayer:
		anim = ap
		for an in ["walk", "run", "idle"]:
			if anim.has_animation(an):
				anim.get_animation(an).loop_mode = Animation.LOOP_LINEAR

func _play(name: String) -> void:
	if anim == null or cur == name or not anim.has_animation(name):
		return
	cur = name
	anim.play(name, 0.2)

func _physics_process(delta: float) -> void:
	var p = arena.player
	if p == null or not p.alive:
		return
	var to: Vector3 = p.global_position - global_position
	to.y = 0.0
	var d := to.length()
	if d > 40.0:
		global_position = p.global_position + Vector3(2, 0, 2)
		return
	if d > 3.0:
		var sp := 4.0 if d < 8.0 else 9.0
		global_position += to.normalized() * sp * delta
		rotation.y = lerp_angle(rotation.y, atan2(-to.x, -to.z), minf(1.0, delta * 8.0))
		_play("walk" if d < 8.0 else ("run" if anim != null and anim.has_animation("run") else "walk"))
	else:
		_play("idle")
	# lipit de sol
	var from := global_position + Vector3(0, 3.0, 0)
	var q := PhysicsRayQueryParameters3D.create(from, from + Vector3(0, -12.0, 0), Game.L_WORLD)
	var r := get_world_3d().direct_space_state.intersect_ray(q)
	if not r.is_empty():
		global_position.y = move_toward(global_position.y, r.position.y, 8.0 * delta)
