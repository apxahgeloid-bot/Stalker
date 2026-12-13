extends Control
## Круглая карта: секторы вокруг игрока.

const VIEW_RADIUS: float = 96.0

func _draw() -> void:
    draw_circle(Vector2.ZERO, VIEW_RADIUS, Color(0.08, 0.1, 0.08))
    draw_arc(Vector2.ZERO, VIEW_RADIUS, 0.0, TAU, 48, Color(0.4, 0.5, 0.3), 2.0)
    draw_circle(Vector2.ZERO, 3.0, Color(0.9, 0.85, 0.4))
