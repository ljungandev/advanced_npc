execute if function anpc:internal/npc/component/components/dialogue_icon/is_required run return run function anpc:internal/npc/component/components/dialogue_icon/update with storage anpc:internal npc
execute as @e[type=minecraft:text_display, tag=anpc, tag=component, tag=dialogue_icon, tag=current, limit=1] at @s run function anpc:internal/npc/component/despawn
