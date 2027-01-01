execute if entity @s[tag=ai] run function anpc:internal/npc/component/components/ai/tick
execute if entity @s[tag=dialogue_box] run function anpc:internal/npc/component/components/dialogue_box/tick with storage anpc:internal npc
execute if entity @s[tag=dialogue_icon] run function anpc:internal/npc/component/components/dialogue_icon/tick
execute if entity @s[tag=hitbox] run function anpc:internal/npc/component/components/hitbox/tick
execute if entity @s[tag=name_tag] run function anpc:internal/npc/component/components/name_tag/tick
