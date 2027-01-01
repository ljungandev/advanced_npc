execute store result score #should_show_dialogue_icon anpc.internal run function anpc:internal/npc/component/components/dialogue_icon/should_show with storage anpc:internal npc
execute store result score #should_hide_dialogue_icon anpc.internal run function anpc:internal/npc/component/components/dialogue_icon/should_hide with storage anpc:internal npc

execute if score #should_show_dialogue_icon anpc.internal matches 1 run return run function anpc:internal/npc/component/components/dialogue_icon/show
execute if score #should_hide_dialogue_icon anpc.internal matches 1 run return run function anpc:internal/npc/component/components/dialogue_icon/hide
