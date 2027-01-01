# Required if dialogue exists
execute if data storage anpc:internal npc.dialogues[0] run return 1

# Required if on player interact exists
execute store result score #npc_on_player_interact anpc.internal run data get storage anpc:internal npc.on_player_interact
execute unless score #npc_on_player_interact anpc.internal matches 0 run return 1

return fail
