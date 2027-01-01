execute unless entity @s[tag=disabled_movement] run return fail
execute if score @e[tag=anpc, tag=component, tag=dialogue_box, tag=current, limit=1] anpc.api.npc_dialogue_duration matches -1.. run return fail

return 1
