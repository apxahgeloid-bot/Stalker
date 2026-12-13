extends Node
## Экономика: комиссия казны 5% со всех платежей.

const TAX_RATE: float = 0.05

func apply_tax(amount: int) -> int:
    return int(round(amount * TAX_RATE))

func price_with_markup(base: int) -> int:
    return int(round(base * (1.0 + TAX_RATE)))

func convert_currency(from_cc: float, rate: float) -> int:
    return int(round(from_cc * rate))
