extends Node3D
## Генерация мира: земля, небо, солнце, секторы, деревья, дороги.

const WORLD_SIZE: float = 200.0

func build() -> void:
    var ground := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(WORLD_SIZE, WORLD_SIZE)
    ground.mesh = plane
    ground.material_override = _ground_material()
    ground.name = "Ground"
    add_child(ground)

func _ground_material() -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    var tex: Texture2D = load("res://textures/ground.png")
    if tex:
        m.albedo_texture = tex
    else:
        m.albedo_color = Color(0.35, 0.32, 0.22)
    return m
