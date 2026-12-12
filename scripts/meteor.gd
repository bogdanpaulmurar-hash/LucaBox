class_name Meteor
extends CharacterBody3D
# Meteorit in spatiu: il spargi cu racheta (click) si primesti roci spatiale.

var arena
var hp := 50.0
var alive := true
var drift := Vector3.ZERO
var spin := Vector3.ZERO
var radius := 3.0

func _ready() -> void:
	add_to_group("creature")
	collision_layer = Game.L_BODY
	collision_mask = 0
	radius = randf_range(2.5, 5.0)
	drift = Vector3(randf_range(-1, 1), randf_range(-0.3, 0.3), randf_range(-1, 1)).normalized() * randf_range(2.0, 6.0)
	spin = Vector3(randf_range(-1, 1), randf_range(-1, 1), randf_range(-1, 1)) * 0.6
	var cs := CollisionShape3D.new()
	var ss := SphereShape3D.new()
	ss.radius = radius
	cs.shape = ss
	add_child(cs)
	var ast = load("res://assets/space/asteroid.glb")
	if ast != null:
		var an: Node3D = ast.instantiate()
		an.scale = Vector3.ONE * (radius * 2.0 / CharacterBuilder.model_height(an))
		add_child(an)
		return
	var B := CharacterBuilder
	var rock := Color(0.42, 0.4, 0.38).lerp(Color("78716c"), randf())
	B.sphere(self, radius, rock, Vector3.ZERO, Vector3(1.0, 0.85, 0.95))
	for i in 5:
		var d := Vector3(randf_range(-1, 1), randf_range(-1, 1), randf_range(-1, 1)).normalized()
		B.sphere(self, radius * randf_range(0.3, 0.5), rock.darkened(randf_range(0.0, 0.25)), d * radius * 0.7)

func _process(delta: float) -> void:
	if not alive:
		return
	global_position += drift * delta
	rotation += spin * delta

func take_damage(amount: float, attacker, _head := false, _slow := false) -> void:
	if not alive:
		return
	hp -= amount
	if hp <= 0.0:
		alive = false
		collision_layer = 0
		arena.spawn_pickup("space_rock", 1 + randi() % 3, global_position)
		arena.stat("meteor")
		arena._explode(global_position, radius * 1.2, 0.0, attacker if attacker != null else arena.player)
		queue_free()
