extends Node
## Стройка: размещение построек на купленных участках.

func can_place(plot: Dictionary, kind: String) -> bool:
    return bool(plot.get("owned", false)) and not bool(plot.get("built", {}).get(kind, false))

func place(plot: Dictionary, kind: String, cost: int) -> Variant:
    if not can_place(plot, kind):
        return null
    if GameState.money < cost:
        return null
    GameState.money -= cost
    plot["built"][kind] = true
    return plot
