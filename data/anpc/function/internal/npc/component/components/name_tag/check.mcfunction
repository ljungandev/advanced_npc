execute if function anpc:internal/npc/component/components/name_tag/is_required run return run function anpc:internal/npc/component/components/name_tag/update with storage anpc:internal npc
execute as @e[type=minecraft:text_display, tag=anpc, tag=component, tag=name_tag, tag=current, limit=1] at @s run function anpc:internal/npc/component/despawn
