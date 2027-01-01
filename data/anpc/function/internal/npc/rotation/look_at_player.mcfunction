execute if function anpc:internal/npc/rotation/should_look_at_dialogue_player run return run function anpc:internal/npc/rotation/look_at_dialogue_player
execute store result score #should_look_at_nearby_player anpc.internal run function anpc:internal/npc/rotation/should_look_at_nearby_player with storage anpc:internal npc
execute if score #should_look_at_nearby_player anpc.internal matches 1 run return run function anpc:internal/npc/rotation/look_at_nearby_player
return fail
