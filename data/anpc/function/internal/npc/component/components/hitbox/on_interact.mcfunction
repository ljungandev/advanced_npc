execute if score @s anpc.api.npc_interact_cooldown matches 1.. run return fail

execute on vehicle at @s run function anpc:internal/npc/on_interact

scoreboard players set @s anpc.api.npc_interact_cooldown 10
