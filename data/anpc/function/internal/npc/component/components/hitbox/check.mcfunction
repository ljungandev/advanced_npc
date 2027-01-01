execute if function anpc:internal/npc/component/components/hitbox/is_required run return run function anpc:internal/npc/component/components/hitbox/update with storage anpc:internal npc
execute as @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=current, limit=2] at @s run function anpc:internal/npc/component/despawn
