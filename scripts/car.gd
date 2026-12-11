class_name Car
extends CharacterBody3D
# Masina simpla (arcade). Y: urci / cobori.

var max_speed := 24.0
var turn := 1.7
var follow_cam := true
var vname := ["Mașină", "Car"]
var arena
var driver
var speed := 0.0
var wheels: Array = []
var front: Array = []
var body_color := Color("ef4444")

func _ready() -> void:
	collision_layer = Game.L_BODY
	collision_mask = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(2.0, 1.2, 4.2)
	cs.shape = bs
	cs.position.y = 0.6
	add_child(cs)
	var B := CharacterBuilder
	B.box(self, Vector3(1.9, 0.7, 4.0), body_color, Vector3(0, 0.75, 0))
	B.box(self, Vector3(1.7, 0.6, 2.0), body_color.darkened(0.15), Vector3(0, 1.4, 0.3))
	B.box(self, Vector3(1.6, 0.45, 1.8), Color("93c5fd"), Vector3(0, 1.45, 0.3))
	B.box(self, Vector3(0.35, 0.18, 0.05), Color("fef08a"), Vector3(0.6, 0.85, -2.02), Vector3.ZERO, true)
	B.box(self, Vector3(0.35, 0.18, 0.05), Color("fef08a"), Vector3(-0.6, 0.85, -2.02), Vector3.ZERO, true)
	B.box(self, Vector3(0.35, 0.18, 0.05), Color("dc2626"), Vector3(0.6, 0.85, 2.02), Vector3.ZERO, true)
	B.box(self, Vector3(0.35, 0.18, 0.05), Color("dc2626"), Vector3(-0.6, 0.85, 2.02), Vector3.ZERO, true)
	for x in [-1.0, 1.0]:
		for z in [-1.3, 1.3]:
			var w := Node3D.new()
			w.position = Vector3(x, 0.4, z)
			add_child(w)
			B.cyl(w, 0.4, 0.3, Color("1f2937"), Vector3.ZERO, Vector3(0, 0, PI / 2))
			wheels.append(w)
			if z < 0.0:
				front.append(w)

func _physics_process(delta: float) -> void:
	var thr := 0.0
	var st := 0.0
	if driver != null:
		thr = Input.get_axis("back", "forward")
		st = Input.get_axis("right", "left")
	if thr != 0.0:
		speed = move_toward(speed, thr * max_speed * (1.0 if thr > 0.0 else 0.4), 14.0 * delta)
	else:
		speed = move_toward(speed, 0.0, 8.0 * delta)
	if driver != null and Input.is_action_pressed("jump"):
		speed = move_toward(speed, 0.0, 30.0 * delta)
	if arena.is_water_at(global_position + Vector3(0, 0.3, 0)):
		speed = move_toward(speed, 0.0, 25.0 * delta)
	if absf(speed) > 0.5:
		rotation.y += st * turn * delta * signf(speed) * clampf(absf(speed) / 8.0, 0.3, 1.0)
	var fwd := -global_basis.z
	velocity.x = fwd.x * speed
	velocity.z = fwd.z * speed
	if is_on_floor():
		velocity.y = 0.0
	else:
		velocity.y -= 24.0 * delta
	move_and_slide()
	if get_slide_collision_count() > 0 and absf(speed) > 4.0:
		speed *= 0.4
	for w in wheels:
		w.rotation.x -= speed * delta * 2.0
	for w in front:
		w.rotation.y = -st * 0.4
	if driver != null:
		driver.global_position = global_position + Vector3(0, 0.6, 0)
		if absf(speed) > 6.0:
			for c in get_tree().get_nodes_in_group("creature"):
				if c.alive and c.global_position.distance_to(global_position + fwd * 1.5) < 2.4:
					c.take_damage(absf(speed) * 4.0, driver)
