execute store result score #motion_x anpc.internal run data get entity @s Motion[0] 1000
execute unless score #motion_x anpc.internal matches -3..3 run return 1

execute store result score #motion_z anpc.internal run data get entity @s Motion[2] 1000
execute unless score #motion_z anpc.internal matches -3..3 run return 1

return fail
