execute unless entity @s[type=minecraft:mannequin, tag=anpc, tag=npc] run return fail
execute if score #feedback anpc.api matches 1 run tellraw @a[tag=anpc.current, limit=1] ["", { text: "[ANPC] ", color: "dark_aqua" }, { translate: "Despawned NPC %s", with: [{ score: { name: "@s", objective: "anpc.api.npc_id" } }] }]
function anpc:internal/npc/despawn
return 1
