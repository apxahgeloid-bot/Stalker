extends Node3D
class_name BoarNPC
## Кабан: в покое пасётся, при провокации таранит.

func setup() -> void:
    actions = [
        {"name": "graze", "pre": {}, "eff": {"calm": 1}},
        {"name": "charge", "pre": {"provoked": 1}, "eff": {"ram": 1}},
    ]
    state = {"calm": 0, "provoked": 0, "ram": 0}
