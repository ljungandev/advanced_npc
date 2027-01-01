data modify entity @s start_interpolation set value 0
data modify entity @s interpolation_duration set value 2
data modify entity @s transformation.scale set value [0.8f, 0.8f, 0.8f]

scoreboard players operation @s anpc.api.npc_dialogue_player = @a[tag=anpc.current, limit=1] anpc.api.player_id

# Restart dialogues
execute unless data storage anpc:internal npc.dialogues_copy[0] run data modify storage anpc:internal npc.dialogues_copy set from storage anpc:internal npc.dialogues

# Store the whole conversation, used for the page counter
data modify storage anpc:internal npc.dialogue set from storage anpc:internal npc.dialogues_copy[0]

# Show text...
function anpc:internal/npc/component/components/dialogue_box/update_text
