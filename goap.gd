extends Node
## GOAP-планировщик: BFS по состояниям мира, предел глубины против зависания.
## Семантика plan(): null — цель недостижима (тупик), [] — цель уже достигнута.

const MAX_DEPTH: int = 8

class Goal:
    var name: String
    var effects: Dictionary
    func _init(n: String, e: Dictionary) -> void:
        name = n
        effects = e

func plan(start: Dictionary, goal: Dictionary, actions: Array) -> Variant:
    var key := func(s: Dictionary) -> String:
        var parts: Array = []
        for k in s.keys():
            parts.append(str(k, "=", s[k]))
        parts.sort()
        return ",".join(parts)
    var start_key: String = key.call(start)
    var target: Dictionary = {}
    for gk in goal.keys():
        if not start.has(gk) or start[gk] != goal[gk]:
            target[gk] = goal[gk]
    if target.is_empty():
        return []
    var queue: Array = [[start_key]]
    var visited := {start_key: start}
    var depth := 0
    while not queue.is_empty():
        if depth >= MAX_DEPTH:
            return null
        var path: Array = queue.pop_front()
        var state: Dictionary = visited[path[path.size() - 1]]
        for a in actions:
            var ok := true
            for pre in a["pre"].keys():
                if state.get(pre, 0) < int(a["pre"][pre]):
                    ok = false
                    break
            if not ok:
                continue
            var ns: Dictionary = state.duplicate()
            for ek in a["eff"].keys():
                ns[ek] = int(ns.get(ek, 0)) + int(a["eff"][ek])
            var nk: String = key.call(ns)
            if visited.has(nk):
                continue
            visited[nk] = ns
            var np: Array = path.duplicate()
            np.append(a["name"])
            var done := true
            for gk in target.keys():
                if ns.get(gk, 0) < int(target[gk]):
                    done = false
                    break
            if done:
                return np.slice(1)
            queue.append(np)
        depth += 1
    return null
