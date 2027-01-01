function anpc:api/despawn_all

scoreboard objectives remove anpc.internal
scoreboard objectives remove anpc.api
scoreboard objectives remove anpc.api.player_id
scoreboard objectives remove anpc.api.npc_id
scoreboard objectives remove anpc.api.npc_interact_cooldown
scoreboard objectives remove anpc.api.npc_action_duration
scoreboard objectives remove anpc.api.npc_dialogue_player
scoreboard objectives remove anpc.api.npc_dialogue_duration

team remove anpc.npc
team remove anpc.npc_component

data remove storage anpc:api config
data remove storage anpc:internal npc
data remove storage anpc:internal temp
data remove storage anpc:internal pending
