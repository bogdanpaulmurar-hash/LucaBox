class_name Walker
extends CharacterBody3D
# Pieton: merge pe trotuar, poate fi lovit (cade, apoi revine altul dupa un timp).

var arena
var dir := Vector3(1, 0, 0)
var model: Node3D
var speed := 1.6
var base_speed := 1.6
var hp := 40.0
var alive := true
var scared := 0.0
var home := Vector3.ZERO
var dead_t := 0.0
var _t := 0.0

func _ready() -> void:
	var r := RandomNumberGenerator.new()
	r.randomize()
	var gl: Node3D = _load_person(r)
	if gl != null:
		model = Node3D.new()
		add_child(model)
		model.add_child(gl)
	else:
		model = CharacterBuilder.build(CharacterBuilder.random_look(r))
		add_child(model)
		model.get_node("ArmL").rotation.x = 0.0
		model.get_node("ArmR").rotation.x = 0.0
	base_speed = r.randf_range(1.2, 2.0)
	speed = base_speed
	_t = r.randf() * 10.0
	add_to_group("creature")
	collision_layer = Game.L_BODY
	collision_mask = 0
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.4
	cap.height = 1.8
	cs.shape = cap
	cs.position.y = 0.9
	add_child(cs)
	home = global_position

var anim: AnimationPlayer
var cur_anim := ""
var female := false
var talker := false
var face_to := Vector3.ZERO

func _load_person(r: RandomNumberGenerator) -> Node3D:
	var pick: String = CharacterBuilder.CIVILIANS[r.randi() % CharacterBuilder.CIVILIANS.size()]
	female = pick.ends_with("Female")
	var path := "res://assets/characters/%s.gltf" % pick
	var ps = load(path)
	if ps == null:
		return null
	var n: Node3D = ps.instantiate()
	n.scale = Vector3.ONE * (1.75 / CharacterBuilder.model_height(n))
	var pal := ["ef4444", "3b82f6", "22c55e", "a855f7", "f59e0b", "ec4899", "14b8a6", "f97316", "64748b", "eab308"]
	CharacterBuilder.tint(n, {"Skin": Color(CharacterBuilder.SKINS[r.randi() % CharacterBuilder.SKINS.size()]), "Shirt": Color(pal[r.randi() % pal.size()]), "Pants": Color(["1f2937", "374151", "1e3a8a", "3f3f46"][r.randi() % 4]), "Hair": Color(CharacterBuilder.HAIR_COLS[r.randi() % CharacterBuilder.HAIR_COLS.size()])})
	n.rotation.y = PI
	var ap := n.find_child("AnimationPlayer", true, false)
	if ap is AnimationPlayer:
		anim = ap
		CharacterBuilder.alias_anims(anim)
	return n

func _play(name: String) -> void:
	if anim == null or cur_anim == name:
		return
	if anim.has_animation(name):
		cur_anim = name
		anim.play(name, 0.15)

func take_damage(amount: float, attacker, _head := false, _slow := false) -> void:
	if not alive:
		return
	hp -= amount
	arena.on_damage(self, attacker, amount, false)
	if hp <= 0.0:
		alive = false
		collision_layer = 0
		dead_t = 0.0
		if anim != null and anim.has_animation("die"):
			cur_anim = ""
			_play("die")
		else:
			var tw := create_tween()
			tw.tween_property(model, "rotation:x", -PI / 2, 0.35)
			tw.parallel().tween_property(model, "position:y", 0.25, 0.35)
	elif attacker != null and is_instance_valid(attacker):
		scared = 8.0
		var away: Vector3 = global_position - attacker.global_position
		away.y = 0.0
		if away.length() > 0.1:
			dir = away.normalized()

func _respawn() -> void:
	alive = true
	hp = 40.0
	scared = 0.0
	collision_layer = Game.L_BODY
	model.rotation.x = 0.0
	model.position.y = 0.0
	model.scale = Vector3.ONE
	cur_anim = ""
	global_position = home
	visible = true

func _process(delta: float) -> void:
	if not alive:
		dead_t += delta
		if dead_t > 4.0:
			visible = false
		if dead_t > 25.0:
			_respawn()
		return
	if talker and scared <= 0.0:
		scared = maxf(0.0, scared)
		_play("idle")
		var tf: Vector3 = face_to - global_position
		rotation.y = lerp_angle(rotation.y, atan2(-tf.x, -tf.z), minf(1.0, delta * 4.0))
		return
	scared = maxf(0.0, scared - delta)
	speed = base_speed * (3.2 if scared > 0.0 else 1.0)
	_t += delta * speed * 3.2
	global_position += dir * speed * delta
	rotation.y = atan2(-dir.x, -dir.z)
	if absf(global_position.x) > 64.0 or absf(global_position.z) > 64.0:
		dir = -dir
	if anim != null:
		_play("sprint" if scared > 0.0 else "walk")
		return
	var sw := 0.5 if scared <= 0.0 else 0.9
	model.get_node("LegL").rotation.x = sin(_t) * sw
	model.get_node("LegR").rotation.x = -sin(_t) * sw
	model.get_node("ArmL").rotation.x = sin(_t) * sw * 0.8 if scared > 0.0 else 0.0
	if absf(global_position.x) > 64.0 or absf(global_position.z) > 64.0:
		dir = -dir
