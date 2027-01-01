execute unless data storage anpc:internal npc.actions_copy[0] run data modify storage anpc:internal npc.actions_copy set from storage anpc:internal npc.actions

# Set rotation
data modify storage anpc:internal temp.action set value "set_rotation"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_rotation

# Set no ai
data modify storage anpc:internal temp.action set value "set_no_ai"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_no_ai

# Set movement speed
data modify storage anpc:internal temp.action set value "set_movement_speed"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_movement_speed

# Set glowing
data modify storage anpc:internal temp.action set value "set_glowing"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_glowing

# Set profile
data modify storage anpc:internal temp.action set value "set_profile"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_profile

# Set hidden layers
data modify storage anpc:internal temp.action set value "set_hidden_layers"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_hidden_layers

# Set main hand
data modify storage anpc:internal temp.action set value "set_main_hand"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_main_hand

# Set pose
data modify storage anpc:internal temp.action set value "set_pose"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_pose

# Set face nearby player
data modify storage anpc:internal temp.action set value "set_face_nearby_player"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_face_nearby_player

# Set on player interact
data modify storage anpc:internal temp.action set value "set_on_player_interact"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_on_player_interact

# Set display name
data modify storage anpc:internal temp.action set value "set_display_name"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_display_name

# Set dialogues
data modify storage anpc:internal temp.action set value "set_dialogues"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_dialogues

# Set equipment
data modify storage anpc:internal temp.action set value "set_equipment"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/set_equipment

# Pathfind
data modify storage anpc:internal temp.action set value "pathfind"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/pathfind

# Swing
data modify storage anpc:internal temp.action set value "swing"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/swing with storage anpc:internal npc.actions_copy[0]

# Jump
data modify storage anpc:internal temp.action set value "jump"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/jump

# Idle
data modify storage anpc:internal temp.action set value "idle"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/idle

# Run command
data modify storage anpc:internal temp.action set value "run_command"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/run_command with storage anpc:internal npc.actions_copy[0]

# Despawn
data modify storage anpc:internal temp.action set value "despawn"
execute store success score #success anpc.internal run data modify storage anpc:internal temp.action set from storage anpc:internal npc.actions_copy[0].action
execute if score #success anpc.internal matches 0 run function anpc:internal/npc/action/actions/despawn


data remove storage anpc:internal npc.actions_copy[0]
