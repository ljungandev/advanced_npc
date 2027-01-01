execute if function anpc:internal/npc/action/should_update run function anpc:internal/npc/action/update
execute if score @s anpc.api.npc_action_duration matches 1.. run scoreboard players remove @s anpc.api.npc_action_duration 1
