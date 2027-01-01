execute unless entity @e[type=minecraft:text_display, tag=anpc, tag=component, tag=dialogue_icon, tag=current, limit=1] run summon minecraft:text_display ~ ~ ~ {\
    Team: "anpc.npc_component",\
    Tags: ["anpc", "component", "dialogue_icon", "current"],\
    text: { text: "💬", color: white },\
    default_background: false,\
    background: 0,\
    billboard: "center",\
    teleport_duration: 1,\
    transformation: {\
        left_rotation: [0.0f, 0.0f, 0.0f, 1.0f],\
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f],\
        translation: [0.0f, 0.5f, 0.0f],\
        scale: [0.0f, 0.0f, 0.0f],\
    }\
}

ride @e[type=minecraft:text_display, tag=anpc, tag=component, tag=dialogue_icon, tag=current, limit=1] mount @e[type=minecraft:mannequin, tag=anpc, tag=npc, tag=current, limit=1]
execute store result score @e[type=minecraft:text_display, tag=anpc, tag=component, tag=dialogue_icon, tag=current, limit=1] anpc.api.npc_id run data get storage anpc:internal npc.id
