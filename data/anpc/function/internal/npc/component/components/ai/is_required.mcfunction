# Not required is AI is disabled
execute store result score #npc_no_ai anpc.internal run data get storage anpc:internal npc.no_ai
execute if score #npc_no_ai anpc.internal matches 1 run return fail

return 1
