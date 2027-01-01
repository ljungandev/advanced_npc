execute on passengers if score @s[tag=dialogue_box] anpc.api.npc_dialogue_duration matches -1 run return fail
execute on passengers if score @s[tag=dialogue_box] anpc.api.npc_dialogue_duration matches 1.. run return fail
execute unless data storage anpc:internal npc.actions[0] run return fail
execute if score @s anpc.api.npc_action_duration matches -1 run return fail
execute if score @s anpc.api.npc_action_duration matches 1.. run return fail
execute if data entity @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] wander_target run return fail

return 1
