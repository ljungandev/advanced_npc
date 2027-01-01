![Example of NPCs created with ANPC](https://cdn.modrinth.com/data/cached_images/301b4ec15f01587efd1de31eb7cb30605d30f6c7_0.webp)

# Advanced NPC

## About

Advanced NPC is a datapack for configurable NPCs with scripted actions and dialogues. The datapack is lightweight and can easily be added to your vanilla Minecraft world.

### Features

- Configurable NPC appearance and behaviour
- Configurable sequence of scripted actions
- Automatic or manual dialogues with custom sound support
- Multiplayer support
- No dependencies
- API for easy usage

## Installation

1. Download the datapack.
2. Place the datapack in your world's `datapacks/` folder.
3. Run `/reload`.

## Usage

1. Edit the configuration
2. Spawn your NPC(s)
3. Despawn your NPC(s)

### Quick Start

The following commands are an example of how to use the datapack. 

```mcfunction
function anpc:api/reset_config
data modify storage anpc:api config merge value {\
    profile: { name: "7ks" },\
    glowing: true,\
    display_name: { text: "Example NPC", color: "white" },\
    face_nearby_player: true,\
    actions: [\
        { action: "set_pose", pose: "crouching" },\
        { action: "idle", duration: 20 },\
        { action: "set_pose", pose: "standing" },\
        { action: "idle", duration: 20 },\
    ],\
}
function anpc:api/spawn
```

### Configuration

The following configuration values will be the same for all NPCs. 

```mcfunction
# 1 = Send command feedback, 0 = Do not send command feedback
scoreboard players set #feedback anpc.api 1

# Cooldown for players to interact with NPC
scoreboard players set #npc_interact_cooldown anpc.api 10
```

Set these fields in `config` in the storage `anpc:api` before spawning. Empty fields will be replaced with the default values. The configuration persists between spawns.

```mcfunction
# Method 1
data modify storage anpc:api config.<field> set value <value>

# Method 2
data modify storage anpc:api config merge value {\
    <field_1>: <value_1>,\
    <field_2>: <value_2>,\
}
```

| Field                         | Example                                      | Default      | Description                                    |
| ----------------------------- | -------------------------------------------- | ------------ | ---------------------------------------------- |
| `profile`                     | `{ name: "7ks" }`                            | `{}`         | Skin                                           |
| `display_name`                | `{ text: "7ks", color: "white" }`            | `{}`         | Name                                           |
| `rotation`                    | `[45.0, 0.0]`                                | `[0.0, 0.0]` | Yaw and pitch                                  |
| `pose`                        | `"crouching"`                                | `"standing"` | Pose                                           |
| `main_hand`                   | `"left"`                                     | `"right"`    | Main hand                                      |
| `equipment`                   | `{ mainhand: { id: "minecraft:iron_axe" } }` | `{}`         | Held items and armor                           |
| `hidden_layers`               | `["cape"]`                                   | `[]`         | Hidden skin layers                             |
| `glowing`                     | `true`                                       | `false`      | Glowing effect                                 |
| `no_ai`                       | `false`                                      | `true`       | Disables AI                                    |
| `movement_speed`              | `1.0`                                        | `0.9`        | Walking speed                                  |
| `face_nearby_player`          | `true`                                       | `false`      | Looks at nearby players                        |
| `on_player_interact`          | `"say Hello"`                                | `""`         | Command run on interaction                     |
| `actions`                     | `[{ action: "jump" }]`                       | `[]`         | Actions to run, in order                       |
| `dialogues`                   | See below                                    | `[]`         | Dialogue lines                                 |
| `name_tag_distance`           | `20.0`                                       | `30.0`       | Distance at which the name tag is visible      |
| `dialogue_box_distance`       | `20.0`                                       | `30.0`       | Distance at which the dialogue box is visible  |
| `dialogue_icon_distance`      | `10.0`                                       | `15.0`       | Distance at which the dialogue icon is visible |
| `face_nearby_player_distance` | `5.0`                                        | `10.0`       | Distance at which the NPC faces players        |

#### Actions

Time is measured in ticks (20 ticks = 1 second) and runs from top to bottom in the list. Actions will repeat unless there is an `idle` action with a duration of `-1` at the end.

```mcfunction
actions: [\
    { action: "<action>", <field>: "<value>" },\
    { action: "idle", duration: -1 }
],\
```

| Action                   | Field                | Description                                      |
| ------------------------ | -------------------- | ------------------------------------------------ |
| `idle`                   | `duration`           | Waits for a number of ticks (`-1` waits forever) |
| `pathfind`               | `target`             | Walks to coordinates                             |
| `jump`                   | -                    | Jumps                                            |
| `swing`                  | `hand`               | Swings an arm                                    |
| `run_command`            | `command`            | Runs a command                                   |
| `despawn`                | -                    | Removes the NPC                                  |
| `set_rotation`           | `rotation`           | Changes facing direction                         |
| `set_pose`               | `pose`               | Changes pose                                     |
| `set_main_hand`          | `main_hand`          | Changes main hand                                |
| `set_equipment`          | `equipment`          | Changes held items and armor                     |
| `set_profile`            | `profile`            | Changes skin                                     |
| `set_display_name`       | `display_name`       | Changes name                                     |
| `set_hidden_layers`      | `hidden_layers`      | Changes hidden skin layers                       |
| `set_glowing`            | `glowing`            | Toggles glowing                                  |
| `set_no_ai`              | `no_ai`              | Toggles AI                                       |
| `set_movement_speed`     | `movement_speed`     | Changes walking speed                            |
| `set_face_nearby_player` | `face_nearby_player` | Toggles facing nearby players                    |
| `set_on_player_interact` | `on_player_interact` | Changes the interaction command                  |
| `set_dialogues`          | `dialogues`          | Replaces dialogues                               |

#### Dialogues

A `duration` of `-1` waits for a click, whereas a positive value sets how long the line lasts in ticks and makes it unskippable. The sound can be customized, for example to use custom dialogue sounds.

```mcfunction
dialogues: [\
    [\
        {\
            text: { text: "Skippable dialogue line!", color: "white" },\
            sound: { id: "minecraft:entity.villager.ambient", volume: 1.0f, pitch: 1.0f },\
            duration: -1,\
        },\
    ],\
    [\
        {\
            text: { text: "Timed dialogue line!", color: "white" },\
            sound: { id: "minecraft:entity.villager.ambient", volume: 1.0f, pitch: 1.0f },\
            duration: 40,\
        },\
    ],\
],\
```

![Example of a dialogue created with ANPC](https://cdn.modrinth.com/data/cached_images/81a46bbb3f8ed777e13c475491e92f77d6272237.png)

### Functions

The following functions are used to spawn and despawn NPCs, as well as show and reset the configuration.

```
execute positioned <x> <y> <z> run function anpc:api/spawn
function anpc:api/despawn_all
function anpc:api/despawn_nearest
execute if entity @s[type=minecraft:mannequin, tag=anpc, tag=npc] run function anpc:api/despawn
function anpc:api/show_config
function anpc:api/reset_config
```

| Function                   | Description                           |
| -------------------------- | ------------------------------------- |
| `anpc:api/spawn`           | Spawns an NPC at the current position |
| `anpc:api/despawn`         | Despawns the NPC running the function |
| `anpc:api/despawn_nearest` | Despawns the nearest NPC              |
| `anpc:api/despawn_all`     | Despawns all NPCs                     |
| `anpc:api/show_config`     | Shows the configuration              |
| `anpc:api/reset_config`    | Resets the configuration              |

## License

This project is licensed under the [MIT License](LICENSE).
