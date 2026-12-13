extends Node
## Стриминг секторов: держим активными ячейки в радиусе RADIUS.

const RADIUS: int = 2
var active_cells: Array = []

func update_cells(sector_size: int, player_cell: Vector2i) -> Array:
    active_cells.clear()
    for dx in range(-RADIUS, RADIUS + 1):
        for dy in range(-RADIUS, RADIUS + 1):
            active_cells.append(Vector2i(player_cell.x + dx, player_cell.y + dy))
    return active_cells
