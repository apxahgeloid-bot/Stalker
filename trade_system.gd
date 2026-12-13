extends Node
## Торговля: покупка по каталогу, продажа за половину, комиссия казны.

func sell_to_npc(npc: Node, item_id: String, count: int) -> bool:
    var price: int = int(npc.catalog.get(item_id, 0)) * count
    if price <= 0 or not GameState.remove_item(item_id, count):
        return false
    var payout: int = int(round(price * 0.5))
    GameState.add_income(payout)
    return true

func buy_from_npc(npc: Node, item_id: String, count: int) -> bool:
    var price: int = int(npc.catalog.get(item_id, 0)) * count
    if price <= 0 or GameState.money < price:
        return false
    GameState.money -= price
    GameState.add_item(item_id, count)
    return true
