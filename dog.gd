extends Node3D
class_name DogNPC
## Пёс: вой -> погоня -> укус.

func setup() -> void:
    actions = [
        {"name": "howl", "pre": {}, "eff": {"alert": 1}},
        {"name": "chase", "pre": {"alert": 1}, "eff": {"close": 1}},
        {"name": "bite", "pre": {"close": 1}, "eff": {"bite": 1}},
    ]
    state = {"alert": 0, "close": 0, "bite": 0}
