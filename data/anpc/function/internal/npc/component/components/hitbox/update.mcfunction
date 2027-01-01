execute unless entity @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=lower, tag=current, limit=1] run summon minecraft:interaction ~ ~ ~ {\
    Team: "anpc.npc_component",\
    Tags: ["anpc", "component", "hitbox", "lower", "current"],\
    height: -1.82d,\
    width: 0.6001d,\
    response: false,\
}

execute unless entity @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=upper, tag=current, limit=1] run summon minecraft:interaction ~ ~ ~ {\
    Team: "anpc.npc_component",\
    Tags: ["anpc", "component", "hitbox", "upper", "current"],\
    height: 0.02d,\
    width: 0.6001d,\
    response: false,\
}

data modify storage anpc:internal temp.pose set value "standing"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.pose set from storage anpc:internal npc.pose
execute if score #success anpc.internal matches 0 as @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=current, limit=2] at @s run function anpc:internal/npc/component/components/hitbox/pose/on_standing

data modify storage anpc:internal temp.pose set value "crouching"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.pose set from storage anpc:internal npc.pose
execute if score #success anpc.internal matches 0 as @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=current, limit=2] at @s run function anpc:internal/npc/component/components/hitbox/pose/on_crouching

data modify storage anpc:internal temp.pose set value "swimming"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.pose set from storage anpc:internal npc.pose
execute if score #success anpc.internal matches 0 as @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=current, limit=2] at @s run function anpc:internal/npc/component/components/hitbox/pose/on_swimming

data modify storage anpc:internal temp.pose set value "fall_flying"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.pose set from storage anpc:internal npc.pose
execute if score #success anpc.internal matches 0 as @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=current, limit=2] at @s run function anpc:internal/npc/component/components/hitbox/pose/on_fall_flying

data modify storage anpc:internal temp.pose set value "sleeping"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.pose set from storage anpc:internal npc.pose
execute if score #success anpc.internal matches 0 as @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=current, limit=2] at @s run function anpc:internal/npc/component/components/hitbox/pose/on_sleeping

execute as @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=current, limit=2] run ride @s mount @e[type=minecraft:mannequin, tag=anpc, tag=npc, tag=current, limit=1]
execute store result score @e[type=minecraft:interaction, tag=anpc, tag=component, tag=hitbox, tag=current, limit=2] anpc.api.npc_id run data get storage anpc:internal npc.id
