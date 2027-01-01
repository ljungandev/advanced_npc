scoreboard players operation #npc_id anpc.internal = @s anpc.api.npc_id
execute store result storage anpc:internal npc.id int 1 run scoreboard players get @s anpc.api.npc_id
execute as @e[tag=anpc, tag=component] if score @s anpc.api.npc_id = #npc_id anpc.internal run function anpc:internal/npc/component/despawn

function anpc:internal/npc/data/clear with storage anpc:internal npc

execute at @s run tp @s ~ -512 ~
kill @s
