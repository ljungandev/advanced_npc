tag @s add current
execute as @e[tag=anpc, tag=component] if score @s anpc.api.npc_id = @e[type=minecraft:mannequin, tag=anpc, tag=npc, tag=current, limit=1] anpc.api.npc_id run tag @s add current
execute store result storage anpc:internal npc.id int 1 run scoreboard players get @s anpc.api.npc_id
scoreboard players operation #npc_id anpc.internal = @s anpc.api.npc_id

function anpc:internal/npc/data/load with storage anpc:internal npc

execute store result score #npc_dialogue_player anpc.internal on passengers if entity @s[tag=dialogue_box] run scoreboard players get @s anpc.api.npc_dialogue_player
execute as @a if score @s anpc.api.player_id = #npc_dialogue_player anpc.internal run tag @s add anpc.current

function anpc:internal/npc/action/tick

execute as @e[tag=anpc, tag=component, tag=current] at @s run function anpc:internal/npc/component/tick

execute anchored eyes unless function anpc:internal/npc/rotation/look_at_player run function anpc:internal/npc/rotation/look_normal

function anpc:internal/npc/data/save with storage anpc:internal npc
function anpc:internal/npc/data/reset

tag @a[tag=anpc.current] remove anpc.current
tag @e[tag=anpc, tag=current] remove current

function anpc:internal/pending/run
