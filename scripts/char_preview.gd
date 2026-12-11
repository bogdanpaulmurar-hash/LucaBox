class_name CharPreview
extends SubViewportContainer
# Previzualizare 3D a personajului.

var pivot: Node3D
var model: Node3D
var spin := true

func _ready() -> void:
	stretch = true
	var vp := SubViewport.new()
	vp.own_world_3d = true
	vp.transparent_bg = true
	vp.msaa_3d = Viewport.MSAA_4X
	add_child(vp)
	var cam := Camera3D.new()
	cam.position = Vector3(0, 1.0, 4.6)
	cam.fov = 38
	vp.add_child(cam)
	var l := DirectionalLight3D.new()
	l.rotation_degrees = Vector3(-30, 25, 0)
	l.light_energy = 1.2
	vp.add_child(l)
	var env := Environment.new()
	env.background_mode = Environment.BG_CLEAR_COLOR
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.8, 0.85, 1.0)
	env.ambient_light_energy = 0.6
	var we := WorldEnvironment.new()
	we.environment = env
	vp.add_child(we)
	pivot = Node3D.new()
	vp.add_child(pivot)
	refresh()

func refresh() -> void:
	if model:
		model.queue_free()
	model = CharacterBuilder.build(Game.look)
	pivot.add_child(model)
	CharacterBuilder.attach_weapon(model, Weapons.LIST[2])
	model.get_node("ArmL").rotation.x = 0.0
	model.get_node("ArmR").rotation.x = 0.3

func _process(delta: float) -> void:
	if spin and pivot:
		pivot.rotation.y += delta * 0.8
