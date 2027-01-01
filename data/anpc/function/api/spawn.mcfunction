execute unless data storage anpc:api config.rotation run data modify storage anpc:api config.rotation set value [0.0, 0.0]
execute unless data storage anpc:api config.no_ai run data modify storage anpc:api config.no_ai set value true 
execute unless data storage anpc:api config.movement_speed run data modify storage anpc:api config.movement_speed set value 0.9
execute unless data storage anpc:api config.glowing run data modify storage anpc:api config.glowing set value false
execute unless data storage anpc:api config.profile run data modify storage anpc:api config.profile set value {}
execute unless data storage anpc:api config.hidden_layers run data modify storage anpc:api config.hidden_layers set value []
execute unless data storage anpc:api config.main_hand run data modify storage anpc:api config.main_hand set value "right"
execute unless data storage anpc:api config.pose run data modify storage anpc:api config.pose set value "standing"
execute unless data storage anpc:api config.equipment run data modify storage anpc:api config.equipment set value {}
execute unless data storage anpc:api config.display_name run data modify storage anpc:api config.display_name set value {}
execute unless data storage anpc:api config.face_nearby_player run data modify storage anpc:api config.face_nearby_player set value false
execute unless data storage anpc:api config.on_player_interact run data modify storage anpc:api config.on_player_interact set value ""
execute unless data storage anpc:api config.actions run data modify storage anpc:api config.actions set value []
execute unless data storage anpc:api config.dialogues run data modify storage anpc:api config.dialogues set value []
execute unless data storage anpc:api config.name_tag_distance run data modify storage anpc:api config.name_tag_distance set value 30
execute unless data storage anpc:api config.dialogue_box_distance run data modify storage anpc:api config.dialogue_box_distance set value 30
execute unless data storage anpc:api config.dialogue_icon_distance run data modify storage anpc:api config.dialogue_icon_distance set value 15
execute unless data storage anpc:api config.face_nearby_player_distance run data modify storage anpc:api config.face_nearby_player_distance set value 10

execute store result storage anpc:internal npc.id int 1 run scoreboard players add #current anpc.api.npc_id 1
data modify storage anpc:internal npc.rotation set from storage anpc:api config.rotation
data modify storage anpc:internal npc.no_ai set from storage anpc:api config.no_ai
data modify storage anpc:internal npc.movement_speed set from storage anpc:api config.movement_speed
data modify storage anpc:internal npc.glowing set from storage anpc:api config.glowing
data modify storage anpc:internal npc.profile set from storage anpc:api config.profile
data modify storage anpc:internal npc.hidden_layers set from storage anpc:api config.hidden_layers
data modify storage anpc:internal npc.main_hand set from storage anpc:api config.main_hand
data modify storage anpc:internal npc.pose set from storage anpc:api config.pose
data modify storage anpc:internal npc.equipment set from storage anpc:api config.equipment
data modify storage anpc:internal npc.display_name set from storage anpc:api config.display_name
data modify storage anpc:internal npc.face_nearby_player set from storage anpc:api config.face_nearby_player
data modify storage anpc:internal npc.on_player_interact set from storage anpc:api config.on_player_interact
data modify storage anpc:internal npc.actions set from storage anpc:api config.actions
data modify storage anpc:internal npc.dialogues set from storage anpc:api config.dialogues
data modify storage anpc:internal npc.name_tag_distance set from storage anpc:api config.name_tag_distance
data modify storage anpc:internal npc.dialogue_box_distance set from storage anpc:api config.dialogue_box_distance
data modify storage anpc:internal npc.dialogue_icon_distance set from storage anpc:api config.dialogue_icon_distance
data modify storage anpc:internal npc.face_nearby_player_distance set from storage anpc:api config.face_nearby_player_distance

function anpc:internal/npc/spawn with storage anpc:internal npc

execute if score #feedback anpc.api matches 1 run tellraw @s ["", { text: "[ANPC] ", color: "dark_aqua" }, { translate: "Spawned NPC %s", with: [{ score: { name: "#current", objective: "anpc.api.npc_id" } }] }]
