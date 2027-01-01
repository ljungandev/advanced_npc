data modify storage anpc:api config set value {\
    rotation: [0.0, 0.0],\
    no_ai: true,\
    movement_speed: 0.9,\
    glowing: false,\
    profile: {},\
    hidden_layers: [],\
    main_hand: "right",\
    pose: "standing",\
    equipment: {},\
    display_name: {},\
    face_nearby_player: false,\
    on_player_interact: "",\
    actions: [],\
    dialogues: [],\
    name_tag_distance: 30,\
    dialogue_box_distance: 30,\
    dialogue_icon_distance: 15,\
    face_nearby_player_distance: 10,\
}

execute if score #feedback anpc.api matches 1 run tellraw @s ["", { text: "[ANPC] ", color: "dark_aqua" }, { text: "Reset config" }]
