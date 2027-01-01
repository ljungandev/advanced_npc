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
