execute unless function anpc:internal/npc/component/components/dialogue_box/is_allowed_player run return fail

# End current dialogue
execute as @e[type=minecraft:text_display, tag=anpc, tag=component, tag=dialogue_box, tag=!current] if score @s anpc.api.npc_dialogue_player = @a[tag=anpc.current, limit=1] anpc.api.player_id run function anpc:internal/npc/component/components/dialogue_box/end_other

# No active dialogue
execute unless score @s anpc.api.npc_dialogue_duration matches -1.. run return run function anpc:internal/npc/component/components/dialogue_box/start

# Contine dialogue
execute if score @s anpc.api.npc_dialogue_duration matches ..0 run function anpc:internal/npc/component/components/dialogue_box/continue
