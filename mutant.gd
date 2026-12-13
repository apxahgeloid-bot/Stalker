extends Node3D
class_name MutantNPC
## Мутант: рык -> атака.

func setup() -> void:
    actions = [
        {"name": "roar", "pre": {}, "eff": {"scary": 1}},
        {"name": "attack", "pre": {"scary": 1}, "eff": {"hit": 1}},
    ]
    state = {"scary": 0, "hit": 0}
