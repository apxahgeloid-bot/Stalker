extends Node
## Глобальное состояние игры: деньги, казна, инвентарь, сектор.

signal money_changed(total: int, treasury: int)

var money: int = 4000
var treasury: int = 0
var inventory: Dictionary = {}
var current_sector: String = "R01"

func add_income(amount: int) -> void:
    var tax: int = Economy.apply_tax(amount)
    money += amount - tax
    treasury += tax
    money_changed.emit(money, treasury)

func add_item(id: String, count: int = 1) -> void:
    inventory[id] = int(inventory.get(id, 0)) + count

func remove_item(id: String, count: int = 1) -> bool:
    if int(inventory.get(id, 0)) < count:
        return false
    inventory[id] = int(inventory[id]) - count
    if inventory[id] == 0:
        inventory.erase(id)
    return true

func save_data() -> Dictionary:
    return {"money": money, "treasury": treasury, "inventory": inventory, "sector": current_sector}

func load_data(d: Dictionary) -> void:
    money = int(d.get("money", 4000))
    treasury = int(d.get("treasury", 0))
    inventory = d.get("inventory", {})
    current_sector = str(d.get("sector", "R01"))
