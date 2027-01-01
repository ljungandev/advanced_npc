scoreboard objectives add anpc.internal dummy
scoreboard objectives add anpc.api dummy
scoreboard objectives add anpc.api.player_id dummy
scoreboard objectives add anpc.api.npc_id dummy
scoreboard objectives add anpc.api.npc_interact_cooldown dummy
scoreboard objectives add anpc.api.npc_action_duration dummy
scoreboard objectives add anpc.api.npc_dialogue_player dummy
scoreboard objectives add anpc.api.npc_dialogue_duration dummy

team add anpc.npc
team modify anpc.npc collisionRule pushOwnTeam
team modify anpc.npc nametagVisibility never
team add anpc.npc_component
team modify anpc.npc_component collisionRule never
