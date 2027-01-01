tag @s add anpc.current
scoreboard players operation #player_id anpc.internal = @s anpc.api.player_id

execute as @e[tag=anpc, tag=component, tag=hitbox] if function anpc:internal/npc/component/components/hitbox/is_interacted_with at @s run function anpc:internal/npc/component/components/hitbox/on_interact

tag @a[tag=anpc.current] remove anpc.current

advancement revoke @s only anpc:internal/interacted_with_interaction
advancement revoke @s only anpc:internal/hurt_interaction
