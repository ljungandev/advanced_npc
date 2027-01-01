# Default values
# rotation set value [0.0, 0.0]
# no_ai set value true 
# movement_speed set value 0.7
# glowing set value false
# profile set value {}
# hidden_layers set value []
# main_hand set value "right"
# pose set value "standing"
# equipment set value {}
# display_name set value {}
# face_nearby_player set value false
# on_player_interact set value ""
# actions set value []
# dialogues set value []
# name_tag_distance set value 30
# dialogue_box_distance set value 30
# dialogue_icon_distance set value 15
# face_nearby_player_distance set value 10

function anpc:api/reset_config

data modify storage anpc:api config set value {\
    profile: { name: "7ks" },\
    glowing: true,\
    display_name: { text: "Example NPC", color: white },\
    face_nearby_player: true,\
    actions: [\
        { action: "set_pose", pose: "crouching" },\
        { action: "idle", duration: 20 },\
        { action: "set_pose", pose: "standing" },\
        { action: "idle", duration: 20 },\
    ],\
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
}

function anpc:api/spawn
