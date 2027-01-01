# Required if display name exists 
execute store result score #npc_display_name anpc.internal run data get storage anpc:internal npc.display_name
execute unless score #npc_display_name anpc.internal matches 0 run return 1

return fail
