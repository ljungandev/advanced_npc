execute as @a[tag=!anpc.current] if score @e[type=minecraft:text_display, tag=anpc, tag=component, tag=dialogue_box, tag=current, limit=1] anpc.api.npc_dialogue_player = @s anpc.api.player_id run return fail
return 1
