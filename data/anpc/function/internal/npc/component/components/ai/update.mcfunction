# TODO: Fix this
execute as @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] run data modify entity @s Rotation set from storage anpc:internal npc.rotation
execute as @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] run data modify entity @s NoAI set from storage anpc:internal npc.no_ai
execute as @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] run return run data modify entity @s attributes[{ id: "minecraft:movement_speed" }].base set from storage anpc:internal npc.movement_speed

$summon minecraft:wandering_trader ~ ~ ~ {\
    Team: "anpc.npc_component",\
    Tags: ["anpc", "component", "ai", "current"],\
    Silent: true,\
    Invulnerable: true,\
    Rotation: $(rotation),\
    NoAI: $(no_ai),\
    Offers: { Recipes: [] },\
    active_effects: [{ id: "minecraft:invisibility", duration: -1, show_particles: false }],\
    attributes: [\
        {\
            id: "minecraft:scale",\
            base: 0.2,\
        },\
        {\
            id: "minecraft:movement_speed",\
            base: $(movement_speed),\
        },\
    ],\
}

execute store result score @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] anpc.api.npc_id run data get storage anpc:internal npc.id
