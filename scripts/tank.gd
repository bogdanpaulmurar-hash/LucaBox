class_name Tank
extends Car
# Tanc: tunul urmareste mouse-ul, click trage.

var turret: Node3D
var barrel: Node3D
var cd := 0.0
const GUN := {"id": "tank", "name": ["Tun de tanc", "Tank cannon"], "dmg": 110.0, "rate": 0.5, "mag": 99, "reload": 0.1, "spread": 0.0, "pellets": 1, "range": 150.0, "kind": "rocket", "auto": false, "color": Color("57534e"), "len": 1.0, "sfx": "boom", "zoom": 1.0, "splash": 7.0}

func _ready() -> void:
	max_speed = 9.0
	turn = 0.9
	follow_cam = false
	vname = ["Tanc", "Tank"]
	collision_layer = Game.L_BODY
	collision_mask = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(3.0, 1.5, 5.6)
	cs.shape = bs
	cs.position.y = 0.75
	add_child(cs)
	var B := CharacterBuilder
	var green := Color("4d6b3a")
	B.box(self, Vector3(2.2, 0.9, 5.0), green, Vector3(0, 0.95, 0))
	for x in [-1.3, 1.3]:
		B.box(self, Vector3(0.7, 0.9, 5.6), Color("2b2f2a"), Vector3(x, 0.45, 0))
	turret = Node3D.new()
	turret.position = Vector3(0, 1.6, 0.2)
	add_child(turret)
	B.box(turret, Vector3(1.9, 0.8, 2.2), green.lightened(0.1), Vector3.ZERO)
	barrel = Node3D.new()
	barrel.position = Vector3(0, 0.1, -1.0)
	turret.add_child(barrel)
	B.cyl(barrel, 0.14, 3.0, Color("3f3f46"), Vector3(0, 0, -1.5), Vector3(PI / 2, 0, 0))
	_add_marker(2.4)

func drive_input(pl: Player, delta: float) -> void:
	cd = maxf(0.0, cd - delta)
	turret.rotation.y = lerp_angle(turret.rotation.y, pl.yaw - rotation.y, minf(1.0, delta * 6.0))
	barrel.rotation.x = clampf(pl.pitch, -0.2, 0.6)
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("fire") and cd <= 0.0:
		cd = 2.0
		var d := -pl.cam.global_basis.z
		var origin := global_position + Vector3(0, 2.2, 0) + d * 4.5
		arena.shoot(pl, GUN, origin, d)
