$summon minecraft:mannequin ~ ~ ~ {\
    Team: "anpc.npc",\
    Tags: ["anpc", "npc", "current"],\
    Invulnerable: true,\
    immovable: true,\
    CustomName: $(display_name),\
    CustomNameVisible: false,\
    Rotation: $(rotation),\
    Glowing: $(glowing),\
    profile: $(profile),\
    hidden_layers: $(hidden_layers),\
    main_hand: $(main_hand),\
    pose: $(pose),\
    equipment: $(equipment),\
}

function anpc:internal/npc/component/components/ai/check
function anpc:internal/npc/component/components/dialogue_box/check
function anpc:internal/npc/component/components/dialogue_icon/check
function anpc:internal/npc/component/components/hitbox/check
function anpc:internal/npc/component/components/name_tag/check

execute store result score @e[type=minecraft:mannequin, tag=anpc, tag=npc, tag=current, limit=1] anpc.api.npc_id run data get storage anpc:internal npc.id

function anpc:internal/npc/data/save with storage anpc:internal npc
function anpc:internal/npc/data/reset

tag @e[tag=anpc, tag=current] remove current
