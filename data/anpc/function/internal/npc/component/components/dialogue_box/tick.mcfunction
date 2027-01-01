$execute if score @s anpc.api.npc_dialogue_duration matches -1.. on vehicle at @s unless entity @a[tag=anpc.current, distance=..$(dialogue_box_distance)] on passengers if entity @s[tag=dialogue_box] run function anpc:internal/npc/component/components/dialogue_box/end

execute if score @s anpc.api.npc_dialogue_duration matches 0 run function anpc:internal/npc/component/components/dialogue_box/continue
execute if score @s anpc.api.npc_dialogue_duration matches 1.. run scoreboard players remove @s anpc.api.npc_dialogue_duration 1
