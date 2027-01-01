execute store result score #should_show_name_tag anpc.internal run function anpc:internal/npc/component/components/name_tag/should_show with storage anpc:internal npc
execute store result score #should_hide_name_tag anpc.internal run function anpc:internal/npc/component/components/name_tag/should_hide with storage anpc:internal npc

execute if score #should_show_name_tag anpc.internal matches 1 run return run function anpc:internal/npc/component/components/name_tag/show
execute if score #should_hide_name_tag anpc.internal matches 1 run return run function anpc:internal/npc/component/components/name_tag/hide
