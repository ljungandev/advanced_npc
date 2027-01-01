tag @s add current
execute as @e[tag=anpc, tag=component] if score @s anpc.api.npc_id = @e[type=minecraft:mannequin, tag=anpc, tag=npc, tag=current, limit=1] anpc.api.npc_id run tag @s add current
execute store result storage anpc:internal npc.id int 1 run scoreboard players get @s anpc.api.npc_id
scoreboard players operation #npc_id anpc.internal = @s anpc.api.npc_id

function anpc:internal/npc/data/load with storage anpc:internal npc

data modify storage anpc:internal pending.command set from storage anpc:internal npc.on_player_interact

execute on passengers if entity @s[tag=dialogue_box] at @s run function anpc:internal/npc/component/components/dialogue_box/on_interact

function anpc:internal/npc/data/save with storage anpc:internal npc
function anpc:internal/npc/data/reset

tag @e[tag=anpc, tag=current] remove current

function anpc:internal/pending/run
