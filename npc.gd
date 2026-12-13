extends Node3D
class_name NPC
## Базовый НПС: GOAP-план каждые THINK_INTERVAL секунд.

const THINK_INTERVAL: float = 2.0
var state: Dictionary = {}
var actions: Array = []
var catalog: Dictionary = {}
var plan: Array = []
var plan_step: int = 0

func think(goal: Dictionary) -> void:
    var p: Variant = GoalPlanner.plan(state, goal, actions)
    if p != null:
        plan = p
        plan_step = 0

func step_plan() -> void:
    if plan_step < plan.size():
        plan_step += 1
