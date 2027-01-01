execute unless entity @a[tag=anpc.current] run return fail
execute on passengers if score @s[tag=dialogue_box] anpc.api.npc_dialogue_duration matches -1 run return 1
execute on passengers if score @s[tag=dialogue_box] anpc.api.npc_dialogue_duration matches 1.. run return 1
return fail
