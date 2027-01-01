# Another NPC's box: swap its data in, end it, then swap the clicked NPC back
function anpc:internal/npc/data/save with storage anpc:internal npc
function anpc:internal/npc/data/reset
execute store result storage anpc:internal npc.id int 1 run scoreboard players get @s anpc.api.npc_id
function anpc:internal/npc/data/load with storage anpc:internal npc

function anpc:internal/npc/component/components/dialogue_box/end

function anpc:internal/npc/data/save with storage anpc:internal npc
function anpc:internal/npc/data/reset
execute store result storage anpc:internal npc.id int 1 run scoreboard players get #npc_id anpc.internal
function anpc:internal/npc/data/load with storage anpc:internal npc
