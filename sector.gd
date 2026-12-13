extends Node3D
class_name Sector
## Сектор: постройки, деревья, НПС.

var sector_id: String = ""
func setup(id: String) -> void:
    sector_id = id
    name = "Sector_" + id
