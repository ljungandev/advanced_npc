execute if function anpc:internal/npc/component/components/ai/is_required run return run function anpc:internal/npc/component/components/ai/update with storage anpc:internal npc
execute as @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] at @s run function anpc:internal/npc/component/despawn
