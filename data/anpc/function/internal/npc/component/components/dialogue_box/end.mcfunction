data modify entity @s start_interpolation set value 0
data modify entity @s interpolation_duration set value 4
data modify entity @s transformation.scale set value [0.0f, 0.0f, 0.0f]

scoreboard players reset @s anpc.api.npc_dialogue_player
scoreboard players reset @s anpc.api.npc_dialogue_duration

function anpc:internal/npc/component/components/dialogue_box/stop_sound

data remove storage anpc:internal npc.dialogues_copy[0]
data remove storage anpc:internal npc.dialogue
