extends Node
## Гараж: покупка полного комплекта ТС, дедовский верстак (+20% к цене).

const PART_PRICES := {"wheel": 5800, "engine": 12000, "frame": 8000, "tank": 3000}
const WORKSHOP_MARKUP: float = 0.2

const WHEEL_COUNT: int = 4

func full_set_price() -> int:
    return WHEEL_COUNT * int(PART_PRICES["wheel"]) + int(PART_PRICES["engine"]) + int(PART_PRICES["frame"]) + int(PART_PRICES["tank"])

func set_with_workshop() -> int:
    return int(round(full_set_price() * (1.0 + WORKSHOP_MARKUP)))

func try_buy_set(parts: Dictionary) -> Variant:
    for p in PART_PRICES.keys():
        if int(parts.get(p, 0)) != 1:
            return null
    var cost: int = full_set_price()
    if GameState.money < cost:
        return null
    GameState.money -= cost
    return cost
