extends Node
## Таблица лута: вероятности в процентах, сумма = 100.

var table: Dictionary = {}

func load_table(d: Dictionary) -> void:
    table = d["table"]

func roll(rng: RandomNumberGenerator) -> String:
    var t := rng.randi_range(1, 100)
    var acc := 0
    for item in table.keys():
        acc += int(table[item])
        if t <= acc:
            return item
    return table.keys().back()
