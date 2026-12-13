extends Node3D
class_name StalkerNPC
## НПС-сталкер: собирает дрова, разводит костёр.

func setup() -> void:
    actions = [
        {"name": "gather_wood", "pre": {}, "eff": {"wood": 1}},
        {"name": "make_fire", "pre": {"wood": 2}, "eff": {"fire": 1}},
    ]
    state = {"wood": 0, "fire": 0}
