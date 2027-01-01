# Defaults, so volume and pitch are optional
data modify storage anpc:internal npc.dialogue_sound set value {volume: 1.0f, pitch: 1.0f}
data modify storage anpc:internal npc.dialogue_sound merge from storage anpc:internal npc.dialogues_copy[0][0].sound

function anpc:internal/npc/component/components/dialogue_box/play_sound_macro with storage anpc:internal npc.dialogue_sound
