execute if score finder.mode board matches 1 run function minecraft:finder/collect/tick
execute if score finder.mode board matches 1 run return 0
execute as @e[tag=finder.eggs.interaction,type=interaction] run function minecraft:finder/egg_whether_find
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{finder:coin}}}}]