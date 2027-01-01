execute unless entity @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] run return fail

data modify entity @s Rotation[0] set from entity @e[type=minecraft:wandering_trader, tag=anpc, tag=component, tag=ai, tag=current, limit=1] Rotation[0]
data modify entity @s Rotation[1] set value 0.0
