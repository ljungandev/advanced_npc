execute unless data storage anpc:api config.rotation run data modify storage anpc:api config.rotation set value [0.0, 0.0]
execute unless data storage anpc:api config.no_ai run data modify storage anpc:api config.no_ai set value true 
execute unless data storage anpc:api config.movement_speed run data modify storage anpc:api config.movement_speed set value 0.7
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

function anpc:internal/spawn
