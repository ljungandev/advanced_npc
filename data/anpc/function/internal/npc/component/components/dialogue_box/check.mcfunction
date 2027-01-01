execute if function anpc:internal/npc/component/components/dialogue_box/is_required run return run function anpc:internal/npc/component/components/dialogue_box/update with storage anpc:internal npc
execute as @e[type=minecraft:text_display, tag=anpc, tag=component, tag=dialogue_box, tag=current, limit=1] at @s run function anpc:internal/npc/component/despawn
