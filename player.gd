extends CharacterBody3D
## Игрок: тач-движение через джойстик, камера сверху-сзади.

const SPEED: float = 4.0
var joystick_vector: Vector2 = Vector2.ZERO

func _physics_process(delta: float) -> void:
    var dir: Vector3 = Vector3(joystick_vector.x, 0, joystick_vector.y)
    if dir.length() > 0.1:
        velocity = dir.normalized() * SPEED
        move_and_slide()
