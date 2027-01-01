data modify storage anpc:internal npc.pose set from storage anpc:internal npc.actions_copy[0].pose
data modify entity @e[tag=anpc, tag=npc, tag=current, limit=1] pose set from storage anpc:internal npc.pose

function anpc:internal/npc/component/components/hitbox/check
