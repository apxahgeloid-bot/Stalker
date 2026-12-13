extends Node
## Крафт: рецепты из data/crafting.json.

var recipes: Dictionary = {}

func load_recipes(d: Dictionary) -> void:
    recipes = d

func craft(recipe_id: String) -> Variant:
    var r: Dictionary = recipes.get(recipe_id)
    if r == null:
        return null
    for item in r["in"].keys():
        if not GameState.remove_item(item, int(r["in"][item])):
            return null
    for item in r["out"].keys():
        GameState.add_item(item, int(r["out"][item]))
    return r["out"]
