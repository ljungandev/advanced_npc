$data modify storage anpc:internal npc.$(id).movement_speed set from storage anpc:internal npc.movement_speed
$data modify storage anpc:internal npc.$(id).no_ai set from storage anpc:internal npc.no_ai
$data modify storage anpc:internal npc.$(id).rotation set from storage anpc:internal npc.rotation
$data modify storage anpc:internal npc.$(id).display_name set from storage anpc:internal npc.display_name
$data modify storage anpc:internal npc.$(id).pose set from storage anpc:internal npc.pose
$data modify storage anpc:internal npc.$(id).face_nearby_player set from storage anpc:internal npc.face_nearby_player
$data modify storage anpc:internal npc.$(id).on_player_interact set from storage anpc:internal npc.on_player_interact
$data modify storage anpc:internal npc.$(id).actions set from storage anpc:internal npc.actions
$data modify storage anpc:internal npc.$(id).actions_copy set from storage anpc:internal npc.actions_copy
$data modify storage anpc:internal npc.$(id).dialogues set from storage anpc:internal npc.dialogues
$data modify storage anpc:internal npc.$(id).name_tag_distance set from storage anpc:internal npc.name_tag_distance
$data modify storage anpc:internal npc.$(id).dialogue_box_distance set from storage anpc:internal npc.dialogue_box_distance
$data modify storage anpc:internal npc.$(id).dialogue_icon_distance set from storage anpc:internal npc.dialogue_icon_distance
$data modify storage anpc:internal npc.$(id).face_nearby_player_distance set from storage anpc:internal npc.face_nearby_player_distance
$data remove storage anpc:internal npc.$(id).dialogues_copy
$data remove storage anpc:internal npc.$(id).dialogue
$data remove storage anpc:internal npc.$(id).dialogue_sound
$data modify storage anpc:internal npc.$(id).dialogues_copy set from storage anpc:internal npc.dialogues_copy
$data modify storage anpc:internal npc.$(id).dialogue set from storage anpc:internal npc.dialogue
$data modify storage anpc:internal npc.$(id).dialogue_sound set from storage anpc:internal npc.dialogue_sound