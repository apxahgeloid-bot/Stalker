extends Control
## Тач-джойстик: базовая точка + подвижная ручка.

var touch_index: int = -1
var center: Vector2 = Vector2.ZERO
var output: Vector2 = Vector2.ZERO
const RADIUS: float = 64.0

func _gui_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed:
            touch_index = event.index
            center = event.position
        else:
            touch_index = -1
            output = Vector2.ZERO
    elif event is InputEventScreenDrag and event.index == touch_index:
        var d: Vector2 = (event.position - center).limit_length(RADIUS)
        output = d / RADIUS
        var player: Node = get_tree().get_first_node_in_group("player")
        if player:
            player.joystick_vector = output
