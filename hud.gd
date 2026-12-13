extends CanvasLayer
## HUD: деньги, казна, кнопки ОГОНЬ/РЮКЗАК/КПК/КАРТА.

@onready var money_label: Label = $MoneyLabel
@onready var treasury_label: Label = $TreasuryLabel

func _ready() -> void:
    GameState.money_changed.connect(_on_money)
    _on_money(GameState.money, GameState.treasury)

func _on_money(total: int, treasury: int) -> void:
    money_label.text = "Деньги: %d Р" % total
    treasury_label.text = "Казна: %d Р" % treasury
