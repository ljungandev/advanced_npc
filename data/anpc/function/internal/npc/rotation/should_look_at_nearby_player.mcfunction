$execute unless entity @a[distance=..$(face_nearby_player_distance)] run return fail

execute store result score #npc_face_nearby_player anpc.internal run data get storage anpc:internal npc.face_nearby_player
execute if score #npc_face_nearby_player anpc.internal matches 0 run return fail

execute as @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] at @s if function anpc:internal/npc/component/components/ai/is_moving run return fail

return 1
