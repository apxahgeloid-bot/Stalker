extends Control
## КПК: вкладки карта / данные / обмен.

var tab: String = "map"

func switch(new_tab: String) -> void:
    tab = new_tab
    queue_redraw()
