execute if entity @s[type=minecraft:player] run tag @s add anpc.current
execute as @n[type=minecraft:mannequin, tag=anpc, tag=npc] run function anpc:api/despawn
tag @s[tag=anpc.current] remove anpc.current
